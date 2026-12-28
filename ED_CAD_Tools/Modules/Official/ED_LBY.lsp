;;;@ID        ED_LBY
;;;@이름      특성 ByLayer로 되돌리기
;;;@분류      Layer
;;;@명령      ED_LBY
;;;@유형      A
;;;@버전      0.2.7
;;;@기준버전  0.2.6
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.7 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 대화창 - 명령을 치면 대화창(ByLayer·ByBlock, 색·선종류·선가중치·투명도, 블록, 치수 문자 색, 잠긴 레이어)이 먼저 뜨고 [객체 선택]·[지금 공간 전체]·미리 선택한 객체에 적용. 선택 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (관리자 2026-11-11) / 0.1.3 기능 이름만 바꿈 - '특성을 ByLayer로 변경' → '특성 ByLayer로 되돌리기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 안내 문구만 바꿈 - '잠긴 레이어 제외' → '잠긴 레이어 건너뜀' (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체의 색·선종류·선가중치·투명도를 ByLayer(또는 ByBlock)로 바꿉니다. 레이어를 따르게 하는 정리용.
;;; 사용법 : ED_LBY → 대화창에서 설정 → [객체 선택] 반복 / [지금 공간 전체] / 미리 선택한 객체에 적용
;;;          선택 전 빈 Enter = 대화창 다시, 바꾼 뒤 빈 Enter = 끝 (스크립트 실행 중에는 대화창 없이)
;;; 블록   : 블록 안 바꿈 / 블록 자체만(기본) / 블록과 내부 / 내부만. 내부는 같은 블록이 모두 바뀌므로 확인 질문
;;; 치수   : 치수·다중지시선의 선 색은 객체를 따르게, 문자 색은 기본으로 그대로 둠 (대화창)
;;;          이미 ByBlock·ByLayer인 치수 재지정은 건드리지 않음
;;; 기억   : 모든 설정
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LBY: 로 시작합니다. (다른 파일과 충돌 방지)
;;;  3. 모든 변수는 함수의 / 뒤에 지역 변수로 적습니다.
;;;  4. 머리말의 @버전을 올리고, @기준버전·@수정자·@변경을 적습니다.
;;;  5. 고정값(거리, 높이 등)은 기능 구역 맨 위 기본 설정에 모읍니다.
;;;  6. 파일은 UTF-8(BOM 없음)로 저장합니다.
;;;  7. AI에게는 이 파일과 AI_개발지침.md를 함께 주고
;;;     "AI_개발지침.md에 따라 고쳐줘"라고 요청하세요.
;;; ─────────────────────────────────────────────────────────────────────────

;;; ==========================================================================
;;; [공통 구역 ed:c1]  ※ 수정 금지 ※   v1 동결 2026-10-27 (LT 2027 한글판 검증)
;;; 모든 ED 기능 파일에 똑같이 들어 있는 부분입니다. 여러 파일에 있어도 서로
;;; 충돌하지 않습니다. 개선이 필요하면 관리자가 ed:c2 로 새 버전을 만듭니다.
;;; 2026-12-09 관리자 승인으로 ed:c1:dcl-write 한 곳만 고침 (ZWCAD 대화창 인코딩, AutoCAD·LT·BricsCAD 동작 같음)
;;; 2026-12-10 관리자 승인으로 ed:c1:cfg-load 한 곳만 고침 (UTF-8 이 아닌 설정 파일을 인코딩 없이 다시 읽음, UTF-8 파일은 동작 같음)
;;; 2026-12-10 관리자 요청으로 ed:c1:open·cmd-s 를 더하고 dcl-write 에 GstarCAD 를 넣음 (GstarCAD 는 open 에 인코딩 인자를 받지 않고, vl-catch-all-apply 로 command-s 를 부르지 못함. 그 밖 CAD 동작 같음)
;;; 2026-12-22 관리자 승인으로 ed:c1:cfg-save 를 고치고 ed:c1:u8-save 를 더함 (BricsCAD 는 "utf8" 을 주어도 CP949 로 써서 '창' 같은 글자가 다음에 다른 글자로 읽힘 → BricsCAD 일 때만 UTF-8 로 씀. 그 밖 CAD 동작 같음)
;;; 제공 함수
;;;   ed:c1:say        명령창에 한 줄 출력
;;;   ed:c1:begin/end  시스템 변수 저장·복원 + UNDO 한 번에 되돌리기 묶음
;;;   ed:c1:cancel-p   ESC 취소인지 판별
;;;   ed:c1:locked-p   잠긴 레이어 객체인지 판별
;;;   ed:c1:report     "처리 n / 건너뜀 m / 실패 k" 출력
;;;   ed:c1:open       파일 열기 (인코딩 인자를 받지 않는 GstarCAD 는 인코딩 없이)
;;;   ed:c1:cmd-s      명령 목록을 command-s 로 실행 (vl-catch-all-apply 로 부를 때 씀)
;;;   ed:c1:cfg-load/save/get/set  설정 기억 (%APPDATA%\ED_CAD_Tools\settings\ID.txt)
;;;   ed:c1:u8-save                줄 목록을 UTF-8(BOM 없음) 파일로 쓰기 (BricsCAD 설정 저장용)
;;;   ed:c1:dcl-write/delete       대화창 내용을 임시 DCL 파일로 만들기/지우기
;;; ==========================================================================
(vl-load-com)

(defun ed:c1:say (s) (prompt (strcat "\n" s)))

(defun ed:c1:begin (vars / doc saved)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)))
  (setq saved (mapcar '(lambda (v) (cons v (getvar v))) vars))
  (vla-StartUndoMark doc)
  (list doc saved)
)

(defun ed:c1:end (state)
  (if state
    (progn
      (foreach p (cadr state)
        (vl-catch-all-apply 'setvar (list (car p) (cdr p))))
      (vl-catch-all-apply 'vla-EndUndoMark (list (car state)))))
  nil
)

(defun ed:c1:cancel-p (msg)
  ;; 영문판: Function cancelled / quit / exit abort
  ;; 한글판: 기능을 취소함 등 (LT 2027 한글판에서 확인)
  (wcmatch (strcase msg) "*BREAK*,*CANCEL*,*EXIT*,*취소*,*나가기*")
)

(defun ed:c1:locked-p (ename / lay)
  (setq lay (tblsearch "LAYER" (cdr (assoc 8 (entget ename)))))
  (and lay (= 4 (logand 4 (cdr (assoc 70 lay)))))
)

(defun ed:c1:report (title done skip fail)
  (ed:c1:say (strcat "[" title "] 처리 " (itoa done)
                     " / 건너뜀(잠긴 레이어) " (itoa skip)
                     " / 실패 " (itoa fail)))
)

;; GstarCAD 의 open 은 인코딩 인자를 받지 않음 (주면 '인수가 너무 많음') → GstarCAD 일 때만 인코딩 없이 엶.
;; GstarCAD 는 인코딩 없이 쓰면 CP949, 읽을 때는 UTF-8·CP949 를 알아서 읽음 (2026-12-10 확인). 그 밖 CAD 는 그대로
(defun ed:c1:open (path mode enc)
  (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (open path mode) (open path mode enc))
)

;; GstarCAD 는 (vl-catch-all-apply 'command-s 목록) 꼴을 '잘못된 기능' 으로 거부함 (apply 는 됨, 2026-12-10 확인)
;; → (vl-catch-all-apply 'ed:c1:cmd-s (list 목록)) 으로 부름. 모든 CAD 에서 같은 동작
(defun ed:c1:cmd-s (args) (apply 'command-s args))

(defun ed:c1:cfg-file (id / base dir)
  (setq base (getenv "APPDATA"))
  (if (or (null base) (= base "")) (setq base (getvar "TEMPPREFIX")))
  (setq dir (strcat (vl-string-right-trim "\\/" base) "\\ED_CAD_Tools"))
  (vl-mkdir dir)
  (setq dir (strcat dir "\\settings"))
  (vl-mkdir dir)
  (strcat dir "\\" id ".txt")
)

(defun ed:c1:cfg-load (id defaults / f h ln pos key out ls)
  (setq out defaults f (ed:c1:cfg-file id))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일(BricsCAD 는 "utf8" 을 주어도 CP949 로 씀)은 깨진 글자(U+FFFD)로 읽힘 → 인코딩 없이 다시 읽음
      ;; (AutoCAD·LT·ZWCAD·BricsCAD 모두 인코딩 없이 열면 CP949·UTF-8 을 알아서 읽음, 2026-12-10 확인). UTF-8 파일은 동작 같음
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (setq pos (vl-string-search "=" ln))
          (progn
            (setq key (substr ln 1 pos))
            (if (assoc key out)
              (setq out (subst (cons key (substr ln (+ pos 2))) (assoc key out) out))))))))
  out
)

;; BricsCAD 는 (open f "w" "utf8") 을 CP949 로 씀 → '창'(C3 A2)처럼 우연히 올바른 UTF-8 이 되는 글자는 다음에 읽을 때 다른 글자가 됨
;; → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음, 줄 끝 CRLF)로 씀. 안 되면 nil (cfg-save 가 원래 방식으로 씀)
(defun ed:c1:u8-save (path lines / st bs r)
  (setq r (vl-catch-all-apply
            '(lambda ()
               (setq st (vlax-create-object "ADODB.Stream"))
               (vlax-put-property st "Type" 2)
               (vlax-put-property st "Charset" "utf-8")
               (vlax-invoke st "Open")
               (foreach ln lines (vlax-invoke st "WriteText" (strcat ln "\r\n")))
               (vlax-put-property st "Position" 0)
               (vlax-put-property st "Type" 1)
               (vlax-put-property st "Position" 3)
               (setq bs (vlax-create-object "ADODB.Stream"))
               (vlax-put-property bs "Type" 1)
               (vlax-invoke bs "Open")
               (vlax-invoke st "CopyTo" bs)
               (vlax-invoke bs "SaveToFile" path 2)
               T)))
  (foreach o (list st bs)
    (if o (progn (vl-catch-all-apply 'vlax-invoke (list o "Close")) (vl-catch-all-apply 'vlax-release-object (list o)))))
  (and (not (vl-catch-all-error-p r)) r)
)

(defun ed:c1:cfg-save (id alist / h)
  (cond
    ((and (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*")
          (ed:c1:u8-save (ed:c1:cfg-file id) (mapcar '(lambda (p) (strcat (car p) "=" (cdr p))) alist)))
     T)
    ((setq h (ed:c1:open (ed:c1:cfg-file id) "w" "utf8"))
     (foreach p alist (write-line (strcat (car p) "=" (cdr p)) h))
     (close h)
     T))
)

(defun ed:c1:cfg-get (alist key) (cdr (assoc key alist)))

(defun ed:c1:cfg-set (alist key val)
  (if (assoc key alist)
    (subst (cons key val) (assoc key alist) alist)
    (append alist (list (cons key val))))
)

(defun ed:c1:dcl-write (lines / path h)
  (setq path (vl-filename-mktemp "ed_dlg_" nil ".dcl"))
  ;; ZWCAD 는 DCL 을 한글 ANSI(CP949)로만 읽음 → ZWCAD 일 때만 인코딩 없이 씀 (CP949 에 없는 글자는 ZWCAD 가 U+XXXX 꼴로 적음). 그 밖 CAD 는 그대로
  ;; GstarCAD 도 인코딩 없이 (인코딩 인자를 받지 않음, CP949 로 써서 대화창 한글 바름 2026-12-10)
  (if (setq h (if (wcmatch (strcase (getvar "PRODUCT")) "ZWCAD*,GSTARCAD*") (open path "w") (open path "w" "utf8-bom")))
    (progn
      (foreach ln lines (write-line ln h))
      (close h)
      path))
)

(defun ed:c1:dcl-delete (path)
  (if (and path (findfile path)) (vl-file-delete path))
  nil
)
;;; ===================== [공통 구역 ed:c1 끝] =====================
;;; ==========================================================================
;;; [기능 구역] ED_LBY — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   to      : bylayer / byblock
;;;   color · ltype · lweight · transp : 1 = 이 특성을 바꿈 / 0 = 그대로
;;;   block   : none(블록 안 바꿈) / self(블록 자체만) / both(블록과 정의 안 객체) / inner(정의 안 객체만)
;;;   dimtext : 1 = 치수·다중지시선의 문자 색은 그대로 둠 / 0 = 문자 색도 객체를 따르게
;;;   skiplock: 1 = 잠긴 레이어 객체 건너뜀 / 0 = 잠깐 풀고 바꿈
(setq ed:LBY:*defaults* '(("to" . "bylayer") ("color" . "1") ("ltype" . "1") ("lweight" . "1")
                          ("transp" . "1") ("block" . "self") ("dimtext" . "1") ("skiplock" . "1")))
(setq ed:LBY:*max-depth* 32)

(defun ed:LBY:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:LBY:onoff (cfg key) (if (ed:LBY:yes-p cfg key) "켬" "끔"))
(defun ed:LBY:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))
(defun ed:LBY:add-name (lst name)
  (if (or (null name) (= name "") (member (strcase name) (mapcar 'strcase lst)))
    lst
    (append lst (list name)))
)
(defun ed:LBY:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; [호환 구역] 객체 색 바꾸기 — 색 번호(256=ByLayer, 0=ByBlock) (ED_LV 검증 코드)
(defun ed:LBY:set-color-idx (o idx / c)
  (ed:LBY:try '(lambda ()
                (setq c (vla-get-TrueColor o))
                (vla-put-ColorIndex c idx)
                (vla-put-TrueColor o c))
             nil)
)

;;; [호환 구역] 레이어 잠금 (ED_LV 검증 코드)
(defun ed:LBY:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name))
       (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LBY:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e) fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 바꿀 특성 이름 (안내용)
(defun ed:LBY:props-name (cfg / s)
  (setq s "")
  (foreach p '(("color" . "색") ("ltype" . "선종류") ("lweight" . "선가중치") ("transp" . "투명도"))
    (if (ed:LBY:yes-p cfg (car p)) (setq s (if (= s "") (cdr p) (strcat s "·" (cdr p))))))
  (if (= s "") "(없음)" s)
)
(defun ed:LBY:block-name (b)
  (cond ((= b "none") "블록 안 바꿈") ((= b "both") "블록과 내부") ((= b "inner") "내부만") (T "블록 자체만"))
)
(defun ed:LBY:to-name (cfg) (if (= (ed:c1:cfg-get cfg "to") "byblock") "ByBlock" "ByLayer"))

;;; 치수·다중지시선의 선·문자 색 (객체별 재지정) — 직접 지정된 색만 바꿈
;;;  이미 ByBlock(0)·ByLayer(256)이면 건드리지 않아 치수 스타일 재지정을 늘리지 않음
(defun ed:LBY:sub-color (o prop idx / c v)
  (if (vlax-property-available-p o prop)
    (progn
      (setq c (vl-catch-all-apply 'vlax-get-property (list o prop)))
      (if (not (vl-catch-all-error-p c))
        (progn
          (setq v (vl-catch-all-apply 'vla-get-ColorIndex (list c)))
          (if (and (not (vl-catch-all-error-p v)) (not (member v '(0 256))))
            (ed:LBY:try '(lambda () (vla-put-ColorIndex c idx) (vlax-put-property o prop c)) nil))))))
)

;;; 객체 하나 바꾸기 → T / nil
(defun ed:LBY:set-one (e cfg / o tp to idx ok)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e))
        tp (cdr (assoc 0 (entget e)))
        to (ed:c1:cfg-get cfg "to")
        idx (if (= to "byblock") 0 256)
        ok T)
  (if (vl-catch-all-error-p o)
    nil
    (progn
      (if (ed:LBY:yes-p cfg "color")
        (progn
          (setq ok (ed:LBY:set-color-idx o idx))
          (if (wcmatch tp "DIMENSION,LEADER,MULTILEADER")
            (progn
              (ed:LBY:sub-color o 'DimensionLineColor 0)
              (ed:LBY:sub-color o 'ExtensionLineColor 0)
              (ed:LBY:sub-color o 'LeaderLineColor 0)
              (if (not (ed:LBY:yes-p cfg "dimtext"))
                (ed:LBY:sub-color o 'TextColor 0))))))
      (if (ed:LBY:yes-p cfg "ltype")
        (ed:LBY:try 'vla-put-Linetype (list o (if (= to "byblock") "ByBlock" "ByLayer"))))
      (if (ed:LBY:yes-p cfg "lweight")
        (ed:LBY:try 'vla-put-Lineweight (list o (if (= to "byblock") -2 -1))))
      (if (ed:LBY:yes-p cfg "transp")
        (ed:LBY:try 'vla-put-EntityTransparency (list o (if (= to "byblock") "ByBlock" "ByLayer"))))
      ok))
)

;;; 잠긴 레이어 객체: 잠깐 풀고 바꾼 뒤 다시 잠금
(defun ed:LBY:set-any (e cfg / lay lk ok)
  (setq lay (cdr (assoc 8 (entget e))) lk (ed:LBY:locked-p lay))
  (if lk (ed:LBY:lock-set lay nil))
  (setq ok (ed:LBY:set-one e cfg))
  (if lk (ed:LBY:lock-set lay T))
  ok
)

;;; 외부참조(또는 외부참조에 딸린 블록)인가
(defun ed:LBY:xref-p (bname / b)
  (and (setq b (tblsearch "BLOCK" bname)) (/= 0 (logand 20 (cdr (assoc 70 b)))))
)
(defun ed:LBY:wc-escape (s / out i ch)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1)
          out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)
          i (1+ i)))
  out
)
(defun ed:LBY:insert-count (bname / s)
  (if (setq s (ssget "_X" (list '(0 . "INSERT") (cons 2 (ed:LBY:wc-escape bname))))) (sslength s) 0)
)

;;; 블록 정의를 고치기 전 확인 → 승인한 블록 이름 목록 / nil
(defun ed:LBY:confirm-blocks (lst / ed names cnt kw e)
  (setq cnt 0)
  (foreach e lst
    (setq ed (entget e))
    (if (and (= (cdr (assoc 0 ed)) "INSERT") (not (ed:LBY:xref-p (cdr (assoc 2 ed)))))
      (setq names (ed:LBY:add-name names (cdr (assoc 2 ed))))))
  (if names
    (progn
      (foreach nm names (setq cnt (+ cnt (ed:LBY:insert-count nm))))
      (ed:c1:say (strcat "[ED_LBY] 블록 정의를 바꿉니다: " (ed:LBY:join names)))
      (ed:c1:say (strcat "  → 도면에 놓인 같은 블록 " (itoa cnt) "개가 모두 바뀝니다. (중첩 블록 포함, 외부참조 제외)"))
      (initget "Y N")
      (setq kw (getkword "\n블록 내부 객체도 바꿀까요? [예(Y)/아니오(N)] <아니오>: "))
      (if (= kw "Y") names nil)))
)

;;; 블록 정의 안의 객체 모두 (중첩 포함, 외부참조 제외) → (바꾼수 실패수 seen)
(defun ed:LBY:block-apply (bname cfg seen depth / b e ed n f res)
  (setq n 0 f 0)
  (if (and bname (< depth ed:LBY:*max-depth*)
           (not (member (strcase bname) seen))
           (not (ed:LBY:xref-p bname))
           (setq b (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen) e (entnext b))
      (while e
        (setq ed (entget e))
        (if (= (cdr (assoc 0 ed)) "ENDBLK")
          (setq e nil)
          (progn
            (if (/= (cdr (assoc 0 ed)) "SEQEND")
              (if (ed:LBY:set-any e cfg) (setq n (1+ n)) (setq f (1+ f))))
            (if (= (cdr (assoc 0 ed)) "INSERT")
              (setq res (ed:LBY:block-apply (cdr (assoc 2 ed)) cfg seen (1+ depth))
                    n (+ n (car res)) f (+ f (cadr res)) seen (caddr res)))
            (setq e (entnext e)))))))
  (list n f seen)
)

;;; 객체 목록 적용 → (처리 건너뜀 실패 내부바꾼수)
(defun ed:LBY:apply (lst cfg / blk blks done skip fail inner ed a res seen e)
  (setq blk (ed:c1:cfg-get cfg "block") done 0 skip 0 fail 0 inner 0)
  (if (member blk '("both" "inner")) (setq blks (ed:LBY:confirm-blocks lst)))
  (foreach e lst
    (setq ed (entget e))
    (cond
      ((and (ed:LBY:yes-p cfg "skiplock") (ed:c1:locked-p e)) (setq skip (1+ skip)))
      ((and (= (cdr (assoc 0 ed)) "INSERT") (member blk '("none" "inner"))) nil)
      ((ed:LBY:set-any e cfg)
        (setq done (1+ done))
        ;; 블록 내부를 승인했으면 블록 속성도
        (if (and blks (= (cdr (assoc 0 ed)) "INSERT") (= (cdr (assoc 66 ed)) 1))
          (progn
            (setq a (entnext e))
            (while (and a (= (cdr (assoc 0 (entget a))) "ATTRIB"))
              (ed:LBY:set-any a cfg)
              (setq a (entnext a))))))
      (T (setq fail (1+ fail)))))
  (if blks
    (progn
      (foreach b blks
        (setq res (ed:LBY:block-apply b cfg seen 0)
              inner (+ inner (car res)) fail (+ fail (cadr res)) seen (caddr res)))
      (vl-catch-all-apply 'vla-Regen
        (list (vla-get-ActiveDocument (vlax-get-acad-object)) acActiveViewport))))
  (list done skip fail inner)
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [객체 선택] → 명령창에서 선택 반복 / [지금 공간 전체] / 미리 선택한 객체가 있으면 [선택한 객체에 적용]
(setq ed:LBY:*dcl*
  '("ed_lby : dialog {"
    "  label = \"특성 ByLayer로 되돌리기 (ED_LBY)\";"
    "  : boxed_radio_row {"
    "    key = \"to\"; label = \"바꿀 값\";"
    "    : radio_button { key = \"bylayer\"; label = \"ByLayer (레이어를 따름)\"; }"
    "    : radio_button { key = \"byblock\"; label = \"ByBlock (블록을 따름)\"; }"
    "  }"
    "  : boxed_row { label = \"바꿀 특성\";"
    "    : toggle { key = \"color\"; label = \"색\"; }"
    "    : toggle { key = \"ltype\"; label = \"선종류\"; }"
    "    : toggle { key = \"lweight\"; label = \"선가중치\"; }"
    "    : toggle { key = \"transp\"; label = \"투명도\"; }"
    "  }"
    "  : boxed_radio_column {"
    "    key = \"block\"; label = \"블록\";"
    "    : radio_button { key = \"none\"; label = \"블록은 바꾸지 않음\"; }"
    "    : radio_button { key = \"self\"; label = \"블록 자체만\"; }"
    "    : radio_button { key = \"both\"; label = \"블록과 블록 안 객체 (같은 블록이 모두 바뀜 - 실행 때 한 번 더 물음)\"; }"
    "    : radio_button { key = \"inner\"; label = \"블록 안 객체만 (같은 블록이 모두 바뀜 - 실행 때 한 번 더 물음)\"; }"
    "  }"
    "  : boxed_column { label = \"그 밖에\";"
    "    : toggle { key = \"dimtext\"; label = \"치수·다중지시선의 문자 색은 그대로 둠\"; }"
    "    : toggle { key = \"skiplock\"; label = \"잠긴 레이어의 객체는 건너뜀 (끄면 잠깐 풀고 바꿈)\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"객체 선택\"; is_default = true; width = 24; }"
    "    : button { key = \"all\"; label = \"지금 공간 전체\"; width = 16; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:LBY:*nodlg* 를 켬
(defun ed:LBY:no-dlg-p () (or ed:LBY:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(defun ed:LBY:dlg-init (cfg npre / k)
  (set_tile "to" (if (= (ed:c1:cfg-get cfg "to") "byblock") "byblock" "bylayer"))
  (set_tile "block" (if (member (ed:c1:cfg-get cfg "block") '("none" "self" "both" "inner")) (ed:c1:cfg-get cfg "block") "self"))
  (foreach k '("color" "ltype" "lweight" "transp" "dimtext" "skiplock") (set_tile k (if (ed:LBY:yes-p cfg k) "1" "0")))
  (if (> npre 0) (set_tile "accept" (strcat "선택한 객체 " (itoa npre) "개에 적용")))
  (set_tile "msg" "")
)

;;; 대화창 칸 → cfg
(defun ed:LBY:dlg-grab (cfg / k v)
  (if (member (setq v (get_tile "to")) '("bylayer" "byblock")) (setq cfg (ed:c1:cfg-set cfg "to" v)))
  (if (member (setq v (get_tile "block")) '("none" "self" "both" "inner")) (setq cfg (ed:c1:cfg-set cfg "block" v)))
  (foreach k '("color" "ltype" "lweight" "transp" "dimtext" "skiplock")
    (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  cfg
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:LBY:dlg-check (cfg)
  (if (= (ed:LBY:props-name cfg) "(없음)") "바꿀 특성을 하나 이상 켜세요.")
)

;;; 대화창 → (번호 . cfg). 1 = 객체 선택(또는 미리 선택한 객체) / 2 = 지금 공간 전체 / 0 = 취소 / -1 = 열지 못함
(defun ed:LBY:dialog (cfg npre / path id st er)
  (setq st -1 id -1 path (ed:c1:dcl-write ed:LBY:*dcl*))
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_lby" id))
    (progn
      (ed:LBY:dlg-init cfg npre)
      (action_tile "accept" "(setq cfg (ed:LBY:dlg-grab cfg) er (ed:LBY:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "all" "(setq cfg (ed:LBY:dlg-grab cfg) er (ed:LBY:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 2))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_LBY] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (> st 0) (ed:c1:cfg-save "ED_LBY" cfg))
  (cons st cfg)
)

;;; ss → 목록
(defun ed:LBY:ss->list (ss / i out)
  (setq i 0)
  (if ss (repeat (sslength ss) (setq out (cons (ssname ss i) out) i (1+ i))))
  (reverse out)
)

;;; ---------- 명령 ----------
(defun c:ED_LBY (/ *error* st cfg run ss pre r res done skip fail inner worked)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LBY] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LBY" ed:LBY:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 inner 0 run T worked nil)
  (if (setq pre (ssget "_I")) (sssetfirst nil nil))
  ;; 0.2.0 대화창이 먼저: 1 = 미리 선택한 객체(없으면 선택 반복) / 2 = 지금 공간 전체 / 0 = 끝
  (if (ed:LBY:no-dlg-p)
    (setq ss pre)
    (progn
      (setq r (ed:LBY:dialog cfg (if pre (sslength pre) 0)) cfg (cdr r))
      (cond ((= (car r) 1) (setq ss pre))
            ((= (car r) 2) (setq ss (ssget "_X" (list (cons 410 (getvar "CTAB"))))))
            (T (setq run nil)))))
  (while run
    (if (null ss)
      (progn
        (ed:c1:say (strcat "[ED_LBY] " (ed:LBY:to-name cfg) " 로 — " (ed:LBY:props-name cfg)
                           " · " (ed:LBY:block-name (ed:c1:cfg-get cfg "block"))
                           " · 치수 문자 색 그대로 " (ed:LBY:onoff cfg "dimtext")))
        (ed:c1:say (strcat "바꿀 객체 선택 (빈 상태 Enter = " (if worked "끝" "대화창") ")"))
        (setq ss (ssget))
        (if (null ss)
          (if (or worked (ed:LBY:no-dlg-p))
            (setq run nil)
            (progn
              (setq r (ed:LBY:dialog cfg 0) cfg (cdr r))
              (cond ((= (car r) 2) (setq ss (ssget "_X" (list (cons 410 (getvar "CTAB"))))))
                    ((/= (car r) 1) (setq run nil))))))))
    (if ss
      (progn
        (setq res (ed:LBY:apply (ed:LBY:ss->list ss) cfg)
              done (+ done (car res)) skip (+ skip (cadr res))
              fail (+ fail (caddr res)) inner (+ inner (nth 3 res)) worked T ss nil)
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car res))
                           (if (> (nth 3 res) 0) (strcat ", 블록 정의 안 " (itoa (nth 3 res))) ""))))))
  (if worked (ed:c1:report "ED_LBY" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 특성 ByLayer로 되돌리기 로드 완료 — 명령: ED_LBY")
(princ)
