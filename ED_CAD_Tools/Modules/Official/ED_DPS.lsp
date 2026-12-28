;;;@ID        ED_DPS
;;;@이름      치수 문자 앞뒤 넣기
;;;@분류      Dimension
;;;@명령      ED_DPS
;;;@유형      A
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 DPS)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 숫자 한 글자 확인을 글자 코드(0~9)로 바꿈 - BricsCAD 는 'ㄱ'·'ㄴ'·'ㄷ'·'ㄹ' 도 숫자로 보아 ㄱ 이 0·1 로 바뀌었음 (다른 CAD 에서는 동작 같음, 2026-12-25) / 0.1.2 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.1 (@상태 CAD 실행 검증 - 관리자 화면 확인 2026-12-22) 치수선 아래 글자 - 0.1.0 은 재지정의 \X 뒤(치수선 아래 글자)까지 앞뒤 글자로 보아 지웠음 → 위 줄만 바꾸고 아래 글자는 그대로 둠 · 설정에 아래 글자(B) [그대로 둠/넣기/지움] 을 더함, 기억함 (관리자 2026-12-22) / 0.1.0 처음 만듦 - 선택한 치수의 측정값(<>)은 살리고 앞뒤에 머리말·꼬리말을 넣음 (W=<>, <>(가변)). 이미 붙은 앞뒤 글자는 새 것으로 바꿈, 둘 다 없음이면 붙은 앞뒤 글자를 뺌. 숫자로 재지정한 치수는 그 숫자를 그대로 두고 앞뒤만. 머리말·꼬리말 기억 (관리자 2026-12-22)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 치수의 치수 문자 앞뒤에 머리말·꼬리말을 넣습니다. 측정값은 그대로 살아 있습니다.
;;; 사용법 : ED_DPS → 머리말 <지난 값> → 꼬리말 <지난 값> (Enter = 그대로, . = 없음)
;;;          → 치수 선택 (미리 골라 두어도 됨) → 바로 바뀜 → 계속 선택 …
;;;          바꾼 뒤 빈 상태 Enter = 끝. 바꾸기 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;;          설정 [머리말(P)/꼬리말(F)/아래 글자(B)]
;;; 예     : 머리말 "W=" → 1500 이 W=1500 (측정값이라 치수를 늘이면 따라 바뀜)
;;;          꼬리말 "(가변)" → 1500(가변) / 머리말 "%%c" → Ø1500
;;; 바꾸기 : 이미 앞뒤 글자가 붙어 있으면 새 머리말·꼬리말로 바꿉니다 (W=<> 에 머리말 "L=" → L=<>)
;;;          머리말·꼬리말을 모두 없음(.)으로 두고 고르면 붙은 앞뒤 글자를 뺍니다 (W=<> → 측정값만)
;;; 아래 글자: 치수선 아래 글자(재지정의 \X 뒤)는 기본으로 그대로 둡니다 (위 줄만 바뀜).
;;;          설정 아래 글자(B) — 넣기 = 고른 치수 모두에 그 글자를 아래에 넣음(있던 것은 바꿈) / 지움 / 그대로 둠
;;;          예: 넣기 "(가변)" → 1500 위, (가변) 아래
;;; 숫자   : 숫자로 재지정한 치수(예 1500, W=1500)는 그 숫자를 그대로 두고 앞뒤만 바꿉니다
;;; 건너뜀 : 숫자도 <> 도 없는 재지정(EQ, 가변 등)과 여러 줄 재지정은 그대로 둡니다. 잠긴 레이어도 건너뜀
;;; 대상   : 모든 종류의 치수
;;; 기억   : 머리말·꼬리말·아래 글자 설정은 다음 실행 때 < > 안에 보여 줍니다 (Enter = 그대로)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:DPS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_DPS — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  pre : 머리말 / suf : 꼬리말  (빈 문자열 = 없음)
;;;  lowm : 치수선 아래 글자(재지정의 \X 뒤) — keep = 있던 것 그대로 / set = low 로 넣음(바꿈) / del = 지움 (0.1.1)
;;;  low  : 넣을 아래 글자
(setq ed:DPS:*defaults* '(("pre" . "") ("suf" . "") ("lowm" . "keep") ("low" . "")))

;;; 선택 필터: 모든 종류의 치수
(setq ed:DPS:*filter* '((0 . "DIMENSION")))

;;; ---------- 글자 나누기 (ED_TN 에서 복사, 접두사만 바꿈) ----------
;;; 치수 재지정 문자는 MTEXT 와 같은 서식 코드를 씀
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; ; 까지의 길이 (i 위치의 \ 부터). 없으면 끝까지
(defun ed:DPS:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

(defun ed:DPS:tok-mtext (s / out i n c d len kind)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1) d (substr s (1+ i) 1))
    (cond
      ((and (= c "\\") (< i n))
        (cond
          ((= d "P") (setq kind 'BR len 2))
          ((= d "~") (setq kind 'SP len 2))
          ((member d '("\\" "{" "}")) (setq kind 'CH len 2))
          ((= (strcase (substr s (1+ i) 2)) "U+") (setq kind 'CH len 7))
          ((= (strcase (substr s (1+ i) 2)) "M+") (setq kind 'CH len 8))
          ((member d '("S" "F" "f" "H" "h" "C" "c" "T" "t" "Q" "q" "W" "w" "A" "a" "p"))
            (setq kind 'CODE len (ed:DPS:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:DPS:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)
(defun ed:DPS:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)
(defun ed:DPS:dig-p (v k / tk)
  (setq tk (if (< k (length v)) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (<= 48 (ascii (cdr tk)) 57))
)
;;; 숫자 구간 찾기 (ED_TN 과 같은 규칙) → ((시작 끝) ...)  끝은 포함하지 않음
(defun ed:DPS:scan (v / out i j n dot go)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (if (ed:DPS:dig-p v i)
      (progn
        (setq j i dot nil go T)
        (while go
          (cond
            ((ed:DPS:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (= (cdr (nth j v)) ",") (not dot)
                  (ed:DPS:dig-p v (+ j 1)) (ed:DPS:dig-p v (+ j 2)) (ed:DPS:dig-p v (+ j 3))
                  (not (ed:DPS:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (= (cdr (nth j v)) ".") (not dot) (ed:DPS:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq out (cons (list i j) out) i j))
      (setq i (1+ i))))
  (reverse out)
)

;;; ---------- 위·아래 나누기 (0.1.1) ----------
;;; 재지정 문자 s → (위 아래) : \X 뒤는 치수선 아래 글자. \X 가 없으면 아래 = nil
;;;  글자로 쓴 \\X (역슬래시 글자 + X) 는 나누지 않음
(defun ed:DPS:split (s / v k n)
  (setq v (ed:DPS:tok-mtext s) n (length v) k 0)
  (while (and (< k n) (not (equal (nth k v) '(CODE . "\\X")))) (setq k (1+ k)))
  (if (< k n)
    (list (ed:DPS:join (ed:DPS:sub v 0 k)) (ed:DPS:join (ed:DPS:sub v (1+ k) n)))
    (list s nil))
)

;;; ---------- 가운데 값 찾기 ----------
;;; 재지정 문자 s 의 가운데 값 → "<>" (측정값) / 숫자 문자열 / 'multi (여러 줄) / nil (숫자도 <> 도 없음)
;;;  빈 재지정 = 측정값 그대로 = "<>"
;;;  <> 가 있으면 <> 를 가운데로 (앞뒤 글자는 머리말·꼬리말로 봄)
;;;  없으면 마지막 숫자 (W=1,500 → 1,500 / 1500(가변) → 1500)
(defun ed:DPS:core (s / v nums r)
  (cond
    ((or (null s) (= s "")) "<>")
    ((vl-some '(lambda (tk) (eq (car tk) 'BR)) (setq v (ed:DPS:tok-mtext s))) 'multi)
    ((vl-string-search "<>" s) "<>")
    ((setq nums (ed:DPS:scan v))
      (setq r (last nums))
      (ed:DPS:join (ed:DPS:sub v (car r) (cadr r))))
    (T nil))
)

;;; 재지정에 넣을 글자: \ { } 를 서식이 아닌 글자로
(defun ed:DPS:esc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i)
          out (strcat out (if (member c '("\\" "{" "}")) (strcat "\\" c) c))))
  out
)

;;; 새 재지정 문자: 위 = 머리말 + 가운데 + 꼬리말, 아래(\X 뒤) = 설정대로 (그대로 / 넣음 / 지움)
;;;  위 앞뒤가 모두 없고 가운데가 <> 이며 아래 글자도 없으면 "" (재지정 지움 = 측정값)
;;;  가운데를 못 찾으면 가운데 값 그대로 돌려줌 ('multi / nil). 아래 글자만 있고 위가 빈 재지정도 nil (0.1.1)
;;;  0.1.0 은 <> 앞뒤를 모두 머리말·꼬리말로 보아 \X 뒤 아래 글자를 지웠음 → 0.1.1 위 줄만 바꿈
(defun ed:DPS:change (s cfg / sp up lo c pre suf lm nl top)
  (setq sp (ed:DPS:split (if s s "")) up (car sp) lo (cadr sp)
        c (if (and lo (= up "")) nil (ed:DPS:core up))
        pre (ed:c1:cfg-get cfg "pre") suf (ed:c1:cfg-get cfg "suf")
        lm (ed:c1:cfg-get cfg "lowm")
        nl (cond ((= lm "set") (ed:DPS:esc (ed:c1:cfg-get cfg "low"))) ((= lm "del") nil) (T lo)))
  (if (= nl "") (setq nl nil))
  (cond
    ((/= (type c) 'STR) c)
    (T
      (setq top (if (and (= pre "") (= suf "") (= c "<>"))
                  (if nl "<>" "")
                  (strcat (ed:DPS:esc pre) c (ed:DPS:esc suf))))
      (if nl (strcat top "\\X" nl) top)))
)

;;; ---------- 객체 ----------
(defun ed:DPS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:DPS:override (e / o r)
  (setq o (ed:DPS:obj e)
        r (if o (vl-catch-all-apply 'vla-get-TextOverride (list o))))
  (if (= (type r) 'STR) r (cdr (assoc 1 (entget e))))
)

;;; 치수 1개: 'done / 'same(이미 같음) / 'text(숫자도 <> 도 없음) / 'multi(여러 줄) / 'skip(잠긴 레이어) / 'fail
(defun ed:DPS:apply-one (e cfg / o old new r)
  (setq o (ed:DPS:obj e))
  (cond
    ((ed:c1:locked-p e) 'skip)
    ((null o) 'fail)
    (T
      (setq old (ed:DPS:override e)
            new (ed:DPS:change old cfg))
      (cond
        ((eq new 'multi) 'multi)
        ((null new) 'text)
        ((= new (if old old "")) 'same)
        ((vl-catch-all-error-p (setq r (vl-catch-all-apply 'vla-put-TextOverride (list o new)))) 'fail)
        (T (vl-catch-all-apply 'vla-Update (list o)) 'done))))
)

;;; 건수: (바꿈 잠김 실패 이미같음 문자재지정 여러줄)
(defun ed:DPS:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done)  '(1 0 0 0 0 0))
          ((eq r 'skip)  '(0 1 0 0 0 0))
          ((eq r 'fail)  '(0 0 1 0 0 0))
          ((eq r 'same)  '(0 0 0 1 0 0))
          ((eq r 'text)  '(0 0 0 0 1 0))
          (T             '(0 0 0 0 0 1))))
)
(defun ed:DPS:apply-ss (ss cfg / i cnt)
  (setq i 0 cnt (list 0 0 0 0 0 0))
  (repeat (sslength ss)
    (setq cnt (ed:DPS:count cnt (ed:DPS:apply-one (ssname ss i) cfg)) i (1+ i)))
  cnt
)

;;; ---------- 설정 ----------
;;; 안내용: 비었으면 없음, 있으면 따옴표로 (공백이 보이게)
(defun ed:DPS:show (v)
  (if (= v "") "없음" (strcat "'" v "'"))
)
(defun ed:DPS:low-txt (cfg)
  (cond ((= (ed:c1:cfg-get cfg "lowm") "set") (strcat "넣기 " (ed:DPS:show (ed:c1:cfg-get cfg "low"))))
        ((= (ed:c1:cfg-get cfg "lowm") "del") "지움")
        (T "그대로 둠"))
)
(defun ed:DPS:label (cfg)
  (strcat
    (if (and (= (ed:c1:cfg-get cfg "pre") "") (= (ed:c1:cfg-get cfg "suf") ""))
      "머리말·꼬리말 없음 — 붙은 앞뒤 글자를 뺌"
      (strcat "머리말 " (ed:DPS:show (ed:c1:cfg-get cfg "pre"))
              ", 꼬리말 " (ed:DPS:show (ed:c1:cfg-get cfg "suf"))))
    " · 치수선 아래 글자 " (ed:DPS:low-txt cfg))
)
;;; 아래 글자 설정 (0.1.1): 그대로 둠 / 넣기(글자 물음) / 지움
(defun ed:DPS:ask-low (cfg / kw v)
  (initget "K I D")
  (setq kw (getkword (strcat "\n치수선 아래 글자 [그대로 둠(K)/넣기(I)/지움(D)] <" (ed:DPS:low-txt cfg) ">: ")))
  (cond
    ((= kw "K") (setq cfg (ed:c1:cfg-set cfg "lowm" "keep")))
    ((= kw "D") (setq cfg (ed:c1:cfg-set cfg "lowm" "del")))
    ((= kw "I")
      (setq v (getstring T (strcat "\n아래 글자 <" (ed:DPS:show (ed:c1:cfg-get cfg "low")) ">: ")))
      (if (vl-string-search "<>" v)
        (progn
          (ed:c1:say "  → <> 는 측정값 자리라 빼고 넣습니다.")
          (while (vl-string-search "<>" v) (setq v (vl-string-subst "" "<>" v)))))
      (if (= v "") (setq v (ed:c1:cfg-get cfg "low")))
      (if (= v "")
        (ed:c1:say "  → 아래 글자가 비어 있어 그대로 둡니다.")
        (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "low" v) "lowm" "set")))))
  cfg
)

;;; 하나 묻기 — Enter = 그대로, . = 없음. <> 는 측정값 자리라 넣지 않음
(defun ed:DPS:ask1 (cfg key name / v)
  (setq v (getstring T (strcat "\n" name " (없음 = .) <" (ed:DPS:show (ed:c1:cfg-get cfg key)) ">: ")))
  (if (vl-string-search "<>" v)
    (progn
      (ed:c1:say "  → <> 는 측정값 자리라 빼고 넣습니다.")
      (while (vl-string-search "<>" v) (setq v (vl-string-subst "" "<>" v)))
      (if (= v "") (setq v "."))))
  (cond
    ((= v "") cfg)
    ((= v ".") (ed:c1:cfg-set cfg key ""))
    (T (ed:c1:cfg-set cfg key v)))
)
(defun ed:DPS:ask (cfg)
  (setq cfg (ed:DPS:ask1 cfg "pre" "머리말")
        cfg (ed:DPS:ask1 cfg "suf" "꼬리말"))
  (ed:c1:cfg-save "ED_DPS" cfg)
  (ed:c1:say (strcat "  " (ed:DPS:label cfg)))
  cfg
)
(defun ed:DPS:settings (cfg / kw)
  (initget "P F B")
  (setq kw (getkword "\n설정 [머리말(P)/꼬리말(F)/아래 글자(B)] <머리말>: "))
  (setq cfg (cond ((= kw "F") (ed:DPS:ask1 cfg "suf" "꼬리말"))
                  ((= kw "B") (ed:DPS:ask-low cfg))
                  (T (ed:DPS:ask1 cfg "pre" "머리말"))))
  (ed:c1:cfg-save "ED_DPS" cfg)
  (ed:c1:say (strcat "  " (ed:DPS:label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_DPS (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_DPS] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_DPS" ed:DPS:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "lowm") '("keep" "set" "del"))) (setq cfg (ed:c1:cfg-set cfg "lowm" "keep")))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_DPS] 치수 문자 앞뒤 넣기 — " (ed:DPS:label cfg)))
  (setq cfg (ed:DPS:ask cfg))
  (while run
    (setq ss (if first (ssget "_I" ed:DPS:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_DPS] 치수 선택 (" (ed:DPS:label cfg) ") (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:DPS:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cnt (ed:DPS:apply-ss ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 이미 같음 " (itoa (nth 3 cnt))) "")
                           (if (> (nth 4 cnt) 0) (strcat ", 숫자 없는 문자 재지정 그대로 " (itoa (nth 4 cnt))) "")
                           (if (> (nth 5 cnt) 0) (strcat ", 여러 줄 재지정 그대로 " (itoa (nth 5 cnt))) "")
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) ""))))
      ((> (+ (car tot) (nth 3 tot)) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:DPS:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_DPS" (car tot) (+ (cadr tot) (nth 4 tot) (nth 5 tot)) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 치수 문자 앞뒤 넣기 로드 완료 — 명령: ED_DPS")
(princ)
