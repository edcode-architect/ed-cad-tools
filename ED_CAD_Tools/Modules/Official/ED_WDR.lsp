;;;@ID        ED_WDR
;;;@이름      창호 넣기
;;;@분류      Architecture
;;;@명령      ED_WDR
;;;@유형      B
;;;@버전      0.1.2
;;;@기준버전  0.1.1
;;;@상태      CAD 실행 검증 (LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD, 관리자 확인 2026-12-11)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 WDR — GstarCAD 는 스크립트 U 한 번만 다름, 키보드 U 는 관리자 확인)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.2 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-11, 대안 CAD 3종 포함), 동작은 0.1.0 그대로. [0.1.1] 머리말만 - @시험CAD 에 BricsCAD·ZWCAD·GstarCAD (대안 CAD 자동 시험 2026-12-11), 동작은 0.1.0 그대로. [0.1.0] 처음 만듦 - 대화창에서 종류·개구부 폭(폭 입력 또는 두 점)·문틀 깊이를 정하고, 벽 면에서 개구부를 찍으면 벽을 끊고 끝을 막은 뒤 창호를 그림. 종류 6가지(외여닫이문·양여닫이문·외미닫이문·미서기창·이중 미서기창·고정창), 모양은 확정 시안 2 (관리자 확정 2026-12-10). 문틀 깊이 = 벽 두께 + 양쪽 돌출(기본 25) 또는 직접 입력(벽 중심), 창 프레임은 크기 고정·벽 중심(창짝·유리는 외부 쪽, 12-11), 창대 선은 선택한 외부·내부 모서리에서 개구부 크기만큼. 창호 번호 기호 없음
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 벽에 문·창을 넣습니다. 벽 선을 끊어 끝을 막고, 창호 모양을 그립니다.
;;; 사용법 : ED_WDR → 대화창(종류·개구부 폭·문틀 깊이) → [넣기 시작] → 개구부 첫 점(벽 구조체 면 위, 보통 끝점·근처점 스냅)
;;;          → 폭 입력이면 둘째 점 쪽 방향점, 두 점이면 둘째 점 → 종류에 따라 아래 → 다음 개구부 …
;;;          넣기 전 빈 Enter = 대화창 다시, 넣은 뒤 빈 Enter = 끝. 첫 점 물음에서 S = 대화창 (스크립트 실행 중에는 대화창 없이)
;;; 폭     : 폭 입력(기본) — 종류마다 마지막 폭 기억 (처음 값 외여닫이 900 · 양여닫이 1800 · 외미닫이 1100 · 창 1200)
;;;          두 점 — 벽 면 두 점 사이를 벽 방향으로 잰 길이
;;; 문     : 열리는 쪽 벽 선 선택 (빈 Enter = 지난번과 같은 쪽 — 첫 점에서 둘째 점을 볼 때 왼쪽·오른쪽)
;;;          여닫이는 그쪽으로 열리고, 미닫이는 그쪽 면에 문짝·레일 상자
;;;          외여닫이는 첫 점이 경첩, 미닫이는 첫 점 → 둘째 점 쪽으로 밀림
;;;          문틀 깊이 = 벽 두께 + 양쪽 돌출 (기본 25씩, 마감선이 없어도) 또는 직접 입력한 깊이 (벽 중심에 맞춤)
;;; 창     : 외부 쪽 모서리 → 내부 쪽 모서리 (각 점에서 개구부 크기만큼 창대 선, 빈 Enter = 그쪽 창대 선 없음)
;;;          창 프레임은 크기 고정 (미서기 100 · 이중 미서기 125×2 · 고정 150), 벽 두께와 상관없이 벽 중심
;;;          창짝·유리 홈은 외부 쪽 (외부 쪽 모서리로 정함, 둘 다 빈 Enter 면 지난번과 같은 쪽)
;;; 벽     : 첫 점 아래의 벽 선과 같은 레이어로 가장 가까운 나란한 선(1000 안)을 맞은편 면으로 봄.
;;;          두 면 사이 선과 바깥쪽 200 간격 안에 이어진 선(단열·마감)도 개구부에서 끊음.
;;;          구조체 끝은 두 면 사이를 막고, 바깥쪽 선이 있으면 가장 바깥 선에서 구조체 면까지 막음
;;;          (실내 마감 레이어 FIN 만 있는 쪽은 막지 않음 — BW 마감 정리 끔과 같음)
;;;          대상은 선·열린 폴리선의 곧은 구간 (닫힌 폴리선 벽은 분해 후). 중심선(*CEN*·*CNTL*)·WID·HID 는 끊지 않음
;;; 레이어 : 창호 WID (없으면 4번색), 열린 문짝·레일 상자 HID (없으면 8번색·선종류 HID). 있으면 그 설정 그대로
;;;          객체 색: 창틀 면·창짝 테·창대 선 8번, 열림 호·닫힌 자리 선 9번, 그 밖 ByLayer
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:WDR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; 제공 함수
;;;   ed:c1:say        명령창에 한 줄 출력
;;;   ed:c1:begin/end  시스템 변수 저장·복원 + UNDO 한 번에 되돌리기 묶음
;;;   ed:c1:cancel-p   ESC 취소인지 판별
;;;   ed:c1:locked-p   잠긴 레이어 객체인지 판별
;;;   ed:c1:report     "처리 n / 건너뜀 m / 실패 k" 출력
;;;   ed:c1:open       파일 열기 (인코딩 인자를 받지 않는 GstarCAD 는 인코딩 없이)
;;;   ed:c1:cmd-s      명령 목록을 command-s 로 실행 (vl-catch-all-apply 로 부를 때 씀)
;;;   ed:c1:cfg-load/save/get/set  설정 기억 (%APPDATA%\ED_CAD_Tools\settings\ID.txt)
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

(defun ed:c1:cfg-save (id alist / h)
  (if (setq h (ed:c1:open (ed:c1:cfg-file id) "w" "utf8"))
    (progn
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
;;; [기능 구역] ED_WDR — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정 (모두 대화창 값, side 만 명령창)
;;;   type  종류 번호 1~6 · mode W = 폭 입력 / P = 두 점 · w1~w6 종류별 개구부 폭
;;;   dmode A = 문틀 깊이 벽 두께 + 양쪽 돌출 / D = 직접 입력 (벽 중심) · prot 한쪽 돌출 · ddep 직접 입력 깊이
;;;   side  창의 실내 쪽 · open 문이 열리는 쪽 (L = 첫 점에서 둘째 점을 볼 때 왼쪽 / R = 오른쪽)
(setq ed:WDR:*defaults* '(("type" . "1") ("mode" . "W")
                          ("w1" . "900") ("w2" . "1800") ("w3" . "1100") ("w4" . "1200") ("w5" . "1200") ("w6" . "1200")
                          ("dmode" . "A") ("prot" . "25") ("ddep" . "250") ("side" . "L") ("open" . "L")))
(setq ed:WDR:*d-min* 100.0)   ; 직접 입력 문틀 깊이의 최소 (턱 모서리 45 + 닫힌 자리 띠 45 보다 깊게)
(setq ed:WDR:*names* '("외여닫이문" "양여닫이문" "외미닫이문" "미서기창" "이중 미서기창" "고정창"))
(setq ed:WDR:*min-w* '(300.0 400.0 300.0 400.0 400.0 300.0))   ; 종류별 가장 좁은 개구부 (모양이 겹치지 않는 폭)

;;; 레이어 (없을 때 만드는 색·선종류)
(setq ed:WDR:*lay-w* "WID" ed:WDR:*col-w* 4)                     ; 창호
(setq ed:WDR:*lay-h* "HID" ed:WDR:*col-h* 8 ed:WDR:*lt-h* "HID")  ; 열린 문짝·레일 상자
(setq ed:WDR:*lt-alt* "HIDDEN")                                   ; HID 를 못 찾을 때
(setq ed:WDR:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "iso.lin" "default.lin" "acadiso.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))
(setq ed:WDR:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8)))   ; 도면·선종류 파일에 HID 가 없을 때 (ED_DTD 와 같은 값)

;;; 창호 모양 고정값 — 확정 시안 2 (Docs\검증\창호_모양_시안2_생성.js) 그대로
(setq ed:WDR:*prot* 25.0)                       ; 문틀 양쪽 돌출 기본값 (Q5, 대화창에서 바꿈)
;; 여닫이 문틀: 몸 30 · 턱 15 · 닫힌 자리 띠 45 · 턱 모서리 45 · 문짝 35
(setq ed:WDR:*df-body* 30.0 ed:WDR:*df-stop* 15.0 ed:WDR:*df-band* 45.0 ed:WDR:*df-chamf* 45.0 ed:WDR:*dleaf* 35.0)
;; 미닫이: 문틀 50 · 문짝 40 · 문틀 면에서 15 · 레일 상자 깊이 80 · 겹침 25
(setq ed:WDR:*sf* 50.0 ed:WDR:*sleaf* 40.0 ed:WDR:*soff* 15.0 ed:WDR:*sbox* 80.0 ed:WDR:*slap* 25.0)
;; 미서기창: 창틀 50 · 홈 15 · 창짝 선로 5~30 · 세로틀 60 · 유리 12.5·22.5 · 가운데 겹침 30
(setq ed:WDR:*wf* 50.0 ed:WDR:*wrec* 15.0 ed:WDR:*trk0* 5.0 ed:WDR:*trk1* 30.0 ed:WDR:*stile* 60.0
      ed:WDR:*gl0* 12.5 ed:WDR:*gl1* 22.5 ed:WDR:*meet* 30.0)
(setq ed:WDR:*w1-dep* 100.0 ed:WDR:*w2-dep* 125.0 ed:WDR:*wcen1* 150.0 ed:WDR:*wcen2* 225.0)   ; 단창·이중창 창틀 깊이, 가운데 표시선 반 길이
;; 고정창: 창틀 60 × 150 · 유리 홈 40 (v 100~136) · 유리 v 110~126, 창틀 안 12
(setq ed:WDR:*ff* 60.0 ed:WDR:*fdep* 150.0 ed:WDR:*frec* 40.0 ed:WDR:*fv0* 100.0 ed:WDR:*fv1* 136.0
      ed:WDR:*fg0* 110.0 ed:WDR:*fg1* 126.0 ed:WDR:*fgin* 12.0)
(setq ed:WDR:*c-frame* 8 ed:WDR:*c-swing* 9)    ; 객체 색 (8 = 창틀 면·창짝 테·창대 선, 9 = 열림 호·닫힌 자리 선)

;;; 벽 찾기
(setq ed:WDR:*near* 50.0)        ; 첫 점·둘째 점 가운데에서 벽 면 선까지 이 거리 안
(setq ed:WDR:*wall-min* 30.0)    ; 맞은편 면으로 보는 거리 (이보다 가까운 같은 레이어 선은 겹친 선)
(setq ed:WDR:*wall-max* 1000.0)  ; 맞은편 면을 찾는 거리
(setq ed:WDR:*fin-gap* 200.0)    ; 벽 바깥쪽에서 함께 끊을 이웃 선 사이 최대 간격 (단열·마감)
(setq ed:WDR:*excl* "*CEN*,*CNTL*")   ; 끊지 않는 레이어 (WID·HID 도)
(setq ed:WDR:*fin* "FIN")        ; 실내 마감 레이어 — 이 레이어만 있는 쪽 끝은 막지 않음
(setq ed:WDR:*tol* 1e-4 ed:WDR:*par* 1e-3)

;;; ---------- 2차원 계산 ----------
(defun ed:WDR:p2 (p) (list (car p) (cadr p)))
(defun ed:WDR:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:WDR:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:WDR:cross (a b) (- (* (car a) (cadr b)) (* (cadr a) (car b))))
(defun ed:WDR:unit (v / l)
  (setq l (sqrt (ed:WDR:dot v v)))
  (if (> l 1e-9) (list (/ (car v) l) (/ (cadr v) l)))
)
(defun ed:WDR:seg-dist (p a b / d l k)
  (setq d (ed:WDR:sub b a) l (ed:WDR:dot d d))
  (setq k (if (> l 1e-12) (max 0.0 (min 1.0 (/ (ed:WDR:dot (ed:WDR:sub p a) d) l))) 0.0))
  (distance (ed:WDR:p2 p) (list (+ (car a) (* (car d) k)) (+ (cadr a) (* (cadr d) k))))
)
(defun ed:WDR:nth-type (lst typ) (nth (1- typ) lst))
(defun ed:WDR:door-p (typ) (<= typ 3))
(defun ed:WDR:num (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)

;;; ---------- 설정 값 ----------
;;; 문자열 → 0 보다 큰 수 / nil.  ed:WDR:nn 은 0 도 받음
(defun ed:WDR:pos (v / x) (if (and v (setq x (distof (vl-string-trim " " v) 2)) (> x 0.0)) x))
(defun ed:WDR:nn (v / x) (if (and v (setq x (distof (vl-string-trim " " v) 2)) (>= x 0.0)) x))
(defun ed:WDR:wkey (typ) (strcat "w" (itoa typ)))
;;; 종류 typ 의 개구부 폭 (기억 값, 잘못되면 처음 값)
(defun ed:WDR:wid (cfg typ)
  (cond ((ed:WDR:pos (ed:c1:cfg-get cfg (ed:WDR:wkey typ))))
        ((ed:WDR:pos (ed:c1:cfg-get ed:WDR:*defaults* (ed:WDR:wkey typ))))
        (900.0))
)
;;; 폭 입력이면 그 폭, 두 점이면 nil
(defun ed:WDR:wfix (cfg typ) (if (= (ed:c1:cfg-get cfg "mode") "P") nil (ed:WDR:wid cfg typ)))
;;; 한쪽 돌출
(defun ed:WDR:prot (cfg) (cond ((ed:WDR:nn (ed:c1:cfg-get cfg "prot"))) (ed:WDR:*prot*)))
;;; 문틀 깊이: 직접 입력 / 벽 두께 TW + 양쪽 돌출. 문틀은 벽 중심에 맞춤
(defun ed:WDR:depth (cfg TW)
  (if (and (= (ed:c1:cfg-get cfg "dmode") "D") (ed:WDR:pos (ed:c1:cfg-get cfg "ddep")))
    (ed:WDR:pos (ed:c1:cfg-get cfg "ddep"))
    (+ TW (* 2.0 (ed:WDR:prot cfg))))
)

;;; ---------- 창호 모양 (지역 좌표, 순수 계산) ----------
;;; 지역 좌표: x = 첫 점(0) → 둘째 점(W), y = 외부 면(0) → 실내 면(TW). 확정 시안 2 와 같은 좌표
;;;  문은 y 0 → D 가 문틀 (벽 중심에 맞춰 그림), 창은 그릴 때 y 를 뒤집음 (TW - y, 12-11 창짝·유리가 외부 쪽)
;;; 조각: ("L" 레이어키 색 (x y) (x y)) 선 / ("P" 레이어키 색 ((x y) …)) 닫힌 폴리선 / ("A" 레이어키 색 (cx cy) r 시작각 끝각) 호(도, 반시계)
;;;  레이어키 "W" = 창호(WID), "H" = 열린 문짝·레일 상자(HID). 색 nil = ByLayer
(defun ed:WDR:L (k x1 y1 x2 y2 c) (list "L" k c (list x1 y1) (list x2 y2)))
(defun ed:WDR:R (k x1 y1 x2 y2 c) (list "P" k c (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2))))

;;; 여닫이 문틀 하나: xj 문틀 바깥 끝, s 개구부 안쪽 방향(+1 / -1), D 문틀 깊이, up = 실내(위)로 열림
;;;  u = 문틀 바깥 끝에서 안쪽, v = 열리지 않는 면 0 → 열리는 면 D
(defun ed:WDR:jamb (xj s D up / b ts c f)
  (setq b ed:WDR:*df-body* ts (+ ed:WDR:*df-body* ed:WDR:*df-stop*) c ed:WDR:*df-chamf* f (- D ed:WDR:*df-band*))
  (list "P" "W" nil
        (mapcar '(lambda (uv) (list (+ xj (* s (car uv))) (if up (cadr uv) (- D (cadr uv)))))
                (list (list b D) (list 0.0 D) (list 0.0 0.0) (list b 0.0) (list ts c) (list ts f) (list b f))))
)
;;; 여닫이 문짝 + 열림 호: hx 경첩, dir +1 = 경첩이 왼쪽, len 문짝 길이, yo 열리는 면 y, sg 열리는 쪽(+1 위)
(defun ed:WDR:leaf (hx dir len yo sg up / a)
  (setq a (if up (if (> dir 0) '(0.0 90.0) '(90.0 180.0)) (if (> dir 0) '(270.0 360.0) '(180.0 270.0))))
  (list (ed:WDR:R "W" hx yo (+ hx (* dir ed:WDR:*dleaf*)) (+ yo (* sg len)) nil)
        (list "A" "W" ed:WDR:*c-swing* (list hx yo) len (car a) (cadr a)))
)
;;; 여닫이문 (two = 양여닫이). 외여닫이는 첫 점(x 0)이 경첩. D 문틀 깊이 (y 0 에서)
(defun ed:WDR:swing (W D two up / yo sg ia ib clear out)
  (setq yo (if up D 0.0) sg (if up 1.0 -1.0)
        ia ed:WDR:*df-body* ib (- W ed:WDR:*df-body*) clear (- ib ia))
  (setq out (list (ed:WDR:jamb 0.0 1.0 D up) (ed:WDR:jamb W -1.0 D up)
                  (ed:WDR:L "W" ia yo ib yo ed:WDR:*c-swing*)
                  (ed:WDR:L "W" ia (- yo (* sg ed:WDR:*df-band*)) ib (- yo (* sg ed:WDR:*df-band*)) ed:WDR:*c-swing*)))
  (if two
    (append out (ed:WDR:leaf ia 1.0 (/ clear 2.0) yo sg up) (ed:WDR:leaf ib -1.0 (/ clear 2.0) yo sg up))
    (append out (ed:WDR:leaf ia 1.0 clear yo sg up)))
)
;;; 외미닫이문: 첫 점(x 0) → 둘째 점 쪽으로 밀림, up = 문짝·레일 상자가 위 면. D 문틀 깊이
(defun ed:WDR:slide (W D up / yo sg clear l0 l1 ly0 ly1)
  (setq yo (if up D 0.0) sg (if up 1.0 -1.0)
        clear (- (- W ed:WDR:*sf*) ed:WDR:*sf*)
        l0 (- ed:WDR:*sf* ed:WDR:*slap*) l1 (+ (- W ed:WDR:*sf*) ed:WDR:*slap*)
        ly0 (+ yo (* sg ed:WDR:*soff*)) ly1 (+ yo (* sg (+ ed:WDR:*soff* ed:WDR:*sleaf*))))
  (list (ed:WDR:R "W" 0.0 0.0 ed:WDR:*sf* D nil)
        (ed:WDR:R "W" (- W ed:WDR:*sf*) 0.0 W D nil)
        (ed:WDR:R "W" l0 ly0 l1 ly1 nil)
        (ed:WDR:R "H" (+ l0 clear) ly0 (+ l1 clear) ly1 nil)
        (ed:WDR:R "H" 0.0 yo (+ W clear) (+ yo (* sg ed:WDR:*sbox*)) nil))
)
;;; 미서기 창짝 하나: x0~x1, 선로 t0~t1, 유리 g0·g1
(defun ed:WDR:sash (x0 x1 t0 t1 g0 g1 / s)
  (setq s ed:WDR:*stile*)
  (list (ed:WDR:R "W" x0 t0 (+ x0 s) t1 nil) (ed:WDR:R "W" (- x1 s) t0 x1 t1 nil)
        (ed:WDR:L "W" (+ x0 s) t0 (- x1 s) t0 ed:WDR:*c-frame*) (ed:WDR:L "W" (+ x0 s) t1 (- x1 s) t1 ed:WDR:*c-frame*)
        (ed:WDR:L "W" (+ x0 s) g0 (- x1 s) g0 nil) (ed:WDR:L "W" (+ x0 s) g1 (- x1 s) g1 nil))
)
;;; 미서기창 한 벌 (가운데 y m, 창틀 깊이 dep). 위(y 큰) 쪽 창짝이 첫 점 쪽 — 그릴 때 뒤집혀 외부 쪽
(defun ed:WDR:sliding-set (W m dep / h mid wf r k0 k1)
  (setq h (/ dep 2.0) mid (/ W 2.0) wf ed:WDR:*wf* r ed:WDR:*wrec* k0 ed:WDR:*trk0* k1 ed:WDR:*trk1*)
  (append
    (list (list "P" "W" nil (list (list 0.0 (- m h)) (list wf (- m h)) (list wf (+ m k0)) (list (- wf r) (+ m k0))
                                  (list (- wf r) (+ m k1)) (list wf (+ m k1)) (list wf (+ m h)) (list 0.0 (+ m h))))
          (list "P" "W" nil (list (list W (- m h)) (list (- W wf) (- m h)) (list (- W wf) (- m k1)) (list (+ (- W wf) r) (- m k1))
                                  (list (+ (- W wf) r) (- m k0)) (list (- W wf) (- m k0)) (list (- W wf) (+ m h)) (list W (+ m h))))
          (ed:WDR:L "W" wf (- m h) (- W wf) (- m h) ed:WDR:*c-frame*)
          (ed:WDR:L "W" wf (+ m h) (- W wf) (+ m h) ed:WDR:*c-frame*))
    (ed:WDR:sash (- wf r) (+ mid ed:WDR:*meet*) (+ m k0) (+ m k1) (+ m ed:WDR:*gl0*) (+ m ed:WDR:*gl1*))
    (ed:WDR:sash (- mid ed:WDR:*meet*) (+ (- W wf) r) (- m k1) (- m k0) (- m ed:WDR:*gl1*) (- m ed:WDR:*gl0*)))
)
(defun ed:WDR:sliding-win (W TW / yc)
  (setq yc (/ TW 2.0))
  (append (ed:WDR:sliding-set W yc ed:WDR:*w1-dep*)
          (list (ed:WDR:L "W" (/ W 2.0) (- yc ed:WDR:*wcen1*) (/ W 2.0) (+ yc ed:WDR:*wcen1*) ed:WDR:*c-frame*)))
)
(defun ed:WDR:double-win (W TW / yc d)
  (setq yc (/ TW 2.0) d ed:WDR:*w2-dep*)
  (append (ed:WDR:sliding-set W (- yc (/ d 2.0)) d) (ed:WDR:sliding-set W (+ yc (/ d 2.0)) d)
          (list (ed:WDR:L "W" (/ W 2.0) (- yc ed:WDR:*wcen2*) (/ W 2.0) (+ yc ed:WDR:*wcen2*) ed:WDR:*c-frame*)))
)
;;; 고정창: 창틀 깊이 150 을 벽 중심에. y 값 — ya 창틀 외부 면, yd 실내 면, yv0·yv1 유리 홈, yg0·yg1 유리
(defun ed:WDR:fixed-win (W TW / y0 ya yd yv0 yv1 yg0 yg1 ff fr g0 g1 out x)
  (setq y0 (- (/ TW 2.0) (/ ed:WDR:*fdep* 2.0)) ff ed:WDR:*ff* fr ed:WDR:*frec*
        ya y0 yd (+ y0 ed:WDR:*fdep*) yv0 (+ y0 ed:WDR:*fv0*) yv1 (+ y0 ed:WDR:*fv1*)
        yg0 (+ y0 ed:WDR:*fg0*) yg1 (+ y0 ed:WDR:*fg1*)
        g0 (- ff ed:WDR:*fgin*) g1 (+ (- W ff) ed:WDR:*fgin*))
  (setq out
    (list (list "P" "W" nil (list (list 0.0 ya) (list 0.0 yd) (list ff yd) (list ff yv1) (list fr yv1) (list fr yv0) (list ff yv0) (list ff ya)))
          (list "P" "W" nil (list (list W ya) (list W yd) (list (- W ff) yd) (list (- W ff) yv1) (list (- W fr) yv1) (list (- W fr) yv0)
                                  (list (- W ff) yv0) (list (- W ff) ya)))
          (ed:WDR:L "W" g0 yg1 g1 yg1 nil)
          (ed:WDR:L "W" g0 yg0 g1 yg0 nil)
          (ed:WDR:L "W" g0 yg1 g0 yg0 nil)
          (ed:WDR:L "W" g1 yg1 g1 yg0 nil)))
  (foreach x (list ff (- W ff))
    (setq out (append out (list (ed:WDR:L "W" x yv0 x yg0 ed:WDR:*c-frame*) (ed:WDR:L "W" x yv1 x yg1 ed:WDR:*c-frame*)))))
  (append out (list (ed:WDR:L "W" ff yd (- W ff) yd ed:WDR:*c-frame*) (ed:WDR:L "W" ff ya (- W ff) ya ed:WDR:*c-frame*)))
)
;;; 종류 typ(1~6)·폭 W·벽 두께 TW·열리는 쪽 up·문틀 깊이 D (문만) → 조각 목록
(defun ed:WDR:shape (typ W TW up D)
  (cond ((= typ 1) (ed:WDR:swing W D nil up))
        ((= typ 2) (ed:WDR:swing W D T up))
        ((= typ 3) (ed:WDR:slide W D up))
        ((= typ 4) (ed:WDR:sliding-win W TW))
        ((= typ 5) (ed:WDR:double-win W TW))
        ((= typ 6) (ed:WDR:fixed-win W TW)))
)

;;; ---------- 벽 찾기 (ED_BW 0.2.8 의 방식을 옮김) ----------
;;; 벽 좌표 (s o) → 월드 점. fr = (원점 u n z) — s = 벽 방향, o = 벽 두께 방향 (n = u 의 왼쪽)
(defun ed:WDR:W (fr s o / org u n)
  (setq org (car fr) u (cadr fr) n (caddr fr))
  (list (+ (car org) (* (car u) s) (* (car n) o)) (+ (cadr org) (* (cadr u) s) (* (cadr n) o)) (cadddr fr))
)
(defun ed:WDR:s-of (fr p) (ed:WDR:dot (ed:WDR:sub p (car fr)) (cadr fr)))
(defun ed:WDR:o-of (fr p) (ed:WDR:dot (ed:WDR:sub p (car fr)) (caddr fr)))

;;; 객체의 곧은 구간 목록 ((a b) …), 월드. 선, 열린 경량 폴리선의 볼록 0 구간
(defun ed:WDR:segs (e / ed tp pts bs z i out x)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)))))
    ((and (= tp "LWPOLYLINE") (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)))
      (foreach x ed
        (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x) z) pts) bs (cons 0.0 bs)))
              ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
      (setq pts (reverse pts) bs (reverse bs) i 0)
      (while (< i (1- (length pts)))
        (if (equal (nth i bs) 0.0 1e-9) (setq out (cons (list (nth i pts) (nth (1+ i) pts)) out)))
        (setq i (1+ i)))
      (reverse out)))
)
;;; 점 p 에서 lim 안의 구간 중 방향 d 와 가장 나란한 것 (같으면 가까운 것) → (객체 a b)
(defun ed:WDR:pick-ref (lst p d lim / e sg best bs bd sc dd du)
  (setq du (ed:WDR:unit d))
  (foreach e lst
    (foreach sg (ed:WDR:segs e)
      (setq dd (ed:WDR:seg-dist p (car sg) (cadr sg)))
      (if (and du (<= dd lim) (ed:WDR:unit (ed:WDR:sub (cadr sg) (car sg))))
        (progn
          (setq sc (abs (ed:WDR:dot du (ed:WDR:unit (ed:WDR:sub (cadr sg) (car sg))))))
          (if (or (null best) (> sc (+ bs 1e-6)) (and (> sc (- bs 1e-6)) (< dd bd)))
            (setq best (list e (car sg) (cadr sg)) bs sc bd dd))))))
  best
)
;;; 벽 방향과 나란하고 s = smid 를 지나는 구간 → 행 목록 ((o 레이어 객체) …)
(defun ed:WDR:rows (lst fr smid / e sg a b sa sb u out)
  (setq u (cadr fr))
  (foreach e lst
    (foreach sg (ed:WDR:segs e)
      (setq a (car sg) b (cadr sg))
      (if (and (ed:WDR:unit (ed:WDR:sub b a))
               (< (abs (ed:WDR:cross u (ed:WDR:unit (ed:WDR:sub b a)))) ed:WDR:*par*))
        (progn
          (setq sa (ed:WDR:s-of fr a) sb (ed:WDR:s-of fr b))
          (if (<= (- (min sa sb) ed:WDR:*tol*) smid (+ (max sa sb) ed:WDR:*tol*))
            (setq out (cons (list (/ (+ (ed:WDR:o-of fr a) (ed:WDR:o-of fr b)) 2.0)
                                  (strcase (cdr (assoc 8 (entget e)))) e)
                            out)))))))
  out
)
;;; 끊어도 되는 선인가: 잠기지 않음 · 제외 레이어(중심선·WID·HID) 아님
(defun ed:WDR:cuttable-p (e / ly)
  (setq ly (strcase (cdr (assoc 8 (entget e)))))
  (and (not (ed:c1:locked-p e))
       (not (wcmatch ly (strcase ed:WDR:*excl*)))
       (not (member ly (list (strcase ed:WDR:*lay-w*) (strcase ed:WDR:*lay-h*)))))
)

;;; 개구부 첫 점 p1·둘째 점(또는 방향점) p2 (월드, 벽 면 위) · wfix 폭 입력이면 그 폭 (nil = 두 점) → 벽 정보 / 안내 문자열
;;;  벽 정보 = (fr W oO 면객체 묶음 lst) — fr 원점 = 첫 점을 벽 면에 내린 점, u = 둘째 점 쪽, 첫 점 아래 벽 면 o 0, 맞은편 면 o = oO
;;;  묶음 = 개구부에서 끊을 행 목록 (두 면과 그 사이, 바깥쪽 fin-gap 간격으로 이어진 선)
;;;  폭 입력: 방향점은 벽을 따라 정확히 찍지 않아도 됨 (첫 점에 닿은 벽 선 가운데 방향이 가장 가까운 것, 45도 안)
(defun ed:WDR:find-wall (p1 p2 wfix / d du mid nd r ss i e lst ref u n org z fr W rows key o-best lo hi srt x go cl)
  (setq d (ed:WDR:sub p2 p1) du (ed:WDR:unit d))
  (cond
    ((null du) (if wfix "방향점이 첫 점과 같습니다" "두 점이 같습니다"))
    (T
      (setq mid (if wfix
                  (list (+ (car p1) (* (car du) wfix 0.5)) (+ (cadr p1) (* (cadr du) wfix 0.5)) (cond ((caddr p1)) (0.0)))
                  (list (/ (+ (car p1) (car p2)) 2.0) (/ (+ (cadr p1) (cadr p2)) 2.0) (cond ((caddr p1)) (0.0))))
            nd (ed:WDR:unit (list (- (cadr d)) (car d)))
            r (+ ed:WDR:*wall-max* ed:WDR:*fin-gap* 100.0))
      ;; 개구부 가운데를 벽과 직각으로 가로지르는 울타리 선택 (선·폴리선)
      (setq ss (ssget "_F" (list (trans (list (- (car mid) (* r (car nd))) (- (cadr mid) (* r (cadr nd))) (caddr mid)) 0 1)
                                 (trans (list (+ (car mid) (* r (car nd))) (+ (cadr mid) (* r (cadr nd))) (caddr mid)) 0 1))
                      '((0 . "LINE,LWPOLYLINE"))))
      (setq i 0)
      (while (and ss (< i (sslength ss)))
        (setq e (ssname ss i) i (1+ i))
        (if (and (ed:WDR:cuttable-p e) (ed:WDR:segs e)) (setq lst (cons e lst))))
      (setq ref (ed:WDR:pick-ref lst (if wfix p1 mid) d ed:WDR:*near*))
      (cond
        ((null ref) (strcat "개구부 자리에서 벽 면 선을 찾지 못했습니다 (" (if wfix "첫 점을" "두 점을")
                            " 벽 구조체 면 위에 찍으세요. 닫힌 폴리선 벽은 분해 후)"))
        ((< (abs (ed:WDR:dot du (ed:WDR:unit (ed:WDR:sub (caddr ref) (cadr ref))))) (if wfix 0.7 0.999))
          (if wfix "방향점이 벽을 따라 있지 않습니다" "두 점이 벽 면을 따라 있지 않습니다"))
        (T
          (setq u (ed:WDR:unit (ed:WDR:sub (caddr ref) (cadr ref))))
          (if (< (ed:WDR:dot u d) 0.0) (setq u (list (- (car u)) (- (cadr u)))))
          (setq n (list (- (cadr u)) (car u))
                z (cond ((caddr (cadr ref))) (0.0))
                org (ed:WDR:p2 (cadr ref))
                org (list (+ (car org) (* (car u) (ed:WDR:dot (ed:WDR:sub p1 org) u)))
                          (+ (cadr org) (* (cadr u) (ed:WDR:dot (ed:WDR:sub p1 org) u))))
                fr (list org u n z)
                W (if wfix wfix (ed:WDR:s-of fr p2))
                rows (ed:WDR:rows lst fr (/ W 2.0))
                key (strcase (cdr (assoc 8 (entget (car ref))))))
          ;; 맞은편 면: 같은 레이어, wall-min ~ wall-max 사이에서 가장 가까운 행
          (foreach x rows
            (if (and (= (cadr x) key) (> (abs (car x)) ed:WDR:*wall-min*) (<= (abs (car x)) ed:WDR:*wall-max*)
                     (or (null o-best) (< (abs (car x)) (abs o-best))))
              (setq o-best (car x))))
          (if (null o-best)
            (strcat "맞은편 벽 면 선(레이어 " key ", " (ed:WDR:num ed:WDR:*wall-max*) " 안)을 찾지 못했습니다")
            (progn
              ;; 두 면 사이 + 바깥쪽으로 fin-gap 간격 안에 이어진 선
              (setq lo (min 0.0 o-best) hi (max 0.0 o-best)
                    srt (vl-sort (mapcar 'car rows) '<) go T)
              (while go
                (setq go nil)
                (foreach x srt
                  (cond ((and (< x (- lo ed:WDR:*tol*)) (>= x (- lo ed:WDR:*fin-gap*))) (setq lo x go T))
                        ((and (> x (+ hi ed:WDR:*tol*)) (<= x (+ hi ed:WDR:*fin-gap*))) (setq hi x go T)))))
              (setq cl (vl-remove-if-not '(lambda (x) (<= (- lo ed:WDR:*tol*) (car x) (+ hi ed:WDR:*tol*))) rows))
              (list fr W o-best (car ref) cl lst)))))))
)

;;; ---------- 벽 끊기·막기 ----------
;;; CAD 명령 실행 → T / nil (ED_BW 0.2.8 과 같은 방식)
(defun ed:WDR:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)
;;; BREAK: 객체 e 를 월드 점 p1 ~ p2 사이에서 끊음 (오스냅 끔) → T / nil (ED_BW 0.2.8 과 같은 방식)
(defun ed:WDR:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:WDR:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans p2 0 1))))
  (setvar "OSMODE" os)
  ok
)
;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:WDR:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND")) (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)
;;; 행 위치 o 에서 s1 ~ s2 를 끊음 → (상태 새조각목록) 상태 = 'ok / 'none / 'fail (ED_BW 0.2.8 의 do-cut)
(defun ed:WDR:do-cut (lst o s1 s2 e1 fr / e hit pm q1 q2 e0)
  (setq pm (ed:WDR:W fr (/ (+ s1 s2) 2.0) o))
  (foreach e (cons e1 lst)
    (if (and (not hit) (entget e)
             (< (distance (ed:WDR:p2 pm) (ed:WDR:p2 (vlax-curve-getClosestPointTo e pm))) ed:WDR:*tol*))
      (setq hit e)))
  (if hit
    (progn
      (setq q1 (vlax-curve-getClosestPointTo hit (ed:WDR:W fr s1 o))
            q2 (vlax-curve-getClosestPointTo hit (ed:WDR:W fr s2 o)))
      (if (> (distance q1 q2) ed:WDR:*tol*)
        (progn
          (setq e0 (entlast))
          (if (ed:WDR:brk hit q1 q2) (list 'ok (ed:WDR:after e0)) (list 'fail nil)))
        (list 'none nil)))
    (list 'none nil))
)
;;; 막는 선: s 위치에서 o1 ~ o2, 본뜰 객체 e 의 레이어·색·선종류·선종류 축척·선가중치 그대로 (ED_BW 0.2.8 의 do-close)
(defun ed:WDR:do-close (fr s o1 o2 e / ed a b)
  (setq ed (if (entget e) (entget e))
        a (ed:WDR:W fr s o1) b (ed:WDR:W fr s o2))
  (if (> (distance a b) ed:WDR:*tol*)
    (entmakex (append (list '(0 . "LINE") (cons 8 (if ed (cdr (assoc 8 ed)) (getvar "CLAYER"))))
                      (if ed (vl-remove-if-not '(lambda (x) (member (car x) '(6 62 370 48 420))) ed))
                      (list (cons 10 a) (cons 11 b)))))
)
;;; 한쪽 바깥 행들이 모두 실내 마감 레이어인가
(defun ed:WDR:fin-p (rs)
  (and rs (vl-every '(lambda (x) (wcmatch (cadr x) (strcase ed:WDR:*fin*))) rs))
)
;;; 벽 정보 wl 의 개구부 0 ~ W 를 끊고 끝을 막음 → (끊은수 막은수 실패수)
(defun ed:WDR:cut-wall (wl / fr W oO eF cl lst lo hi res r nc nl fail x side out sE)
  (setq fr (nth 0 wl) W (nth 1 wl) oO (nth 2 wl) eF (nth 3 wl) cl (nth 4 wl) lst (nth 5 wl)
        lo (min 0.0 oO) hi (max 0.0 oO) nc 0 nl 0 fail 0)
  (foreach x cl
    (setq r (ed:WDR:do-cut (append lst res) (car x) 0.0 W (caddr x) fr))
    (cond ((eq (car r) 'ok) (setq nc (1+ nc) res (append res (cadr r))))
          ((eq (car r) 'fail) (setq fail (1+ fail)))))
  (foreach sE (list 0.0 W)
    ;; 구조체 두 면 사이
    (if (ed:WDR:do-close fr sE 0.0 oO eF) (setq nl (1+ nl)))
    ;; 바깥쪽: 가장 바깥 선 → 구조체 면 (실내 마감만 있는 쪽은 막지 않음)
    (foreach side (list (list (vl-remove-if-not '(lambda (x) (< (car x) (- lo ed:WDR:*tol*))) cl) lo 'min)
                        (list (vl-remove-if-not '(lambda (x) (> (car x) (+ hi ed:WDR:*tol*))) cl) hi 'max))
      (if (and (car side) (not (ed:WDR:fin-p (car side))))
        (progn
          (setq out (car side))
          (foreach x (car side)
            (if (if (eq (caddr side) 'min) (< (car x) (car (car out))) (> (car x) (car (car out)))) (setq out (list x))))
          (if (ed:WDR:do-close fr sE (car (car out)) (cadr side) (caddr (car out))) (setq nl (1+ nl)))))))
  (list nc nl fail)
)

;;; ---------- 그리기 ----------
(defun ed:WDR:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 선종류 nm 이 도면에 있게 함 (선종류 파일에서 불러옴, 없으면 *ltdefs* 정의로 만듦) → nm / nil (ED_DTD 0.1.9 와 같은 방식)
(defun ed:WDR:ltype (nm / lts f d)
  (if (not (tblsearch "LTYPE" nm))
    (progn
      (setq lts (vla-get-Linetypes (ed:WDR:doc)))
      (foreach f ed:WDR:*lin-files*
        (if (and (not (tblsearch "LTYPE" nm)) (findfile f))
          (vl-catch-all-apply 'vla-Load (list lts nm f))))
      (if (and (not (tblsearch "LTYPE" nm)) (setq d (assoc nm ed:WDR:*ltdefs*)))
        (vl-catch-all-apply 'entmake
          (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                              (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                              (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                        (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d)))))))))
  (if (tblsearch "LTYPE" nm) nm)
)
;;; 레이어 (없으면 색 col·선종류 lt 로 만듦, 있으면 그대로) → 이름 (만들지 못하면 현재 레이어)
(defun ed:WDR:layer (nm col lt / ly l2)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:WDR:doc)) nm)))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Color (list ly col))
          (if (and lt (setq l2 (cond ((ed:WDR:ltype lt)) ((ed:WDR:ltype ed:WDR:*lt-alt*)))))
            (vl-catch-all-apply 'vla-put-Linetype (list ly l2)))))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 지역 좌표 → 월드. lf = (fr o0 sg): 지역 y 0 = 벽 두께 방향 o0, y 가 커지면 o 가 sg 쪽으로 (sg -1 = 뒤집힘)
(defun ed:WDR:wp (lf p)
  (ed:WDR:W (car lf) (car p) (+ (cadr lf) (* (caddr lf) (cadr p))))
)
;;; 조각 하나 그리기 → 객체 / nil. lays = (("W" . 레이어) ("H" . 레이어))
(defun ed:WDR:emit (lf pc lays / k c ly z cen r p1 p2 a1 a2 x)
  (setq k (car pc) ly (cdr (assoc (cadr pc) lays)) c (caddr pc) z (cadddr (car lf)))
  (cond
    ((= k "L")
      (entmakex (append (list '(0 . "LINE") (cons 8 ly)) (if c (list (cons 62 c)))
                        (list (cons 10 (ed:WDR:wp lf (nth 3 pc))) (cons 11 (ed:WDR:wp lf (nth 4 pc)))))))
    ((= k "P")
      (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 ly)) (if c (list (cons 62 c)))
                        (list '(100 . "AcDbPolyline") (cons 90 (length (nth 3 pc))) '(70 . 1) (cons 38 z))
                        (mapcar '(lambda (q / w) (setq w (ed:WDR:wp lf q)) (list 10 (car w) (cadr w))) (nth 3 pc)))))
    ((= k "A")
      (setq x (nth 3 pc) r (nth 4 pc)
            cen (ed:WDR:wp lf x)
            p1 (ed:WDR:wp lf (list (+ (car x) (* r (cos (* pi (/ (nth 5 pc) 180.0))))) (+ (cadr x) (* r (sin (* pi (/ (nth 5 pc) 180.0)))))))
            p2 (ed:WDR:wp lf (list (+ (car x) (* r (cos (* pi (/ (nth 6 pc) 180.0))))) (+ (cadr x) (* r (sin (* pi (/ (nth 6 pc) 180.0)))))))
            a1 (angle (ed:WDR:p2 cen) (ed:WDR:p2 p1)) a2 (angle (ed:WDR:p2 cen) (ed:WDR:p2 p2)))
      ;; 지역 좌표가 뒤집힌 쪽(sI = -1)이면 반시계 방향이 바뀌므로 시작·끝을 바꿈
      (if (< (caddr lf) 0) (setq x a1 a1 a2 a2 x))
      (entmakex (append (list '(0 . "ARC") (cons 8 ly)) (if c (list (cons 62 c)))
                        (list (cons 10 cen) (cons 40 r) (cons 50 a1) (cons 51 a2))))))
)
;;; 창대 선: 선택한 모서리 p(월드)에서 개구부 가운데 쪽으로 벽 방향 W 만큼 (Q11, 벽 면에 맞추지 않음)
(defun ed:WDR:sill (fr W p ly / u dir q z)
  (setq u (cadr fr) z (cond ((caddr p)) ((cadddr fr)))
        dir (if (> (ed:WDR:s-of fr p) (/ W 2.0)) -1.0 1.0)
        q (list (+ (car p) (* dir W (car u))) (+ (cadr p) (* dir W (cadr u))) z))
  (entmakex (list '(0 . "LINE") (cons 8 ly) (cons 62 ed:WDR:*c-frame*) (list 10 (car p) (cadr p) z) (cons 11 q)))
)

;;; ---------- 한 자리 넣기 ----------
;;; wl 벽 정보, typ 종류, 점은 모두 월드 (nil 가능)
;;;  문: popen 열리는 쪽 벽 선을 선택한 점 (nil = 지난번과 같은 쪽). 문틀은 벽 중심에 맞춤 (양쪽 돌출)
;;;  창: pext·pint 외부·내부 모서리 (nil = 그쪽 창대 선 없음) — 실내 쪽은 이 점으로 정함 (둘 다 없으면 지난번 쪽)
;;;  → (cfg 끊은수 막은수 실패수 그린객체목록) / 안내 문자열
(defun ed:WDR:place (wl typ popen pext pint cfg / fr W oO mid sI up oExt TW D lf lays made c pc)
  (setq fr (nth 0 wl) W (nth 1 wl) oO (nth 2 wl) mid (/ oO 2.0) TW (abs oO) D (ed:WDR:depth cfg TW))
  (cond
    ((< W (ed:WDR:nth-type ed:WDR:*min-w* typ))
      (strcat "개구부 폭 " (ed:WDR:num W) " 이 " (ed:WDR:nth-type ed:WDR:*names* typ) " 에는 좁습니다 ("
              (ed:WDR:num (ed:WDR:nth-type ed:WDR:*min-w* typ)) " 이상)"))
    ((and (ed:WDR:door-p typ) (< D ed:WDR:*d-min*))
      (strcat "문틀 깊이 " (ed:WDR:num D) " 가 너무 얕습니다 (" (ed:WDR:num ed:WDR:*d-min*) " 이상)"))
    (T
      (if (ed:WDR:door-p typ)
        ;; 문: 지역 y 는 o 가 커지는 쪽(첫 점 → 둘째 점의 왼쪽)으로, 문틀 y 0 = 벽 o 작은 면 - 한쪽 돌출
        (setq up (if popen (> (ed:WDR:o-of fr popen) mid) (/= (ed:c1:cfg-get cfg "open") "R"))
              lf (list fr (- (min 0.0 oO) (/ (- D TW) 2.0)) 1)
              cfg (ed:c1:cfg-set cfg "open" (if up "L" "R")))
        ;; 창: 실내 쪽 sI (+1 = o 가 큰 쪽), 지역 y 를 뒤집어 그림 (y 0 → 실내 면)
        (setq sI (cond (pext (if (> (ed:WDR:o-of fr pext) mid) -1 1))
                       (pint (if (> (ed:WDR:o-of fr pint) mid) 1 -1))
                       ((= (ed:c1:cfg-get cfg "side") "R") -1)
                       (T 1))
              oExt (if (> sI 0) (min 0.0 oO) (max 0.0 oO))
              lf (list fr (+ oExt (* sI TW)) (- sI))
              up T
              cfg (ed:c1:cfg-set cfg "side" (if (> sI 0) "L" "R"))))
      (setq c (ed:WDR:cut-wall wl))
      (setq lays (list (cons "W" (ed:WDR:layer ed:WDR:*lay-w* ed:WDR:*col-w* nil))
                       (cons "H" (ed:WDR:layer ed:WDR:*lay-h* ed:WDR:*col-h* ed:WDR:*lt-h*))))
      (foreach pc (ed:WDR:shape typ W TW up D)
        (if (setq pc (ed:WDR:emit lf pc lays)) (setq made (cons pc made))))
      (if (not (ed:WDR:door-p typ))
        (foreach pc (list pext pint)
          (if (and pc (setq pc (ed:WDR:sill fr W pc (cdr (assoc "W" lays))))) (setq made (cons pc made)))))
      (list cfg (car c) (cadr c) (caddr c) (reverse made))))
)
;;; 시험·다른 곳에서 부르기: 두 점(폭 입력이면 첫 점·방향점)부터 한 번에 → place 결과 / 안내 문자열
(defun ed:WDR:run (typ p1 p2 popen pext pint cfg / wl)
  (setq wl (ed:WDR:find-wall p1 p2 (ed:WDR:wfix cfg typ)))
  (if (= (type wl) 'STR) wl (ed:WDR:place wl typ popen pext pint cfg))
)

;;; ---------- 대화창 ----------
;;;  명령을 치면 먼저 뜸. [넣기 시작] → 명령창에서 개구부 찍기, 넣기 전 빈 Enter·S = 대화창 다시
(setq ed:WDR:*dcl*
  '("ed_wdr : dialog {"
    "  label = \"창호 넣기 (ED_WDR)\";"
    "  : boxed_radio_column {"
    "    key = \"type\"; label = \"창호 종류\";"
    "    : radio_button { key = \"t1\"; label = \"외여닫이문 - 첫 점이 경첩\"; }"
    "    : radio_button { key = \"t2\"; label = \"양여닫이문\"; }"
    "    : radio_button { key = \"t3\"; label = \"외미닫이문 - 첫 점에서 둘째 점 쪽으로 밀림\"; }"
    "    : radio_button { key = \"t4\"; label = \"미서기창 - 창틀 100, 벽 중심\"; }"
    "    : radio_button { key = \"t5\"; label = \"이중 미서기창 - 창틀 125 × 2, 벽 중심\"; }"
    "    : radio_button { key = \"t6\"; label = \"고정창 - 창틀 150, 벽 중심\"; }"
    "  }"
    "  : boxed_column { label = \"개구부 폭\";"
    "    : radio_column { key = \"mode\";"
    "      : radio_button { key = \"mw\"; label = \"폭 입력 - 첫 점을 찍고 둘째 점 쪽 방향만 찍음\"; }"
    "      : radio_button { key = \"mp\"; label = \"두 점으로 - 벽 면 두 점 사이 (벽 방향 길이)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"wid\"; label = \"폭\"; edit_width = 8; fixed_width = true; }"
    "      : text { key = \"widt\"; width = 36; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"문틀 깊이 (문)\";"
    "    : radio_column { key = \"dmode\";"
    "      : radio_button { key = \"da\"; label = \"벽 두께 + 양쪽 돌출\"; }"
    "      : radio_button { key = \"dd\"; label = \"직접 입력 - 벽 중심에 맞춤\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"prot\"; label = \"돌출\"; edit_width = 6; fixed_width = true; }"
    "      : edit_box { key = \"ddep\"; label = \"깊이\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "  }"
    "  : text { label = \"창틀은 크기 고정, 벽 두께와 상관없이 벽 중심. 레이어: 창호 WID · 열린 문짝·레일 상자 HID\"; }"
    "  : text { key = \"flow\"; width = 72; }"
    "  : text { key = \"msg\"; width = 72; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"넣기 시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"취소\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))
;;; 대화창이 열린 동안: 종류별 폭 칸 값(문자열 6개)·지금 종류
(setq ed:WDR:*dtab* nil ed:WDR:*dtyp* 1)

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:WDR:*nodlg* 를 켬
(defun ed:WDR:no-dlg-p () (or ed:WDR:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(defun ed:WDR:put-nth (i v lst / k out)
  (setq k 0)
  (foreach x lst (setq out (cons (if (= k i) v x) out) k (1+ k)))
  (reverse out)
)
(defun ed:WDR:flow-txt (typ)
  (if (ed:WDR:door-p typ)
    "넣는 순서: 첫 점 → 둘째 점(쪽) → 열리는 쪽 벽 선 선택"
    "넣는 순서: 첫 점 → 둘째 점(쪽) → 외부 쪽 모서리 → 내부 쪽 모서리 (각 모서리에서 창대 선)")
)
(defun ed:WDR:dlg-sync (/ door)
  (setq door (ed:WDR:door-p ed:WDR:*dtyp*))
  (mode_tile "wid" (if (= (get_tile "mode") "mp") 1 0))
  (mode_tile "dmode" (if door 0 1))
  (mode_tile "prot" (if (and door (/= (get_tile "dmode") "dd")) 0 1))
  (mode_tile "ddep" (if (and door (= (get_tile "dmode") "dd")) 0 1))
  (set_tile "widt" (strcat (ed:WDR:nth-type ed:WDR:*names* ed:WDR:*dtyp*) " - "
                           (ed:WDR:num (ed:WDR:nth-type ed:WDR:*min-w* ed:WDR:*dtyp*)) " 이상"))
  (set_tile "flow" (ed:WDR:flow-txt ed:WDR:*dtyp*))
)
;;; 종류를 바꾸면 지금 폭 칸을 그 종류 몫으로 두고 새 종류의 폭을 보임
(defun ed:WDR:on-type (v / n)
  (setq n (atoi (substr v 2)))
  (if (<= 1 n 6)
    (progn
      (setq ed:WDR:*dtab* (ed:WDR:put-nth (1- ed:WDR:*dtyp*) (get_tile "wid") ed:WDR:*dtab*)
            ed:WDR:*dtyp* n)
      (set_tile "wid" (nth (1- n) ed:WDR:*dtab*))
      (ed:WDR:dlg-sync)))
)
(defun ed:WDR:dlg-init (cfg / i)
  (setq ed:WDR:*dtyp* (ed:WDR:typ cfg) ed:WDR:*dtab* nil i 6)
  (while (> i 0)
    (setq ed:WDR:*dtab* (cons (ed:WDR:num (ed:WDR:wid cfg i)) ed:WDR:*dtab*) i (1- i)))
  (set_tile "type" (strcat "t" (itoa ed:WDR:*dtyp*)))
  (set_tile "wid" (nth (1- ed:WDR:*dtyp*) ed:WDR:*dtab*))
  (set_tile "mode" (if (= (ed:c1:cfg-get cfg "mode") "P") "mp" "mw"))
  (set_tile "dmode" (if (= (ed:c1:cfg-get cfg "dmode") "D") "dd" "da"))
  (set_tile "prot" (ed:c1:cfg-get cfg "prot"))
  (set_tile "ddep" (ed:c1:cfg-get cfg "ddep"))
  (set_tile "msg" "")
  (action_tile "type" "(ed:WDR:on-type $value)")
  (action_tile "mode" "(ed:WDR:dlg-sync)")
  (action_tile "dmode" "(ed:WDR:dlg-sync)")
  (ed:WDR:dlg-sync)
)
;;; 대화창 칸 → cfg (검사 없이)
(defun ed:WDR:dlg-grab (cfg / i)
  (setq ed:WDR:*dtab* (ed:WDR:put-nth (1- ed:WDR:*dtyp*) (get_tile "wid") ed:WDR:*dtab*)
        cfg (ed:c1:cfg-set cfg "type" (itoa ed:WDR:*dtyp*)) i 1)
  (foreach w ed:WDR:*dtab*
    (setq cfg (ed:c1:cfg-set cfg (ed:WDR:wkey i) (vl-string-trim " " w)) i (1+ i)))
  (setq cfg (ed:c1:cfg-set cfg "mode" (if (= (get_tile "mode") "mp") "P" "W"))
        cfg (ed:c1:cfg-set cfg "dmode" (if (= (get_tile "dmode") "dd") "D" "A")))
  (foreach k '("prot" "ddep") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  cfg
)
;;; 값 검사 → 안내 글 / nil (문제 없음). 지금 종류의 폭과 (문이면) 문틀 깊이만
(defun ed:WDR:dlg-check (cfg / typ w mn)
  (setq typ (ed:WDR:typ cfg) mn (ed:WDR:nth-type ed:WDR:*min-w* typ))
  (cond
    ((and (/= (ed:c1:cfg-get cfg "mode") "P") (null (setq w (ed:WDR:pos (ed:c1:cfg-get cfg (ed:WDR:wkey typ))))))
      "폭은 0보다 큰 숫자로 넣으세요.")
    ((and (/= (ed:c1:cfg-get cfg "mode") "P") (< w mn))
      (strcat (ed:WDR:nth-type ed:WDR:*names* typ) " 폭은 " (ed:WDR:num mn) " 이상으로 넣으세요."))
    ((not (ed:WDR:door-p typ)) nil)
    ((and (= (ed:c1:cfg-get cfg "dmode") "D") (not (and (setq w (ed:WDR:pos (ed:c1:cfg-get cfg "ddep"))) (>= w ed:WDR:*d-min*))))
      (strcat "문틀 깊이는 " (ed:WDR:num ed:WDR:*d-min*) " 이상의 숫자로 넣으세요."))
    ((and (/= (ed:c1:cfg-get cfg "dmode") "D") (null (ed:WDR:nn (ed:c1:cfg-get cfg "prot"))))
      "돌출은 0 이상의 숫자로 넣으세요.")
    (T nil))
)
;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:WDR:dlg (cfg / path id st er)
  (setq path (ed:c1:dcl-write ed:WDR:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_wdr" id))
    (progn
      (ed:WDR:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:WDR:dlg-grab cfg) er (ed:WDR:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_WDR] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1) (progn (ed:c1:cfg-save "ED_WDR" cfg) cfg))
)

;;; ---------- 명령 ----------
(defun ed:WDR:typ (cfg / v)
  (setq v (atoi (cond ((ed:c1:cfg-get cfg "type")) ("1"))))
  (if (<= 1 v 6) v 1)
)
(defun ed:WDR:open-txt (cfg) (if (= (ed:c1:cfg-get cfg "open") "R") "오른쪽" "왼쪽"))
;;; 한 줄 안내: 종류 · 폭 · 문틀 깊이
(defun ed:WDR:brief (cfg / typ)
  (setq typ (ed:WDR:typ cfg))
  (strcat (ed:WDR:nth-type ed:WDR:*names* typ)
          " · 폭 " (if (ed:WDR:wfix cfg typ) (ed:WDR:num (ed:WDR:wfix cfg typ)) "두 점으로")
          (if (ed:WDR:door-p typ)
            (strcat " · 문틀 깊이 " (if (= (ed:c1:cfg-get cfg "dmode") "D") (ed:WDR:num (ed:WDR:depth cfg 0.0))
                                       (strcat "벽 + 양쪽 " (ed:WDR:num (ed:WDR:prot cfg)))))
            ""))
)
;;; 열리는 쪽 벽 선 선택 → 선택한 점(월드) / nil (빈 Enter). 빗나가면 다시
(defun ed:WDR:ask-open (cfg / s go)
  (setq go T)
  (while go
    (setvar "ERRNO" 0)
    (setq s (entsel (strcat "\n열리는 쪽 벽 선 선택 (여닫이는 그쪽으로 열림, 미닫이는 그쪽 면에 문짝) <같은 쪽 — 첫 점에서 둘째 점을 볼 때 " (ed:WDR:open-txt cfg) ">: ")))
    (if (or s (/= (getvar "ERRNO") 7)) (setq go nil) (ed:c1:say "  → 선택된 것이 없습니다. 다시 선택하세요.")))
  (if s (trans (cadr s) 1 0))
)
;;; 스크립트 실행 중 S: 대화창 대신 종류 번호만 (자동 시험)
(defun ed:WDR:ask-type (cfg / v)
  (initget 6)
  (setq v (getint (strcat "\n창호 종류 번호 [1 외여닫이문 / 2 양여닫이문 / 3 외미닫이문 / 4 미서기창 / 5 이중 미서기창 / 6 고정창] <"
                          (itoa (ed:WDR:typ cfg)) ">: ")))
  (if (and v (<= 1 v 6)) (ed:c1:cfg-set cfg "type" (itoa v)) cfg)
)

(defun c:ED_WDR (/ *error* st cfg c2 typ wf run worked p1 p2 wl popen pext pint r done fail ncut ncl)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_WDR] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_WDR" ed:WDR:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil done 0 fail 0 ncut 0 ncl 0)
  ;; 대화창이 먼저 (취소 = 끝)
  (cond ((ed:WDR:no-dlg-p))
        ((setq c2 (ed:WDR:dlg cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq typ (ed:WDR:typ cfg) wf (ed:WDR:wfix cfg typ))
    (ed:c1:say (strcat "[ED_WDR] " (ed:WDR:brief cfg) " (빈 Enter = " (if worked "끝" "대화창") ")"))
    (initget "S")
    (setq p1 (getpoint (strcat "\n개구부 첫 점 지정 (벽 구조체 면 위"
                               (cond ((= typ 1) ", 경첩 쪽") ((= typ 3) ", 밀리는 쪽의 반대") (T ""))
                               ") 또는 [대화창(S)] <" (if worked "끝" "대화창") ">: ")))
    (cond
      ;; 넣기 전 빈 Enter = 대화창 다시 (취소 = 끝), 넣은 뒤 = 끝
      ((null p1)
        (cond (worked (setq run nil))
              ((ed:WDR:no-dlg-p) (setq run nil))
              ((setq c2 (ed:WDR:dlg cfg)) (setq cfg c2))
              (T (setq run nil))))
      ((= p1 "S")
        (cond ((ed:WDR:no-dlg-p) (setq cfg (ed:WDR:ask-type cfg)) (ed:c1:cfg-save "ED_WDR" cfg))
              ((setq c2 (ed:WDR:dlg cfg)) (setq cfg c2))))
      ((setq p2 (getpoint p1 (if wf (strcat "\n둘째 점 쪽 방향 지정 (폭 " (ed:WDR:num wf) "): ") "\n개구부 둘째 점 지정: ")))
        (setq p1 (trans p1 1 0) p2 (trans p2 1 0) wl (ed:WDR:find-wall p1 p2 wf))
        (if (= (type wl) 'STR)
          (ed:c1:say (strcat "  → " wl))
          (progn
            (ed:c1:say (strcat "  벽 두께 " (ed:WDR:num (abs (nth 2 wl))) " · 개구부 폭 " (ed:WDR:num (nth 1 wl))))
            (setq popen nil pext nil pint nil)
            (if (ed:WDR:door-p typ)
              (setq popen (ed:WDR:ask-open cfg))
              (progn
                (setq pext (getpoint "\n외부 쪽 모서리 지정 (창대 선 시작) <창대 선 없음>: "))
                (if pext (setq pext (trans pext 1 0)))
                (setq pint (getpoint "\n내부 쪽 모서리 지정 (창대 선 시작) <창대 선 없음>: "))
                (if pint (setq pint (trans pint 1 0)))))
            (setq r (ed:WDR:place wl typ popen pext pint cfg))
            (if (= (type r) 'STR)
              (ed:c1:say (strcat "  → " r))
              (progn
                (setq cfg (car r) worked T done (1+ done) ncut (+ ncut (nth 1 r)) ncl (+ ncl (nth 2 r)) fail (+ fail (nth 3 r)))
                (ed:c1:cfg-save "ED_WDR" cfg)
                (ed:c1:say (strcat "  → " (ed:WDR:nth-type ed:WDR:*names* typ) " W" (ed:WDR:num (nth 1 wl))
                                   " · 끊은 선 " (itoa (nth 1 r)) " · 막은 선 " (itoa (nth 2 r))
                                   (if (> (nth 3 r) 0) (strcat " · 끊지 못함 " (itoa (nth 3 r))) ""))))))))))
  (if (> done 0) (ed:c1:say (strcat "[ED_WDR] 넣은 창호 " (itoa done) " · 끊은 선 " (itoa ncut) " · 막은 선 " (itoa ncl)
                                    (if (> fail 0) (strcat " · 끊지 못함 " (itoa fail)) ""))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 창호 넣기 로드 완료 — 명령: ED_WDR")
(princ)
