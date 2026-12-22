;;;@ID        ED_LCX
;;;@이름      색상 일괄 교체
;;;@분류      Layer
;;;@명령      ED_LCX
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 묶음 1b 재시험 — 2026-10-31 관리자 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 안내 문구만 바꿈 - '잠긴 레이어 제외' → '잠긴 레이어 건너뜀' (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 ByLayer 객체를 찍으면 ByLayer 객체 전체를 바꾸던 결함 — 바꿀 색은 직접 지정 색만, ByLayer를 찍으면 레이어 색을 원천으로
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 한 색으로 된 객체들을 다른 색으로 한꺼번에 바꿉니다. 번호 색과 트루컬러를 구분합니다.
;;; 사용법 : ED_LCX → 바꿀 색의 객체 선택 (또는 N 입력) → 새 색 입력 → 범위 선택 (Enter = 지금 공간 전체)
;;; 색 입력: 0~256 번호, ByLayer, ByBlock, R,G,B
;;; 확인   : 바꾼 뒤 다시 읽어 실제로 바뀐 것만 셈
;;; 기억   : 블록 내부, 잠긴 레이어 건너뜀
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LCX: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LCX — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   inner   : 1 = 선택한 블록의 정의 안 객체도 (같은 블록 모두 바뀜, 실행 때 확인) / 0 = 안 함 — 기억함
;;;   skiplock: 1 = 잠긴 레이어 객체 건너뜀 / 0 = 잠깐 풀고 바꿈 — 기억함
(setq ed:LCX:*defaults* '(("inner" . "0") ("skiplock" . "1")))
(setq ed:LCX:*max-depth* 32)

(defun ed:LCX:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:LCX:onoff (cfg key) (if (ed:LCX:yes-p cfg key) "켬" "끔"))
(defun ed:LCX:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))
(defun ed:LCX:add-name (lst name)
  (if (or (null name) (= name "") (member (strcase name) (mapcar 'strcase lst))) lst (append lst (list name)))
)
(defun ed:LCX:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; ── 색 열쇠 ──
;;;  번호 색: (I . 번호) — 0 ByBlock, 256 ByLayer, 1~255
;;;  트루컬러: (T . 24비트 값)
;;; 객체의 색 열쇠: 트루컬러(420)가 있으면 그것, 없으면 62 (없으면 ByLayer)
(defun ed:LCX:key (ed)
  (cond ((assoc 420 ed) (cons "T" (cdr (assoc 420 ed))))
        (T (cons "I" (cond ((cdr (assoc 62 ed))) (256)))))
)
(defun ed:LCX:key-name (k)
  (if (= (car k) "T")
    (strcat (itoa (lsh (cdr k) -16)) "," (itoa (logand (lsh (cdr k) -8) 255)) "," (itoa (logand (cdr k) 255)))
    (cond ((= (cdr k) 256) "ByLayer") ((= (cdr k) 0) "ByBlock") (T (itoa (cdr k)))))
)

;;; 입력 글자 → 색 열쇠 / nil  ("7", "bylayer", "byblock", "255,0,0")
(defun ed:LCX:parse (s / p1 p2 r g b v)
  (setq s (strcase (vl-string-trim " " s)))
  (cond
    ((member s '("BYLAYER" "BL")) (cons "I" 256))
    ((member s '("BYBLOCK" "BB")) (cons "I" 0))
    ((and (setq p1 (vl-string-search "," s)) (setq p2 (vl-string-search "," s (1+ p1))))
      (setq r (atoi (substr s 1 p1)) g (atoi (substr s (+ p1 2) (- p2 p1 1))) b (atoi (substr s (+ p2 2))))
      (if (and (<= 0 r 255) (<= 0 g 255) (<= 0 b 255))
        (cons "T" (+ (lsh r 16) (lsh g 8) b))))
    ((and (setq v (distof s 2)) (= v (fix v)) (<= 0 (fix v) 256)) (cons "I" (fix v))))
)

;;; [호환 구역] 객체에 색 열쇠 넣기 (ED_LV 검증 코드 방식 — TrueColor 객체)
(defun ed:LCX:put (e k / o c)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (not (vl-catch-all-error-p o))
    (ed:LCX:try '(lambda ()
                   (setq c (vla-get-TrueColor o))
                   (if (= (car k) "T")
                     (vla-SetRGB c (lsh (cdr k) -16) (logand (lsh (cdr k) -8) 255) (logand (cdr k) 255))
                     (vla-put-ColorIndex c (cdr k)))
                   (vla-put-TrueColor o c))
                nil))
)

;;; [호환 구역] 레이어 잠금 (ED_LV 검증 코드)
(defun ed:LCX:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name)) (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LCX:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e) fl (cdr (assoc 70 ed)) fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 색이 from 이면 to 로 → 'done / 'same(색이 다름) / 'fail
(defun ed:LCX:one (e from to / ed lay lk ok)
  (setq ed (entget e))
  (if (not (equal (ed:LCX:key ed) from))
    'same
    (progn
      (setq lay (cdr (assoc 8 ed)) lk (ed:LCX:locked-p lay))
      (if lk (ed:LCX:lock-set lay nil))
      (setq ok (ed:LCX:put e to))
      (if lk (ed:LCX:lock-set lay T))
      ;; 실제로 바뀌었는지 다시 읽어 확인 (기존 리습은 실패도 성공으로 셈)
      (if (and ok (equal (ed:LCX:key (entget e)) to)) 'done 'fail)))
)

(defun ed:LCX:xref-p (bname / b)
  (and (setq b (tblsearch "BLOCK" bname)) (/= 0 (logand 20 (cdr (assoc 70 b)))))
)
(defun ed:LCX:wc-escape (s / out i ch)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1)
          out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)
          i (1+ i)))
  out
)
(defun ed:LCX:insert-count (bname / s)
  (if (setq s (ssget "_X" (list '(0 . "INSERT") (cons 2 (ed:LCX:wc-escape bname))))) (sslength s) 0)
)

(defun ed:LCX:confirm-blocks (lst / ed names cnt kw e)
  (setq cnt 0)
  (foreach e lst
    (setq ed (entget e))
    (if (and (= (cdr (assoc 0 ed)) "INSERT") (not (ed:LCX:xref-p (cdr (assoc 2 ed)))))
      (setq names (ed:LCX:add-name names (cdr (assoc 2 ed))))))
  (if names
    (progn
      (foreach nm names (setq cnt (+ cnt (ed:LCX:insert-count nm))))
      (ed:c1:say (strcat "[ED_LCX] 블록 정의 안의 색도 바꿉니다: " (ed:LCX:join names)))
      (ed:c1:say (strcat "  → 도면에 놓인 같은 블록 " (itoa cnt) "개가 모두 바뀝니다."))
      (initget "Y N")
      (setq kw (getkword "\n블록 내부 색도 바꿀까요? [예(Y)/아니오(N)] <아니오>: "))
      (if (= kw "Y") names nil)))
)

;;; 블록 정의 안 → (바꾼수 실패수 seen)
(defun ed:LCX:block-apply (bname from to seen depth / b e ed n f r res)
  (setq n 0 f 0)
  (if (and bname (< depth ed:LCX:*max-depth*)
           (not (member (strcase bname) seen)) (not (ed:LCX:xref-p bname))
           (setq b (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen) e (entnext b))
      (while e
        (setq ed (entget e))
        (if (= (cdr (assoc 0 ed)) "ENDBLK")
          (setq e nil)
          (progn
            (if (/= (cdr (assoc 0 ed)) "SEQEND")
              (progn
                (setq r (ed:LCX:one e from to))
                (cond ((eq r 'done) (setq n (1+ n))) ((eq r 'fail) (setq f (1+ f))))))
            (if (= (cdr (assoc 0 ed)) "INSERT")
              (setq res (ed:LCX:block-apply (cdr (assoc 2 ed)) from to seen (1+ depth))
                    n (+ n (car res)) f (+ f (cadr res)) seen (caddr res)))
            (setq e (entnext e)))))))
  (list n f seen)
)

;;; 바꿀 색(원천)은 '직접 지정된 색'만 — ByLayer·ByBlock 은 원천이 될 수 없음
;;;  0.1.0 결함: ByLayer 객체를 찍으면 원천이 ByLayer 가 되어 공간 안의 ByLayer 객체를
;;;  모두 새 색으로 강제 지정했음 (관리자 CAD 시험 2026-10-31)
(defun ed:LCX:explicit-p (k) (or (= (car k) "T") (<= 1 (cdr k) 255)))

;;; 레이어의 색 열쇠 (트루컬러가 있으면 그것)
(defun ed:LCX:layer-key (name / ed)
  (setq ed (entget (tblobjname "LAYER" name)))
  (if (assoc 420 ed) (cons "T" (cdr (assoc 420 ed))) (cons "I" (abs (cdr (assoc 62 ed)))))
)

;;; 찍은 객체 → 원천 색 열쇠 / nil
;;;  직접 지정 색이면 그 색. ByLayer 이면 그 레이어 색을 원천으로 하되,
;;;  바꾸는 것은 '그 색이 직접 지정된 객체'뿐임을 안내. ByBlock 이면 nil
(defun ed:LCX:pick-key (e / ed k)
  (setq ed (entget e) k (ed:LCX:key ed))
  (cond
    ((ed:LCX:explicit-p k) k)
    ((= (cdr k) 256)
      (setq k (ed:LCX:layer-key (cdr (assoc 8 ed))))
      (ed:c1:say (strcat "[ED_LCX] 선택한 객체는 ByLayer(레이어 색 " (ed:LCX:key-name k)
                         ") 입니다. 이 색이 직접 지정된 객체만 바꾸고, ByLayer 객체는 그대로 둡니다."))
      k)
    (T (ed:c1:say "[ED_LCX] 선택한 객체는 ByBlock 입니다. 직접 지정된 색의 객체를 선택하거나 N 으로 입력하세요.") nil))
)

;;; 바꿀 색을 글자로 입력 → 색 열쇠 / nil (빈 Enter = 취소)
(defun ed:LCX:ask-from-text (/ k v)
  (while (null k)
    (setq v (getstring "\n바꿀 색 입력 (직접 지정 색: 번호 1~255 또는 R,G,B): "))
    (if (= v "") (setq k 'quit)
      (progn
        (setq k (ed:LCX:parse v))
        (cond ((null k) (ed:c1:say "  → 알 수 없는 색입니다."))
              ((not (ed:LCX:explicit-p k))
                (ed:c1:say "  → ByLayer·ByBlock 은 바꿀 색으로 쓸 수 없습니다 (레이어를 따르는 객체 전체가 바뀌기 때문). ByLayer 로 되돌리기는 ED_LBY 를 쓰세요.")
                (setq k nil))))))
  (if (eq k 'quit) nil k)
)

(defun ed:LCX:ask-to (from / k v)
  (while (null k)
    (setq v (getstring (strcat "\n" (ed:LCX:key-name from) " 을(를) 바꿀 새 색 입력 (번호 0~256, ByLayer, ByBlock, 또는 R,G,B): ")))
    (if (= v "") (setq k 'quit)
      (if (null (setq k (ed:LCX:parse v))) (ed:c1:say "  → 알 수 없는 색입니다."))))
  (if (eq k 'quit) nil k)
)

(defun ed:LCX:settings (cfg / run kw)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_LCX 설정] 블록 내부 " (ed:LCX:onoff cfg "inner")
                       " / 잠긴 레이어 건너뜀 " (ed:LCX:onoff cfg "skiplock")))
    (initget "B K X")
    (setq kw (getkword "\n바꿀 항목 [블록 내부(B)/잠긴 레이어(K)/돌아가기(X)] <돌아가기>: "))
    (cond ((= kw "B") (setq cfg (ed:c1:cfg-set cfg "inner" (if (ed:LCX:yes-p cfg "inner") "0" "1"))))
          ((= kw "K") (setq cfg (ed:c1:cfg-set cfg "skiplock" (if (ed:LCX:yes-p cfg "skiplock") "0" "1"))))
          (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_LCX" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_LCX (/ *error* st cfg run from to kw ss lst i e r done skip fail other blks res seen inner)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LCX] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LCX" ed:LCX:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 other 0 inner 0 run T)
  (ed:c1:say (strcat "[ED_LCX] 색상 일괄 교체 — 블록 내부 " (ed:LCX:onoff cfg "inner")
                     " · 잠긴 레이어 건너뜀 " (ed:LCX:onoff cfg "skiplock")))
  ;; 1) 바꿀 색 (설정은 여기서)
  (while (and run (null from))
    (setvar "ERRNO" 0)
    (initget "N S")
    (setq kw (entsel "\n바꿀 색의 객체 선택 또는 [색 입력(N)/설정 변경(S)]: "))
    (cond ((= kw "S") (setq cfg (ed:LCX:settings cfg)))
          ((= kw "N") (if (null (setq from (ed:LCX:ask-from-text))) (setq run nil)))
          (kw (setq from (ed:LCX:pick-key (car kw))))
          ;; 빈 곳을 누르면(ERRNO 7) 다시 묻고, Enter 면 끝
          ((/= (getvar "ERRNO") 7) (setq run nil))))
  ;; 2) 새 색
  (if run (if (null (setq to (ed:LCX:ask-to from))) (setq run nil)))
  ;; 3) 대상: 선택 또는 Enter = 지금 공간 전체
  (if run
    (progn
      (ed:c1:say (strcat "[ED_LCX] 직접 지정된 " (ed:LCX:key-name from) " → " (ed:LCX:key-name to)
                         " (ByLayer 객체는 바꾸지 않음) — 바꿀 범위 선택 (Enter = 지금 공간 전체)"))
      (setq ss (ssget))
      (if (null ss) (setq ss (ssget "_X" (list (cons 410 (getvar "CTAB"))))))
      (setq i 0)
      (if ss
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i) lst (cons e lst))
          (cond
            ((and (ed:LCX:yes-p cfg "skiplock") (ed:c1:locked-p e))
              (if (equal (ed:LCX:key (entget e)) from) (setq skip (1+ skip))))
            (T
              (setq r (ed:LCX:one e from to))
              (cond ((eq r 'done) (setq done (1+ done)))
                    ((eq r 'fail) (setq fail (1+ fail)))
                    (T
                      ;; ByLayer 라서 같은 색으로 보이지만 바꾸지 않은 객체
                      (if (and (equal (ed:LCX:key (entget e)) (cons "I" 256))
                               (equal (ed:LCX:layer-key (cdr (assoc 8 (entget e)))) from))
                        (setq other (1+ other)))))))))
      (if (and (ed:LCX:yes-p cfg "inner") lst (setq blks (ed:LCX:confirm-blocks lst)))
        (progn
          (foreach b blks
            (setq res (ed:LCX:block-apply b from to seen 0)
                  inner (+ inner (car res)) fail (+ fail (cadr res)) seen (caddr res)))
          (vl-catch-all-apply 'vla-Regen
            (list (vla-get-ActiveDocument (vlax-get-acad-object)) acActiveViewport))))
      (ed:c1:report "ED_LCX" done skip fail)
      (if (> other 0)
        (ed:c1:say (strcat "[ED_LCX] 레이어 색이 같아 같은 색으로 보이지만 ByLayer 라서 그대로 둔 객체 " (itoa other))))
      (if (> inner 0) (ed:c1:say (strcat "[ED_LCX] 블록 정의 안에서 바꾼 객체 " (itoa inner))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 색상 일괄 교체 로드 완료 — 명령: ED_LCX")
(princ)
