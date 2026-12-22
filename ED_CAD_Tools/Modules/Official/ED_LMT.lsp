;;;@ID        ED_LMT
;;;@이름      레이어 일치
;;;@분류      Layer
;;;@명령      ED_LMT
;;;@유형      A
;;;@버전      0.2.10
;;;@기준버전  0.2.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-27)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.4 안내 문구만 바꿈 - '잠긴 레이어 제외' → '잠긴 레이어 건너뜀' (동작 같음, 관리자 2026-11-09) / 0.2.3 주석만 바꿈 - ED_LX → ED_LFF (기능 ID 변경, 동작 같음, 관리자 2026-11-08) / 0.2.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.2.1 특성 처리 이름 변경 — 객체 특성 그대로/보이던 모양 고정/모두 새 레이어 따르기/모두 블록 따르기 (동작 동일)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체들의 레이어를 기준 레이어로 바꿉니다.
;;; 사용법 : ED_LMT → 기준 객체 선택(또는 E로 이름 입력) → 바꿀 객체 선택 반복 → 빈 Enter 종료
;;;   기준 객체  : 블록 안 객체도 고를 수 있습니다. 0 레이어이면 감싼 블록의 레이어를 씁니다.
;;;   이름 입력  : E → 레이어 이름. 없는 이름이면 확인 후 새로 만듭니다.
;;;   잠긴 레이어: 잠긴 레이어의 객체는 건너뜁니다.
;;;   특성 처리  : 레이어를 바꾼 뒤 색·선종류·선가중치·투명도 처리 (설정 S → P)
;;;                객체 특성 그대로(기본, 레이어만 바꿈) / 보이던 모양 고정(ByLayer였던 색·선종류·선가중치를
;;;                옛 레이어 값으로 직접 지정, 투명도 제외) / 모두 새 레이어 따르기(ByLayer) / 모두 블록 따르기(ByBlock)
;;;   블록 내부  : 켜면 선택한 블록의 정의 안 객체도 바꿉니다 (기본 꺼짐, 설정 S → B).
;;;                ※ 블록 정의를 고치므로 도면의 같은 블록이 모두 바뀝니다. 실행 때 확인 질문.
;;;                외부참조 내부는 바꾸지 않습니다.
;;; 기억   : 특성 처리·블록 내부 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;; [객체 레이어 변경 공통부]는 ED_LMT·ED_LV이 같은 코드입니다. 고칠 때는 둘을 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LMT: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LMT — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   props : none(객체 특성 그대로) / keep(보이던 모양 고정) / bylayer(모두 새 레이어 따르기) / byblock(모두 블록 따르기)
;;;   inner : 1 = 블록 내부 객체도 적용 / 0 = 안 함
(setq ed:LMT:*defaults* '(("props" . "none") ("inner" . "0")))

;;; 블록 안으로 따라 들어가는 최대 깊이 (잘못 만들어진 도면에서 끝없이 도는 것 방지)
(setq ed:LMT:*max-depth* 32)

;;; ==========================================================================
;;; [객체 레이어 변경 공통부] — ED_LMT·ED_LV에 같은 코드를 복사해 씁니다
;;;   (함수 이름의 ed:LMT: 만 각 기능 ID로 바꿉니다)
;;; ==========================================================================

;;; 설정값이 "1"이면 T / 안내용 "켬"·"끔"
(defun ed:LMT:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:LMT:onoff (cfg key) (if (ed:LMT:yes-p cfg key) "켬" "끔"))

;;; 목록에 이름 추가 (대소문자 무시, 중복 없이) / "A, B" 문자열로
(defun ed:LMT:add-name (lst name)
  (if (or (null name) (= name "") (member (strcase name) (mapcar 'strcase lst)))
    lst
    (append lst (list name)))
)
(defun ed:LMT:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; 특성 처리 방식 이름 (안내용) — none / keep / bylayer / byblock
(defun ed:LMT:prop-name (mode)
  (cond ((= mode "keep") "보이던 모양 고정")
        ((= mode "bylayer") "모두 새 레이어 따르기(ByLayer)")
        ((= mode "byblock") "모두 블록 따르기(ByBlock)")
        (T "객체 특성 그대로"))
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:LMT:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; [호환 구역] 객체 색 바꾸기 — 색 번호(256=ByLayer, 0=ByBlock) / 트루컬러
(defun ed:LMT:set-color-idx (o idx / c)
  (ed:LMT:try '(lambda ()
                (setq c (vla-get-TrueColor o))
                (vla-put-ColorIndex c idx)
                (vla-put-TrueColor o c))
             nil)
)
(defun ed:LMT:set-color-rgb (o tc / c)
  (ed:LMT:try '(lambda ()
                (setq c (vla-get-TrueColor o))
                (vla-SetRGB c (lsh tc -16) (logand (lsh tc -8) 255) (logand tc 255))
                (vla-put-TrueColor o c))
             nil)
)

;;; 레이어의 색·선종류·선가중치 (보이던 모양 고정용): (list 색번호 트루컬러또는nil 선종류 선가중치)
(defun ed:LMT:layer-props (name / ed)
  (setq ed (entget (tblobjname "LAYER" name)))
  (list (abs (cdr (assoc 62 ed))) (cdr (assoc 420 ed)) (cdr (assoc 6 ed)) (cdr (assoc 370 ed)))
)

;;; [호환 구역] 레이어 잠금 읽기·쓰기 — entmod 방식 (LT 2027 진단 T1)
(defun ed:LMT:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name))
       (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LMT:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e)
            fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 객체 하나의 레이어를 target 으로 바꾸고 특성을 처리합니다. 성공하면 T
;;;  none   : 객체 특성 그대로 — 레이어만 바꿈 (ByLayer 특성은 새 레이어를 따름)
;;;  keep   : 바꾸기 전 보이던 색·선종류·선가중치를 객체에 직접 지정 (투명도는 처리 안 함)
;;;  bylayer: 색·선종류·선가중치·투명도를 ByLayer 로
;;;  byblock: 색·선종류·선가중치·투명도를 ByBlock 으로
(defun ed:LMT:set-layer (e target mode / ed o lp ok)
  (setq ed (entget e)
        o (vlax-ename->vla-object e))
  (if (= mode "keep") (setq lp (ed:LMT:layer-props (cdr (assoc 8 ed)))))
  (setq ok (ed:LMT:try 'vla-put-Layer (list o target)))
  (if ok
    (cond
      ((= mode "keep")
        (if (member (cdr (assoc 62 ed)) '(nil 256))
          (if (cadr lp) (ed:LMT:set-color-rgb o (cadr lp)) (ed:LMT:set-color-idx o (car lp))))
        (if (null (assoc 6 ed))
          (ed:LMT:try 'vla-put-Linetype (list o (caddr lp))))
        (if (member (cdr (assoc 370 ed)) '(nil -1))
          (ed:LMT:try 'vla-put-Lineweight (list o (nth 3 lp)))))
      ((= mode "bylayer")
        (ed:LMT:set-color-idx o 256)
        (ed:LMT:try 'vla-put-Linetype (list o "ByLayer"))
        (ed:LMT:try 'vla-put-Lineweight (list o -1))
        (ed:LMT:try 'vla-put-EntityTransparency (list o "ByLayer")))
      ((= mode "byblock")
        (ed:LMT:set-color-idx o 0)
        (ed:LMT:try 'vla-put-Linetype (list o "ByBlock"))
        (ed:LMT:try 'vla-put-Lineweight (list o -2))
        (ed:LMT:try 'vla-put-EntityTransparency (list o "ByBlock")))))
  ok
)

;;; 잠긴 레이어의 객체도 바꿀 때: 잠깐 풀고 바꾼 뒤 다시 잠급니다
(defun ed:LMT:set-layer-any (e target mode / lay lk ok)
  (setq lay (cdr (assoc 8 (entget e)))
        lk (ed:LMT:locked-p lay))
  (if lk (ed:LMT:lock-set lay nil))
  (setq ok (ed:LMT:set-layer e target mode))
  (if lk (ed:LMT:lock-set lay T))
  ok
)

;;; 블록이 외부참조(또는 외부참조에 딸린 블록)이면 T — 외부참조 내부는 바꿀 수 없음
(defun ed:LMT:xref-p (bname / b)
  (and (setq b (tblsearch "BLOCK" bname))
       (/= 0 (logand 20 (cdr (assoc 70 b)))))
)

;;; ssget 필터용으로 와일드카드 글자 앞에 ` 를 붙임 (*U12 같은 이름이 전체와 맞지 않도록)
(defun ed:LMT:wc-escape (s / out i ch)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1)
          out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)
          i (1+ i)))
  out
)

;;; 도면에 직접 놓인 같은 이름 블록 수 (다른 블록 안에 든 것은 세지 않음)
(defun ed:LMT:insert-count (bname / s)
  (if (setq s (ssget "_X" (list '(0 . "INSERT") (cons 2 (ed:LMT:wc-escape bname)))))
    (sslength s)
    0)
)

;;; 블록 내부 적용 전 확인: 바꿀 블록 이름 목록(승인) 또는 nil
(defun ed:LMT:confirm-blocks (ss id / i ed names cnt kw)
  (setq i 0 cnt 0)
  (repeat (sslength ss)
    (setq ed (entget (ssname ss i)) i (1+ i))
    (if (and (= (cdr (assoc 0 ed)) "INSERT") (not (ed:LMT:xref-p (cdr (assoc 2 ed)))))
      (setq names (ed:LMT:add-name names (cdr (assoc 2 ed))))))
  (if names
    (progn
      (foreach nm names (setq cnt (+ cnt (ed:LMT:insert-count nm))))
      (ed:c1:say (strcat "[" id "] 블록 정의를 바꿉니다: " (ed:LMT:join names)))
      (ed:c1:say (strcat "  → 도면에 놓인 같은 블록 " (itoa cnt)
                         "개가 모두 바뀝니다. (다른 블록 안의 것, 중첩 블록 포함)"))
      (initget "Y N")
      (setq kw (getkword "\n블록 내부 객체도 바꿀까요? [예(Y)/아니오(N)] <아니오>: "))
      (if (= kw "Y") names nil)))
)

;;; 블록 정의 안의 객체를 모두 target 레이어로 (중첩 블록 포함, 외부참조 제외)
;;;  돌려주는 값: (list 바꾼수 실패수 seen)
(defun ed:LMT:block-apply (bname target mode seen depth / b e ed n f res)
  (setq n 0 f 0)
  (if (and bname
           (< depth ed:LMT:*max-depth*)
           (not (member (strcase bname) seen))
           (not (ed:LMT:xref-p bname))
           (setq b (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen)
            e (entnext b))
      (while e
        (setq ed (entget e))
        (if (= (cdr (assoc 0 ed)) "ENDBLK")
          (setq e nil)
          (progn
            (if (/= (cdr (assoc 0 ed)) "SEQEND")
              (if (ed:LMT:set-layer-any e target mode) (setq n (1+ n)) (setq f (1+ f))))
            (if (= (cdr (assoc 0 ed)) "INSERT")
              (setq res (ed:LMT:block-apply (cdr (assoc 2 ed)) target mode seen (1+ depth))
                    n (+ n (car res))
                    f (+ f (cadr res))
                    seen (caddr res)))
            (setq e (entnext e)))))))
  (list n f seen)
)

;;; 선택 세트의 객체를 target 레이어로 바꿉니다.
;;;  skiplock 이 T 이면 잠긴 레이어 객체는 건너뜀, nil 이면 잠깐 풀고 바꿈
;;;  돌려주는 값: (list 처리 건너뜀 실패 블록내부바꾼수)
(defun ed:LMT:apply-ss (ss target cfg skiplock id / mode blks i e ed a done skip fail inner res seen)
  (setq mode (ed:c1:cfg-get cfg "props")
        done 0 skip 0 fail 0 inner 0 i 0)
  (if (ed:LMT:yes-p cfg "inner") (setq blks (ed:LMT:confirm-blocks ss id)))
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) ed (entget e))
    (if (and skiplock (ed:c1:locked-p e))
      (setq skip (1+ skip))
      (progn
        (if (ed:LMT:set-layer-any e target mode) (setq done (1+ done)) (setq fail (1+ fail)))
        ;; 블록 내부 적용을 승인했으면 블록 속성(ATTRIB)도 함께
        (if (and blks (= (cdr (assoc 0 ed)) "INSERT") (= (cdr (assoc 66 ed)) 1))
          (progn
            (setq a (entnext e))
            (while (and a (= (cdr (assoc 0 (entget a))) "ATTRIB"))
              (ed:LMT:set-layer-any a target mode)
              (setq a (entnext a))))))))
  (if blks
    (progn
      (foreach b blks
        (setq res (ed:LMT:block-apply b target mode seen 0)
              inner (+ inner (car res))
              fail (+ fail (cadr res))
              seen (caddr res)))
      ;; 블록 정의를 고친 뒤에는 같은 블록 전체를 다시 그려야 보임
      (vl-catch-all-apply 'vla-Regen
        (list (vla-get-ActiveDocument (vlax-get-acad-object)) acActiveViewport))))
  (list done skip fail inner)
)

;;; 설정 메뉴 — withlock 이 T 이면 '잠긴 레이어 건너뜀' 항목도 보임
(defun ed:LMT:settings (cfg id withlock / kw run m)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[" id " 설정] 특성 처리: " (ed:LMT:prop-name (ed:c1:cfg-get cfg "props"))
                       " / 블록 내부 적용: " (ed:LMT:onoff cfg "inner")
                       (if withlock (strcat " / 잠긴 레이어 건너뜀: " (ed:LMT:onoff cfg "skiplock")) "")))
    (if withlock (initget "P B L X") (initget "P B X"))
    (setq kw (getkword (if withlock
                         "\n바꿀 항목 [특성 처리(P)/블록 내부(B)/잠긴 레이어 건너뜀(L)/돌아가기(X)] <돌아가기>: "
                         "\n바꿀 항목 [특성 처리(P)/블록 내부(B)/돌아가기(X)] <돌아가기>: ")))
    (cond
      ((= kw "P")
        (initget "N K L B")
        (setq m (getkword "\n특성 처리 [객체 특성 그대로(N)/보이던 모양 고정(K)/모두 새 레이어 따르기(L)/모두 블록 따르기(B)] <객체 특성 그대로>: "))
        (setq cfg (ed:c1:cfg-set cfg "props"
                    (cond ((= m "K") "keep") ((= m "L") "bylayer") ((= m "B") "byblock") (T "none")))))
      ((= kw "B")
        (setq cfg (ed:c1:cfg-set cfg "inner" (if (ed:LMT:yes-p cfg "inner") "0" "1"))))
      ((= kw "L")
        (setq cfg (ed:c1:cfg-set cfg "skiplock" (if (ed:LMT:yes-p cfg "skiplock") "0" "1"))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save id cfg)))
  cfg
)

;;; 현재 설정 안내 한 줄
(defun ed:LMT:status (cfg id withlock)
  (ed:c1:say (strcat "[" id "] 특성 처리 " (ed:LMT:prop-name (ed:c1:cfg-get cfg "props"))
                     " · 블록 내부 적용 " (ed:LMT:onoff cfg "inner")
                     (if withlock (strcat " · 잠긴 레이어 건너뜀 " (ed:LMT:onoff cfg "skiplock")) "")))
)

;;; 객체의 레이어 이름
(defun ed:LMT:ent-layer (e) (cdr (assoc 8 (entget e))))

;;; 개별 선택(nentsel) 결과에서 레이어 이름을 정합니다. (ED_LFF와 같은 규칙)
;;;  블록 안 객체가 0 레이어이면 바깥쪽으로 올라가며 0 이 아닌 첫 레이어를 씁니다.
(defun ed:LMT:pick-layer (p / lay parents)
  (setq lay (ed:LMT:ent-layer (car p))
        parents (if (= (length p) 4) (nth 3 p)))
  (while (and (= lay "0") parents)
    (setq lay (ed:LMT:ent-layer (car parents))
          parents (cdr parents)))
  lay
)

;;; ==========================================================================
;;; [기능별 처리부] — LMT: 레이어 일치
;;; ==========================================================================

;;; 이름 입력(E): 있는 레이어면 그 이름, 없으면 확인 후 새로 만듦. 취소면 nil
(defun ed:LMT:ask-layer (/ nm kw r)
  (setq nm (vl-string-trim " " (getstring T "\n레이어 이름 (빈 Enter = 취소): ")))
  (cond
    ((= nm "") nil)
    ((tblsearch "LAYER" nm) (cdr (assoc 2 (tblsearch "LAYER" nm))))
    ((not (snvalid nm))
      (ed:c1:say "[ED_LMT] 레이어 이름으로 쓸 수 없는 글자가 들어 있습니다")
      nil)
    (T
      (initget "Y N")
      (setq kw (getkword (strcat "\n레이어 [" nm "]가 없습니다. 새로 만들까요? [예(Y)/아니오(N)] <예>: ")))
      (if (= kw "N")
        nil
        (progn
          (setq r (vl-catch-all-apply 'vla-Add
                    (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
          (if (vl-catch-all-error-p r)
            (progn (ed:c1:say "[ED_LMT] 레이어를 만들지 못했습니다") nil)
            (progn (ed:c1:say (strcat "[ED_LMT] 새 레이어 [" nm "]를 만들었습니다")) nm))))))
)

;;; 명령
(defun c:ED_LMT (/ *error* st cfg run p src ss res done skip fail inner)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LMT] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LMT" ed:LMT:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 inner 0 run T)
  ;; 1. 기준 레이어 정하기
  (while (and run (null src))
    (ed:LMT:status cfg "ED_LMT" nil)
    (setvar "ERRNO" 0)
    (initget "E S")
    (setq p (nentsel "\n기준 레이어의 객체 선택 또는 [이름 입력(E)/설정(S)] <종료>: "))
    (cond
      ((= (type p) 'LIST) (setq src (ed:LMT:pick-layer p)))
      ((= p "E") (setq src (ed:LMT:ask-layer)))
      ((= p "S") (setq cfg (ed:LMT:settings cfg "ED_LMT" nil)))
      ;; ERRNO 7 = 빈 곳을 찍음 → 다시 선택
      ((= (getvar "ERRNO") 7) (ed:c1:say "[ED_LMT] 선택된 객체가 없습니다. 다시 선택하세요."))
      (T (setq run nil))))
  ;; 2. 바꿀 객체 선택 (빈 Enter 까지 반복)
  (if src
    (progn
      (ed:c1:say (strcat "[ED_LMT] 기준 레이어: " src))
      (while (progn
               (ed:c1:say (strcat "[" src "] 레이어로 바꿀 객체를 선택하세요 (빈 상태 Enter = 종료)"))
               (setq ss (ssget)))
        (setq res (ed:LMT:apply-ss ss src cfg T "ED_LMT")
              done (+ done (car res))
              skip (+ skip (cadr res))
              fail (+ fail (caddr res))
              inner (+ inner (nth 3 res))))
      (ed:c1:report "ED_LMT" done skip fail)
      (if (> inner 0) (ed:c1:say (strcat "[ED_LMT] 블록 정의 안에서 바꾼 객체 " (itoa inner))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 레이어 일치 로드 완료 — 명령: ED_LMT")
(princ)
