;;;@ID        ED_TN
;;;@이름      숫자 증감
;;;@분류      Text
;;;@명령      ED_TN
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 숫자 한 글자 확인을 글자 코드(0~9)로 바꿈 - BricsCAD 는 'ㄱ'·'ㄴ'·'ㄷ'·'ㄹ' 도 숫자로 보아 ㄱ 이 0·1 로 바뀌었음 (다른 CAD 에서는 동작 같음, 2026-12-25) / 0.1.10 글자 번호 더함 - 숫자가 없는 문자는 홀로 선 A·B·C, 가·나·다, ㄱ·ㄴ·ㄷ 을 증감 값만큼 옮김 (A+1→B, (가)+1→(나), 가동→나동). 설정의 글자 번호(L)로 끌 수 있음 (관리자 요청 2026-12-24) / 0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.2 설정 재분류(지침 4.4) — 숫자 위치는 이번 실행에만(실행마다 맨 뒤), 증감 값은 기억, 선택 질문에 현재 설정 표시
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 숫자가 들어 있는 문자를 고르면 숫자 부분만 정한 값만큼 더하거나 뺍니다.
;;; 사용법 : ED_TN → 문자 선택 (미리 골라 두어도 됨) → 바로 바뀜 → 계속 선택 …
;;;          바꾼 뒤 빈 상태 Enter = 끝. 아무것도 바꾸지 않고 Enter → [설정 변경(S)/종료(X)] 메뉴
;;;          설정: 증감 값(V) — 예) 1, -1, 100, 0.5 / 숫자 위치(P) — 맨 뒤(기본)·맨 앞·모두
;;; 자릿수 : 원래 모양 유지 — 01+1→02, 2.50+0.5→3.00, 1,200+100→1,300
;;;          소수 자리는 원래 숫자와 증감 값 중 긴 쪽을 따릅니다 (2+0.5→2.5)
;;; 글자   : 숫자가 없는 문자는 홀로 선 글자 번호를 옮김 — A+1→B, (가)+1→(나), 가동→나동, ㄱ→ㄴ (증감 값이 정수일 때)
;;;          'UP'·'평가' 같은 낱말은 그대로. Z·허·ㅎ 다음과 A·가·ㄱ 앞은 없어 그대로 둠. 설정의 글자 번호(L)로 켜고 끔 (기억)
;;; 음수   : 숫자 앞의 '-'는 글자로 봅니다 — 'EL-1200'+100 → 'EL-1300'
;;; 대상   : TEXT, MTEXT, 다중지시선 문자, 블록 속성(블록을 하나씩 클릭하면 그 블록의 모든 속성)
;;;          MTEXT 서식 코드(\H2.5x; 등) 안의 숫자와 특수 기호 코드(%%176, \U+00B2)는 바꾸지 않습니다.
;;; 기억   : 증감 값은 다음 실행 때도 유지. 숫자 위치는 이번 실행에만 — 실행마다 맨 뒤로 시작
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  val : 증감 값 (음수면 줄임)
;;;  pos : last = 맨 뒤 숫자 / first = 맨 앞 숫자 / all = 모든 숫자
;;;  let : 1 = 숫자가 없으면 글자 번호(A·가·ㄱ)도 옮김 / 0 = 숫자만
(setq ed:TN:*defaults* '(("val" . "1") ("pos" . "last") ("let" . "1")))

;;; 대상 선택 필터: 문자·다중행 문자·다중지시선, 그리고 속성이 있는 블록
(setq ed:TN:*filter*
  '((-4 . "<OR")
      (0 . "TEXT,MTEXT,MULTILEADER")
      (-4 . "<AND") (0 . "INSERT") (66 . 1) (-4 . "AND>")
    (-4 . "OR>")))

;;; ---------- 글자 나누기 (ED_TSE 방식) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드
;;; 숫자로 볼 수 있는 것은 '한 글자짜리 CH' 뿐 — 특수 기호 코드는 여러 글자 CH로 묶어 제외

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:TN:tok-single (s / out i n c len)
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
(defun ed:TN:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:TN:tok-mtext (s / out i n c d len kind)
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
            (setq kind 'CODE len (ed:TN:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:TN:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)

;;; ---------- 숫자 찾기 ----------

;;; k번째 토큰이 숫자 한 글자인가
(defun ed:TN:dig-p (v k / tk)
  (setq tk (if (< k (length v)) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (<= 48 (ascii (cdr tk)) 57))
)

;;; 토큰 목록에서 숫자 구간 찾기 → ((시작 끝 숫자문자열) ...)  끝은 포함하지 않음
;;;  천 단위 쉼표: ',' 뒤에 숫자가 정확히 3개일 때만 / 소수점: '.' 뒤에 숫자가 있을 때 한 번만
(defun ed:TN:scan (v / out i j n dot go)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (if (ed:TN:dig-p v i)
      (progn
        (setq j i dot nil go T)
        (while go
          (cond
            ((ed:TN:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (= (cdr (nth j v)) ",") (not dot)
                  (ed:TN:dig-p v (+ j 1)) (ed:TN:dig-p v (+ j 2)) (ed:TN:dig-p v (+ j 3))
                  (not (ed:TN:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (= (cdr (nth j v)) ".") (not dot) (ed:TN:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq out (cons (list i j (ed:TN:join (ed:TN:sub v i j))) out) i j))
      (setq i (1+ i))))
  (reverse out)
)

;;; 목록의 i ~ j-1 번째
(defun ed:TN:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)

;;; ---------- 자릿수 유지 계산 ----------

;;; 소수 자리 수
(defun ed:TN:decs (s / p)
  (setq p (vl-string-search "." s))
  (if p (- (strlen s) p 1) 0)
)

;;; 정수 부분에 천 단위 쉼표 넣기
(defun ed:TN:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)

;;; 숫자 문자열 old 에 delta(문자열 dstr) 를 더한 문자열
;;;  rtos 결과는 DIMZIN 영향을 받으므로 명령에서 DIMZIN을 0으로 두고 부른다
(defun ed:TN:calc (old dstr / s ip dec v r p ri rf)
  (setq s (vl-list->string (vl-remove 44 (vl-string->list old)))
        p (vl-string-search "." s)
        ip (if p (substr s 1 p) s)
        dec (max (ed:TN:decs s) (ed:TN:decs dstr))
        v (+ (atof s) (atof dstr))
        r (rtos (abs v) 2 dec)
        p (vl-string-search "." r)
        ri (if p (substr r 1 p) r)
        rf (if p (substr r (+ p 2)) ""))
  ;; 앞의 0 유지 (01 → 02)
  (if (and (> (strlen ip) 1) (= (substr ip 1 1) "0"))
    (while (< (strlen ri) (strlen ip)) (setq ri (strcat "0" ri))))
  ;; 천 단위 쉼표 유지
  (if (vl-string-search "," old) (setq ri (ed:TN:commas ri)))
  (strcat (if (< v 0) "-" "") ri (if (> dec 0) (strcat "." rf) ""))
)

;;; 문자 내용 s 의 숫자를 설정대로 바꾼 문자열. 숫자가 없으면 nil
(defun ed:TN:change (s mt cfg / v nums pick out k)
  (setq v (if mt (ed:TN:tok-mtext s) (ed:TN:tok-single s))
        nums (ed:TN:scan v))
  (if nums
    (progn
      (setq pick (cond ((= (ed:c1:cfg-get cfg "pos") "first") (list (car nums)))
                       ((= (ed:c1:cfg-get cfg "pos") "all") nums)
                       (T (list (last nums)))))
      ;; 뒤쪽 숫자부터 바꿔야 앞쪽 위치가 흐트러지지 않음 — 조각을 앞에서부터 이어 붙임
      (setq out "" k 0)
      (foreach nm pick
        (setq out (strcat out (ed:TN:join (ed:TN:sub v k (car nm)))
                          (ed:TN:calc (caddr nm) (ed:c1:cfg-get cfg "val")))
              k (cadr nm)))
      (strcat out (ed:TN:join (ed:TN:sub v k (length v))))))
)

;;; ---------- 한글 번호 (0.1.10) ED_TRN·ED_TN 같은 코드 (고칠 때 함께, 접두사만 다름) ----------
;;; 가~하 다음은 거~허 (28개), ㄱ~ㅎ (14개). 그 뒤는 번호 없음
(setq ed:TN:*han* '("가" "나" "다" "라" "마" "바" "사" "아" "자" "차" "카" "타" "파" "하"
                     "거" "너" "더" "러" "머" "버" "서" "어" "저" "처" "커" "터" "퍼" "허"))
(setq ed:TN:*jam* '("ㄱ" "ㄴ" "ㄷ" "ㄹ" "ㅁ" "ㅂ" "ㅅ" "ㅇ" "ㅈ" "ㅊ" "ㅋ" "ㅌ" "ㅍ" "ㅎ"))
;;; 번호 뒤에 붙을 수 있는 글자 (가동·나호·다형) 와, 그래도 번호로 보지 않는 낱말
(setq ed:TN:*kor-suf* '("동" "호" "형"))
(setq ed:TN:*kor-not* '("자동" "아동" "파동" "사형"))
;;; 한글(글자·낱자)인가 (유니코드, 옛 한글 코드를 쓰는 CAD 포함)
(defun ed:TN:hangul-p (c / n)
  (setq n (ascii c))
  (or (<= 12593 n 12686) (<= 44032 n 55203) (<= 42145 n 42195))
)
;;; k 에서 dir(1·-1) 쪽의 이웃 글자 (서식 코드는 건너뜀) → (자리 . 글자) / nil
(defun ed:TN:nb (v k dir / n go)
  (setq n (length v) k (+ k dir) go T)
  (while (and go (>= k 0) (< k n)) (if (eq (car (nth k v)) 'CODE) (setq k (+ k dir)) (setq go nil)))
  (if (and (>= k 0) (< k n) (eq (car (nth k v)) 'CH)) (cons k (cdr (nth k v))))
)
;;; 이웃 글자가 한글·영문·숫자인가
(defun ed:TN:word-p (nb) (and nb (or (ed:TN:hangul-p (cdr nb)) (wcmatch (cdr nb) "[A-Za-z0-9]"))))
;;; 마지막 한글 번호 → (종류 시작 끝) / nil.  종류 'han (가나다) / 'jam (ㄱㄴㄷ)
;;;  홀로 선 글자만 번호로 봄: (가) · 나. · 다 타입 · 가동. '평가'·'나무' 의 글자는 번호 아님
(defun ed:TN:kor (v / k c kd p q r s)
  (setq k 0)
  (foreach tk v
    (setq c (cdr tk) kd (if (eq (car tk) 'CH) (cond ((member c ed:TN:*han*) 'han) ((member c ed:TN:*jam*) 'jam))))
    (if (and kd (not (ed:TN:word-p (ed:TN:nb v k -1))))
      (progn
        (setq q (ed:TN:nb v k 1))
        (if (or (not (ed:TN:word-p q))
                (and (eq kd 'han) (member (cdr q) ed:TN:*kor-suf*) (not (member (strcat c (cdr q)) ed:TN:*kor-not*))
                     (not (ed:TN:word-p (ed:TN:nb v (car q) 1)))))
          (setq r (list kd k (1+ k))))))
    (setq k (1+ k)))
  r
)
;;; 한글 번호 ↔ 차례 (0부터). 범위를 넘으면 nil
(defun ed:TN:kor->i (s) (cond ((vl-position s ed:TN:*han*)) ((vl-position s ed:TN:*jam*))))
(defun ed:TN:i->kor (i kd / lst)
  (setq lst (if (eq kd 'jam) ed:TN:*jam* ed:TN:*han*))
  (if (and (>= i 0) (< i (length lst))) (nth i lst))
)
;;; ---------- 한글 번호 끝 ----------

;;; 마지막으로 홀로 선 영문 한 글자 → (let 시작 끝) / nil  (이웃이 영문·숫자면 낱말로 봄: UP·DN 제외, A동은 됨)
(defun ed:TN:one-let (v / k r a b)
  (setq k 0)
  (foreach tk v
    (if (and (eq (car tk) 'CH) (wcmatch (cdr tk) "[A-Za-z]"))
      (progn
        (setq a (ed:TN:nb v k -1) b (ed:TN:nb v k 1))
        (if (not (or (and a (wcmatch (cdr a) "[A-Za-z]")) (and b (wcmatch (cdr b) "[A-Za-z]")))) (setq r (list 'let k (1+ k))))))
    (setq k (1+ k)))
  r
)
;;; 숫자가 없는 문자 s 의 글자 번호를 증감 값만큼 → 새 문자열 / 'end(끝을 넘음) / nil(글자 번호 없음·증감 값이 정수 아님)
(defun ed:TN:change-let (s mt cfg / v r d c n i new)
  (setq v (if mt (ed:TN:tok-mtext s) (ed:TN:tok-single s)) d (atof (ed:c1:cfg-get cfg "val")))
  (if (and (= (ed:c1:cfg-get cfg "let") "1") (equal d (fix d) 1e-9) (setq r (cond ((ed:TN:one-let v)) ((ed:TN:kor v)))))
    (progn
      (setq c (cdr (nth (cadr r) v)) d (fix d))
      (if (eq (car r) 'let)
        (setq n (ascii c) i (+ n d) new (if (or (<= 65 n i 90) (<= 97 i n 122) (<= 65 i n 90) (<= 97 n i 122)) (chr i)))
        (setq new (ed:TN:i->kor (+ (ed:TN:kor->i c) d) (car r))))
      (if new
        (strcat (ed:TN:join (ed:TN:sub v 0 (cadr r))) new (ed:TN:join (ed:TN:sub v (caddr r) (length v))))
        'end)))
)
;;; ---------- 객체 보조 (ED_TSE와 같은 방식) ----------

(defun ed:TN:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

(defun ed:TN:mtext-attrib-p (obj)
  (and obj (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list obj)) :vlax-true))
)

(defun ed:TN:mleader-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)

(defun ed:TN:picked-p (ss i / info)
  (setq info (car (ssnamex ss i)))
  (and info (= (car info) 1))
)

;;; ---------- 처리 ----------

;;; 객체 1개: 'done / 'none(숫자 없음) / 'skip(잠긴 레이어) / 'fail
(defun ed:TN:apply-one (e owner cfg / obj typ old new mt)
  (setq typ (cdr (assoc 0 (entget e))) obj (ed:TN:obj e))
  (cond
    ((or (ed:c1:locked-p e) (and owner (ed:c1:locked-p owner))) 'skip)
    ((null obj) 'fail)
    ((and (= typ "MULTILEADER") (not (ed:TN:mleader-text-p obj))) 'none)
    (T
      (setq old (vl-catch-all-apply 'vla-get-TextString (list obj)))
      (if (or (vl-catch-all-error-p old) (/= (type old) 'STR))
        'fail
        (progn
          (setq mt (or (member typ '("MTEXT" "MULTILEADER"))
                       (and (= typ "ATTRIB") (ed:TN:mtext-attrib-p obj)))
                new (ed:TN:change old mt cfg))
          (if (null new) (setq new (ed:TN:change-let old mt cfg)))
          (cond
            ((eq new 'end)
              (ed:c1:say (strcat "  → '" old "' 은 더 옮길 글자가 없어 그대로 둡니다."))
              'none)
            ((null new) 'none)
            ((= new old) 'none)
            ((vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list obj new))) 'fail)
            (T
              (if owner (vl-catch-all-apply 'vla-Update (list (ed:TN:obj owner))))
              'done))))))
)

;;; 건수 더하기: cnt = (처리 건너뜀 실패 숫자없음 제외)
(defun ed:TN:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0))
          ((eq r 'none) '(0 0 0 1 0))
          (T '(0 0 0 0 1))))
)

(defun ed:TN:apply-ss (ss cfg / i e cnt atts)
  (setq i 0 cnt (list 0 0 0 0 0))
  (repeat (sslength ss)
    (setq e (ssname ss i))
    (if (= (cdr (assoc 0 (entget e))) "INSERT")
      (if (ed:TN:picked-p ss i)
        (progn
          (setq atts (vl-catch-all-apply 'vlax-invoke (list (ed:TN:obj e) 'GetAttributes)))
          (if (vl-catch-all-error-p atts) (setq atts nil))
          (foreach a atts
            (setq cnt (ed:TN:count cnt (ed:TN:apply-one (vlax-vla-object->ename a) e cfg)))))
        (setq cnt (ed:TN:count cnt 'out)))
      (setq cnt (ed:TN:count cnt (ed:TN:apply-one e nil cfg))))
    (setq i (1+ i)))
  cnt
)

;;; ---------- 설정 ----------

;;; 숫자 위치 이름 (안내용)
(defun ed:TN:pos-label (cfg / p)
  (setq p (ed:c1:cfg-get cfg "pos"))
  (cond ((= p "first") "맨 앞") ((= p "all") "모두") (T "맨 뒤"))
)

(defun ed:TN:label (cfg / v p)
  (setq v (ed:c1:cfg-get cfg "val") p (ed:c1:cfg-get cfg "pos"))
  (strcat "증감 값 " (if (= (substr v 1 1) "-") v (strcat "+" v))
          ", 숫자 위치: " (cond ((= p "first") "맨 앞") ((= p "all") "모두") (T "맨 뒤"))
          (if (= (ed:c1:cfg-get cfg "let") "1") ", 글자 번호도" ""))
)

(defun ed:TN:settings (cfg / kw v)
  (initget "V P L")
  (setq kw (getkword "\n설정 [증감 값(V)/숫자 위치(P)/글자 번호 켜고 끄기(L)] <증감 값>: "))
  (cond
    ((= kw "L") (setq cfg (ed:c1:cfg-set cfg "let" (if (= (ed:c1:cfg-get cfg "let") "1") "0" "1"))))
    ((= kw "P")
      (initget "L F A")
      (setq v (getkword (strcat "\n바꿀 숫자 [맨 뒤(L)/맨 앞(F)/모두(A)] <" (ed:TN:pos-label cfg) ">: ")))
      ;; Enter(값 없음)면 지금 설정 그대로 (0.1.0은 Enter가 맨 뒤로 되돌리는 결함)
      (if v (setq cfg (ed:c1:cfg-set cfg "pos" (cond ((= v "F") "first") ((= v "A") "all") (T "last"))))))
    (T
      (initget 2)   ; 0은 받지 않음
      (setq v (getreal (strcat "\n증감 값 (줄이려면 - , 예: -1) <" (ed:c1:cfg-get cfg "val") ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "val" (ed:TN:num-str v))))))
  (ed:c1:cfg-save "ED_TN" (ed:c1:cfg-set cfg "pos" "last"))   ; 숫자 위치는 저장하지 않음
  (ed:c1:say (strcat "  " (ed:TN:label cfg)))
  cfg
)

;;; 입력한 숫자를 필요한 소수 자리만큼의 문자열로 (0.50 → "0.5", 100.0 → "100")
(defun ed:TN:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (vl-string-right-trim "." s))
    s)
)

;;; ---------- 명령 ----------
(defun c:ED_TN (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TN" ed:TN:*defaults*))
  (setq cfg (ed:c1:cfg-set cfg "pos" "last"))   ; 숫자 위치는 이번 실행에만 (기억 안 함, 지침 4.4)
  (if (or (null (distof (ed:c1:cfg-get cfg "val"))) (= (distof (ed:c1:cfg-get cfg "val")) 0))
    (setq cfg (ed:c1:cfg-set cfg "val" "1")))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)   ; rtos가 소수 끝의 0을 지우지 않게 (끝나면 원래대로)
  (setq tot (list 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TN] 숫자 증감 — " (ed:TN:label cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:TN:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TN] 숫자가 든 문자 선택 (" (ed:TN:label cfg) ") — 블록 속성은 블록을 하나씩 클릭 (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TN:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cnt (ed:TN:apply-ss ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 숫자 없음 " (itoa (nth 3 cnt))) "")
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) "")))
        (if (> (nth 4 cnt) 0)
          (ed:c1:say (strcat "  창 선택에 걸린 블록 " (itoa (nth 4 cnt))
                             "개는 제외했습니다 (속성은 블록을 하나씩 클릭)"))))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TN:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TN" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 숫자 증감 로드 완료 — 명령: ED_TN")
(princ)
