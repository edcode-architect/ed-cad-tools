;;;@ID        ED_TE
;;;@이름      문자 차례로 고치기
;;;@분류      Text
;;;@명령      ED_TE
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 기능 이름만 바꿈 - '연속 문자 수정' → '문자 차례로 고치기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 ESC 때 ZOOM 문구 표시·점선 남음 수정 — 확대했을 때만 화면 복원(CMDECHO 0 상태), 점선 끄기. 0.1.1: *error* 안 command 오류 수정
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 문자들을 정해진 순서대로 하나씩 확대해 보여 주고, 명령창에서 새 내용을 받습니다.
;;; 사용법 : ED_TE → 문자 선택 (미리 골라 두어도 됨) → [1/12] 새 내용 <지금 내용>:
;;;          → 입력 + Enter = 바꿈 / 빈 Enter = 그대로 → 다음 문자 … → 끝나면 원래 화면으로
;;;          다 고친 뒤 빈 상태 Enter = 끝. 고치기 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;;          중간에 ESC = 거기서 끝 (이미 고친 것은 남음, 화면은 원래대로)
;;; 순서   : 행 순서(기본) — 위 줄부터, 줄 안에서는 왼쪽 → 오른쪽 / 열 순서 — 왼쪽 열부터 위 → 아래
;;; 설정   : 순서(O), 확대(Z, 기본 켬 — 문자 높이의 20배 화면). 둘 다 기억
;;; 주의   : MTEXT는 지금 내용을 서식 없이 보여 줍니다(줄바꿈 = " / "). 새 내용을 넣으면 문자 안의
;;;          부분 서식은 사라집니다. 새 내용에 \P 를 넣으면 MTEXT 줄바꿈이 됩니다.
;;;          명령창 입력은 한 줄이며, 스페이스는 글자로 들어갑니다 (Enter로만 끝남).
;;; 대상   : TEXT, MTEXT, 다중지시선 문자 (블록 속성은 대상 아님)
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TE: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TE — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  order : row = 행 순서 / col = 열 순서,  zoom : on / off,  zh : 확대 화면 높이 = 문자 높이 × 이 값
(setq ed:TE:*defaults* '(("order" . "row") ("zoom" . "on")))
(setq ed:TE:*zh* 20.0)

;;; 지금 점선 표시 중인 문자 (ESC 때 표시를 끄기 위해 — *error*에서 보이도록 전역)
(setq ed:TE:*hl* nil)

(setq ed:TE:*filter* '((0 . "TEXT,MTEXT,MULTILEADER")))
;;; ---------- 글자 나누기 (ED_TN에서 복사, 접두사만 바꿈) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:TE:tok-single (s / out i n c len)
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
(defun ed:TE:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:TE:tok-mtext (s / out i n c d len kind)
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
            (setq kind 'CODE len (ed:TE:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:TE:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)


;;; ---------- 문자 보조 (ED_TAB 방식) ----------
(defun ed:TE:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 회전·뒤집힘 없이 바로 놓인 문자인가
(defun ed:TE:flat-p (e / ed r z)
  (setq ed (entget e)
        r (vl-catch-all-apply 'vla-get-Rotation (list (ed:TE:obj e)))
        z (cdr (assoc 210 ed)))
  (and (numberp r)
       (or (< (abs r) 1e-6) (< (abs (- r (* 2 pi))) 1e-6))
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (= (cdr (assoc 0 ed)) "MTEXT") (= 0 (cond ((cdr (assoc 71 ed))) (0)))))
)

;;; 문자 외곽 (xmin ymin xmax ymax), WCS. 회전 없는 문자만 부름
;;;  TEXT : 그룹 10 + textbox / MTEXT: 붙임점(10) + 붙임 위치(71) + 실제 글자 폭(42)·높이(43)
(defun ed:TE:ext (e / ed p tb a col row w h l top)
  (setq ed (entget e) p (cdr (assoc 10 ed)))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (progn
      (setq a (cdr (assoc 71 ed)) col (rem (1- a) 3) row (/ (1- a) 3)
            w (cond ((cdr (assoc 42 ed))) (0.0)) h (cond ((cdr (assoc 43 ed))) (0.0))
            l (- (car p) (* w col 0.5)) top (+ (cadr p) (* h row 0.5)))
      (list l (- top h) (+ l w) top))
    (progn
      (setq tb (textbox ed))
      (list (+ (car p) (car (car tb))) (+ (cadr p) (cadr (car tb)))
            (+ (car p) (car (cadr tb))) (+ (cadr p) (cadr (cadr tb))))))
)

;;; ---------- 문자 정보 ----------
;;; (ename 외곽 높이) — 다중지시선·회전 문자는 외곽 상자로 근사
(defun ed:TE:info (e / ed typ o mn mx ex h)
  (setq ed (entget e) typ (cdr (assoc 0 ed)) o (ed:TE:obj e))
  (if (and (member typ '("TEXT" "MTEXT")) (ed:TE:flat-p e))
    (setq ex (ed:TE:ext e))
    (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx))))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq ex (list (car mn) (cadr mn) (car mx) (cadr mx))))
      (setq ex (list 0.0 0.0 0.0 0.0))))
  (setq h (if (= typ "MULTILEADER")
            (vl-catch-all-apply 'vla-get-TextHeight (list o))
            (cdr (assoc 40 ed))))
  (if (not (numberp h)) (setq h (- (nth 3 ex) (nth 1 ex))))
  (list e ex (max h 1e-6))
)

;;; 정렬: 행 = 가운데 높이가 비슷하면(작은 쪽 높이의 절반 이내) 같은 줄, 줄 안은 왼쪽부터
;;;       열 = 왼쪽 끝이 비슷하면 같은 열, 열 안은 위부터
(defun ed:TE:sort (items order / key1 key2 tol out row cur)
  (if (= order "col")
    (setq key1 '(lambda (it) (car (cadr it)))
          key2 '(lambda (it) (- (/ (+ (nth 1 (cadr it)) (nth 3 (cadr it))) 2.0))))
    (setq key1 '(lambda (it) (- (/ (+ (nth 1 (cadr it)) (nth 3 (cadr it))) 2.0)))
          key2 '(lambda (it) (car (cadr it)))))
  (setq items (vl-sort items '(lambda (a b) (< (apply key1 (list a)) (apply key1 (list b)))))
        out nil row nil)
  (foreach it items
    (if (and row
             (<= (abs (- (apply key1 (list it)) (apply key1 (list (car row)))))
                 (* 0.5 (min (caddr it) (caddr (car row))))))
      (setq row (append row (list it)))
      (progn
        (if row (setq out (append out (vl-sort row '(lambda (a b) (< (apply key2 (list a)) (apply key2 (list b))))))))
        (setq row (list it)))))
  (if row (setq out (append out (vl-sort row '(lambda (a b) (< (apply key2 (list a)) (apply key2 (list b))))))))
  out
)

;;; 지금 내용 보이기용 (MTEXT 서식 코드 빼고, 줄바꿈 = " / ")
(defun ed:TE:plain (s mt / out)
  (if mt
    (progn
      (setq out "")
      (foreach tk (ed:TE:tok-mtext s)
        (cond ((eq (car tk) 'BR) (setq out (strcat out " / ")))
              ((eq (car tk) 'CODE))
              ((member (cdr tk) '("\\\\" "\\{" "\\}")) (setq out (strcat out (substr (cdr tk) 2))))
              ((= (cdr tk) "\\~") (setq out (strcat out " ")))
              (T (setq out (strcat out (cdr tk))))))
      out)
    s)
)

;;; ---------- 연속 수정 ----------
;;; 결과: (바꿈 잠김 실패 그대로)
(defun ed:TE:edit (ss cfg / i e lst items n k it o typ old new skip fail done keep ex c)
  (setq i 0 lst nil skip 0 fail 0 done 0 keep 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (if (ed:c1:locked-p e)
      (setq skip (1+ skip))
      (setq lst (cons (ed:TE:info e) lst))))
  (setq items (ed:TE:sort lst (ed:c1:cfg-get cfg "order")) n (length items) k 0)
  (foreach it items
    (setq e (car it) k (1+ k) o (ed:TE:obj e) typ (cdr (assoc 0 (entget e)))
          old (vl-catch-all-apply 'vla-get-TextString (list o)))
    (if (or (vl-catch-all-error-p old) (/= (type old) 'STR))
      (setq fail (1+ fail))
      (progn
        (setq ex (cadr it)
              c (list (/ (+ (nth 0 ex) (nth 2 ex)) 2.0) (/ (+ (nth 1 ex) (nth 3 ex)) 2.0) 0.0))
        ;; [호환 구역] 화면 확대 — LT 기본 명령 ZOOM
        (if (= (ed:c1:cfg-get cfg "zoom") "on")
          (command "_.ZOOM" "_C" (trans c 0 1) (* (caddr it) ed:TE:*zh*)))
        (setq ed:TE:*hl* e)
        (redraw e 3)
        (setq new (getstring T (strcat "\n[" (itoa k) "/" (itoa n) "] 새 내용 <"
                                       (ed:TE:plain old (/= typ "TEXT")) ">: ")))
        (redraw e 4)
        (setq ed:TE:*hl* nil)
        (cond
          ((= new "") (setq keep (1+ keep)))
          ((vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list o new)))
            (setq fail (1+ fail)))
          (T (setq done (1+ done)))))))
  (list done skip fail keep)
)

;;; 화면 저장·복원 (확대 전 화면으로 되돌리기)
(defun ed:TE:view-save () (list (getvar "VIEWCTR") (getvar "VIEWSIZE")))
(defun ed:TE:view-back (v)
  (if v (command "_.ZOOM" "_C" (car v) (cadr v)))
  nil
)

;;; 오류·ESC 처리 중 화면 복원 — *error* 안에서는 command를 쓸 수 없음 (0.1.0 결함)
;;;  확대한 경우에만, 화면이 실제로 바뀌었을 때만. ed:c1:end 전에 불러 CMDECHO 0 상태로 (0.1.1에서 ZOOM 문구가 보이던 문제)
;;;  command-s 를 먼저 쓰고, 안 되면 ActiveX ZoomCenter (둘 다 실패해도 오류 없이 넘어감)
(defun ed:TE:view-back-err (v / r)
  (if (and v (not (and (equal (car v) (getvar "VIEWCTR") 1e-9) (equal (cadr v) (getvar "VIEWSIZE") 1e-9))))
    (progn
      (setq r (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ZOOM" "_C" (car v) (cadr v)))))
      (if (vl-catch-all-error-p r)
        (vl-catch-all-apply 'vla-ZoomCenter
          (list (vlax-get-acad-object) (vlax-3d-point (trans (car v) 1 0)) (cadr v))))))
  nil
)

;;; ---------- 설정 ----------
(defun ed:TE:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_TE" ed:TE:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "order") '("row" "col"))) (setq cfg (ed:c1:cfg-set cfg "order" "row")))
  (if (not (member (ed:c1:cfg-get cfg "zoom") '("on" "off"))) (setq cfg (ed:c1:cfg-set cfg "zoom" "on")))
  cfg
)

(defun ed:TE:key (cfg)
  (strcat (if (= (ed:c1:cfg-get cfg "order") "col") "열 순서: 왼쪽 열부터 위→아래" "행 순서: 위 줄부터 왼→오른")
          ", 확대 " (if (= (ed:c1:cfg-get cfg "zoom") "off") "끔" "켬"))
)

(defun ed:TE:settings (cfg / kw v)
  (initget "O Z")
  (setq kw (getkword "\n설정 [순서(O)/확대(Z)] <순서>: "))
  (if (= kw "Z")
    (progn
      (initget "N F")
      (setq v (getkword (strcat "\n확대 [켬(N)/끔(F)] <" (if (= (ed:c1:cfg-get cfg "zoom") "off") "끔" "켬") ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "zoom" (if (= v "F") "off" "on")))))
    (progn
      (initget "R C")
      (setq v (getkword (strcat "\n순서 [행 순서(R)/열 순서(C)] <"
                                (if (= (ed:c1:cfg-get cfg "order") "col") "열 순서" "행 순서") ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "order" (if (= v "C") "col" "row"))))))
  (ed:c1:cfg-save "ED_TE" cfg)
  (ed:c1:say (strcat "  " (ed:TE:key cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TE (/ *error* st cfg run ss first kw cnt tot vw)
  (defun *error* (msg)
    ;; 점선 표시 끄기 → 화면 복원(command-s, CMDECHO 0인 동안) → 되돌리기 묶음 닫기·변수 복원
    (if ed:TE:*hl* (vl-catch-all-apply 'redraw (list ed:TE:*hl* 4)))
    (setq ed:TE:*hl* nil)
    (setq vw (ed:TE:view-back-err vw))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TE] 오류: " msg)))
    (princ))
  (setq cfg (ed:TE:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TE] 문자 차례로 고치기 — " (ed:TE:key cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:TE:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TE] 고칠 문자 선택 (" (ed:TE:key cfg) ") (빈 상태 Enter = "
                           (if (> (+ (car tot) (nth 3 tot)) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TE:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq vw (if (= (ed:c1:cfg-get cfg "zoom") "on") (ed:TE:view-save))
              cnt (ed:TE:edit ss cfg)
              vw (ed:TE:view-back vw)
              tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car cnt)) ", 그대로 " (itoa (nth 3 cnt))
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) ""))))
      ((> (+ (car tot) (nth 3 tot)) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TE:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TE" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 차례로 고치기 로드 완료 — 명령: ED_TE")
(princ)
