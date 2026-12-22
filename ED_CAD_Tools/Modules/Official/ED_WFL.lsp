;;;@ID        ED_WFL
;;;@이름      개구부 메우기
;;;@분류      Architecture
;;;@명령      ED_WFL
;;;@유형      A
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-22)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 WFL)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.2 (@상태 CAD 실행 검증 - 관리자 화면 확인 2026-12-22) 벽이 만나는 곳 - 세로 벽 면 선이 개구부 막는 선을 겸해 가로 벽 반대쪽 면까지 한 선으로 그려진 경우, 메운 뒤 그 선의 벽 두께 안 부분이 남았음 → 이은 벽 선 끝에서 이어져 나간 다른 방향 벽 면 선은 반대쪽 이은 벽 선까지 줄임 (관리자 도면 확인 2026-12-22) / 0.1.1 기둥 옆·벽이 만나는 곳 - 짝 없는 벽 끝(끝막이 있음)은 사각형 안에서 처음 닿는 벽 선(기둥 테두리·다른 벽 면)까지 늘임 · 두 조각 사이를 다른 벽 선이 막으면 잇지 않음(교차부에서 다른 벽 면을 넘어 잇던 것) · 끝막이는 닿은 벽 끝이 모두 이어졌거나 그 끝막이와 나란히 이어지는 벽 면일 때만 지움(기둥 테두리 선은 남김). 해치는 그대로 (관리자 2026-12-22) / 0.1.0 처음 만듦 - 개구부를 사각형(두 구석)으로 감싸면 사각형 안에 완전히 든 창호(창호 레이어 WID·HID)와 이을 벽 선 끝에 닿은 끝막이 선을 지우고, 사각형을 가로지르는 벽 선 조각 가운데 같은 줄·같은 레이어로 마주 보는 두 조각을 하나로 이음 (ED_BW·ED_WDR 의 반대, 관리자 2026-12-22)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 창호를 지우고 끊긴 벽 선을 다시 이어 개구부를 메웁니다 (ED_BW·ED_WDR 의 반대).
;;; 사용법 : ED_WFL → 사각형 첫 구석 → 반대 구석 (창호·문 열림 호·벽 끝 끝막이를 모두 감싸고, 양쪽 벽 선은 가로지르게)
;;;          → 바로 메움 → 다음 사각형 … 빈 Enter = 끝. 첫 구석 물음에서 S = 설정(창호 레이어·제외 레이어)
;;; 지움   : 사각형 안에 완전히 든 객체 가운데 창호 레이어(기본 WID,HID) 객체와, 이은 벽 선의 끝에 닿은
;;;          벽 선 레이어 선·폴리선(벽 끝 끝막이, 거기 이어진 조각 포함). 잇지 못한 벽 끝의 끝막이, 기둥 테두리, 치수·문자·해치,
;;;          그 밖 레이어 객체는 남깁니다. 사각형에 걸친 창호는 남깁니다.
;;; 이음   : 끝 하나가 사각형 안에 있는 벽 선 조각 둘이 같은 줄(0.5 안)·같은 레이어로 마주 보면 하나로 이음.
;;;          선 + 선 = 긴 선을 늘여 남기고 짧은 선은 지움 / 선 + 폴리선 = 폴리선을 늘이고 선은 지움 /
;;;          폴리선 + 폴리선 = 정점을 이어 붙여 폴리선 하나로. 남는 객체의 레이어·색·선종류는 그대로.
;;;          두 조각 사이를 다른 벽 선(교차하는 벽 면 등)이 막으면 잇지 않습니다.
;;; 늘임   : 짝이 없는 벽 끝(끝막이가 있는 것)은 사각형 안에서 처음 닿는 같은 벽 선 레이어의 선(기둥 테두리·다른 벽 면)까지
;;;          늘이고 끝막이를 지웁니다. 닿을 선이 없으면(벽 끝의 문 등) 끝막이와 함께 그대로 둡니다.
;;; 줄임   : 이은 벽 선 끝에서 이어져 나간 다른 방향 벽 면 선(벽이 만나는 곳에서 막는 선을 겸해 반대쪽 면까지 그린 선)은
;;;          벽 두께 안 부분을 잘라 반대쪽 이은 벽 선까지 줄입니다.
;;; 해치   : 다시 만들지 않습니다 (메운 자리 해치는 따로).
;;; 대상   : 선, 열린 경량 폴리선(사각형 안 끝 구간이 곧은 것). 제외 레이어(기본 *CEN*,*CNTL*)는 벽 선으로 보지 않음.
;;;          지금 화면에 보이는 객체로 찾습니다. 잠긴 레이어는 건너뜀
;;; 기억   : 창호 레이어, 제외 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:WFL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_WFL — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   win  : 창호 레이어 (와일드카드, 쉼표로 여러 개). 사각형 안에 완전히 든 이 레이어 객체는 종류 상관없이 지움
;;;          (ED_WDR: WID = 창호, HID = 열린 문짝·레일 상자)
;;;   excl : 제외 레이어 — 벽 선으로 보지 않음 (중심선 등, ED_BW 와 같은 기본값)
(setq ed:WFL:*defaults* '(("win" . "WID,HID") ("excl" . "*CEN*,*CNTL*")))
;;; 같은 줄로 보는 거리 (도면 단위, ED_BW 의 '이미 있는 선' 과 같은 값)
(setq ed:WFL:*on* 0.5)
;;; 나란함으로 보는 각도의 사인 값
(setq ed:WFL:*par* 1e-3)
;;; 사각형 안·밖을 가르는 허용 오차
(setq ed:WFL:*tol* 1e-6)
;;; 끝막이·벽 면이 나란한지 가르는 각도의 사인 값 (약 10도, 0.1.1)
(setq ed:WFL:*side* 0.17)
;;; 짝 사이를 막거나 늘인 끝이 닿는 벽 선으로 보는 객체 종류 (0.1.1)
(setq ed:WFL:*curves* "LINE,LWPOLYLINE,POLYLINE,ARC,CIRCLE,ELLIPSE,SPLINE")

;;; ---------- 계산 ----------
(defun ed:WFL:p2 (p) (list (car p) (cadr p)))
(defun ed:WFL:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:WFL:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:WFL:cross (a b) (- (* (car a) (cadr b)) (* (cadr a) (car b))))
(defun ed:WFL:unit (v / l)
  (setq l (sqrt (ed:WFL:dot v v)))
  (if (> l 1e-9) (list (/ (car v) l) (/ (cadr v) l)))
)
(defun ed:WFL:lay-p (e pat)
  (and pat (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) (strcase pat)))
)
(defun ed:WFL:str (s) (if (= s "") "(없음)" s))

;;; 월드 점 p 가 사각형 안인가. lo·hi = 화면 좌표(DCS) — CAD 선택 창처럼 화면에 나란한 사각형
(defun ed:WFL:in-p (p lo hi / q)
  (setq q (trans p 0 2))
  (and (<= (- (car lo) ed:WFL:*tol*) (car q) (+ (car hi) ed:WFL:*tol*))
       (<= (- (cadr lo) ed:WFL:*tol*) (cadr q) (+ (cadr hi) ed:WFL:*tol*)))
)

;;; ---------- 경량 폴리선 정점 ----------
;;; 엔티티 목록 → (머리 정점목록 꼬리). 정점 = 그 정점의 그룹 ((10 …) (40 …) (41 …) (42 …) …)
(defun ed:WFL:pl-split (ed / head vs cur tail x in)
  (foreach x ed
    (cond
      ((= (car x) 10) (if cur (setq vs (cons (reverse cur) vs))) (setq cur (list x) in T))
      ((and in (member (car x) '(40 41 42 91))) (setq cur (cons x cur)))
      (in (setq tail (cons x tail)))
      (T (setq head (cons x head)))))
  (if cur (setq vs (cons (reverse cur) vs)))
  (list (reverse head) (reverse vs) (reverse tail))
)
(defun ed:WFL:vg (v code def / x) (if (setq x (assoc code v)) (cdr x) def))
;;; 정점 목록 뒤집기 — 구간 볼록 값은 부호를 바꾸고 시작·끝 폭을 맞바꿈
(defun ed:WFL:pl-rev (vs / n i v src out)
  (setq n (length vs) i 0)
  (while (< i n)
    (setq v (nth (- n 1 i) vs)
          src (if (< i (1- n)) (nth (- n 2 i) vs)))
    (setq out (cons (list (assoc 10 v)
                          (cons 40 (if src (ed:WFL:vg src 41 0.0) 0.0))
                          (cons 41 (if src (ed:WFL:vg src 40 0.0) 0.0))
                          (cons 42 (if src (- (ed:WFL:vg src 42 0.0)) 0.0)))
                    out)
          i (1+ i)))
  (reverse out)
)
;;; (머리 정점목록 꼬리) → 엔티티 목록 (정점 수 90 을 맞춤)
(defun ed:WFL:pl-join (head vs tail)
  (append (subst (cons 90 (length vs)) (assoc 90 head) head) (apply 'append vs) tail)
)
(defun ed:WFL:pl-z (ed) (cond ((cdr (assoc 38 ed))) (0.0)))

;;; ---------- 벽 선 조각 ----------
;;; 끝 하나만 사각형 안에 있는 조각 → (객체 종류 안쪽끝 안쪽점 바깥끝점 방향 길이 레이어) / nil
;;;  종류 "LINE"·"LWPOLYLINE", 안쪽끝 'start / 'end, 방향 = 그 끝 구간을 따라 사각형 안쪽으로 향하는 단위 벡터
(defun ed:WFL:frag (e lo hi / ed tp a b ia ib sp vs n v0 v1 z u len)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (setq a (cdr (assoc 10 ed)) b (cdr (assoc 11 ed))
            ia (ed:WFL:in-p a lo hi) ib (ed:WFL:in-p b lo hi) len (distance a b))
      (cond ((and ia (not ib) (setq u (ed:WFL:unit (ed:WFL:sub a b))))
              (list e tp 'start a b u len (strcase (cdr (assoc 8 ed)))))
            ((and ib (not ia) (setq u (ed:WFL:unit (ed:WFL:sub b a))))
              (list e tp 'end b a u len (strcase (cdr (assoc 8 ed)))))))
    ((and (= tp "LWPOLYLINE") (= 0 (logand 1 (cdr (assoc 70 ed))))
          (equal (cond ((cdr (assoc 210 ed))) ('(0.0 0.0 1.0))) '(0.0 0.0 1.0) 1e-9))
      (setq sp (ed:WFL:pl-split ed) vs (cadr sp) n (length vs) z (ed:WFL:pl-z ed)
            len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))
      (if (>= n 2)
        (progn
          (setq a (append (cdr (assoc 10 (car vs))) (list z)) b (append (cdr (assoc 10 (last vs))) (list z))
                ia (ed:WFL:in-p a lo hi) ib (ed:WFL:in-p b lo hi))
          (cond
            ((and ia (not ib) (equal (ed:WFL:vg (car vs) 42 0.0) 0.0 1e-9))
              (setq v1 (append (cdr (assoc 10 (cadr vs))) (list z)))
              (if (setq u (ed:WFL:unit (ed:WFL:sub a v1)))
                (list e tp 'start a b u len (strcase (cdr (assoc 8 ed))))))
            ((and ib (not ia) (equal (ed:WFL:vg (nth (- n 2) vs) 42 0.0) 0.0 1e-9))
              (setq v0 (append (cdr (assoc 10 (nth (- n 2) vs))) (list z)))
              (if (setq u (ed:WFL:unit (ed:WFL:sub b v0)))
                (list e tp 'end b a u len (strcase (cdr (assoc 8 ed)))))))))))
)

;;; 두 조각이 마주 보는 같은 줄인가 → 틈(안쪽 끝 사이 거리) / nil
;;;  같은 레이어, 나란하고 방향이 반대, B 의 안쪽 끝이 A 의 줄 위(0.5 안), A 의 안쪽 끝 앞쪽(겹쳐도 0.5 까지)
(defun ed:WFL:gap (fa fb / ua ub d)
  (setq ua (nth 5 fa) ub (nth 5 fb) d (ed:WFL:sub (nth 3 fb) (nth 3 fa)))
  (if (and (= (nth 7 fa) (nth 7 fb))
           (< (abs (ed:WFL:cross ua ub)) ed:WFL:*par*)
           (< (ed:WFL:dot ua ub) 0.0)
           (<= (abs (ed:WFL:cross ua d)) ed:WFL:*on*)
           (>= (ed:WFL:dot ua d) (- ed:WFL:*on*)))
    (abs (ed:WFL:dot ua d)))
)

;;; 짝 정하기: 틈이 짧은 짝부터, 이미 짝지은 조각은 빼고 → ((조각A 조각B) …)
;;;  0.1.1 두 안쪽 끝 사이를 다른 벽 선(blk)이 막는 짝은 빼고
(defun ed:WFL:pairs (frs blk / cand i j g out used x)
  (setq i 0)
  (while (< i (length frs))
    (setq j (1+ i))
    (while (< j (length frs))
      (if (and (setq g (ed:WFL:gap (nth i frs) (nth j frs))) (not (ed:WFL:blocked-p (nth i frs) (nth j frs) blk)))
        (setq cand (cons (list g (nth i frs) (nth j frs)) cand)))
      (setq j (1+ j)))
    (setq i (1+ i)))
  (foreach x (vl-sort cand '(lambda (a b) (< (car a) (car b))))
    (if (not (or (member (car (cadr x)) used) (member (car (caddr x)) used)))
      (setq out (cons (cdr x) out) used (cons (car (cadr x)) (cons (car (caddr x)) used)))))
  (reverse out)
)

;;; 선 끝 하나를 점 p 로 옮김 → T / nil
(defun ed:WFL:line-end (fr p / ed k)
  (setq ed (entget (car fr)) k (if (eq (caddr fr) 'start) 10 11))
  (entmod (subst (cons k p) (assoc k ed) ed))
)
;;; 폴리선 안쪽 끝 정점을 점 p 로 옮김 → T / nil
(defun ed:WFL:pl-end (fr p / ed sp vs v nv)
  (setq ed (entget (car fr)) sp (ed:WFL:pl-split ed) vs (cadr sp))
  (setq v (if (eq (caddr fr) 'start) (car vs) (last vs))
        nv (subst (list 10 (car p) (cadr p)) (assoc 10 v) v))
  (setq vs (if (eq (caddr fr) 'start) (cons nv (cdr vs)) (append (reverse (cdr (reverse vs))) (list nv))))
  (entmod (ed:WFL:pl-join (car sp) vs (caddr sp)))
)
;;; 폴리선 둘 잇기 (A 를 남김): A 를 안쪽 끝이 뒤로, B 를 안쪽 끝이 앞으로 맞춘 뒤 A(끝 정점 뺌) + B(첫 정점 뺌)
(defun ed:WFL:pl-pl (fa fb / sa sb va vb)
  (setq sa (ed:WFL:pl-split (entget (car fa))) sb (ed:WFL:pl-split (entget (car fb)))
        va (if (eq (caddr fa) 'start) (ed:WFL:pl-rev (cadr sa)) (cadr sa))
        vb (if (eq (caddr fb) 'end) (ed:WFL:pl-rev (cadr sb)) (cadr sb)))
  (setq va (reverse (cdr (reverse va))) vb (cdr vb))
  (if (and va vb (entmod (ed:WFL:pl-join (car sa) (append va vb) (caddr sa))))
    (progn (entdel (car fb)) T))
)
;;; 짝 하나 잇기 → T / nil
;;;  선 + 선 : 긴 선의 안쪽 끝을 짧은 선의 바깥 끝으로 옮기고 짧은 선은 지움
;;;  선 + 폴리선 : 폴리선의 안쪽 끝을 선의 바깥 끝으로 옮기고 선은 지움
;;;  폴리선 + 폴리선 : 정점을 이어 붙여 하나로 (긴 폴리선을 남기고 짧은 것은 지움)
(defun ed:WFL:join (pr / fa fb k d)
  (setq fa (car pr) fb (cadr pr))
  (cond
    ((and (= (cadr fa) "LINE") (= (cadr fb) "LINE"))
      (if (>= (nth 6 fa) (nth 6 fb)) (setq k fa d fb) (setq k fb d fa))
      (if (ed:WFL:line-end k (nth 4 d)) (progn (entdel (car d)) T)))
    ((= (cadr fa) "LINE") (if (ed:WFL:pl-end fb (nth 4 fa)) (progn (entdel (car fa)) T)))
    ((= (cadr fb) "LINE") (if (ed:WFL:pl-end fa (nth 4 fb)) (progn (entdel (car fb)) T)))
    ((>= (nth 6 fa) (nth 6 fb)) (ed:WFL:pl-pl fa fb))
    (T (ed:WFL:pl-pl fb fa)))
)

;;; 선택 세트 → 객체 목록
(defun ed:WFL:ss-list (ss / i out)
  (if ss (progn (setq i 0) (repeat (sslength ss) (setq out (cons (ssname ss i) out) i (1+ i)))))
  (reverse out)
)

;;; 선·폴리선의 두 끝점 (월드)
(defun ed:WFL:ends (e / ed vs z)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "LINE")
    (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)))
    (progn
      (setq vs (cadr (ed:WFL:pl-split ed)) z (ed:WFL:pl-z ed))
      (list (append (cdr (assoc 10 (car vs))) (list z)) (append (cdr (assoc 10 (last vs))) (list z)))))
)
(defun ed:WFL:near (p q) (<= (distance (ed:WFL:p2 p) (ed:WFL:p2 q)) ed:WFL:*on*))
(defun ed:WFL:near-p (p pts) (vl-some '(lambda (q) (ed:WFL:near p q)) pts))
;;; 선·열린 폴리선이 끝점 p 에서 몸쪽으로 향하는 단위 방향 / nil (p 가 끝점이 아님)
(defun ed:WFL:dir-at (e p / ed vs z a b)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "LINE")
    (setq a (cdr (assoc 10 ed)) b (cdr (assoc 11 ed)))
    (setq vs (cadr (ed:WFL:pl-split ed)) z (ed:WFL:pl-z ed)
          a (cdr (assoc 10 (car vs))) b (cdr (assoc 10 (cadr vs)))))
  (cond
    ((ed:WFL:near p a) (ed:WFL:unit (ed:WFL:sub b a)))
    ((/= (cdr (assoc 0 ed)) "LINE")
      (setq a (cdr (assoc 10 (last vs))) b (cdr (assoc 10 (nth (- (length vs) 2) vs))))
      (if (ed:WFL:near p a) (ed:WFL:unit (ed:WFL:sub b a))))
    ((ed:WFL:near p b) (ed:WFL:unit (ed:WFL:sub a b))))
)
;;; 두 방향이 나란한가 (약 10도 안)
(defun ed:WFL:par-p (u v) (and u v (< (abs (ed:WFL:cross u v)) ed:WFL:*side*)))
(defun ed:WFL:curve-p (e) (wcmatch (cdr (assoc 0 (entget e))) ed:WFL:*curves*))
(defun ed:WFL:closed-p (e / ed)
  (setq ed (entget e))
  (and (= (cdr (assoc 0 ed)) "LWPOLYLINE") (= 1 (logand 1 (cdr (assoc 70 ed)))))
)

;;; 선분 p-q 와 객체들의 교점 → ((p 에서 거리 . 점) …) 가까운 순 (0.1.1)
;;;  임시 선을 그려 IntersectWith 로 구한 뒤 지움
(defun ed:WFL:hits (p q objs / tmp to r out pt)
  (if (and objs (> (distance (ed:WFL:p2 p) (ed:WFL:p2 q)) ed:WFL:*tol*)
           (setq tmp (entmakex (list '(0 . "LINE") (cons 10 p) (cons 11 q)))))
    (progn
      (setq to (vlax-ename->vla-object tmp))
      (foreach e objs
        (if (entget e)
          (progn
            (setq r (vl-catch-all-apply 'vlax-invoke (list to 'IntersectWith (vlax-ename->vla-object e) 0)))
            (if (vl-catch-all-error-p r) (setq r nil))
            (while (>= (length r) 3)
              (setq pt (list (car r) (cadr r) (caddr r)) r (cdddr r)
                    out (cons (cons (distance (ed:WFL:p2 p) (ed:WFL:p2 pt)) pt) out))))))
      (entdel tmp)))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)
;;; 점 pt 가 객체 e 위인가 (0.5 안) — 마감 끝막이의 구조체 면 쪽 끝 확인
(defun ed:WFL:on-p (pt e / c)
  (setq c (vl-catch-all-apply 'vlax-curve-getClosestPointTo (list e pt)))
  (and (not (vl-catch-all-error-p c)) c (<= (distance (ed:WFL:p2 c) (ed:WFL:p2 pt)) ed:WFL:*on*))
)

;;; 짝 사이(두 안쪽 끝 사이)를 막는 벽 선이 있는가 (0.1.1 — 벽이 만나는 곳에서 다른 벽 면을 넘어 잇지 않음)
(defun ed:WFL:blocked-p (fa fb blk / pa pb objs)
  (setq pa (nth 3 fa) pb (nth 3 fb)
        objs (vl-remove (car fb) (vl-remove (car fa) blk)))
  (vl-some '(lambda (h) (and (> (car h) ed:WFL:*on*)
                             (> (distance (ed:WFL:p2 (cdr h)) (ed:WFL:p2 pb)) ed:WFL:*on*)))
           (ed:WFL:hits pa pb objs))
)

;;; 조각 f 의 안쪽 끝에 닿은 끝막이 후보와 그 방향 → ((객체 . 방향) …)
(defun ed:WFL:caps-at (f cands / out d)
  (foreach e cands
    (if (setq d (ed:WFL:dir-at e (nth 3 f))) (setq out (cons (cons e d) out))))
  out
)
;;; 조각 끝을 점 p 로 옮김 (선·폴리선)
(defun ed:WFL:move-end (f p)
  (if (= (cadr f) "LINE") (ed:WFL:line-end f p) (ed:WFL:pl-end f p))
)

;;; 끝막이 묶음 (끝이 닿아 이어진 후보끼리) → ((객체 …) …)
(defun ed:WFL:groups (cands / left out g more e)
  (setq left cands)
  (while left
    (setq g (list (car left)) left (cdr left) more T)
    (while more
      (setq more nil)
      (foreach e left
        (if (vl-some '(lambda (x) (vl-some '(lambda (p) (ed:WFL:near-p p (ed:WFL:ends x))) (ed:WFL:ends e))) g)
          (setq g (cons e g) left (vl-remove e left) more T))))
    (setq out (cons g out)))
  out
)
;;; 지울 끝막이 고르기 (0.1.1) → 객체 목록
;;;  묶음마다: 닿은 벽 선 끝(조각의 안쪽 끝) 가운데 이은(짝·늘임) 것이 하나 이상이고,
;;;  닿은 끝은 모두 이은 것이거나 끝막이와 나란히 이어지는 벽 면(벽이 만나는 곳)이며,
;;;  묶음의 끝점은 모두 벽 선 끝·묶음 안 다른 끝점·이은 벽 선 위에 있을 때만 지움
;;;  → 짝이 없는 벽 끝(벽 끝의 문)의 끝막이, 기둥 테두리 선은 남음
(defun ed:WFL:closers (cands frs acc aents / out g tch ok anch ends all f d)
  (foreach g (ed:WFL:groups cands)
    (setq tch nil ok T anch T all nil)
    (foreach e g (setq all (append (ed:WFL:ends e) all)))
    (foreach f frs
      (foreach e g
        (if (and (not (member f tch)) (setq d (ed:WFL:dir-at e (nth 3 f))))
          (progn
            (setq tch (cons f tch))
            (if (not (or (member (car f) acc) (ed:WFL:par-p d (nth 5 f)))) (setq ok nil))))))
    (foreach p all
      (if (not (or (vl-some '(lambda (f) (ed:WFL:near p (nth 3 f))) tch)
                   (> (length (vl-remove-if-not '(lambda (q) (ed:WFL:near p q)) all)) 1)
                   (vl-some '(lambda (e) (ed:WFL:on-p p e)) aents)))
        (setq anch nil)))
    (if (and ok anch (vl-some '(lambda (f) (member (car f) acc)) tch))
      (setq out (append g out))))
  out
)

;;; 사각형 하나 메우기: p1 p2 = 사용자 좌표 구석 둘 (사각형은 화면에 나란함 — 선택 창과 같음)
;;;  → (이은곳(짝·늘임) 지운창호 지운끝막이 짝없는벽끝 잠긴레이어 걸친창호 이음실패 줄인벽면선) / 안내 문자열
;;;  0.1.1 짝 사이를 다른 벽 선이 막으면 잇지 않음 · 짝 없는 벽 끝(끝막이 있음)은 사각형 안에서 처음 닿는 벽 선
;;;        (기둥 등)까지 늘임 · 0.1.2 이은 벽 선 끝에서 이어져 나간 다른 방향 벽 면 선은 반대쪽 이은 벽 선까지 줄임
(defun ed:WFL:fill (p1 p2 cfg / a b lo hi diag win excl ins crs e f frs lays pr nj nw nd nl nk no nf
                              dels cands blk acc aents h pts nt)
  (setq a (trans p1 1 2) b (trans p2 1 2)
        lo (list (min (car a) (car b)) (min (cadr a) (cadr b)))
        hi (list (max (car a) (car b)) (max (cadr a) (cadr b)))
        diag (distance lo hi)
        win (ed:c1:cfg-get cfg "win") excl (ed:c1:cfg-get cfg "excl")
        nj 0 nw 0 nd 0 nl 0 nk 0 no 0 nf 0 nt 0)
  (if (or (< (- (car hi) (car lo)) ed:WFL:*tol*) (< (- (cadr hi) (cadr lo)) ed:WFL:*tol*))
    "사각형의 가로·세로가 0 입니다"
    (progn
      (setq ins (ed:WFL:ss-list (ssget "_W" p1 p2))
            crs (ed:WFL:ss-list (ssget "_C" p1 p2)))
      (setq crs (vl-remove-if '(lambda (x) (member x ins)) crs))
      ;; 벽 선 조각: 사각형에 걸친 선·폴리선 중 끝 하나가 안에 있는 것 (제외·창호 레이어 빼고)
      (foreach e crs
        (cond
          ((ed:WFL:lay-p e win) (setq no (1+ no)))
          ((or (ed:WFL:lay-p e excl) (not (wcmatch (cdr (assoc 0 (entget e))) "LINE,LWPOLYLINE"))))
          ((setq f (ed:WFL:frag e lo hi))
            (if (ed:c1:locked-p e)
              (setq nk (1+ nk))
              (setq frs (cons f frs))))))
      (setq frs (reverse frs))
      (foreach f frs (if (not (member (nth 7 f) lays)) (setq lays (cons (nth 7 f) lays))))
      ;; 안에 든 것: 창호 레이어 = 지움 / 벽 선 레이어의 선·열린 폴리선 = 끝막이 후보 / 그 밖 벽 선 레이어 곡선 = 막는 선
      (foreach e ins
        (cond
          ((ed:WFL:lay-p e win) (if (ed:c1:locked-p e) (setq nk (1+ nk)) (setq dels (cons e dels))))
          ((or (ed:WFL:lay-p e excl) (not (ed:WFL:curve-p e))
               (not (member (strcase (cdr (assoc 8 (entget e)))) lays))))
          ((and (wcmatch (cdr (assoc 0 (entget e))) "LINE,LWPOLYLINE") (not (ed:WFL:closed-p e))
                (not (ed:c1:locked-p e)))
            (setq cands (cons e cands)))
          (T (if (ed:c1:locked-p e) (setq nk (1+ nk))) (setq blk (cons e blk)))))
      ;; 걸친 것 가운데 벽 선 레이어 곡선(조각 포함)도 막는 선
      (foreach e crs
        (if (and (not (ed:WFL:lay-p e win)) (not (ed:WFL:lay-p e excl)) (ed:WFL:curve-p e)
                 (member (strcase (cdr (assoc 8 (entget e)))) lays))
          (setq blk (cons e blk))))
      (cond
        ((and (null frs) (null dels))
          "사각형을 가로지르는 벽 선도, 안에 든 창호도 없습니다 (사각형이 양쪽 벽 선을 가로지르고 창호를 모두 감싸게)")
        (T
          ;; 1) 짝 잇기 (사이를 막는 벽 선이 없는 짝만)
          (setq pr (ed:WFL:pairs frs blk))
          (foreach x pr
            (if (ed:WFL:join x)
              (setq nj (1+ nj) acc (cons (car (car x)) (cons (car (cadr x)) acc))
                    aents (append (vl-remove-if-not 'entget (list (car (car x)) (car (cadr x)))) aents))
              (setq nf (1+ nf))))
          ;; 2) 짝 없는 벽 끝: 나란하지 않은 끝막이가 닿아 있으면 사각형 안에서 처음 닿는 막는 선까지 늘임
          (foreach f frs
            (if (and (not (member (car f) acc)) (entget (car f))
                     (vl-some '(lambda (c) (not (ed:WFL:par-p (cdr c) (nth 5 f)))) (ed:WFL:caps-at f cands)))
              (progn
                (setq h (vl-some '(lambda (x) (if (and (> (car x) ed:WFL:*on*) (ed:WFL:in-p (cdr x) lo hi)) x))
                                 (ed:WFL:hits (nth 3 f)
                                              (mapcar '+ (nth 3 f) (list (* diag (car (nth 5 f))) (* diag (cadr (nth 5 f))) 0.0))
                                              (vl-remove (car f) (vl-remove-if-not 'entget blk)))))
                (cond
                  ((null h) (setq nl (1+ nl)))
                  ((ed:WFL:move-end f (list (car (cdr h)) (cadr (cdr h)) (caddr (nth 3 f))))
                    (setq nj (1+ nj) acc (cons (car f) acc) aents (cons (car f) aents)))
                  (T (setq nf (1+ nf)))))))
          ;; 3) 벽이 만나는 곳: 이은 벽 선 끝에 닿아 있던 다른 방향 벽 면 선(막는 선을 겸해 반대쪽 벽 면까지 그린 선)은
          ;;    벽 두께 안 부분을 잘라 반대쪽 이은 벽 선까지 줄임 (0.1.2)
          (setq pts (mapcar '(lambda (f) (list (nth 3 f) (nth 5 f))) (vl-remove-if-not '(lambda (f) (member (car f) acc)) frs)))
          (foreach f frs
            (if (and (= (cadr f) "LINE") (not (member (car f) acc)) (entget (car f))
                     (vl-some '(lambda (x) (and (ed:WFL:near (nth 3 f) (car x)) (not (ed:WFL:par-p (cadr x) (nth 5 f))))) pts))
              (progn
                (setq h (vl-some '(lambda (x) (if (and (> (car x) ed:WFL:*on*) (ed:WFL:in-p (cdr x) lo hi)) x))
                                 (ed:WFL:hits (nth 3 f)
                                              (mapcar '- (nth 3 f) (list (* diag (car (nth 5 f))) (* diag (cadr (nth 5 f))) 0.0))
                                              (vl-remove (car f) (vl-remove-if-not 'entget aents)))))
                (if (and h (< (car h) (- (nth 6 f) ed:WFL:*on*))
                         (ed:WFL:move-end f (list (car (cdr h)) (cadr (cdr h)) (caddr (nth 3 f)))))
                  (setq nt (1+ nt))))))
          ;; 4) 지움: 창호 + 끝막이
          (setq dels (append dels (ed:WFL:closers cands frs acc (vl-remove-if-not 'entget aents))))
          (foreach e dels
            (if (entget e)
              (progn
                (if (ed:WFL:lay-p e win) (setq nw (1+ nw)) (setq nd (1+ nd)))
                (entdel e))))
          (list nj nw nd nl nk no nf nt)))))
)

;;; ---------- 설정 (명령창) ----------
(defun ed:WFL:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_WFL 설정] 창호 레이어: " (ed:WFL:str (ed:c1:cfg-get cfg "win"))
                       " · 제외 레이어: " (ed:WFL:str (ed:c1:cfg-get cfg "excl"))))
    (initget "W E X")
    (setq kw (getkword "\n바꿀 항목 [창호 레이어(W)/제외 레이어(E)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((member kw '("W" "E"))
        (setq v (getstring (strcat "\n" (if (= kw "W") "창호 레이어" "제외 레이어")
                                   " (쉼표로 여러 개, * 사용, . = 없음) <"
                                   (ed:WFL:str (ed:c1:cfg-get cfg (if (= kw "W") "win" "excl"))) ">: ")))
        (cond ((= v "") nil)
              ((= v ".") (setq cfg (ed:c1:cfg-set cfg (if (= kw "W") "win" "excl") "")))
              (T (setq cfg (ed:c1:cfg-set cfg (if (= kw "W") "win" "excl") (strcase (vl-string-trim " " v))))))
        (ed:c1:cfg-save "ED_WFL" cfg))
      (T (setq run nil))))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_WFL (/ *error* st cfg run p q r tj tw td tk worked)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_WFL] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_WFL" ed:WFL:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T tj 0 tw 0 td 0 tk 0)
  (ed:c1:say (strcat "[ED_WFL] 개구부 메우기 — 창호 레이어 " (ed:WFL:str (ed:c1:cfg-get cfg "win"))
                     " · 제외 레이어 " (ed:WFL:str (ed:c1:cfg-get cfg "excl"))))
  (while run
    (initget "S")
    (setq p (getpoint "\n메울 개구부를 감쌀 사각형 첫 구석 (창호·문 열림·벽 끝을 모두 감싸게) 또는 [설정(S)] <끝>: "))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (setq cfg (ed:WFL:settings cfg)))
      ((setq q (getcorner p "\n반대 구석: "))
        (setq r (ed:WFL:fill p q cfg))
        (if (= (type r) 'STR)
          (ed:c1:say (strcat "  → " r))
          (progn
            (setq worked T tj (+ tj (nth 0 r)) tw (+ tw (nth 1 r)) td (+ td (nth 2 r)) tk (+ tk (nth 4 r)))
            (ed:c1:say (strcat "  → 벽 선 이음 " (itoa (nth 0 r)) "곳 · 지운 창호 " (itoa (nth 1 r))
                               " · 지운 끝막이 " (itoa (nth 2 r))
                               (if (> (nth 7 r) 0) (strcat " · 줄인 벽 면 선 " (itoa (nth 7 r))) "")))
            (if (> (nth 3 r) 0)
              (ed:c1:say (strcat "  → 짝도 닿을 벽 선도 없어 그대로 둔 벽 끝 " (itoa (nth 3 r))
                                 " (같은 줄·같은 레이어 상대나 기둥·벽 면이 사각형 안에 없음)")))
            (if (> (nth 5 r) 0)
              (ed:c1:say (strcat "  → 사각형에 걸친 창호 " (itoa (nth 5 r)) "개는 남김 (창호를 모두 감싸게 다시 하세요)")))
            (if (> (nth 6 r) 0) (ed:c1:say (strcat "  → 잇지 못한 곳 " (itoa (nth 6 r)))))
            (if (> (nth 4 r) 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa (nth 4 r)) "개는 건너뜀"))))))
      (T nil)))
  (if worked
    (ed:c1:say (strcat "[ED_WFL] 벽 선 이음 " (itoa tj) "곳 · 지운 창호 " (itoa tw) " · 지운 끝막이 " (itoa td)
                       " / 건너뜀(잠긴 레이어) " (itoa tk))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 개구부 메우기 로드 완료 — 명령: ED_WFL")
(princ)
