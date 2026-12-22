;;;@ID        ED_CUD
;;;@이름      절단선
;;;@분류      Architecture
;;;@명령      ED_CUD
;;;@유형      A
;;;@버전      0.1.6
;;;@기준버전  0.1.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.0 최초 — 두 점 사이에 절단선(가운데 지그재그 절단 기호)을 폴리선으로 그림. 크기(S) 기본 100 = A3 1:100 기준, 크기에 따라 가운데 절단 기호만 커지고 작아짐. 쌍절단선(D) = 나란한 두 줄, 크기 100 에서 간격 50 (관리자 2026-11-24, 참고 도면 D:\Temp\CUD.dxf)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 두 점을 찍으면 그 사이에 가운데 절단 기호가 있는 절단선을 그립니다.
;;; 사용법 : ED_CUD → 첫 점 또는 [크기(S)/쌍절단선(D)] → 둘째 점 → 반복 → Enter = 끝
;;; 크기   : 크기(S) — 기본 100 (A3 1:100 기준). 50 이면 가운데 절단 기호가 절반 크기. 선 길이는 찍은 두 점 그대로
;;; 쌍절단선: 쌍절단선(D) — 켜고 끄기. 찍은 두 점을 가운데로 나란한 두 줄, 간격은 크기 100 에서 50 (크기에 비례)
;;; 기호   : 두 점의 가운데에 지그재그 (크기 100 에서 폭 약 107, 위아래 약 93씩). 왼쪽에서 오른쪽으로 읽히는 방향으로 그림
;;;          (오른쪽에서 왼쪽으로 찍어도 같은 모양)
;;; 선     : 폴리선 1개(쌍절단선은 2개), 레이어 SYM (없으면 6번색으로 만들고, 있으면 색을 바꾸지 않음), ByLayer
;;; 기억   : 크기, 쌍절단선 켜짐·꺼짐
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CUD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CUD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 참고 도면 D:\Temp\CUD.dxf (관리자 2026-11-24): 폴리선 1개 레이어 SYM, 꼭짓점 6개, 폭 0.
;;;  가운데 지그재그(크기 100 기준, 기호 가운데에서): 양끝 ±53.69064 · 꼭짓점 (-18.569068, -92.847669) (18.569068, 92.847669)
;;;  (왼쪽 → 오른쪽으로 읽을 때 앞 꼭짓점이 아래, 뒤 꼭짓점이 위)
;;; 기억하는 설정: size 크기 · dbl 쌍절단선 (1 켜짐 / 0 꺼짐)
(setq ed:CUD:*defaults* '(("size" . "100") ("dbl" . "0")))
(setq ed:CUD:*base* 100.0)     ; 기준 크기 (A3 1:100) — 아래 길이들이 이 크기의 값
(setq ed:CUD:*hw* 53.69064)    ; 절단 기호 반폭 (기호 가운데 → 양끝)
(setq ed:CUD:*px* 18.569068)   ; 꼭짓점의 선 방향 거리 (기호 가운데에서)
(setq ed:CUD:*py* 92.847669)   ; 꼭짓점 높이 (선에서)
(setq ed:CUD:*gap* 50.0)       ; 쌍절단선 두 줄 사이 간격
(setq ed:CUD:*lay* "SYM")      ; 레이어
(setq ed:CUD:*lcol* 6)         ; 레이어가 없을 때 만드는 색 (사무소 규칙 SYM 6)

(defun ed:CUD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:CUD:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:CUD:wcs (p) (trans (ed:CUD:3 p) 1 0))

;;; 숫자 → 소수 dec 자리까지, 끝 0 없앰 (DIMZIN 은 명령 동안 0)
(defun ed:CUD:num (v dec / s)
  (setq s (rtos v 2 dec))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
(defun ed:CUD:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)

;;; ---------- 설정 ----------
(defun ed:CUD:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_CUD" ed:CUD:*defaults*))
  (if (not (ed:CUD:pos (ed:c1:cfg-get cfg "size"))) (setq cfg (ed:c1:cfg-set cfg "size" "100")))
  (if (not (member (ed:c1:cfg-get cfg "dbl") '("0" "1"))) (setq cfg (ed:c1:cfg-set cfg "dbl" "0")))
  cfg
)
(defun ed:CUD:size (cfg) (cond ((ed:CUD:pos (ed:c1:cfg-get cfg "size"))) (ed:CUD:*base*)))
(defun ed:CUD:dbl-p (cfg) (= (ed:c1:cfg-get cfg "dbl") "1"))

;;; ---------- 계산 ----------
;;; 두 점 p q (UCS) 의 방향을 왼쪽 → 오른쪽으로 (선 방향이 90도 초과 ~ 270도 이하이면 바꿈) → (p q)
;;;  수직선은 아래 → 위. 오른쪽에서 왼쪽으로 찍어도 같은 모양이 됨
(defun ed:CUD:order (p q / a)
  (setq a (angle p q))
  (if (and (> a (+ (* 0.5 pi) 1e-9)) (<= a (+ (* 1.5 pi) 1e-9))) (list q p) (list p q))
)
;;; 절단선 꼭짓점 6개 (UCS) — 두 점 p q · 크기 비율 f (크기 / 100) · 옆으로 옮김 d (왼쪽 +, 0 = 그대로)
;;;  → 점 목록 / nil (선이 절단 기호보다 짧음)
(defun ed:CUD:pts (p q f d / pq a b len u n c hw px py z)
  (setq pq (ed:CUD:order (ed:CUD:3 p) (ed:CUD:3 q)) a (car pq) b (cadr pq)
        len (distance (list (car a) (cadr a)) (list (car b) (cadr b)))
        hw (* ed:CUD:*hw* f) px (* ed:CUD:*px* f) py (* ed:CUD:*py* f) z (caddr a))
  (if (> len (+ (* 2.0 hw) 1e-6))
    (progn
      (setq u (list (/ (- (car b) (car a)) len) (/ (- (cadr b) (cadr a)) len))
            n (list (- (cadr u)) (car u))
            c (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)))
      (mapcar
        '(lambda (st)                ; st = (선 방향 거리 · 옆 거리) 기호 가운데에서, 옆은 d 만큼 더
           (list (+ (car c) (* (car st) (car u)) (* (+ (cadr st) d) (car n)))
                 (+ (cadr c) (* (car st) (cadr u)) (* (+ (cadr st) d) (cadr n)))
                 z))
        (list (list (* -0.5 len) 0.0)     ; 시작점 (왼쪽 끝)
              (list (- hw) 0.0) (list (- px) (- py)) (list px py) (list hw 0.0)
              (list (* 0.5 len) 0.0)))))
)
;;; 그릴 줄 목록 → 줄마다 꼭짓점 목록 / nil. 쌍절단선이면 두 점을 가운데로 ±간격/2
(defun ed:CUD:lines (p q f dbl / g r1 r2)
  (if dbl
    (progn
      (setq g (* 0.5 ed:CUD:*gap* f)
            r1 (ed:CUD:pts p q f g) r2 (ed:CUD:pts p q f (- g)))
      (if (and r1 r2) (list r1 r2)))
    (if (setq r1 (ed:CUD:pts p q f 0.0)) (list r1)))
)

;;; ---------- 그리기 ----------
;;; 레이어 (없으면 *lcol* 색으로 만듦, 있으면 그대로)
(defun ed:CUD:layer (nm / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:CUD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly ed:CUD:*lcol*)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 폴리선 (점은 UCS) — 현재 UCS 평면에 놓음 (OCS = UCS Z 방향)
(defun ed:CUD:pline (pts lay / nz ocs)
  (setq nz (trans '(0.0 0.0 1.0) 1 0 T)
        ocs (mapcar '(lambda (p) (trans (ed:CUD:wcs p) 0 nz)) pts))
  (entmakex (append
              (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                    (cons 90 (length ocs)) '(70 . 0) '(43 . 0.0) (cons 38 (caddr (car ocs))))
              (mapcar '(lambda (p) (list 10 (car p) (cadr p))) ocs)
              (list (cons 210 nz))))
)

;;; ---------- 입력 ----------
(defun ed:CUD:ask-size (cfg / v)
  (initget 6)
  (setq v (getreal (strcat "\n크기 (100 = A3 1:100, 가운데 절단 기호 크기) <" (ed:CUD:num (ed:CUD:size cfg) 4) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "size" (ed:CUD:num v 6))) (ed:c1:cfg-save "ED_CUD" cfg)))
  (ed:c1:say (strcat "  → 크기 " (ed:CUD:num (ed:CUD:size cfg) 4)))
  cfg
)
(defun ed:CUD:head (cfg / f)
  (setq f (/ (ed:CUD:size cfg) ed:CUD:*base*))
  (strcat "[ED_CUD 크기 " (ed:CUD:num (ed:CUD:size cfg) 4)
          (if (ed:CUD:dbl-p cfg) (strcat " · 쌍절단선 간격 " (ed:CUD:num (* ed:CUD:*gap* f) 4)) " · 한 줄") "]")
)

;;; ---------- 명령 ----------
(defun c:ED_CUD (/ *error* st cfg run p q f ls lay n)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CUD] 오류: " msg)))
    (princ))
  (setq cfg (ed:CUD:load))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq n 0 run T)
  (while run
    (initget "S D")
    (setq p (getpoint (strcat "\n" (ed:CUD:head cfg) " 첫 점 또는 [크기(S)/쌍절단선(D)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (setq cfg (ed:CUD:ask-size cfg)))
      ((= p "D")
        (setq cfg (ed:c1:cfg-set cfg "dbl" (if (ed:CUD:dbl-p cfg) "0" "1")))
        (ed:c1:cfg-save "ED_CUD" cfg)
        (ed:c1:say (if (ed:CUD:dbl-p cfg) "  → 쌍절단선 켬 (나란한 두 줄)" "  → 쌍절단선 끔 (한 줄)")))
      (T
        (setq q (getpoint p "\n둘째 점: "))
        (cond
          ((null q) nil)
          ((setq ls (ed:CUD:lines p q (setq f (/ (ed:CUD:size cfg) ed:CUD:*base*)) (ed:CUD:dbl-p cfg)))
            (setq lay (ed:CUD:layer ed:CUD:*lay*))
            (foreach pts ls
              (if (ed:CUD:pline pts lay) (setq n (1+ n)))))
          (T (ed:c1:say (strcat "  → 두 점 사이가 절단 기호 폭(" (ed:CUD:num (* 2.0 ed:CUD:*hw* f) 2) ")보다 짧습니다.")))))))
  (ed:c1:say (strcat "[ED_CUD] 절단선 " (itoa n) "줄 (레이어 " ed:CUD:*lay* ")"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 절단선 로드 완료 — 명령: ED_CUD")
(princ)
