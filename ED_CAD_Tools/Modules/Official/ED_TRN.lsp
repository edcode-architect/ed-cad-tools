;;;@ID        ED_TRN
;;;@이름      번호 다시 매기기
;;;@분류      Text
;;;@명령      ED_TRN
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 TRN)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 숫자 한 글자 확인을 글자 코드(0~9)로 바꿈 - BricsCAD 는 'ㄱ'·'ㄴ'·'ㄷ'·'ㄹ' 도 숫자로 보아 ㄱ 이 0·1 로 바뀌었음 (다른 CAD 에서는 동작 같음, 2026-12-25) / 0.1.4 한글 번호 더함 - 숫자·영문 번호가 없으면 홀로 선 가나다(하 다음 거)·ㄱㄴㄷ 을 번호로 봄: (가) (나) · 가. 나. · 가동 나동 · ㄱ ㄴ, 시작 글자로 가·ㄱ 도 받음. '평가'·'나무' 같은 낱말은 번호로 보지 않음 (관리자 요청 2026-12-24) / 0.1.3 화면 글자 정리 ('고름'·'고른' → '선택') (2026-12-24) / 0.1.2 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.1 @상태 CAD 실행 검증 - 관리자 화면 확인 2026-12-22, 머리말만 / 0.1.0 처음 만듦 - 선택한 번호 문자·블록 속성의 번호를 위치 순서(행·열) 또는 선택 순서대로 다시 매김. 숫자가 있으면 마지막 숫자만(X1 → X2), 숫자가 없으면 영문 한두 글자(A → B). 숫자·글자를 뺀 나머지가 같은 것끼리 따로 매김(X□·Y□). 자릿수(01)·천 단위 쉼표 유지 (관리자 2026-12-22)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 문자의 번호를 순서대로 다시 매깁니다 (빠지거나 끼어든 번호 정리).
;;; 사용법 : ED_TRN → 번호 문자 선택 (미리 골라 두어도 됨) → 시작 번호·글자 (Enter = 묶음마다 지금 첫 번호 그대로)
;;;          → 바로 바뀜 → 다음 선택 … 빈 상태 Enter = 끝. 바꾸기 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 번호   : 숫자가 있으면 마지막 숫자만 바꿈 — X1 → X2, 101호 → 102호, A-01 → A-02 (자릿수 01·천 단위 쉼표 유지)
;;;          숫자가 없으면 마지막 영문 한두 글자 — A → B, Z 다음 AA (소문자는 소문자로)
;;;          그것도 없으면 홀로 선 한글 — (가) → (나), 가동 → 나동, ㄱ → ㄴ. 하 다음 거 … 허 까지, ㅎ 까지. 그 밖 문자는 '번호 없음'
;;; 묶음   : 번호를 뺀 나머지 글자가 같은 것끼리 따로 매김 — X1~X5 와 Y1~Y3 을 함께 골라도 X·Y 각각 1부터
;;; 순서   : 행(기본) — 위 줄부터(크기가 달라도 높이가 겹치면 한 줄), 줄 안은 왼쪽 → 오른쪽 / 열 — 왼쪽 열부터, 열 안은 위 → 아래 /
;;;          선택 순서 — 하나씩 클릭한 차례 (지금 사용자 좌표 기준)
;;; 증분   : 기본 1 (설정에서 2, -1 등)
;;; 대상   : TEXT, MTEXT, 다중지시선 문자, 블록(번호가 든 첫 속성). MTEXT 서식 코드 안의 숫자는 바꾸지 않음. 잠긴 레이어는 건너뜀
;;; 기억   : 순서, 증분
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TRN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TRN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;  order : row = 행 순서 / col = 열 순서 / pick = 선택 순서
;;;  step  : 증분 (0 아닌 수, 음수면 줄어듦)
(setq ed:TRN:*defaults* '(("order" . "row") ("step" . "1")))

;;; 대상 선택 필터: 문자·다중행 문자·다중지시선, 속성이 있는 블록
(setq ed:TRN:*filter*
  '((-4 . "<OR")
      (0 . "TEXT,MTEXT,MULTILEADER")
      (-4 . "<AND") (0 . "INSERT") (66 . 1) (-4 . "AND>")
    (-4 . "OR>")))
;;; 글자 번호로 보는 영문 글자 수 (A~Z, AA~ZZ)
(setq ed:TRN:*maxlet* 2)
;;; 지금 점선 표시 중인 객체 (선택 순서 고르기 — ESC 때 끄기 위해 전역)
(setq ed:TRN:*hl* nil)

;;; ---------- 글자 나누기 (ED_TN 에서 복사, 접두사만 바꿈) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:TRN:tok-single (s / out i n c len)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (setq len
      (cond
        ((and (= c "%") (= (substr s (1+ i) 1) "%") (< (1+ i) n))
          (if (wcmatch (substr s (+ i 2) 3) "###") 5 3))
        ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "U+")) 7)
        ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "M+")) 8)
        (T 1)))
    (setq out (cons (cons (if (member c '(" " "　")) 'SP 'CH) (substr s i len)) out)
          i (+ i len)))
  (reverse out)
)

;;; ; 까지의 길이 (i 위치의 \ 부터). 없으면 끝까지
(defun ed:TRN:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:TRN:tok-mtext (s / out i n c d len kind)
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
            (setq kind 'CODE len (ed:TRN:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:TRN:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)
;;; 목록의 i ~ j-1 번째
(defun ed:TRN:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)

;;; ---------- 번호 찾기 ----------
;;; k번째 토큰이 숫자 한 글자 / 영문 한 글자인가
(defun ed:TRN:dig-p (v k / tk)
  (setq tk (if (< k (length v)) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (<= 48 (ascii (cdr tk)) 57))
)
(defun ed:TRN:let-p (v k / tk)
  (setq tk (if (and (>= k 0) (< k (length v))) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (wcmatch (cdr tk) "[A-Za-z]"))
)

;;; 숫자 구간 찾기 (ED_TN 과 같은 규칙) → ((시작 끝) ...)  끝은 포함하지 않음
;;;  천 단위 쉼표: ',' 뒤에 숫자가 정확히 3개일 때만 / 소수점: '.' 뒤에 숫자가 있을 때 한 번만
(defun ed:TRN:scan (v / out i j n dot go)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (if (ed:TRN:dig-p v i)
      (progn
        (setq j i dot nil go T)
        (while go
          (cond
            ((ed:TRN:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (= (cdr (nth j v)) ",") (not dot)
                  (ed:TRN:dig-p v (+ j 1)) (ed:TRN:dig-p v (+ j 2)) (ed:TRN:dig-p v (+ j 3))
                  (not (ed:TRN:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (= (cdr (nth j v)) ".") (not dot) (ed:TRN:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq out (cons (list i j) out) i j))
      (setq i (1+ i))))
  (reverse out)
)

;;; 마지막 영문 글자 묶음 → (시작 끝) / nil
(defun ed:TRN:last-let (v / j i)
  (setq j (1- (length v)))
  (while (and (>= j 0) (not (ed:TRN:let-p v j))) (setq j (1- j)))
  (if (>= j 0)
    (progn
      (setq i j)
      (while (ed:TRN:let-p v (1- i)) (setq i (1- i)))
      (list i (1+ j))))
)

;;; ---------- 한글 번호 (0.1.4) ED_TRN·ED_TN 같은 코드 (고칠 때 함께, 접두사만 다름) ----------
;;; 가~하 다음은 거~허 (28개), ㄱ~ㅎ (14개). 그 뒤는 번호 없음
(setq ed:TRN:*han* '("가" "나" "다" "라" "마" "바" "사" "아" "자" "차" "카" "타" "파" "하"
                     "거" "너" "더" "러" "머" "버" "서" "어" "저" "처" "커" "터" "퍼" "허"))
(setq ed:TRN:*jam* '("ㄱ" "ㄴ" "ㄷ" "ㄹ" "ㅁ" "ㅂ" "ㅅ" "ㅇ" "ㅈ" "ㅊ" "ㅋ" "ㅌ" "ㅍ" "ㅎ"))
;;; 번호 뒤에 붙을 수 있는 글자 (가동·나호·다형) 와, 그래도 번호로 보지 않는 낱말
(setq ed:TRN:*kor-suf* '("동" "호" "형"))
(setq ed:TRN:*kor-not* '("자동" "아동" "파동" "사형"))
;;; 한글(글자·낱자)인가 (유니코드, 옛 한글 코드를 쓰는 CAD 포함)
(defun ed:TRN:hangul-p (c / n)
  (setq n (ascii c))
  (or (<= 12593 n 12686) (<= 44032 n 55203) (<= 42145 n 42195))
)
;;; k 에서 dir(1·-1) 쪽의 이웃 글자 (서식 코드는 건너뜀) → (자리 . 글자) / nil
(defun ed:TRN:nb (v k dir / n go)
  (setq n (length v) k (+ k dir) go T)
  (while (and go (>= k 0) (< k n)) (if (eq (car (nth k v)) 'CODE) (setq k (+ k dir)) (setq go nil)))
  (if (and (>= k 0) (< k n) (eq (car (nth k v)) 'CH)) (cons k (cdr (nth k v))))
)
;;; 이웃 글자가 한글·영문·숫자인가
(defun ed:TRN:word-p (nb) (and nb (or (ed:TRN:hangul-p (cdr nb)) (wcmatch (cdr nb) "[A-Za-z0-9]"))))
;;; 마지막 한글 번호 → (종류 시작 끝) / nil.  종류 'han (가나다) / 'jam (ㄱㄴㄷ)
;;;  홀로 선 글자만 번호로 봄: (가) · 나. · 다 타입 · 가동. '평가'·'나무' 의 글자는 번호 아님
(defun ed:TRN:kor (v / k c kd p q r s)
  (setq k 0)
  (foreach tk v
    (setq c (cdr tk) kd (if (eq (car tk) 'CH) (cond ((member c ed:TRN:*han*) 'han) ((member c ed:TRN:*jam*) 'jam))))
    (if (and kd (not (ed:TRN:word-p (ed:TRN:nb v k -1))))
      (progn
        (setq q (ed:TRN:nb v k 1))
        (if (or (not (ed:TRN:word-p q))
                (and (eq kd 'han) (member (cdr q) ed:TRN:*kor-suf*) (not (member (strcat c (cdr q)) ed:TRN:*kor-not*))
                     (not (ed:TRN:word-p (ed:TRN:nb v (car q) 1)))))
          (setq r (list kd k (1+ k))))))
    (setq k (1+ k)))
  r
)
;;; 한글 번호 ↔ 차례 (0부터). 범위를 넘으면 nil
(defun ed:TRN:kor->i (s) (cond ((vl-position s ed:TRN:*han*)) ((vl-position s ed:TRN:*jam*))))
(defun ed:TRN:i->kor (i kd / lst)
  (setq lst (if (eq kd 'jam) ed:TRN:*jam* ed:TRN:*han*))
  (if (and (>= i 0) (< i (length lst))) (nth i lst))
)
;;; ---------- 한글 번호 끝 ----------
;;; 문자 내용 s 의 번호 → (종류 토큰목록 시작 끝 번호문자열 묶음열쇠) / nil
;;;  종류 'num (마지막 숫자) / 'let (숫자가 없을 때 마지막 영문 1~2 글자) / 'han·'jam (그것도 없을 때 홀로 선 가나다·ㄱㄴㄷ)
;;;  묶음열쇠: 번호 자리를 □ 로 바꾼 보이는 글자 (서식 코드 뺌) — 같은 열쇠끼리 함께 매김
(defun ed:TRN:find (s mt / v nums r kind)
  (setq v (if mt (ed:TRN:tok-mtext s) (ed:TRN:tok-single s))
        nums (ed:TRN:scan v))
  (cond
    (nums (setq r (last nums) kind 'num))
    ((and (setq r (ed:TRN:last-let v)) (<= (- (cadr r) (car r)) ed:TRN:*maxlet*)) (setq kind 'let))
    ((setq r (ed:TRN:kor v)) (setq kind (car r) r (cdr r)))
    (T (setq r nil)))
  (if r
    (list kind v (car r) (cadr r) (ed:TRN:join (ed:TRN:sub v (car r) (cadr r)))
          (strcat (cond ((eq kind 'num) "#") ((eq kind 'let) "@") ((eq kind 'han) "%") (T "&"))
                  (ed:TRN:vis (ed:TRN:sub v 0 (car r))) "□" (ed:TRN:vis (ed:TRN:sub v (cadr r) (length v))))))
)
;;; 서식 코드를 뺀 보이는 글자
(defun ed:TRN:vis (toks) (ed:TRN:join (vl-remove-if '(lambda (tk) (eq (car tk) 'CODE)) toks)))

;;; ---------- 번호 계산 ----------
(defun ed:TRN:decs (s / p)
  (setq p (vl-string-search "." s))
  (if p (- (strlen s) p 1) 0)
)
(defun ed:TRN:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
(defun ed:TRN:num (s) (atof (vl-list->string (vl-remove 44 (vl-string->list s)))))
;;; 앞 0 이 붙은 번호의 정수 자릿수 (01 → 2, 1 → 0)
(defun ed:TRN:zw (s / p ip)
  (setq s (vl-list->string (vl-remove 44 (vl-string->list s))) p (vl-string-search "." s) ip (if p (substr s 1 p) s))
  (if (and (> (strlen ip) 1) (= (substr ip 1 1) "0")) (strlen ip) 0)
)
;;; 숫자 v 를 원래 번호 old 모양으로 (앞 0 자릿수 — old 와 zw 중 긴 쪽 · 천 단위 쉼표), 소수 dec 자리
;;;  rtos 결과는 DIMZIN 영향을 받으므로 명령에서 DIMZIN 을 0 으로 두고 부름
(defun ed:TRN:fmt (v old dec zw / s p ip r ri rf w)
  (setq s (vl-list->string (vl-remove 44 (vl-string->list old)))
        p (vl-string-search "." s)
        ip (if p (substr s 1 p) s)
        r (rtos (abs v) 2 dec)
        p (vl-string-search "." r)
        ri (if p (substr r 1 p) r)
        rf (if p (substr r (+ p 2)) ""))
  (setq w (max zw (ed:TRN:zw old)))
  (while (< (strlen ri) w) (setq ri (strcat "0" ri)))
  (if (vl-string-search "," old) (setq ri (ed:TRN:commas ri)))
  (strcat (if (< v -1e-9) "-" "") ri (if (> dec 0) (strcat "." rf) ""))
)
;;; 영문 글자 ↔ 차례 (A=0 … Z=25, AA=26 …, 대소문자 같음)
(defun ed:TRN:let->i (s / n c)
  (setq n 0)
  (foreach c (vl-string->list (strcase s)) (setq n (+ (* n 26) (- c 64))))
  (1- n)
)
(defun ed:TRN:i->let (i low / s)
  (setq s "")
  (if (< i 0) (setq i 0))
  (setq i (1+ i))
  (while (> i 0)
    (setq s (strcat (chr (+ 65 (rem (1- i) 26))) s) i (/ (1- i) 26)))
  (if low (strcase s T) s)
)
;;; 시작 값 입력 (숫자·. , - 만 → 숫자 / 영문 한두 글자 / 가나다 / ㄱㄴㄷ → 글자) → (종류 . 값) : ('num . "101") / ('let . "A") / nil (잘못된 입력)
(defun ed:TRN:start-kind (s)
  (setq s (vl-string-trim " " s))
  (cond
    ((and (/= s "") (vl-every '(lambda (c) (member c '(48 49 50 51 52 53 54 55 56 57 46 44 45))) (vl-string->list s))
          (distof (vl-list->string (vl-remove 44 (vl-string->list s))) 2))
      (cons 'num s))
    ((and (/= s "") (<= (strlen s) ed:TRN:*maxlet*) (not (wcmatch s "*[~A-Za-z]*"))) (cons 'let s))
    ((member s ed:TRN:*han*) (cons 'han s))
    ((member s ed:TRN:*jam*) (cons 'jam s)))
)

;;; ---------- 객체 ----------
(defun ed:TRN:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:TRN:text (e / o s)
  (setq o (ed:TRN:obj e) s (if o (vl-catch-all-apply 'vla-get-TextString (list o))))
  (if (= (type s) 'STR) s)
)
(defun ed:TRN:mt-p (e / o typ)
  (setq typ (cdr (assoc 0 (entget e))) o (ed:TRN:obj e))
  (or (member typ '("MTEXT" "MULTILEADER"))
      (and (= typ "ATTRIB") o (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list o)) :vlax-true)))
)
(defun ed:TRN:mleader-text-p (e / r)
  (setq r (vl-catch-all-apply 'vla-get-ContentType (list (ed:TRN:obj e))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)
;;; 외곽 상자 가운데(사용자 좌표)·높이·폭 → (x y h w)
(defun ed:TRN:box (e / o mn mx c)
  (setq o (ed:TRN:obj e))
  (if (and o (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))))
    (progn
      (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
            c (trans (list (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0) 0.0) 0 1))
      (list (car c) (cadr c) (max 1e-6 (- (cadr mx) (cadr mn))) (max 1e-6 (- (car mx) (car mn)))))
    (list 0.0 0.0 1e-6 1e-6))
)

;;; 고른 객체 하나 → 항목 (글자객체 소유블록 찾은번호 x y h w) / 'skip(잠긴 레이어) / 'none(번호 없음)
;;;  블록은 번호가 든 첫 속성 (숫자가 든 것 먼저, 없으면 영문 글자 번호)
(defun ed:TRN:item (e / typ f a s cand box atts)
  (setq typ (cdr (assoc 0 (entget e))))
  (cond
    ((ed:c1:locked-p e) 'skip)
    ((= typ "INSERT")
      (setq atts (vl-catch-all-apply 'vlax-invoke (list (ed:TRN:obj e) 'GetAttributes)))
      (if (vl-catch-all-error-p atts) (setq atts nil))
      (foreach a atts
        (if (and (= (type a) 'VLA-OBJECT) (setq s (ed:TRN:text (vlax-vla-object->ename a)))
                 (setq f (ed:TRN:find s (ed:TRN:mt-p (vlax-vla-object->ename a)))))
          (if (or (null cand) (and (eq (car f) 'num) (not (eq (car (caddr cand)) 'num))))
            (setq cand (list (vlax-vla-object->ename a) e f)))))
      (if cand (append cand (ed:TRN:box e)) 'none))
    ((and (= typ "MULTILEADER") (not (ed:TRN:mleader-text-p e))) 'none)
    ((and (setq s (ed:TRN:text e)) (setq f (ed:TRN:find s (ed:TRN:mt-p e))))
      (append (list e nil f) (ed:TRN:box e)))
    (T 'none))
)

;;; 두 범위 (가운데 c, 크기 h) 가 겹친 길이
(defun ed:TRN:ovl (c1 h1 c2 h2)
  (- (min (+ c1 (/ h1 2.0)) (+ c2 (/ h2 2.0))) (max (- c1 (/ h1 2.0)) (- c2 (/ h2 2.0))))
)
;;; 위치 정렬: 행 = 위아래 범위가 작은 쪽 높이의 절반 넘게 겹치면 같은 줄(크기가 다른 글자도), 줄 안은 왼쪽부터
;;;            열 = 좌우 범위가 작은 쪽 폭의 절반 넘게 겹치면 같은 열, 열 안은 위부터
(defun ed:TRN:sort (items order / k1 k2 tl ci out row it)
  (if (= order "col")
    (setq k1 '(lambda (it) (nth 3 it)) k2 '(lambda (it) (- (nth 4 it))) tl '(lambda (it) (nth 6 it)) ci 3)
    (setq k1 '(lambda (it) (- (nth 4 it))) k2 '(lambda (it) (nth 3 it)) tl '(lambda (it) (nth 5 it)) ci 4))
  (setq items (vl-sort items '(lambda (a b) (< (apply k1 (list a)) (apply k1 (list b))))))
  (foreach it items
    (if (and row (> (ed:TRN:ovl (nth ci it) (apply tl (list it)) (nth ci (car row)) (apply tl (list (car row))))
                    (* 0.5 (min (apply tl (list it)) (apply tl (list (car row)))))))
      (setq row (append row (list it)))
      (progn
        (if row (setq out (append out (vl-sort row '(lambda (a b) (< (apply k2 (list a)) (apply k2 (list b))))))))
        (setq row (list it)))))
  (if row (setq out (append out (vl-sort row '(lambda (a b) (< (apply k2 (list a)) (apply k2 (list b))))))))
  out
)

;;; 다시 매기기: items(차례대로) · 시작 st ((종류 . 값) / nil = 묶음마다 첫 번호) · 증분 step(실수)
;;;  → (바꿈 그대로 실패 묶음목록) 묶음목록 = ((열쇠 . 개수) …) 처음 나온 차례
(defun ed:TRN:apply (items st step / groups g it f key k0 v new old nc ns nf dec low o tx)
  (setq nc 0 ns 0 nf 0)
  (foreach it items
    (setq f (caddr it) key (nth 5 f) g (assoc key groups))
    (if g
      (setq groups (subst (append g (list it)) g groups))
      (setq groups (append groups (list (list key it))))))
  (foreach g groups
    (setq f (caddr (cadr g)))
    ;; 묶음의 시작: 입력한 값이 묶음 종류와 같으면 그 값, 아니면 묶음 첫 항목의 지금 번호
    (setq k0 (if (and st (eq (car st) (car f))) (cdr st) (nth 4 f)))
    (setq dec (if (eq (car f) 'num) (max (ed:TRN:decs (vl-list->string (vl-remove 44 (vl-string->list k0)))) (ed:TRN:decs (ed:TRN:str step))) 0))
    (setq v (cond ((eq (car f) 'num) (ed:TRN:num k0)) ((eq (car f) 'let) (ed:TRN:let->i k0)) (T (ed:TRN:kor->i k0))))
    (foreach it (cdr g)
      (setq f (caddr it) old (ed:TRN:text (car it)))
      (setq low (and (eq (car f) 'let) (= (nth 4 f) (strcase (nth 4 f) T)) (/= (nth 4 f) (strcase (nth 4 f)))))
      ;; 한글 번호가 끝(허·ㅎ)을 넘거나 처음(가·ㄱ)보다 작아지면 nil → 그대로 두고 실패로 셈
      (setq new (cond ((eq (car f) 'num) (ed:TRN:fmt v (nth 4 f) dec (ed:TRN:zw k0)))
                      ((eq (car f) 'let) (ed:TRN:i->let (fix (+ v 0.5)) low))
                      ((> v -0.5) (ed:TRN:i->kor (fix (+ v 0.5)) (car f)))))
      (if new
        (setq new (strcat (ed:TRN:join (ed:TRN:sub (cadr f) 0 (nth 2 f))) new
                          (ed:TRN:join (ed:TRN:sub (cadr f) (nth 3 f) (length (cadr f)))))))
      (cond
        ((null new) (setq nf (1+ nf)))
        ((= new old) (setq ns (1+ ns)))
        ((vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (ed:TRN:obj (car it)) new))) (setq nf (1+ nf)))
        (T
          (setq nc (1+ nc))
          (if (cadr it) (vl-catch-all-apply 'vla-Update (list (ed:TRN:obj (cadr it)))))))
      (setq v (+ v step))))
  (list nc ns nf (mapcar '(lambda (g) (cons (substr (car g) 2) (length (cdr g)))) groups))
)

;;; 객체 목록 → (항목목록 잠김수 번호없음수)
(defun ed:TRN:items (lst / e r out nk nn)
  (setq nk 0 nn 0)
  (foreach e lst
    (setq r (ed:TRN:item e))
    (cond ((eq r 'skip) (setq nk (1+ nk)))
          ((eq r 'none) (setq nn (1+ nn)))
          (T (setq out (cons r out)))))
  (list (reverse out) nk nn)
)

;;; ---------- 설정 ----------
(defun ed:TRN:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (setq s (vl-string-right-trim "." s))))
  s
)
(defun ed:TRN:step (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "step") 2))
  (if (and v (/= v 0.0)) v 1.0)
)
(defun ed:TRN:order-txt (cfg / o)
  (setq o (ed:c1:cfg-get cfg "order"))
  (cond ((= o "col") "열 (왼쪽 열부터, 위 → 아래)") ((= o "pick") "선택 순서 (하나씩 클릭)") (T "행 (위 줄부터, 왼쪽 → 오른쪽)"))
)
(defun ed:TRN:label (cfg / s)
  (setq s (ed:TRN:str (ed:TRN:step cfg)))
  (strcat "순서 " (ed:TRN:order-txt cfg) " · 증분 " (if (= (substr s 1 1) "-") s (strcat "+" s)))
)
(defun ed:TRN:settings (cfg / kw v)
  (initget "O V")
  (setq kw (getkword "\n설정 [순서(O)/증분(V)] <순서>: "))
  (if (= kw "V")
    (progn
      (initget 2)
      (if (setq v (getreal (strcat "\n증분 (줄이려면 -, 예: -1) <" (ed:TRN:str (ed:TRN:step cfg)) ">: ")))
        (setq cfg (ed:c1:cfg-set cfg "step" (ed:TRN:str v)))))
    (progn
      (initget "R C P")
      (if (setq v (getkword "\n순서 [행(R)/열(C)/선택 순서(P)] <지금 그대로>: "))
        (setq cfg (ed:c1:cfg-set cfg "order" (cond ((= v "C") "col") ((= v "P") "pick") (T "row")))))))
  (ed:c1:cfg-save "ED_TRN" cfg)
  (ed:c1:say (strcat "  " (ed:TRN:label cfg)))
  cfg
)

;;; 선택 순서: 하나씩 클릭 (빈 곳 클릭은 다시 물음, Enter = 선택 끝) → 객체 목록
(defun ed:TRN:pick-loop (/ out s e go typ)
  (setq go T ed:TRN:*hl* nil)
  (while go
    (setvar "ERRNO" 0)
    (setq s (entsel (strcat "\n" (itoa (1+ (length out))) "번째 번호 문자 선택 (차례로 클릭) <"
                            (if out "선택 끝" "설정·종료 메뉴") ">: ")))
    (cond
      (s
        (setq e (car s) typ (cdr (assoc 0 (entget e))))
        (cond ((member e out) (ed:c1:say "  → 이미 선택한 문자입니다."))
              ((not (or (member typ '("TEXT" "MTEXT" "MULTILEADER"))
                        (and (= typ "INSERT") (= 1 (cdr (assoc 66 (entget e)))))))
                (ed:c1:say "  → 문자·속성 블록이 아닙니다."))
              (T (setq out (append out (list e)) ed:TRN:*hl* out) (redraw e 3))))
      ((= (getvar "ERRNO") 7))
      (T (setq go nil))))
  (foreach e out (redraw e 4))
  (setq ed:TRN:*hl* nil)
  out
)
(defun ed:TRN:ss-list (ss / i out)
  (if ss (progn (setq i 0) (repeat (sslength ss) (setq out (cons (ssname ss i) out) i (1+ i)))))
  (reverse out)
)
;;; 묶음 안내: "X□ 5 · Y□ 3"
(defun ed:TRN:groups-txt (gs / s g)
  (setq s "")
  (foreach g gs (setq s (strcat s (if (= s "") "" " · ") (car g) " " (itoa (cdr g)))))
  s
)

;;; ---------- 명령 ----------
(defun c:ED_TRN (/ *error* st cfg run first ss lst it items r st0 s kw tot)
  (defun *error* (msg)
    (foreach e ed:TRN:*hl* (vl-catch-all-apply 'redraw (list e 4)))
    (setq ed:TRN:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TRN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TRN" ed:TRN:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "order") '("row" "col" "pick"))) (setq cfg (ed:c1:cfg-set cfg "order" "row")))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)   ; rtos 가 소수 끝의 0 을 지우지 않게 (끝나면 원래대로)
  (setq tot (list 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TRN] 번호 다시 매기기 — " (ed:TRN:label cfg)))
  (while run
    (setq lst nil ss (if first (ssget "_I" ed:TRN:*filter*)))
    (cond
      (ss (sssetfirst nil nil) (setq lst (ed:TRN:ss-list ss)))
      ((= (ed:c1:cfg-get cfg "order") "pick") (setq lst (ed:TRN:pick-loop)))
      (T
        (ed:c1:say (strcat "[ED_TRN] 번호 문자 선택 (" (ed:TRN:label cfg) ") (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝" "설정·종료 메뉴") ")"))
        (setq lst (ed:TRN:ss-list (ssget ed:TRN:*filter*)))))
    (setq first nil)
    (cond
      (lst
        (setq r (ed:TRN:items lst) items (car r))
        (if (> (cadr r) 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa (cadr r)) "개는 건너뜀")))
        (if (> (caddr r) 0) (ed:c1:say (strcat "  → 번호(숫자·영문 한두 글자·홀로 선 가나다)가 없는 문자 " (itoa (caddr r)) "개는 그대로")))
        (setq tot (mapcar '+ tot (list 0 (cadr r) 0 (caddr r) 0)))
        (if items
          (progn
            (if (/= (ed:c1:cfg-get cfg "order") "pick") (setq items (ed:TRN:sort items (ed:c1:cfg-get cfg "order"))))
            (setq st0 'ask)
            (while (eq st0 'ask)
              (setq s (getstring (strcat "\n시작 번호 또는 글자 (예: 1, 101, A, 가) <묶음마다 지금 첫 번호 그대로 — "
                                         (nth 4 (caddr (car items))) ">: ")))
              (cond ((= (vl-string-trim " " s) "") (setq st0 nil))
                    ((setq st0 (ed:TRN:start-kind s)))
                    (T (ed:c1:say "  → 숫자(예: 1, 101, 01) 또는 영문 한두 글자(예: A), 가나다·ㄱㄴㄷ 한 글자(예: 가)로 넣으세요.") (setq st0 'ask))))
            (setq r (ed:TRN:apply items st0 (ed:TRN:step cfg)))
            (setq tot (mapcar '+ tot (list (car r) 0 (caddr r) 0 (cadr r))))
            (ed:c1:say (strcat "  → 다시 매김 " (itoa (car r)) (if (> (cadr r) 0) (strcat " · 이미 맞음 " (itoa (cadr r))) "")
                               (if (> (caddr r) 0) (strcat " · 실패 " (itoa (caddr r))) "")
                               " (묶음 " (ed:TRN:groups-txt (cadddr r)) ")")))))
      ((> (+ (car tot) (nth 4 tot)) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TRN:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TRN" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)
(prompt "\n[ED] 번호 다시 매기기 로드 완료 — 명령: ED_TRN")
(princ)
