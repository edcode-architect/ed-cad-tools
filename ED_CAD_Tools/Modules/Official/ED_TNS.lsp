;;;@ID        ED_TNS
;;;@이름      연속 숫자 복사
;;;@분류      Text
;;;@명령      ED_TNS
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 숫자 한 글자 확인을 글자 코드(0~9)로 바꿈 - BricsCAD 는 'ㄱ'·'ㄴ'·'ㄷ'·'ㄹ' 도 숫자로 보아 ㄱ 이 0·1 로 바뀌었음 (다른 CAD 에서는 동작 같음, 2026-12-25) / 0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.2 설정 재분류(지침 4.4) — 숫자 위치는 이번 실행에만(실행마다 맨 뒤), 증분 값은 기억, 선택 질문에 현재 설정 표시
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 숫자가 든 문자(와 함께 고른 다른 객체)를 찍는 곳마다 복사하면서 숫자를 늘려 갑니다.
;;; 사용법 : ED_TNS → 객체 선택 (문자 + 선·블록 등 함께 가능) → 기준점 → 다음 점 … 
;;;          예) 증분 1: 101호 → 102호, 103호, 104호 …   증분 -1: 10 → 9, 8, 7 …
;;;          복사한 뒤 다음 점에서 Enter = 끝. 아무것도 복사하지 않고 Enter → [설정 변경(S)/종료(X)] 메뉴
;;;          설정: 증분 값(V) — 예) 1, -1, 100, 0.5 / 숫자 위치(P) — 맨 뒤(기본)·맨 앞·모두
;;; 숫자   : ED_TN과 같은 규칙 — 원래 자릿수 유지(001→002, 2.50→3.00, 1,200→1,300),
;;;          문자 안의 '-'는 글자로 봄(EL-1200 → EL-1300). 증분 값의 '-'만 감소를 뜻함
;;; 대상   : 숫자를 바꾸는 것은 TEXT, MTEXT, 다중지시선 문자. 그 밖의 객체는 그대로 복사만 함
;;;          잠긴 레이어 객체는 복사하지 않습니다.
;;; 기억   : 증분 값은 다음 실행 때도 유지. 숫자 위치는 이번 실행에만 — 실행마다 맨 뒤로 시작
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TNS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TNS — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  val : 증분 값 (음수면 감소)
;;;  pos : last = 맨 뒤 숫자 / first = 맨 앞 숫자 / all = 모든 숫자
(setq ed:TNS:*defaults* '(("val" . "1") ("pos" . "last")))

;;; ---------- ED_TN 0.1.0에서 복사한 숫자 처리 함수 (ed:TNS: → ed:TNS:, change에 증감 값 인자 추가) ----------

;;; ---------- 글자 나누기 (ED_TSE 방식) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드
;;; 숫자로 볼 수 있는 것은 '한 글자짜리 CH' 뿐 — 특수 기호 코드는 여러 글자 CH로 묶어 제외

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:TNS:tok-single (s / out i n c len)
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
(defun ed:TNS:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:TNS:tok-mtext (s / out i n c d len kind)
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
            (setq kind 'CODE len (ed:TNS:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:TNS:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)

;;; ---------- 숫자 찾기 ----------

;;; k번째 토큰이 숫자 한 글자인가
(defun ed:TNS:dig-p (v k / tk)
  (setq tk (if (< k (length v)) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (<= 48 (ascii (cdr tk)) 57))
)

;;; 토큰 목록에서 숫자 구간 찾기 → ((시작 끝 숫자문자열) ...)  끝은 포함하지 않음
;;;  천 단위 쉼표: ',' 뒤에 숫자가 정확히 3개일 때만 / 소수점: '.' 뒤에 숫자가 있을 때 한 번만
(defun ed:TNS:scan (v / out i j n dot go)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (if (ed:TNS:dig-p v i)
      (progn
        (setq j i dot nil go T)
        (while go
          (cond
            ((ed:TNS:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (= (cdr (nth j v)) ",") (not dot)
                  (ed:TNS:dig-p v (+ j 1)) (ed:TNS:dig-p v (+ j 2)) (ed:TNS:dig-p v (+ j 3))
                  (not (ed:TNS:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (= (cdr (nth j v)) ".") (not dot) (ed:TNS:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq out (cons (list i j (ed:TNS:join (ed:TNS:sub v i j))) out) i j))
      (setq i (1+ i))))
  (reverse out)
)

;;; 목록의 i ~ j-1 번째
(defun ed:TNS:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)

;;; ---------- 자릿수 유지 계산 ----------

;;; 소수 자리 수
(defun ed:TNS:decs (s / p)
  (setq p (vl-string-search "." s))
  (if p (- (strlen s) p 1) 0)
)

;;; 정수 부분에 천 단위 쉼표 넣기
(defun ed:TNS:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)

;;; 숫자 문자열 old 에 delta(문자열 dstr) 를 더한 문자열
;;;  rtos 결과는 DIMZIN 영향을 받으므로 명령에서 DIMZIN을 0으로 두고 부른다
(defun ed:TNS:calc (old dstr / s ip dec v r p ri rf)
  (setq s (vl-list->string (vl-remove 44 (vl-string->list old)))
        p (vl-string-search "." s)
        ip (if p (substr s 1 p) s)
        dec (max (ed:TNS:decs s) (ed:TNS:decs dstr))
        v (+ (atof s) (atof dstr))
        r (rtos (abs v) 2 dec)
        p (vl-string-search "." r)
        ri (if p (substr r 1 p) r)
        rf (if p (substr r (+ p 2)) ""))
  ;; 앞의 0 유지 (01 → 02)
  (if (and (> (strlen ip) 1) (= (substr ip 1 1) "0"))
    (while (< (strlen ri) (strlen ip)) (setq ri (strcat "0" ri))))
  ;; 천 단위 쉼표 유지
  (if (vl-string-search "," old) (setq ri (ed:TNS:commas ri)))
  (strcat (if (< v 0) "-" "") ri (if (> dec 0) (strcat "." rf) ""))
)

;;; 문자 내용 s 의 숫자에 dstr 를 더한 문자열 (숫자 위치는 설정). 숫자가 없으면 nil
(defun ed:TNS:change (s mt cfg dstr / v nums pick out k)
  (setq v (if mt (ed:TNS:tok-mtext s) (ed:TNS:tok-single s))
        nums (ed:TNS:scan v))
  (if nums
    (progn
      (setq pick (cond ((= (ed:c1:cfg-get cfg "pos") "first") (list (car nums)))
                       ((= (ed:c1:cfg-get cfg "pos") "all") nums)
                       (T (list (last nums)))))
      ;; 뒤쪽 숫자부터 바꿔야 앞쪽 위치가 흐트러지지 않음 — 조각을 앞에서부터 이어 붙임
      (setq out "" k 0)
      (foreach nm pick
        (setq out (strcat out (ed:TNS:join (ed:TNS:sub v k (car nm)))
                          (ed:TNS:calc (caddr nm) dstr))
              k (cadr nm)))
      (strcat out (ed:TNS:join (ed:TNS:sub v k (length v))))))
)

;;; ---------- 객체 보조 ----------

(defun ed:TNS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

(defun ed:TNS:mleader-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)

;;; 입력한 숫자를 필요한 소수 자리만큼의 문자열로 (0.50 → "0.5", 100.0 → "100")
(defun ed:TNS:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (vl-string-right-trim "." s))
    s)
)


;;; ---------- 복사 ----------

;;; 복사할 객체 목록: ((ename 문자종류) ...)  문자종류 nil = 숫자 안 바꿈, SINGLE / MTEXT
(defun ed:TNS:items (ss / i e typ out skip obj)
  (setq i 0 out nil skip 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) typ (cdr (assoc 0 (entget e))))
    (cond
      ((ed:c1:locked-p e) (setq skip (1+ skip)))
      (T
        (setq obj (ed:TNS:obj e))
        (setq out (cons (list e (cond ((= typ "TEXT") 'SINGLE)
                                      ((= typ "MTEXT") 'MTEXT)
                                      ((and (= typ "MULTILEADER") (ed:TNS:mleader-text-p obj)) 'MTEXT)))
                        out)))))
  (list (reverse out) skip)
)

;;; n번째 복사: 모든 객체를 base → pt 로 복사하고 문자 숫자에 n × 증분을 더함
;;; 돌려주는 값: (복사 수 실패 수)
(defun ed:TNS:copy-once (items base pt n cfg / dstr ok bad it o c old new)
  (setq dstr (ed:TNS:num-str (* n (distof (ed:c1:cfg-get cfg "val"))))
        ok 0 bad 0)
  (foreach it items
    (setq o (ed:TNS:obj (car it))
          c (if o (vl-catch-all-apply 'vla-Copy (list o))))
    (if (or (null c) (vl-catch-all-error-p c))
      (setq bad (1+ bad))
      (progn
        (vla-Move c (vlax-3d-point base) (vlax-3d-point pt))
        (if (cadr it)
          (progn
            (setq old (vla-get-TextString c)
                  new (ed:TNS:change old (eq (cadr it) 'MTEXT) cfg dstr))
            (if new (vl-catch-all-apply 'vla-put-TextString (list c new)))))
        (setq ok (1+ ok)))))
  (list ok bad)
)

;;; ---------- 설정 ----------

;;; 숫자 위치 이름 (안내용)
(defun ed:TNS:pos-label (cfg / p)
  (setq p (ed:c1:cfg-get cfg "pos"))
  (cond ((= p "first") "맨 앞") ((= p "all") "모두") (T "맨 뒤"))
)

(defun ed:TNS:label (cfg / v p)
  (setq v (ed:c1:cfg-get cfg "val") p (ed:c1:cfg-get cfg "pos"))
  (strcat "증분 값 " (if (= (substr v 1 1) "-") v (strcat "+" v))
          ", 숫자 위치: " (cond ((= p "first") "맨 앞") ((= p "all") "모두") (T "맨 뒤")))
)

(defun ed:TNS:settings (cfg / kw v)
  (initget "V P")
  (setq kw (getkword "\n설정 [증분 값(V)/숫자 위치(P)] <증분 값>: "))
  (if (= kw "P")
    (progn
      (initget "L F A")
      (setq v (getkword (strcat "\n늘릴 숫자 [맨 뒤(L)/맨 앞(F)/모두(A)] <" (ed:TNS:pos-label cfg) ">: ")))
      ;; Enter(값 없음)면 지금 설정 그대로 (0.1.0은 Enter가 맨 뒤로 되돌리는 결함)
      (if v (setq cfg (ed:c1:cfg-set cfg "pos" (cond ((= v "F") "first") ((= v "A") "all") (T "last"))))))
    (progn
      (initget 2)   ; 0은 받지 않음
      (setq v (getreal (strcat "\n증분 값 (줄이려면 - , 예: -1) <" (ed:c1:cfg-get cfg "val") ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "val" (ed:TNS:num-str v))))))
  (ed:c1:cfg-save "ED_TNS" (ed:c1:cfg-set cfg "pos" "last"))   ; 숫자 위치는 저장하지 않음
  (ed:c1:say (strcat "  " (ed:TNS:label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TNS (/ *error* st cfg run ss first kw res items skip base pt n r done fail)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TNS] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TNS" ed:TNS:*defaults*))
  (setq cfg (ed:c1:cfg-set cfg "pos" "last"))   ; 숫자 위치는 이번 실행에만 (기억 안 함, 지침 4.4)
  (if (or (null (distof (ed:c1:cfg-get cfg "val"))) (= (distof (ed:c1:cfg-get cfg "val")) 0))
    (setq cfg (ed:c1:cfg-set cfg "val" "1")))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)   ; rtos가 소수 끝의 0을 지우지 않게 (끝나면 원래대로)
  (setq done 0 fail 0 skip 0 run T first T)
  (ed:c1:say (strcat "[ED_TNS] 연속 숫자 복사 — " (ed:TNS:label cfg)))
  (while run
    (setq ss (if first (ssget "_I")))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TNS] 복사할 객체 선택 (" (ed:TNS:label cfg) ") — 숫자가 든 문자 + 함께 복사할 객체 (빈 상태 Enter = 설정·종료 메뉴)"))
        (setq ss (ssget))))
    (setq first nil)
    (cond
      (ss
        (setq res (ed:TNS:items ss) items (car res) skip (+ skip (cadr res)))
        (cond
          ((null items) (ed:c1:say "  복사할 객체가 없습니다 (모두 잠긴 레이어)."))
          ((not (vl-remove-if-not 'cadr items))
            (ed:c1:say "  선택한 객체에 문자가 없습니다. 숫자가 든 문자를 함께 선택하세요."))
          ((setq base (getpoint "\n[ED_TNS] 기준점 지정 (Enter = 다시 선택): "))
            (setq n 0)
            (while (setq pt (getpoint base (strcat "\n[ED_TNS] " (itoa (1+ n)) "번째 복사할 점 (Enter = "
                                                   (if (> n 0) "끝내기" "다시 선택") "): ")))
              (setq n (1+ n)
                    r (ed:TNS:copy-once items (trans base 1 0) (trans pt 1 0) n cfg)
                    done (+ done (car r)) fail (+ fail (cadr r))))
            (if (> n 0) (setq run nil)))))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TNS:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TNS" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 연속 숫자 복사 로드 완료 — 명령: ED_TNS")
(princ)
