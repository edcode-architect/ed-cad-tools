;;;@ID        ED_TBX
;;;@이름      문자 테두리 작성
;;;@분류      Text
;;;@명령      ED_TBX
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-28)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 기능 이름만 바꿈 - '문자 박스 그리기' → '문자 테두리 작성' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 같은 높이 문자는 같은 크기 도형(진행 폭·문자 높이를 문자 높이×0.5 단위로 올림), 타원·마름모 높이1:너비2 최소
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 문자마다 둘레에 도형(직사각형·원·트랙·정삼각형·정육각형·타원·마름모)을 그립니다.
;;; 사용법 : ED_TBX → 문자 선택 (미리 골라 두어도 됨) → 문자마다 도형 → 계속 선택 …
;;;          그린 뒤 빈 상태 Enter = 끝. 그리기 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 크기   : 문자 폭·높이 + 여백(문자 높이 × 배수, 기본 0.5). 원·정다각형은 문자 상자를 감싸는 원에 맞춤
;;;          폭·높이는 글자 모양(잉크)이 아닌 글자 진행 폭·문자 높이를 쓰고 문자 높이의 0.5배 단위로 올림
;;;          → 같은 높이·비슷한 길이의 문자는 같은 크기 도형 (101, 102, 205 …)
;;;          타원·마름모는 높이 1 : 너비 2 이상 (글자가 길어 더 넓으면 그대로)
;;; 레이어 : 지정 레이어(기본 SYM, 도면에 없으면 만듦). "." = 현재 레이어
;;; 설정   : 도형(T)·여백(G)·레이어(L) — 모두 기억, 선택 질문에 항상 보임
;;; 대상   : TEXT, MTEXT (문자는 고치지 않음 — 잠긴 레이어 문자에도 그림). 회전된 문자는 건너뜀
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TBX: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TBX — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  shape : 도형 코드 / mul : 여백 = 문자 높이 × 이 값 / lay : 지정 레이어 (빈 값 = 현재 레이어)
(setq ed:TBX:*defaults* '(("shape" . "rect") ("mul" . "0.5") ("lay" . "SYM")))

(setq ed:TBX:*filter* '((0 . "TEXT,MTEXT")))

;;; ---------- 문자 보조 (ED_TAB 방식) ----------
(defun ed:TBX:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 회전·뒤집힘 없이 바로 놓인 문자인가
(defun ed:TBX:flat-p (e / ed r z)
  (setq ed (entget e)
        r (vl-catch-all-apply 'vla-get-Rotation (list (ed:TBX:obj e)))
        z (cdr (assoc 210 ed)))
  (and (numberp r)
       (or (< (abs r) 1e-6) (< (abs (- r (* 2 pi))) 1e-6))
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (= (cdr (assoc 0 ed)) "MTEXT") (= 0 (cond ((cdr (assoc 71 ed))) (0)))))
)

;;; 문자 외곽 (xmin ymin xmax ymax), WCS. 회전 없는 문자만 부름
;;;  TEXT : 그룹 10 + textbox / MTEXT: 붙임점(10) + 붙임 위치(71) + 실제 글자 폭(42)·높이(43)
(defun ed:TBX:ext (e / ed p tb a col row w h l top)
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

;;; ---------- 도형 (ED_TBX·ED_TBN 공용, 고칠 때는 두 파일 함께) ----------
;;; 도형 이름표: (코드 키워드 이름)
(setq ed:TBX:*shapes*
  '(("rect" "R" "직사각형") ("circle" "C" "원") ("track" "K" "트랙(양끝 둥근 사각)")
    ("tri" "T" "정삼각형") ("hex" "H" "정육각형") ("ellipse" "E" "타원") ("diamond" "D" "마름모")))

;;; 같은 높이 문자는 같은 크기 도형이 되도록 — 폭·높이를 단위(문자 높이 × 0.5)로 올림
(setq ed:TBX:*snap* 0.5)
(defun ed:TBX:snap (v u / q n)
  (setq q (/ v u) n (fix q))
  (if (> (- q n) 1e-6) (setq n (1+ n)))
  (* u (max n 1))
)

;;; TEXT 엔티티 목록 ed 로 도형 기준 (가운데 폭 높이) — 잉크가 아닌 글자 진행 폭과 문자 높이 기준
;;;  (0.1.0은 글자 잉크 외곽을 써서 같은 높이 문자도 도형 크기가 조금씩 달랐음)
;;;  진행 폭 = textbox(내용+"H") − textbox("H")   (ED_TSB 방식)
;;;  가운데: 기준선 왼쪽(그룹 10)에서 폭/2, 높이/2 — 회전 없는 문자만
(defun ed:TBX:tbox (ed / h s adv u w hh p)
  (setq h (cdr (assoc 40 ed)) s (cdr (assoc 1 ed)) p (cdr (assoc 10 ed))
        adv (- (car (cadr (textbox (subst (cons 1 (strcat s "H")) (assoc 1 ed) ed))))
               (car (cadr (textbox (subst (cons 1 "H") (assoc 1 ed) ed)))))
        u (* h ed:TBX:*snap*)
        w (ed:TBX:snap adv u)
        hh (ed:TBX:snap h u))
  (list (list (+ (car p) (/ adv 2.0)) (+ (cadr p) (/ h 2.0))) w hh)
)

(defun ed:TBX:shape-name (code / r)
  (setq r (assoc code ed:TBX:*shapes*))
  (if r (caddr r) "직사각형")
)

;;; 지정 레이어 확인 — 빈 이름이면 현재 레이어, 도면에 없으면 만듦
(defun ed:TBX:layer (name)
  (if (or (null name) (= name ""))
    (getvar "CLAYER")
    (progn
      (if (not (tblsearch "LAYER" name))
        (vl-catch-all-apply 'vla-Add
          (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) name)))
      name))
)

;;; 닫힌 폴리선: pts = ((x y 볼록) ...)
(defun ed:TBX:pline (pts lay)
  (entmake
    (append
      (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay)
            '(100 . "AcDbPolyline") (cons 90 (length pts)) '(70 . 1))
      (apply 'append (mapcar '(lambda (p) (list (list 10 (car p) (cadr p)) (cons 42 (caddr p)))) pts))))
)

;;; 정다각형 꼭짓점 — 중심 (cx cy), 외접원 반지름 R, 꼭짓점 n개, 첫 꼭짓점 각도 a0
(defun ed:TBX:ngon (cx cy rr n a0 / out k a)
  (setq out nil k 0)
  (repeat n
    (setq a (+ a0 (/ (* 2 pi k) n))
          out (cons (list (+ cx (* rr (cos a))) (+ cy (* rr (sin a))) 0.0) out)
          k (1+ k)))
  (reverse out)
)

;;; 문자를 둘러싸는 도형 그리기 (WCS). c = 문자 가운데, w·h = 문자 폭·높이, m = 여백
;;;  직사각형: 문자 + 여백 / 원·정다각형: 문자 상자의 외접원 + 여백에 외접 / 트랙: 높이 + 여백을 반지름으로
;;;  타원: 직사각형(문자 + 여백) 모서리를 지나는 타원 / 마름모: 직사각형 모서리가 변의 가운데에 오는 마름모
(defun ed:TBX:draw (code c w h m lay / cx cy a b r0)
  (setq cx (car c) cy (cadr c)
        a (+ (/ w 2.0) m) b (+ (/ h 2.0) m)
        r0 (+ (sqrt (+ (* (/ w 2.0) (/ w 2.0)) (* (/ h 2.0) (/ h 2.0)))) m))
  (cond
    ((= code "circle")
      (entmake (list '(0 . "CIRCLE") (cons 8 lay) (list 10 cx cy 0.0) (cons 40 r0))))
    ((= code "track")
      (ed:TBX:pline (list (list (- cx (/ w 2.0)) (- cy b) 0.0) (list (+ cx (/ w 2.0)) (- cy b) 1.0)
                         (list (+ cx (/ w 2.0)) (+ cy b) 0.0) (list (- cx (/ w 2.0)) (+ cy b) 1.0)) lay))
    ((= code "tri")     (ed:TBX:pline (ed:TBX:ngon cx cy (* 2.0 r0) 3 (/ pi 2.0)) lay))
    ((= code "hex")     (ed:TBX:pline (ed:TBX:ngon cx cy (/ r0 (cos (/ pi 6.0))) 6 0.0) lay))
    ((= code "diamond")
      ;; 높이 1 : 너비 2 보다 홀쭉하면 너비를 높이의 2배로 (관리자 규칙). 이미 더 넓으면 그대로
      (setq a (max a (* 2 b)))
      (ed:TBX:pline (list (list (- cx (* 2 a)) cy 0.0) (list cx (- cy (* 2 b)) 0.0)
                         (list (+ cx (* 2 a)) cy 0.0) (list cx (+ cy (* 2 b)) 0.0)) lay))
    ((= code "ellipse")
      (setq a (* a (sqrt 2.0)) b (* b (sqrt 2.0))
            a (max a (* 2 b)))   ; 높이 1 : 너비 2 최소 (관리자 규칙)
      (entmake (list '(0 . "ELLIPSE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbEllipse")
                     (list 10 cx cy 0.0)
                     (if (>= a b) (list 11 a 0.0 0.0) (list 11 0.0 b 0.0))
                     '(210 0.0 0.0 1.0)
                     (cons 40 (if (>= a b) (/ b a) (/ a b))) '(41 . 0.0) (cons 42 (* 2 pi)))))
    (T
      (ed:TBX:pline (list (list (- cx a) (- cy b) 0.0) (list (+ cx a) (- cy b) 0.0)
                         (list (+ cx a) (+ cy b) 0.0) (list (- cx a) (+ cy b) 0.0)) lay)))
)

;;; 도형 고르기 — Enter = 지금 설정
(defun ed:TBX:ask-shape (cfg / v r)
  (initget "R C K T H E D")
  (setq v (getkword (strcat "\n도형 [직사각형(R)/원(C)/트랙(K)/정삼각형(T)/정육각형(H)/타원(E)/마름모(D)] <"
                            (ed:TBX:shape-name (ed:c1:cfg-get cfg "shape")) ">: ")))
  (if (and v (setq r (vl-some '(lambda (s) (if (= (cadr s) v) s)) ed:TBX:*shapes*)))
    (setq cfg (ed:c1:cfg-set cfg "shape" (car r))))
  cfg
)

;;; 여백 배수 묻기
(defun ed:TBX:ask-gap (cfg / v)
  (initget 4)
  (setq v (getreal (strcat "\n여백 = 문자 높이 × <" (ed:c1:cfg-get cfg "mul") ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "mul" (ed:TBX:num-str v))))
  cfg
)

;;; 레이어 묻기 — Enter = 그대로, . = 현재 레이어
(defun ed:TBX:ask-layer (cfg / v)
  (setq v (getstring T (strcat "\n도형을 그릴 레이어 (현재 레이어 = .) <"
                               (if (= (ed:c1:cfg-get cfg "lay") "") "현재 레이어" (ed:c1:cfg-get cfg "lay")) ">: ")))
  (cond ((= v "") cfg)
        ((= v ".") (ed:c1:cfg-set cfg "lay" ""))
        ((snvalid v) (ed:c1:cfg-set cfg "lay" v))
        (T (ed:c1:say "  레이어 이름으로 쓸 수 없는 글자가 있습니다. 그대로 둡니다.") cfg))
)

;;; 숫자 → 필요한 소수 자리만 (ED_TN 방식)
(defun ed:TBX:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (vl-string-right-trim "." s))
    s)
)

(defun ed:TBX:lay-label (cfg)
  (if (= (ed:c1:cfg-get cfg "lay") "") "현재 레이어" (ed:c1:cfg-get cfg "lay"))
)

;;; ---------- 처리 ----------
;;; 결과: (그림 0 실패 회전)
(defun ed:TBX:apply (ss cfg / i e ed ex lay mul done fail rot bx h u)
  (setq i 0 done 0 fail 0 rot 0
        lay (ed:TBX:layer (ed:c1:cfg-get cfg "lay"))
        mul (cond ((distof (ed:c1:cfg-get cfg "mul"))) (0.5)))
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) ed (entget e) h (cdr (assoc 40 ed)))
    (if (not (ed:TBX:flat-p e))
      (setq rot (1+ rot))
      (progn
        ;; 도형 기준 (가운데 폭 높이): TEXT = 진행 폭·문자 높이, MTEXT = 실제 폭·높이. 둘 다 단위로 올림
        (if (= (cdr (assoc 0 ed)) "TEXT")
          (setq bx (ed:TBX:tbox ed))
          (setq ex (ed:TBX:ext e) u (* h ed:TBX:*snap*)
                bx (list (list (/ (+ (nth 0 ex) (nth 2 ex)) 2.0) (/ (+ (nth 1 ex) (nth 3 ex)) 2.0))
                         (ed:TBX:snap (- (nth 2 ex) (nth 0 ex)) u)
                         (ed:TBX:snap (- (nth 3 ex) (nth 1 ex)) u))))
        (if (ed:TBX:draw (ed:c1:cfg-get cfg "shape") (car bx) (cadr bx) (caddr bx) (* mul h) lay)
          (setq done (1+ done))
          (setq fail (1+ fail))))))
  (list done 0 fail rot)
)

;;; ---------- 설정 ----------
(defun ed:TBX:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_TBX" ed:TBX:*defaults*))
  (if (not (assoc (ed:c1:cfg-get cfg "shape") ed:TBX:*shapes*)) (setq cfg (ed:c1:cfg-set cfg "shape" "rect")))
  (if (null (distof (ed:c1:cfg-get cfg "mul"))) (setq cfg (ed:c1:cfg-set cfg "mul" "0.5")))
  cfg
)

(defun ed:TBX:key (cfg)
  (strcat (ed:TBX:shape-name (ed:c1:cfg-get cfg "shape"))
          ", 여백 ×" (ed:c1:cfg-get cfg "mul") ", 레이어 " (ed:TBX:lay-label cfg))
)

(defun ed:TBX:settings (cfg / kw)
  (initget "T G L")
  (setq kw (getkword "\n설정 [도형(T)/여백(G)/레이어(L)] <도형>: "))
  (setq cfg (cond ((= kw "G") (ed:TBX:ask-gap cfg))
                  ((= kw "L") (ed:TBX:ask-layer cfg))
                  (T (ed:TBX:ask-shape cfg))))
  (ed:c1:cfg-save "ED_TBX" cfg)
  (ed:c1:say (strcat "  " (ed:TBX:key cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TBX (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TBX] 오류: " msg)))
    (princ))
  (setq cfg (ed:TBX:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TBX] 문자 테두리 작성 — " (ed:TBX:key cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:TBX:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TBX] 박스를 그릴 문자 선택 (" (ed:TBX:key cfg) ") (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TBX:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cnt (ed:TBX:apply ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 그림 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 회전된 문자 " (itoa (nth 3 cnt)) "개 건너뜀") "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) ""))))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TBX:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TBX" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 테두리 작성 로드 완료 — 명령: ED_TBX")
(princ)
