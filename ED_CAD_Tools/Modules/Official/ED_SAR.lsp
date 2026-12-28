;;;@ID        ED_SAR
;;;@이름      대지 면적 맞춤
;;;@분류      Quantity
;;;@명령      ED_SAR
;;;@유형      A
;;;@버전      0.1.0
;;;@기준버전  (없음 - 최초)
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SAR)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.0 처음 만듦 - 전산 지적도나 폴리선으로 그린 대지 경계를 공부상 면적과 같아지도록 모양 그대로 확대·축소 (관리자 2026-12-24)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 대지 경계의 면적이 공부상 면적과 같아지도록 모양은 그대로 두고 확대·축소합니다.
;;; 사용법 : ED_SAR → 대지 경계 선택 (미리 선택해 두어도 됨) → 공부상 면적(㎡) 입력 → 기준점 (Enter = 대지 중심)
;;;          → 바로 맞춤 → 다음 대지 …  빈 상태 Enter = 끝
;;; 대지 경계: 닫힌 폴리선, 또는 끝이 이어져 한 바퀴 도는 선·호·폴리선 묶음 (모두 선택)
;;;          여러 필지를 함께 선택하면 면적을 더한 값으로 맞춤. 똑같이 겹친 경계는 면적을 한 번만 셈
;;;          끝이 떨어졌거나 선이 갈라지면 바꾸지 않고 알림
;;; 배율   : 길이 배율 = √(공부상 면적 ÷ 지금 면적). 가로·세로 같은 배율. 2% 넘게 다르면 잘못 넣은 것인지 한 번 물음
;;; 단위   : mm 도면으로 봄. 면적이 1㎡ 가 안 되면 m 단위 도면으로 봄 (단위는 바꾸지 않음)
;;; 기준점 : 움직이지 않을 점. Enter = 대지 중심 (꼭짓점을 이은 도형의 무게중심)
;;;          함께 바꿀 객체(E) — 이웃 필지 경계·지번 등 지적도의 나머지도 같은 배율로. 문자는 크기 그대로 자리만 옮김 (이번만)
;;;          원본 남기기(K) — 원래 경계는 두고 맞춘 사본을 만듦 (켜고 끄기, 기억)
;;; 주의   : 변 길이도 같은 배율로 바뀝니다. 경계 치수가 정해진 대지(경계점좌표등록부 등)에는 쓰지 않습니다
;;; 대상   : 선·호·폴리선. 대지 경계가 잠긴 레이어에 있으면 바꾸지 않음. 함께 바꿀 객체 중 잠긴 것은 건너뜀
;;; 기억   : 원본 남기기
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SAR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SAR — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  keep : 1 = 원래 경계를 남기고 사본을 맞춤 / 0 = 원래 경계를 바로 바꿈
(setq ed:SAR:*defaults* '(("keep" . "0")))
;;; 대지 경계로 받는 객체
(setq ed:SAR:*filter* '((0 . "LWPOLYLINE,POLYLINE,LINE,ARC")))
;;; 끝이 이어졌다고 보는 틈 = 선택한 선 전체 길이 × 이 값 (둘레 80m 이면 0.8mm — 도면 단위와 상관없음)
(setq ed:SAR:*gap* 1e-5)
;;; 길이 배율이 1 에서 이보다 더 다르면 계속할지 물음
(setq ed:SAR:*warn* 0.02)
;;; mm 도면으로 본 면적(mm²)이 이보다 작으면(1㎡ 미만) m 단위 도면으로 봄
(setq ed:SAR:*m-max* 1e6)
;;; 면적 차이가 이보다 작으면(㎡) 이미 맞은 것으로 봄
(setq ed:SAR:*same* 1e-6)
;;; 점선 표시 중인 객체 (*error* 가 끔)
(setq ed:SAR:*hl* nil)

;;; ---------- 객체·선택 ----------
(defun ed:SAR:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:SAR:hl (lst on) (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4)))))
(defun ed:SAR:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
(defun ed:SAR:d2 (a b) (distance (list (car a) (cadr a)) (list (car b) (cadr b))))

;;; ---------- 경계 읽기 ----------
;;; 점 = (x y 볼록값) 월드 좌표. 볼록값은 이 점에서 다음 점까지의 호 (0 = 직선)
;;; 돌출 방향이 아래(-Z, 대칭한 객체)면 볼록값 부호를 뒤집음. 기울어진 평면이면 nil
(defun ed:SAR:nsign (ed / n)
  (setq n (cdr (assoc 210 ed)))
  (cond ((null n) 1.0)
        ((equal n '(0.0 0.0 1.0) 1e-6) 1.0)
        ((equal n '(0.0 0.0 -1.0) 1e-6) -1.0)
        (T nil))
)
(defun ed:SAR:pt (p e b / q) (setq q (trans p e 0)) (list (car q) (cadr q) b))

;;; 객체 하나 → (점목록 닫힘) / nil (3D·기울어진 객체)
(defun ed:SAR:path (e / ed tp s z pts p v vd a1 sw)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) s (ed:SAR:nsign ed))
  (cond
    ((= tp "LINE")
      (list (list (list (cadr (assoc 10 ed)) (caddr (assoc 10 ed)) 0.0)
                  (list (cadr (assoc 11 ed)) (caddr (assoc 11 ed)) 0.0)) nil))
    ((null s) nil)
    ((= tp "ARC")
      (setq p (cdr (assoc 10 ed)) a1 (cdr (assoc 50 ed)) sw (- (cdr (assoc 51 ed)) a1))
      (while (<= sw 0.0) (setq sw (+ sw (* 2.0 pi))))
      (list (list (ed:SAR:pt (polar p a1 (cdr (assoc 40 ed))) e (* s (/ (sin (/ sw 4.0)) (cos (/ sw 4.0)))))
                  (ed:SAR:pt (polar p (+ a1 sw) (cdr (assoc 40 ed))) e 0.0)) nil))
    ((= tp "LWPOLYLINE")
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)))
      (foreach g ed
        (cond ((= (car g) 10) (setq pts (cons (ed:SAR:pt (list (cadr g) (caddr g) z) e 0.0) pts)))
              ((and pts (= (car g) 42))
                (setq pts (cons (list (car (car pts)) (cadr (car pts)) (* s (cdr g))) (cdr pts))))))
      (list (reverse pts) (= 1 (logand 1 (cdr (assoc 70 ed))))))
    ((and (= tp "POLYLINE") (= 0 (logand 88 (cdr (assoc 70 ed)))))     ; 8·16·64 = 3D 폴리선·메시
      (setq v (entnext e))
      (while (and v (= (cdr (assoc 0 (setq vd (entget v)))) "VERTEX"))
        (if (= 0 (logand 16 (cdr (assoc 70 vd))))                         ; 16 = 스플라인 틀 점
          (setq pts (cons (ed:SAR:pt (cdr (assoc 10 vd)) e (* s (cond ((cdr (assoc 42 vd))) (0.0)))) pts)))
        (setq v (entnext v)))
      (list (reverse pts) (= 1 (logand 1 (cdr (assoc 70 ed))))))
    (T nil))
)
;;; 점목록 뒤집기 (볼록값은 한 칸 밀리고 부호가 바뀜)
(defun ed:SAR:rev (pts / out b)
  (setq out nil b 0.0)
  (foreach p pts (setq out (cons (list (car p) (cadr p) b) out) b (- (caddr p))))
  out
)
(defun ed:SAR:plen (pts / s)
  (setq s 0.0)
  (while (cdr pts) (setq s (+ s (ed:SAR:d2 (car pts) (cadr pts))) pts (cdr pts)))
  s
)
;;; 끝이 이어지는 조각들을 닫힌 고리로 → (T 고리목록) / (nil 안내문)
;;;  한 끝에 이을 조각이 둘 이상이면 갈라짐, 없으면 떨어짐
(defun ed:SAR:chain (paths tol / cur rest hits loops msg en d mn)
  (while (and paths (null msg))
    (setq cur (car paths) rest (cdr paths))
    (while (and (null msg) (or (< (length cur) 3) (> (ed:SAR:d2 (car cur) (last cur)) tol)))
      (setq en (last cur) hits nil mn (if (> (length cur) 2) (ed:SAR:d2 (car cur) en)))
      (foreach q rest
        (setq d (min (ed:SAR:d2 en (car q)) (ed:SAR:d2 en (last q))))
        (if (<= d tol) (setq hits (cons q hits)))
        (if (or (null mn) (< d mn)) (setq mn d)))
      (cond
        ((null hits)
          (setq msg (strcat "경계가 닫히지 않았습니다"
                            (if mn (strcat " (가장 가까운 끝까지 틈 " (rtos mn 2 3) ")") ""))))
        ((cdr hits) (setq msg "경계 선이 갈라지거나 겹쳤습니다 — 한 바퀴 도는 선만 선택하세요"))
        (T
          (setq rest (vl-remove (car hits) rest)
                cur (append (reverse (cdr (reverse cur)))
                            (if (<= (ed:SAR:d2 en (car (car hits))) tol) (car hits) (ed:SAR:rev (car hits))))))))
    (if (null msg) (setq loops (cons cur loops) paths rest)))
  (if msg (list nil msg) (list T (reverse loops)))
)

;;; ---------- 면적·중심 ----------
;;; 고리 하나 → (면적 중심x 중심y). 큰 좌표에서도 정확하게 첫 점을 원점으로 계산. 중심은 꼭짓점을 이은 다각형 기준
(defun ed:SAR:measure (pts / x0 y0 a g cx cy p q x1 y1 x2 y2 cr b th r n)
  (setq x0 (car (car pts)) y0 (cadr (car pts)) a 0.0 g 0.0 cx 0.0 cy 0.0 n (length pts))
  (foreach p pts (setq cx (+ cx (- (car p) x0)) cy (+ cy (- (cadr p) y0))))
  (setq x1 (/ cx n) y1 (/ cy n) cx 0.0 cy 0.0 r (list x1 y1))
  (setq q (append (cdr pts) (list (car pts))))
  (foreach p pts
    (setq x1 (- (car p) x0) y1 (- (cadr p) y0) x2 (- (car (car q)) x0) y2 (- (cadr (car q)) y0) b (caddr p) q (cdr q))
    (setq cr (- (* x1 y2) (* x2 y1)) g (+ g (/ cr 2.0)) cx (+ cx (* cr (+ x1 x2))) cy (+ cy (* cr (+ y1 y2))))
    (if (> (abs b) 1e-12)
      (setq th (* 4.0 (atan (abs b)))
            x1 (/ (* (+ (* (- x2 x1) (- x2 x1)) (* (- y2 y1) (- y2 y1))) (expt (+ 1.0 (* b b)) 2)) (* 16.0 b b))   ; 반지름²
            a (+ a (* (if (< b 0.0) -0.5 0.5) x1 (- th (sin th)))))))
  (if (> (abs g) (* 1e-9 (+ (abs g) (abs a) 1e-30)))
    (setq cx (/ cx (* 6.0 g)) cy (/ cy (* 6.0 g)))
    (setq cx (car r) cy (cadr r)))
  (list (abs (+ g a)) (+ x0 cx) (+ y0 cy))
)

;;; 대지 경계 객체들 → (T 면적합 중심 고리목록 겹친수) / (nil 안내문)
(defun ed:SAR:read (ents / p bad loops opens len tol r m ms dup s cx cy)
  (setq len 0.0)
  (foreach e ents
    (setq p (ed:SAR:path e))
    (cond ((or (null p) (< (length (car p)) 2)) (setq bad T))
          (T (setq len (+ len (ed:SAR:plen (car p))))
             (if (cadr p) (setq loops (cons (car p) loops)) (setq opens (cons (car p) opens))))))
  (setq tol (max 1e-9 (* len ed:SAR:*gap*)))
  (cond
    (bad (list nil "3D 이거나 기울어진 객체가 있습니다"))
    ((not (car (setq r (ed:SAR:chain (reverse opens) tol)))) r)
    (T
      (setq loops (append (reverse loops) (cadr r)) dup 0 s 0.0 cx 0.0 cy 0.0)
      (foreach l loops
        (setq m (ed:SAR:measure l))
        (if (vl-some '(lambda (o) (and (equal (car o) (car m) (* 1e-6 (car m))) (<= (ed:SAR:d2 (cdr o) (cdr m)) tol))) ms)
          (setq dup (1+ dup))
          (setq ms (cons m ms) s (+ s (car m)))))
      (if (<= s (* tol tol))
        (list nil "면적이 0 입니다")
        (progn
          (foreach m ms (setq cx (+ cx (* (/ (car m) s) (cadr m))) cy (+ cy (* (/ (car m) s) (caddr m)))))
          (list T s (list cx cy 0.0) loops dup)))))
)
;;; 도면 단위 면적 → ㎡ 로 나눌 값 (mm 도면 1e6 / m 도면 1)
(defun ed:SAR:unit (a) (if (< a ed:SAR:*m-max*) 1.0 1e6))
;;; 기준점에서 가장 멀리 있는 꼭짓점까지
(defun ed:SAR:far (loops p / d)
  (setq d 0.0)
  (foreach l loops (foreach q l (setq d (max d (ed:SAR:d2 p q)))))
  d
)

;;; ---------- 글자 ----------
;;; "1,234.5㎡" "330m2" → 숫자 / nil (0 이하도 nil)
(defun ed:SAR:parse (s / v)
  (while (vl-string-search "," s) (setq s (vl-string-subst "" "," s)))
  (setq s (vl-string-trim " \t㎡" s))
  (if (wcmatch (strcase s) "*M2") (setq s (vl-string-right-trim " " (substr s 1 (- (strlen s) 2)))))
  (setq v (if (= s "") nil (distof s 2)))
  (if (and v (> v 0.0)) v)
)
(defun ed:SAR:m2 (v) (strcat (rtos v 2 2) "㎡"))
(defun ed:SAR:sgn (v d) (strcat (if (< v 0.0) "-" "+") (rtos (abs v) 2 d)))

;;; ---------- 바꾸기 ----------
(defun ed:SAR:minz (o / a b r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'a 'b)))
  (if (or (vl-catch-all-error-p r) (null a)) 0.0 (caddr (vlax-safearray->list a)))
)
;;; 문자의 자리 (월드)
(defun ed:SAR:txt-pt (e / ed)
  (setq ed (entget e))
  (cond ((= (cdr (assoc 0 ed)) "MTEXT") (cdr (assoc 10 ed)))
        ((and (assoc 11 ed) (or (/= 0 (cdr (assoc 72 ed))) (/= 0 (cdr (assoc 73 ed))))) (trans (cdr (assoc 11 ed)) e 0))
        (T (trans (cdr (assoc 10 ed)) e 0)))
)
;;; 객체 하나를 기준점 p(월드) 로 k 배. 문자는 크기 그대로 자리만. keep 이면 사본을 만들어 바꿈 → 바뀐 객체 / nil
(defun ed:SAR:scale1 (e p k keep / o r q)
  (setq o (ed:SAR:obj e))
  (if (and o keep)
    (progn (setq o (vl-catch-all-apply 'vla-Copy (list o))) (if (vl-catch-all-error-p o) (setq o nil))))
  (if o
    (progn
      (setq r (if (wcmatch (cdr (assoc 0 (entget e))) "TEXT,MTEXT")
                (progn
                  (setq q (ed:SAR:txt-pt e))
                  (vl-catch-all-apply 'vla-Move
                    (list o (vlax-3d-point (list 0.0 0.0 0.0))
                          (vlax-3d-point (list (* (- k 1.0) (- (car q) (car p))) (* (- k 1.0) (- (cadr q) (cadr p))) 0.0)))))
                (vl-catch-all-apply 'vla-ScaleEntity
                  (list o (vlax-3d-point (list (car p) (cadr p) (ed:SAR:minz o))) k))))
      (if (vl-catch-all-error-p r)
        (progn (if keep (vl-catch-all-apply 'vla-Delete (list o))) nil)
        (vlax-vla-object->ename o))))
)
;;; 대지 경계 site 와 함께 바꿀 객체 oth → (바뀐 경계목록 바뀐수 실패수)
(defun ed:SAR:apply (site oth p k keep / out n f r)
  (setq n 0 f 0)
  (foreach e site
    (if (setq r (ed:SAR:scale1 e p k keep)) (setq out (cons r out) n (1+ n)) (setq f (1+ f))))
  (foreach e oth
    (if (ed:SAR:scale1 e p k keep) (setq n (1+ n)) (setq f (1+ f))))
  (list (reverse out) n f)
)

;;; ---------- 묻기 ----------
;;; 공부상 면적 → 숫자 / nil (빈 Enter = 다시 선택)
(defun ed:SAR:ask-area (/ s v go)
  (setq go T)
  (while go
    (setq s (getstring "\n공부상 면적(㎡) 입력 (Enter = 다시 선택): "))
    (cond ((= s "") (setq go nil))
          ((setq v (ed:SAR:parse s)) (setq go nil))
          (T (ed:c1:say "  → 0보다 큰 숫자를 넣으세요. 예: 330.5"))))
  v
)
;;; 함께 바꿀 객체 → (객체목록 잠긴수). 대지 경계 자신은 뺌
(defun ed:SAR:ask-others (site / lst out lk)
  (ed:c1:say "  함께 확대·축소할 객체 선택 (이웃 필지·지번 등, 문자는 크기 그대로 자리만)")
  (setq lst (ed:SAR:ss-list (ssget)) lk 0)
  (foreach e lst
    (cond ((member e site))
          ((ed:c1:locked-p e) (setq lk (1+ lk)))
          (T (setq out (cons e out)))))
  (list out lk)
)

;;; ---------- 명령 ----------
(defun c:ED_SAR (/ *error* st cfg run ss first site r a u cen tgt k p go keep oth res chk done skip fail kw)
  (defun *error* (msg)
    (ed:SAR:hl ed:SAR:*hl* nil)
    (setq ed:SAR:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SAR] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_SAR" ed:SAR:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq done 0 skip 0 fail 0 run T first T)
  (ed:c1:say "[ED_SAR] 대지 면적 맞춤 — 대지 경계를 공부상 면적에 맞게 확대·축소합니다 (모양 그대로)")
  (while run
    (setq ss (if first (ssget "_I" ed:SAR:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say "[ED_SAR] 대지 경계 선택 — 닫힌 폴리선 또는 이어진 선 모두 (빈 상태 Enter = 끝)")
        (setq ss (ssget ed:SAR:*filter*))))
    (setq first nil site (ed:SAR:ss-list ss) r nil tgt nil)
    (cond
      ((null site) (setq run nil))
      ((vl-some 'ed:c1:locked-p site)
        (setq skip (+ skip (length site)))
        (ed:c1:say "  → 대지 경계가 잠긴 레이어에 있어 바꾸지 않았습니다."))
      ((not (car (setq r (ed:SAR:read site)))) (ed:c1:say (strcat "  → " (cadr r) ". 바꾸지 않았습니다.")))
      (T
        (setq a (nth 1 r) u (ed:SAR:unit a) cen (nth 2 r))
        (ed:SAR:hl site T)
        (setq ed:SAR:*hl* site)
        (ed:c1:say (strcat "  대지 경계 " (itoa (- (length (nth 3 r)) (nth 4 r))) "곳, 지금 면적 " (ed:SAR:m2 (/ a u))
                           (if (= u 1.0) " (m 단위 도면으로 봄)" "")
                           (if (> (nth 4 r) 0) (strcat " — 똑같이 겹친 경계 " (itoa (nth 4 r)) "곳은 한 번만 셈") "")))
        (if (setq tgt (ed:SAR:ask-area))
          (progn
            (setq k (sqrt (/ (* tgt u) a)))
            (ed:c1:say (strcat "  지금 " (ed:SAR:m2 (/ a u)) " → 공부상 " (ed:SAR:m2 tgt) ", 면적 차이 "
                               (ed:SAR:sgn (- tgt (/ a u)) 2) "㎡ (" (ed:SAR:sgn (* 100.0 (- (/ (* tgt u) a) 1.0)) 2)
                               "%), 길이 " (rtos k 2 6) "배"))
            (cond
              ((< (abs (- tgt (/ a u))) ed:SAR:*same*) (ed:c1:say "  → 이미 공부상 면적과 같습니다.") (setq tgt nil))
              ((> (abs (- k 1.0)) ed:SAR:*warn*)
                (initget "Y N")
                (setq kw (getkword (strcat "\n길이가 " (rtos (* 100.0 ed:SAR:*warn*) 2 0)
                                           "% 넘게 바뀝니다. 면적 숫자와 선택한 경계가 맞습니까? [계속(Y)/취소(N)] <취소>: ")))
                (if (/= kw "Y") (progn (ed:c1:say "  → 바꾸지 않았습니다.") (setq tgt nil)))))))
        (if tgt
          (progn
            (setq go T oth (list nil 0))
            (while go
              (setq keep (= (ed:c1:cfg-get cfg "keep") "1"))
              (initget "E K")
              (setq p (getpoint (strcat "\n움직이지 않을 기준점 또는 [함께 바꿀 객체(E)/원본 남기기(K)] — 함께 "
                                        (itoa (length (car oth))) "개, 원본 " (if keep "남김" "안 남김") " <대지 중심>: ")))
              (cond
                ((= p "E") (setq oth (ed:SAR:ask-others site)) (ed:SAR:hl site T)
                  (if (> (cadr oth) 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa (cadr oth)) "개는 뺐습니다."))))
                ((= p "K") (setq cfg (ed:c1:cfg-set cfg "keep" (if keep "0" "1"))) (ed:c1:cfg-save "ED_SAR" cfg))
                (T (setq go nil p (if p (trans p 1 0) cen)))))))
        (ed:SAR:hl site nil)
        (setq ed:SAR:*hl* nil)
        (if tgt
          (progn
            (setq res (ed:SAR:apply site (car oth) p k keep) chk (ed:SAR:read (car res)))
            (setq done (+ done (cadr res)) fail (+ fail (caddr res)) skip (+ skip (cadr oth)))
            (if (and (= (length (car res)) (length site)) (car chk))
              (ed:c1:say (strcat "  → 맞춤: " (ed:SAR:m2 (/ a u)) " → " (ed:SAR:m2 (/ (nth 1 chk) u))
                                 (if keep " (사본)" "") ", 꼭짓점 이동 최대 "
                                 (rtos (* (abs (- k 1.0)) (ed:SAR:far (nth 3 r) p) (if (= u 1.0) 1000.0 1.0)) 2 0) "mm"))
              (ed:c1:say "  → 바꾸지 못한 경계가 있습니다. U 로 되돌린 뒤 확인하세요.")))))))
  (ed:c1:report "ED_SAR" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 대지 면적 맞춤 로드 완료 — 명령: ED_SAR")
(princ)
