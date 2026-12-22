;;;@ID        ED_CKS
;;;@이름      도곽축척 조회
;;;@분류      Sheet
;;;@명령      ED_CKS
;;;@유형      A
;;;@버전      0.1.6
;;;@기준버전  0.1.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-09)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.2 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-09 리본·풀다운 버튼과 아이콘·단축키·축척 결과, 동작 같음) / 0.1.1 머리말 주석만 - 개발 메모 줄(도곽 등록 읽기)을 사용설명서에 실리지 않게 한 줄로 고쳐 씀 (동작 같음) / 0.1.0 최초 작성 - 도곽을 선택하면 A1·A3·A4 용지에 꽉 맞춰 출력할 때의 축척을 명령창에 보임 (도면은 고치지 않음, 관리자 2026-12-09)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 도곽을 선택하면 그 도곽을 A1·A3·A4 용지에 꽉 맞춰 출력할 때의 축척을 명령창에 보입니다.
;;; 사용법 : ED_CKS → 도곽 선택 → 결과 → 다음 도곽 선택 … 빈 Enter = 끝. 미리 선택해 두면 그 도곽들만 보이고 끝. 설정 없음
;;; 도곽 크기 : 도곽 등록(ED_SR)에 등록한 도곽(블록·기준 문자)은 등록한 용지 영역 크기 (켬·끔 모두)
;;;          등록하지 않은 블록·폴리선은 객체 외곽 크기 (사각 폴리선은 돌아가 있어도 두 변 길이)
;;;          등록하지 않은 블록은 회전이 0·90·180·270° 일 때만 (외곽 상자로 재므로)
;;; 축척   : 도곽 크기 ÷ 용지 크기 — 긴 변은 긴 변끼리, 짧은 변은 짧은 변끼리 나누어 큰 쪽 (용지에 다 들어가는 축척)
;;;          용지 A1 841×594 · A3 420×297 · A4 297×210 (mm, 여백 없이 꽉 맞춤). 10 이상은 정수로 반올림 (84100 ÷ 420 = 200.2 → 1/200)
;;;          도곽 가로·세로 비율이 용지와 1% 넘게 다르면 어느 변이 맞춰지는지 함께 보임
;;;          배치 공간 도곽은 도곽 자체의 출력 배율 (도면 축척은 뷰포트 축척을 곱해야 함)을 안내
;;; 되돌리기: 도면을 고치지 않습니다.
;;;
;;; [도곽 등록 읽기]는 도곽 공통 SH 0.2.2 의 ED_SHEET.txt 줄 모양(reg1~reg8)을 읽기만 함 (저장하지 않음) - SH 줄 모양을 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CKS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CKS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 조회할 용지 (이름 긴 변 짧은 변, mm) — 이 순서로 보임
(setq ed:CKS:*papers* '(("A1" 841.0 594.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))
;;; 축척 분모가 이 값 이상이면 정수로 반올림, 작으면 소수 한 자리 (1/2.8)
(setq ed:CKS:*intmin* 10.0)
;;; 긴 변·짧은 변으로 나눈 값이 이 비율보다 더 다르면 어느 변이 맞춰지는지 함께 보임 (1%)
(setq ed:CKS:*ratiotol* 0.01)
;;; 도곽 등록 파일 (도곽 공통 SH 가 씀 — 이 기능은 읽기만), 등록 줄 수
(setq ed:CKS:*sheet* "ED_SHEET")
(setq ed:CKS:*shprev* "ED_SHEET_prev")
(setq ed:CKS:*shmax* 8)
(setq ed:CKS:*eps* 1e-9)
;;; 이번 실행의 조회 결과 (자동 시험이 읽음): ((설명 가로 세로 ((용지 분모 맞춘변 비율다름) …)) …)
(setq ed:CKS:*last* nil)

;;; ---------- 작은 도구 ----------
(defun ed:CKS:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:CKS:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (소수 dec 자리까지, 끝 0 지움, 앞 0 붙임 — DIMZIN 영향 없음)
(defun ed:CKS:nstr (x dec / s)
  (setq s (rtos x 2 dec))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; "x1,y1,x2,y2" → (가로 세로) / nil
(defun ed:CKS:rect-wh (s / v w h)
  (setq v (mapcar 'ed:CKS:num (ed:CKS:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (progn
      (setq w (abs (- (caddr v) (car v))) h (abs (- (cadddr v) (cadr v))))
      (if (and (> w ed:CKS:*eps*) (> h ed:CKS:*eps*)) (list w h))))
)

;;; ---------- 문자 내용 (서식 제거 — 도곽 공통 SH 와 같은 읽기) ----------
(defun ed:CKS:hex (hx / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen hx))
    (setq c (strcase (substr hx i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:CKS:pct (s / i out c3)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (if (= (substr s i 2) "%%")
      (progn
        (setq c3 (strcase (substr s (+ i 2) 1)))
        (cond ((member c3 '("U" "O" "K")) (setq i (+ i 3)))
              ((= c3 "D") (setq out (strcat out "°") i (+ i 3)))
              ((= c3 "P") (setq out (strcat out "±") i (+ i 3)))
              ((= c3 "C") (setq out (strcat out "Ø") i (+ i 3)))
              ((= c3 "%") (setq out (strcat out "%") i (+ i 3)))
              (T (setq out (strcat out "%%") i (+ i 2)))))
      (setq out (strcat out (substr s i 1)) i (1+ i))))
  out
)
;;; MTEXT 서식 코드 제거: \P·\~ → 공백, \S 쌓기 → a/b, \A1; \H..; \f..; \C..; 등 지움, { } 지움, \\ \{ \} → 글자
(defun ed:CKS:mclean (s / out i n c d k)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "\\") (< i n))
        (setq d (substr s (1+ i) 1) i (+ i 2))
        (cond
          ((member d '("P" "~")) (setq out (strcat out " ")))
          ((member d '("\\" "{" "}")) (setq out (strcat out d)))
          ((= d "S")
            (setq k (vl-string-search ";" s (1- i)))
            (if k (setq out (strcat out (vl-string-translate "^#" "//" (substr s i (- (1+ k) i)))) i (+ k 2))))
          ((wcmatch d "[ACcfFHQTWpa]")
            (setq k (vl-string-search ";" s (1- i)))
            (setq i (if k (+ k 2) (1+ n))))
          ((wcmatch d "[LlOoKkNX]") nil)
          ((and (= d "U") (= (substr s i 1) "+"))
            (setq out (strcat out (chr (ed:CKS:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 문자 객체 → 읽는 값 (서식·%% 기호 지움, 앞뒤 빈칸 지움)
(defun ed:CKS:text-val (e / ed s)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (setq s (ed:CKS:mclean (vla-get-TextString (vlax-ename->vla-object e))))
    (setq s (cdr (assoc 1 ed))))
  (vl-string-trim " " (ed:CKS:pct s))
)

;;; ---------- [도곽 등록 읽기] ED_SHEET.txt (도곽 공통 SH 0.2.2 줄 모양, 읽기만) ----------
;;; 등록 한 줄 (종류|이름|기준축척|용지영역|켬|칸들[|…]) → (종류 이름 용지가로 용지세로 기준문자높이) / nil
;;;  SH 의 reg-parse 와 같은 조건으로 받음: 종류 B·T, 이름 있음, 기준축척 > 0, 용지 영역 4개 숫자
(defun ed:CKS:reg-parse (s / f wh h0 kv)
  (setq f (ed:CKS:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:CKS:num (nth 2 f)) (> (ed:CKS:num (nth 2 f)) 0) (setq wh (ed:CKS:rect-wh (nth 3 f))))
    (progn
      (foreach x (ed:CKS:split (nth 5 f) ";")
        (if (and (setq kv (vl-string-search "=" x)) (= (substr x 1 kv) "h0"))
          (setq h0 (ed:CKS:num (substr x (+ kv 2))))))
      (list (nth 0 f) (nth 1 f) (car wh) (cadr wh) h0)))
)
;;; 등록 목록 (켬·끔 모두). ED_SHEET.txt 가 없으면 직전 저장본을 읽기만 함 (되살리기는 SH 기능이 함)
;;;  같은 도곽(종류·이름)이 여러 줄이면 뒤의 것 — SH 와 같음
(defun ed:CKS:regs (/ id def cfg i g out)
  (setq id (if (or (findfile (ed:c1:cfg-file ed:CKS:*sheet*)) (not (findfile (ed:c1:cfg-file ed:CKS:*shprev*))))
             ed:CKS:*sheet*
             ed:CKS:*shprev*)
        i 1)
  (repeat ed:CKS:*shmax* (setq def (cons (cons (strcat "reg" (itoa i)) "") def) i (1+ i)))
  (setq cfg (ed:c1:cfg-load id def) i 1)
  (repeat ed:CKS:*shmax*
    (if (setq g (ed:CKS:reg-parse (ed:c1:cfg-get cfg (strcat "reg" (itoa i)))))
      (setq out (append (vl-remove-if '(lambda (x) (and (= (car x) (car g)) (= (strcase (cadr x)) (strcase (cadr g))))) out)
                        (list g))))
    (setq i (1+ i)))
  out
)

;;; ---------- 도곽 크기 ----------
;;; 블록 이름 (동적 블록은 원래 이름)
(defun ed:CKS:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
;;; 회전이 0·90·180·270° 인가
(defun ed:CKS:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)
;;; 객체 외곽 상자 → (가로 세로) / nil
(defun ed:CKS:bbox-wh (e / o r mn mx w h)
  (setq o (vlax-ename->vla-object e) r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
            w (- (car mx) (car mn)) h (- (cadr mx) (cadr mn)))
      (if (and (> w ed:CKS:*eps*) (> h ed:CKS:*eps*)) (list w h))))
)
;;; 닫힌 사각 폴리선 (꼭짓점 4개 + 닫힘, 또는 끝점이 첫 점과 같은 5개 · 곡선 없음 · 직각 · 마주 보는 변 같음) → (두 변 길이) / nil
;;;  돌아가 있어도 변 길이로 잼
(defun ed:CKS:pl-rect (ed / pts a b c d l1 l2 l3 l4 tol)
  (foreach x ed (if (= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts))))
  (setq pts (reverse pts))
  (cond
    ((and (= (length pts) 5) (equal (car pts) (last pts) 1e-6)) (setq pts (reverse (cdr (reverse pts)))))
    ((/= 1 (logand 1 (cond ((cdr (assoc 70 ed))) (0)))) (setq pts nil)))
  (if (and (= (length pts) 4)
           (not (vl-some '(lambda (x) (and (= (car x) 42) (> (abs (cdr x)) 1e-9))) ed)))
    (progn
      (setq a (nth 0 pts) b (nth 1 pts) c (nth 2 pts) d (nth 3 pts)
            l1 (distance a b) l2 (distance b c) l3 (distance c d) l4 (distance d a)
            tol (* 1e-6 (max l1 l2 1.0)))
      (if (and (> l1 tol) (> l2 tol) (equal l1 l3 tol) (equal l2 l4 tol)
               (< (abs (+ (* (- (car b) (car a)) (- (car c) (car b))) (* (- (cadr b) (cadr a)) (- (cadr c) (cadr b)))))
                  (* 1e-6 l1 l2)))
        (list l1 l2))))
)
;;; 객체 e → (설명 가로 세로) / 문자열 (도곽으로 쓸 수 없는 까닭)
;;;  등록 도곽: 등록 용지 영역 × 블록 X·Y 축척 (기준 문자는 문자 높이 ÷ 등록 기준 높이). 회전은 크기에 상관없음
(defun ed:CKS:size (e regs / ed ty g h sx sy wh nm)
  (setq ed (entget e) ty (cdr (assoc 0 ed)))
  (cond
    ((= ty "INSERT")
      (setq nm (ed:CKS:bname e)
            sx (abs (cond ((cdr (assoc 41 ed))) (1.0))) sy (abs (cond ((cdr (assoc 42 ed))) (1.0))))
      (foreach x regs (if (and (null g) (= (car x) "B") (= (strcase (cadr x)) (strcase nm))) (setq g x)))
      (cond
        (g (list (strcat "등록 도곽 [" (cadr g) "] 용지 영역") (* (caddr g) sx) (* (cadddr g) sy)))
        ((not (ed:CKS:rot-ok (cond ((cdr (assoc 50 ed))) (0.0))))
          (strcat "등록하지 않은 블록 [" nm "] 이 0·90·180·270° 가 아닌 각도로 돌아가 있어 크기를 잴 수 없습니다"
                  " - 도곽 등록(ED_SR)에서 등록하면 조회됩니다."))
        ((setq wh (ed:CKS:bbox-wh e)) (list (strcat "등록하지 않은 블록 [" nm "] 외곽") (car wh) (cadr wh)))
        (T (strcat "블록 [" nm "] 의 크기를 잴 수 없습니다."))))
    ((wcmatch ty "TEXT,MTEXT")
      (setq h (cdr (assoc 40 ed)) nm (ed:CKS:text-val e))
      (foreach x regs
        (if (and (null g) (= (car x) "T") (= (cadr x) nm) (nth 4 x) (> (nth 4 x) 0)) (setq g x)))
      (if (and g h (> h 0))
        (progn
          (setq sx (/ h (nth 4 g)))
          (list (strcat "등록 도곽 [기준 문자 " (cadr g) "] 용지 영역") (* (caddr g) sx) (* (cadddr g) sx)))
        "등록된 기준 문자가 아닙니다 (문자로 정한 도곽은 도곽 등록 ED_SR 에서 등록한 것만 조회됩니다)."))
    ((wcmatch ty "LWPOLYLINE,POLYLINE")
      (cond
        ((and (= ty "LWPOLYLINE") (setq wh (ed:CKS:pl-rect ed))) (list "사각 폴리선" (car wh) (cadr wh)))
        ((setq wh (ed:CKS:bbox-wh e)) (list "폴리선 외곽" (car wh) (cadr wh)))
        (T "폴리선의 크기를 잴 수 없습니다.")))
    (T "도곽 블록·기준 문자·폴리선이 아닙니다."))
)

;;; ---------- 축척 ----------
;;; 도곽 가로 w 세로 h → ((용지 분모 맞춘변 비율다름) …)
;;;  분모 = 긴 변 ÷ 용지 긴 변, 짧은 변 ÷ 용지 짧은 변 중 큰 값 (용지에 다 들어가는 축척)
;;;  맞춘변 = 그 큰 값을 낸 변 ("긴 변" / "짧은 변"), 비율다름 = 두 값이 *ratiotol* 넘게 다름
(defun ed:CKS:calc (w h / lo sh rl rs)
  (setq lo (max w h) sh (min w h))
  (mapcar '(lambda (p)
             (setq rl (/ lo (cadr p)) rs (/ sh (caddr p)))
             (list (car p) (max rl rs) (if (>= rl rs) "긴 변" "짧은 변")
                   (> (abs (- (/ (max rl rs) (min rl rs)) 1.0)) ed:CKS:*ratiotol*)))
          ed:CKS:*papers*)
)
;;; 분모 → "1/200" (10 이상 정수 반올림, 그 아래 소수 한 자리)
(defun ed:CKS:fmt (d) (strcat "1/" (ed:CKS:nstr d (if (>= d ed:CKS:*intmin*) 0 1))))
;;; 용지 이름 → "A3 (420×297)"
(defun ed:CKS:pname (nm / p)
  (setq p (assoc nm ed:CKS:*papers*))
  (strcat nm " (" (ed:CKS:nstr (cadr p) 1) "×" (ed:CKS:nstr (caddr p) 1) ")")
)

;;; 객체 e 조회 → 명령창에 보이고 *last* 에 더함. 도곽이면 T
;;;  quiet = 도곽이 아닐 때 까닭을 보이지 않음 (미리 선택한 여러 객체)
(defun ed:CKS:show (e regs quiet / r rs sp)
  (setq r (ed:CKS:size e regs))
  (cond
    ((= (type r) 'STR) (if (not quiet) (ed:c1:say (strcat "  → " r))) nil)
    (T
      (setq rs (ed:CKS:calc (cadr r) (caddr r)) sp (cdr (assoc 410 (entget e))))
      (ed:c1:say (strcat "  " (car r) " - 긴 변 " (ed:CKS:nstr (max (cadr r) (caddr r)) 1)
                         " × 짧은 변 " (ed:CKS:nstr (min (cadr r) (caddr r)) 1)))
      (foreach x rs
        (ed:c1:say (strcat "    " (ed:CKS:pname (car x)) "  " (ed:CKS:fmt (cadr x))
                           (if (cadddr x) (strcat "   (" (caddr x) " 맞춤 - 도곽 비율이 용지와 다름)") ""))))
      (if (and sp (/= (strcase sp) "MODEL"))
        (ed:c1:say "    ※ 배치 공간 도곽 - 도곽 자체를 출력하는 배율입니다 (도면 축척은 뷰포트 축척을 곱해서 보세요)."))
      (setq ed:CKS:*last* (append ed:CKS:*last* (list (list (car r) (cadr r) (caddr r) rs))))
      T))
)

;;; ---------- 명령 ----------
(defun c:ED_CKS (/ *error* st regs ss i es n nx go)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CKS] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq regs (ed:CKS:regs) n 0 nx 0 ed:CKS:*last* nil)
  (ed:c1:say "[ED_CKS] 도곽축척 조회 - A1·A3·A4 용지에 꽉 맞춰 출력할 때의 축척 (도면은 고치지 않음)")
  (if (setq ss (ssget "_I"))
    ;; 미리 선택한 객체: 그 안의 도곽만 보이고 끝
    (progn
      (sssetfirst nil nil)
      (setq i 0)
      (repeat (sslength ss)
        (if (ed:CKS:show (ssname ss i) regs (> (sslength ss) 1)) (setq n (1+ n)) (setq nx (1+ nx)))
        (setq i (1+ i)))
      (if (and (> nx 0) (> (sslength ss) 1)) (ed:c1:say (strcat "  도곽이 아닌 객체 " (itoa nx) "개는 건너뜀"))))
    ;; 하나씩 선택: 빈 곳 = 다시 물음, 빈 Enter = 끝
    (progn
      (setq go T)
      (while go
        (setvar "ERRNO" 0)
        (setq es (entsel "\n축척을 조회할 도곽 선택 (도곽 블록·기준 문자·사각 폴리선) <끝>: "))
        (cond
          (es (if (ed:CKS:show (car es) regs nil) (setq n (1+ n))))
          ((= (getvar "ERRNO") 7) (ed:c1:say "  → 선택한 것이 없습니다. 도곽을 선택하세요."))
          (T (setq go nil))))))
  (ed:c1:say (strcat "[ED_CKS] 조회한 도곽 " (itoa n) "개"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 도곽축척 조회 로드 완료 — 명령: ED_CKS")
(princ)
