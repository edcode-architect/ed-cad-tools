;;;@ID        ED_M2P
;;;@이름      ㎡·평 변환
;;;@분류      Quantity
;;;@명령      ED_M2P
;;;@유형      A
;;;@버전      0.1.17
;;;@기준버전  0.1.16
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.17 숫자 한 글자 확인을 글자 코드(0~9)로 바꿈 - BricsCAD 는 'ㄱ'·'ㄴ'·'ㄷ'·'ㄹ' 도 숫자로 보아 ㄱ 이 0·1 로 바뀌었음 (다른 CAD 에서는 동작 같음, 2026-12-25) / 0.1.16 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.15 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.14 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.13 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.12 @분류만 Text → Quantity 로 바꿈 — 메뉴·사용설명서의 자리와 맞춤 (동작 같음, 관리자 2026-12-05) / 0.1.11 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.10 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.9 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.8 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.7 결과(덧붙이기)는 기억하지 않음 — 실행마다 바꾸기로 시작, 덧붙이기 중에는 선택 질문에 표시. 0.1.6: 선택 질문 entsel
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 면적 문자를 고르면 단위 글자를 보고 ㎡는 평으로, 평은 ㎡로 바꿉니다.
;;; 사용법 : ED_M2P → 면적 문자 선택 또는 [→평(P)/→㎡(M)/설정(S)/종료(X)] → 바로 바뀜 → 계속 선택 …
;;;          선택: 문자를 찍으면 그 문자 / 빈 곳을 찍으면 기본 "객체 선택"(창·걸침·여러 개). 빈 상태 Enter·오른쪽 클릭 = 끝
;;; 단위   : 숫자 바로 뒤(공백 허용)의 ㎡, m2, M2, m², m+위첨자 2(\S2^;) → 평으로
;;;          숫자 바로 뒤의 평 → ㎡로.  환산: 1평 = 400/121 ㎡ (= 3.3058㎡)
;;; 설정   : 결과(R) — 바꾸기(기본) 84.92㎡ → 25.69평 / 덧붙이기 84.92㎡ → 84.92㎡ (25.69평) ※이번 실행에만
;;;          소수 자리(D) — 기본 2, 반올림
;;;          단위 없는 숫자(N) — 단위 없이 숫자만 있는 문자를 →평(기본) 또는 →㎡로 바꿈. 선택 질문의 P·M으로도 바꿈.
;;;                      바꾸기 설정에서만 숫자를 바꿈(84.92 → 25.69). 덧붙이기 설정에서는 그대로 두고 안내.
;;; 여러 개: 단위가 붙은 숫자는 모두 바꿉니다. 단위 없는 숫자는 그대로 둡니다 (숫자만 있는 문자는 예외).
;;; 덧붙이기: ㎡와 평이 이미 함께 있거나, 숫자 뒤 괄호 안에 덧붙인 결과가 있으면 다시 덧붙이지 않습니다.
;;; 대상   : TEXT, MTEXT, 다중지시선 문자, 블록 속성(블록을 하나씩 클릭하면 그 블록의 모든 속성)
;;; 기억   : 소수 자리·단위 없는 숫자는 다음 실행 때도 유지. 결과(덧붙이기)는 기억하지 않음 — 실행마다 바꾸기
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:M2P: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_M2P — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  mode : replace = 바꾸기 / append = 뒤에 덧붙이기
;;;  dec  : 소수 자리 수 (0~6)
;;;  bare : 단위 없이 숫자만 있는 문자를  m2 = 평으로 바꿈(→평) / py = ㎡로 바꿈(→㎡)
(setq ed:M2P:*defaults* '(("mode" . "replace") ("dec" . "2") ("bare" . "m2")))

;;; 환산 계수: 1평 = 400/121 ㎡
(setq ed:M2P:*m2-per-py* (/ 400.0 121.0))

;;; 결과에 붙이는 단위 글자
(setq ed:M2P:*unit-m2* "㎡")
(setq ed:M2P:*unit-py* "평")

;;; 대상 선택 필터: 문자·다중행 문자·다중지시선, 그리고 속성이 있는 블록
(setq ed:M2P:*filter*
  '((-4 . "<OR")
      (0 . "TEXT,MTEXT,MULTILEADER")
      (-4 . "<AND") (0 . "INSERT") (66 . 1) (-4 . "AND>")
    (-4 . "OR>")))

;;; ---------- 글자 나누기 (ED_TN에서 복사, 접두사만 바꿈) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:M2P:tok-single (s / out i n c len)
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
(defun ed:M2P:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:M2P:tok-mtext (s / out i n c d len kind)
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
            (setq kind 'CODE len (ed:M2P:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:M2P:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)

;;; ---------- 숫자 찾기 (ED_TN에서 복사) ----------

;;; k번째 토큰이 숫자 한 글자인가
(defun ed:M2P:dig-p (v k / tk)
  (setq tk (if (< k (length v)) (nth k v)))
  (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1) (<= 48 (ascii (cdr tk)) 57))
)

;;; 토큰 목록에서 숫자 구간 찾기 → ((시작 끝 숫자문자열) ...)  끝은 포함하지 않음
;;;  천 단위 쉼표: ',' 뒤에 숫자가 정확히 3개일 때만 / 소수점: '.' 뒤에 숫자가 있을 때 한 번만
(defun ed:M2P:scan (v / out i j n dot go)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (if (ed:M2P:dig-p v i)
      (progn
        (setq j i dot nil go T)
        (while go
          (cond
            ((ed:M2P:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (= (cdr (nth j v)) ",") (not dot)
                  (ed:M2P:dig-p v (+ j 1)) (ed:M2P:dig-p v (+ j 2)) (ed:M2P:dig-p v (+ j 3))
                  (not (ed:M2P:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (= (cdr (nth j v)) ".") (not dot) (ed:M2P:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq out (cons (list i j (ed:M2P:join (ed:M2P:sub v i j))) out) i j))
      (setq i (1+ i))))
  (reverse out)
)

;;; 목록의 i ~ j-1 번째
(defun ed:M2P:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)

;;; ---------- 단위 찾기 ----------

;;; 토큰 종류·글자 검사
(defun ed:M2P:ch-p (tk lst)
  (and tk (eq (car tk) 'CH) (member (strcase (cdr tk)) lst))
)

;;; MTEXT 위첨자 2 서식 코드 (\S2^;)
(defun ed:M2P:sup2-p (tk)
  (and tk (eq (car tk) 'CODE) (>= (strlen (cdr tk)) 4)
       (= (strcase (substr (cdr tk) 1 4)) "\\S2^"))
)

;;; 숫자가 j 앞에서 끝났을 때 바로 뒤 단위 → (종류 단위끝) / 없으면 nil
;;;  종류: M2 = ㎡ 계열, PY = 평.  숫자와 단위 사이의 공백·서식 코드는 건너뜀
(defun ed:M2P:unit (v j / n k k2 tk r)
  (setq n (length v) k j r nil)
  (while (and (< k n) (member (car (nth k v)) '(SP CODE))) (setq k (1+ k)))
  (if (< k n)
    (progn
      (setq tk (nth k v))
      (cond
        ((ed:M2P:ch-p tk (list (strcase ed:M2P:*unit-m2*) "\\U+33A1")) (setq r (list 'M2 (1+ k))))
        ((ed:M2P:ch-p tk (list ed:M2P:*unit-py* "\\U+D3C9")) (setq r (list 'PY (1+ k))))
        ((ed:M2P:ch-p tk '("M"))
          ;; m 다음: (서식 코드 건너뛰고) 2·²·위첨자 2 — 그 뒤에 숫자가 또 이어지면 단위 아님 (m25 등)
          (setq k2 (1+ k))
          (while (and (< k2 n) (eq (car (nth k2 v)) 'CODE) (not (ed:M2P:sup2-p (nth k2 v))))
            (setq k2 (1+ k2)))
          (if (and (< k2 n)
                   (or (ed:M2P:sup2-p (nth k2 v))
                       (ed:M2P:ch-p (nth k2 v) '("2" "²" "\\U+00B2" "%%178")))
                   (not (ed:M2P:dig-p v (1+ k2))))
            (setq r (list 'M2 (1+ k2))))))))
  r
)

;;; ---------- 계산 ----------

;;; 정수 부분에 천 단위 쉼표 넣기 (ED_TN에서 복사)
(defun ed:M2P:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)

;;; 숫자 문자열 old 를 환산한 숫자 문자열. kind = 원래 단위 (M2 → 평 값 / PY → ㎡ 값)
;;;  rtos 결과는 DIMZIN 영향을 받으므로 명령에서 DIMZIN을 0으로 두고 부른다
(defun ed:M2P:calc (old kind cfg / v r p ri rf)
  (setq v (atof (vl-list->string (vl-remove 44 (vl-string->list old))))
        v (if (eq kind 'M2) (/ v ed:M2P:*m2-per-py*) (* v ed:M2P:*m2-per-py*))
        r (rtos v 2 (atoi (ed:c1:cfg-get cfg "dec")))
        p (vl-string-search "." r)
        ri (if p (substr r 1 p) r)
        rf (if p (substr r (+ p 1)) ""))
  ;; 원래 숫자에 천 단위 쉼표가 있으면 결과에도
  (if (vl-string-search "," old) (setq ri (ed:M2P:commas ri)))
  (strcat ri rf)
)

;;; 바뀐 뒤 단위 글자
(defun ed:M2P:new-unit (kind)
  (if (eq kind 'M2) ed:M2P:*unit-py* ed:M2P:*unit-m2*)
)

;;; 보이는 글자가 모두 숫자인가 (숫자만 있는 문자)
(defun ed:M2P:bare-p (v nums / k ok in)
  (setq k 0 ok (and nums T))
  (foreach tk v
    (if (and ok (eq (car tk) 'CH))
      (progn
        (setq in nil)
        (foreach nm nums (if (and (>= k (car nm)) (< k (cadr nm))) (setq in T)))
        (if (not in) (setq ok nil))))
    (setq k (1+ k)))
  ok
)

;;; i 앞쪽으로 공백·서식 코드를 건너뛴 첫 토큰의 번호 / 없으면 nil
(defun ed:M2P:prev (v i / k)
  (setq k (1- i))
  (while (and (>= k 0) (member (car (nth k v)) '(SP CODE)) (not (ed:M2P:sup2-p (nth k v))))
    (setq k (1- k)))
  (if (>= k 0) k)
)

;;; 덧붙인 결과인가: 숫자 바로 앞이 '(' 이고, 그 '(' 바로 앞이 숫자나 단위 끝
;;;  예) 84.92 (25.69평) · 84.92㎡ (25.69평) 의 괄호 안 → 다시 덧붙이지 않음
;;;      공급면적(84.92㎡) 은 '(' 앞이 글자라 해당 없음
(defun ed:M2P:appended-p (v i / a b tk)
  (setq a (ed:M2P:prev v i))
  (if (and a (ed:M2P:ch-p (nth a v) '("(")))
    (progn
      (setq b (ed:M2P:prev v a))
      (if b
        (progn
          (setq tk (nth b v))
          (or (ed:M2P:dig-p v b)
              (ed:M2P:sup2-p tk)
              (ed:M2P:ch-p tk (list (strcase ed:M2P:*unit-m2*) ed:M2P:*unit-py* "\\U+33A1" "\\U+D3C9"
                                    "²" "\\U+00B2" "%%178")))))))
)

;;; 문자 내용 s 를 환산한 문자열. 바꿀 것이 없으면 nil, 숫자만 있는 문자를 덧붙이기로 고르면 BARE
(defun ed:M2P:change (s mt cfg / v nums hits k u out kinds bk mid sp cd nm e2 op)
  (setq v (if mt (ed:M2P:tok-mtext s) (ed:M2P:tok-single s))
        nums (ed:M2P:scan v) hits nil k 0)
  ;; 단위가 붙은 숫자 모으기 → ((숫자 종류 단위끝) ...)  단위 안의 '2'는 숫자로 세지 않음
  (foreach nm nums
    (if (>= (car nm) k)
      (if (setq u (ed:M2P:unit v (cadr nm)))
        (setq hits (cons (list nm (car u) (cadr u)) hits) k (cadr u)))))
  (setq hits (reverse hits) kinds (mapcar 'cadr hits))
  (cond
    ;; 단위가 붙은 숫자가 있음
    (hits
      (if (and (= (ed:c1:cfg-get cfg "mode") "append")
               (or (and (member 'M2 kinds) (member 'PY kinds))
                   (vl-some '(lambda (h) (ed:M2P:appended-p v (car (car h)))) hits)))
        nil   ; ㎡·평이 이미 함께 있거나 덧붙인 괄호가 있음 — 다시 덧붙이지 않음
        (progn
          (setq out "" k 0)
          (foreach h hits
            (setq nm (car h) mid (ed:M2P:sub v (cadr nm) (caddr h)) e2 (caddr h))
            (if (= (ed:c1:cfg-get cfg "mode") "append")
              (progn
                ;; 덧붙이기: 단위 끝까지 그대로 두고 " (환산값단위)" 추가
                ;; 단위가 { } 서식 묶음 안에 있으면 묶음을 닫은 뒤에 덧붙임 (작은 글씨로 붙지 않게)
                (setq op 0)
                (foreach tk mid
                  (cond ((equal tk '(CODE . "{")) (setq op (1+ op)))
                        ((equal tk '(CODE . "}")) (setq op (1- op)))))
                (while (and (> op 0) (equal (nth e2 v) '(CODE . "}")))
                  (setq e2 (1+ e2) op (1- op)))
                (setq out (strcat out (ed:M2P:join (ed:M2P:sub v k e2))
                                  " (" (ed:M2P:calc (caddr nm) (cadr h) cfg)
                                  (ed:M2P:new-unit (cadr h)) ")")))
              ;; 바꾸기: 숫자 → 환산값, 사이 공백 유지, 단위 → 새 단위, 사이 서식 코드는 단위 뒤로 (괄호 짝 유지)
              (progn
                (setq sp "" cd "")
                (foreach tk mid
                  (cond ((eq (car tk) 'SP) (setq sp (strcat sp (cdr tk))))
                        ((and (eq (car tk) 'CODE) (not (ed:M2P:sup2-p tk))) (setq cd (strcat cd (cdr tk))))))
                (setq out (strcat out (ed:M2P:join (ed:M2P:sub v k (car nm)))
                                  (ed:M2P:calc (caddr nm) (cadr h) cfg)
                                  sp (ed:M2P:new-unit (cadr h)) cd))))
            (setq k e2))
          (strcat out (ed:M2P:join (ed:M2P:sub v k (length v)))))))
    ;; 숫자만 있는 문자 + 덧붙이기: 바꾸지 않고 BARE 로 알림 (관리자 결정 — 덧붙이기는 단위가 붙은 숫자에만)
    ((and (= (ed:c1:cfg-get cfg "mode") "append") (ed:M2P:bare-p v nums)) 'BARE)
    ;; 숫자만 있는 문자 + 바꾸기: 설정대로 보고 숫자만 바꿈 (단위 붙이지 않음) 84.92 → 25.69
    ((ed:M2P:bare-p v nums)
      (setq bk (if (= (ed:c1:cfg-get cfg "bare") "py") 'PY 'M2) out "" k 0)
      (foreach nm nums
        (setq out (strcat out (ed:M2P:join (ed:M2P:sub v k (car nm))) (ed:M2P:calc (caddr nm) bk cfg))
              k (cadr nm)))
      (strcat out (ed:M2P:join (ed:M2P:sub v k (length v)))))
    (T nil))
)

;;; ---------- 객체 보조 (ED_TN과 같은 방식) ----------

(defun ed:M2P:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

(defun ed:M2P:mtext-attrib-p (obj)
  (and obj (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list obj)) :vlax-true))
)

(defun ed:M2P:mleader-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)

(defun ed:M2P:picked-p (ss i / info)
  (setq info (car (ssnamex ss i)))
  (and info (= (car info) 1))
)

;;; ---------- 처리 ----------

;;; 객체 1개: 'done / 'none(바꿀 것 없음) / 'bare(숫자만 + 덧붙이기) / 'skip(잠긴 레이어) / 'fail
(defun ed:M2P:apply-one (e owner cfg / obj typ old new mt)
  (setq typ (cdr (assoc 0 (entget e))) obj (ed:M2P:obj e))
  (cond
    ((or (ed:c1:locked-p e) (and owner (ed:c1:locked-p owner))) 'skip)
    ((null obj) 'fail)
    ((and (= typ "MULTILEADER") (not (ed:M2P:mleader-text-p obj))) 'none)
    (T
      (setq old (vl-catch-all-apply 'vla-get-TextString (list obj)))
      (if (or (vl-catch-all-error-p old) (/= (type old) 'STR))
        'fail
        (progn
          (setq mt (or (member typ '("MTEXT" "MULTILEADER"))
                       (and (= typ "ATTRIB") (ed:M2P:mtext-attrib-p obj)))
                new (ed:M2P:change old mt cfg))
          (cond
            ((null new) 'none)
            ((eq new 'BARE) 'bare)
            ((= new old) 'none)
            ((vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list obj new))) 'fail)
            (T
              (if owner (vl-catch-all-apply 'vla-Update (list (ed:M2P:obj owner))))
              'done))))))
)

;;; 건수 더하기: cnt = (처리 건너뜀 실패 바꿀것없음 제외 숫자만덧붙이기)
(defun ed:M2P:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0 0))
          ((eq r 'none) '(0 0 0 1 0 0))
          ((eq r 'bare) '(0 0 0 0 0 1))
          (T '(0 0 0 0 1 0))))
)

(defun ed:M2P:apply-ss (ss cfg / i e cnt atts)
  (setq i 0 cnt (list 0 0 0 0 0 0))
  (repeat (sslength ss)
    (setq e (ssname ss i))
    (if (= (cdr (assoc 0 (entget e))) "INSERT")
      (if (ed:M2P:picked-p ss i)
        (progn
          (setq atts (vl-catch-all-apply 'vlax-invoke (list (ed:M2P:obj e) 'GetAttributes)))
          (if (vl-catch-all-error-p atts) (setq atts nil))
          (foreach a atts
            (setq cnt (ed:M2P:count cnt (ed:M2P:apply-one (vlax-vla-object->ename a) e cfg)))))
        (setq cnt (ed:M2P:count cnt 'out)))
      (setq cnt (ed:M2P:count cnt (ed:M2P:apply-one e nil cfg))))
    (setq i (1+ i)))
  cnt
)

;;; ---------- 설정 ----------
;;; 설정 저장 — 결과(바꾸기/덧붙이기)는 기억하지 않음 (덧붙이기는 드물게 쓰므로 이번 실행에만, 관리자 결정)
(defun ed:M2P:save (cfg)
  (ed:c1:cfg-save "ED_M2P" (ed:c1:cfg-set cfg "mode" "replace"))
)


(defun ed:M2P:mode-label (cfg)
  (if (= (ed:c1:cfg-get cfg "mode") "append") "덧붙이기" "바꾸기")
)

(defun ed:M2P:bare-label (cfg)
  (if (= (ed:c1:cfg-get cfg "bare") "py") "→㎡" "→평")
)

(defun ed:M2P:label (cfg)
  (strcat "결과: " (ed:M2P:mode-label cfg)
          ", 소수 " (ed:c1:cfg-get cfg "dec") "자리"
          ", 단위 없는 숫자: " (ed:M2P:bare-label cfg))
)

(defun ed:M2P:settings (cfg / kw v)
  (initget "R D N")
  (setq kw (getkword "\n설정 [결과(R)/소수 자리(D)/단위 없는 숫자(N)] <결과>: "))
  (cond
    ((= kw "D")
      (initget 4)   ; 음수는 받지 않음
      (setq v (getint (strcat "\n소수 자리 수 (0~6) <" (ed:c1:cfg-get cfg "dec") ">: ")))
      ;; Enter(값 없음)면 지금 설정 그대로
      (if v (setq cfg (ed:c1:cfg-set cfg "dec" (itoa (min v 6))))))
    ((= kw "N")
      (initget "P M")
      (setq v (getkword (strcat "\n단위 없이 숫자만 있는 문자는 [→평(P)/→㎡(M)] <" (ed:M2P:bare-label cfg) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "bare" (if (= v "M") "py" "m2")))))
    (T
      (initget "R A")
      (setq v (getkword (strcat "\n결과 [바꾸기(R)/덧붙이기(A)] <" (ed:M2P:mode-label cfg) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "mode" (if (= v "A") "append" "replace"))))))
  (ed:M2P:save cfg)
  (ed:c1:say (strcat "  " (ed:M2P:label cfg)))
  cfg
)

;;; ---------- 선택 ----------
;;; 선택 질문에 [→평(P)/→㎡(M)/설정(S)/종료(X)]를 함께 보이면서 커서는 선택 상자(□)로 —
;;; entsel(키워드 받음, 객체 선택 커서)로 한 개를 집고, 빈 곳을 누르면 CAD 기본 '객체 선택'으로 넘어감.
;;;  - ssget은 키워드를 받지 않음 (Autodesk initget 도움말의 키워드 지원 함수 목록에 없음)
;;;  - 0.1.2 getpoint: 커서가 십자선 / 0.1.3 grread: 명령창 옵션 클릭 시 명령 종료, 커서 옆 안내 없음 (관리자 시험)
;;;  - entsel은 CAD 기본 입력이라 옵션 클릭·커서 옆 안내·휠 확대가 그대로 동작
;;;  빈 곳 클릭(ERRNO 7) → 기본 객체 선택(창·걸침·여러 개·Shift 빼기). 그 첫 클릭은 창의 시작점이 되지 않음
;;; 결과: 선택 세트 / 키워드 문자열 / NONE(대상 없음) / nil(Enter·오른쪽 클릭)
(defun ed:M2P:pick (cfg done / r ss)
  (setvar "ERRNO" 0)
  (initget "P M S X")
  (setq r (entsel (strcat "\n[ED_M2P] 면적 문자 선택 (단위 없는 숫자 " (ed:M2P:bare-label cfg)
                          (if (= (ed:c1:cfg-get cfg "mode") "append") ", 덧붙이기" "")
                          ") 또는 [→평(P)/→㎡(M)/설정(S)/종료(X)] <" (if done "끝내기" "종료") ">: ")))
  (cond
    ;; 객체를 집음 → 집은 점으로 다시 골라 필터 적용 (블록은 '클릭한 블록'으로 인식됨)
    ((= (type r) 'LIST)
      (setq ss (ssget (cadr r) ed:M2P:*filter*))
      (if ss ss 'NONE))
    ((= (type r) 'STR) r)
    ;; 빈 곳을 누름 → CAD 기본 객체 선택
    ((= (getvar "ERRNO") 7)
      (ed:c1:say "  빈 곳 — 창·걸침으로 선택하세요 (Enter = 처음 질문으로)")
      (setq ss (ssget ed:M2P:*filter*))
      (if ss ss 'NONE))
    (T nil))
)

;;; ---------- 명령 ----------
(defun c:ED_M2P (/ *error* st cfg run ss first cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_M2P] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_M2P" ed:M2P:*defaults*))
  ;; 결과는 실행할 때마다 '바꾸기'로 시작 (예전 판이 저장한 덧붙이기도 무시)
  (setq cfg (ed:c1:cfg-set cfg "mode" "replace"))
  ;; 설정 파일 값이 이상하면 기본값으로
  (if (not (wcmatch (ed:c1:cfg-get cfg "dec") "#")) (setq cfg (ed:c1:cfg-set cfg "dec" "2")))
  (if (> (atoi (ed:c1:cfg-get cfg "dec")) 6) (setq cfg (ed:c1:cfg-set cfg "dec" "6")))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)   ; rtos가 소수 끝의 0을 지우지 않게 (끝나면 원래대로)
  (setq tot (list 0 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_M2P] ㎡·평 변환 — " (ed:M2P:label cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:M2P:*filter*)))
    (if ss (sssetfirst nil nil) (setq ss (ed:M2P:pick cfg (> (car tot) 0))))
    (setq first nil)
    (cond
      ((= (type ss) 'PICKSET)
        (setq cnt (ed:M2P:apply-ss ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 바꿀 것 없음 " (itoa (nth 3 cnt))) "")
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) "")))
        (if (> (nth 4 cnt) 0)
          (ed:c1:say (strcat "  창 선택에 걸린 블록 " (itoa (nth 4 cnt))
                             "개는 제외했습니다 (속성은 블록을 하나씩 클릭)")))
        (if (> (nth 5 cnt) 0)
          (ed:c1:say (strcat "  숫자만 있는 문자 " (itoa (nth 5 cnt))
                             "개는 그대로 — 덧붙이기는 단위(㎡·평)가 붙은 숫자에만 됩니다."
                             " 숫자만 있는 문자는 설정 S → 결과(R) → 바꾸기(R)로 바꾸세요."))))
      ((eq ss 'NONE) (ed:c1:say "  선택된 면적 문자가 없습니다."))
      ((member ss '("P" "M"))
        (setq cfg (ed:c1:cfg-set cfg "bare" (if (= ss "M") "py" "m2")))
        (ed:M2P:save cfg)
        (ed:c1:say (strcat "  단위 없는 숫자 " (ed:M2P:bare-label cfg))))
      ((= ss "S") (setq cfg (ed:M2P:settings cfg)))
      (T (setq run nil))))
  (ed:c1:report "ED_M2P" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] ㎡·평 변환 로드 완료 — 명령: ED_M2P")
(princ)
