;;;@ID        ED_TAB
;;;@이름      표 문자 정렬
;;;@분류      Text
;;;@명령      ED_TAB
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-24)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 @상태 CAD 실행 검증 - 관리자 화면 확인, 머리말만 (2026-12-24) / 0.1.9 한 칸의 같은 줄에 나란한 문자가 한자리로 모여 겹치던 것 고침 - 서로의 간격을 지킨 채 묶음째 정렬 (한 줄에 문자가 하나인 칸은 그대로) (2026-12-24) / 0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 JUSTIFYTEXT 명령이 없는 BricsCAD·ZWCAD 에서 문자 자리맞추기가 바뀌지 않던 문제 - 객체 특성으로 바꾸고 화면 위치는 그대로 (블록 JT, AutoCAD·LT 는 JUSTIFYTEXT 그대로, 대안 CAD 시험 2026-12-09) / 0.1.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 선·폴리선 표에서 문자마다 칸을 찾아 왼쪽·가운데·오른쪽 정렬, 세로는 칸 가운데
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선으로 그린 표 안의 문자를 칸에 맞춰 한꺼번에 정렬합니다.
;;; 사용법 : ED_TAB → 표를 창으로 선택 (문자와 표 선이 함께 들어가게, 미리 골라 두어도 됨)
;;;          → 가로 정렬 [왼쪽(L)/가운데(C)/오른쪽(R)] (Enter = 지금 설정) → 바로 정렬 → 다음 표 …
;;;          정렬한 뒤 빈 상태 Enter = 끝. 정렬 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 칸 찾기: 문자 가운데에서 왼·오른쪽으로 가장 가까운 세로선, 위·아래로 가장 가까운 가로선
;;;          (선이 겹치거나 끊겨 있어도 문자 높이를 지나는 조각이 있으면 인식). 네 방향 중 하나라도
;;;          선이 없으면 그 문자는 건드리지 않고 "칸을 못 찾음"으로 셉니다.
;;; 정렬   : 가로 — 왼쪽은 왼쪽 선 + 간격, 오른쪽은 오른쪽 선 − 간격, 가운데는 칸 가운데
;;;          세로 — 항상 칸 가운데. 한 칸에 문자가 여러 개면 묶음째 가운데로 (줄 간격 유지)
;;;          같은 줄에 나란한 문자는 서로의 간격을 지킨 채 묶음째 왼쪽·가운데·오른쪽으로
;;;          간격 = 각 문자 높이 × 배수 (기본 0.5, 설정 G)
;;;          자리맞추기도 왼쪽 중간·중간 중심·오른쪽 중간으로 바뀝니다 (나중에 내용을 고쳐도 칸에 맞게)
;;; 대상   : 문자 TEXT·MTEXT / 표 선 LINE·LWPOLYLINE의 수평·수직 직선 부분
;;;          쓰지 않는 것 — 블록 안의 선, 호, CAD 표(TABLE), 회전·뒤집힌 문자(돌아간 표)
;;; 기억   : 가로 정렬·간격은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TAB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TAB — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  jp  : L = 왼쪽 / C = 가운데 / R = 오른쪽  (세로는 항상 칸 가운데)
;;;  mul : 왼쪽·오른쪽 정렬 때 표 선 ~ 문자 사이 = 문자 높이 × 이 값
(setq ed:TAB:*defaults* '(("jp" . "C") ("mul" . "0.5")))

;;; 수평·수직 선으로 보는 기울기 허용 (선 길이에 대한 비율)
(setq ed:TAB:*slope* 0.001)

;;; 좌표 비교 허용 오차
(setq ed:TAB:*eps* 1e-6)

;;; 대상 선택 필터: 문자와 표 선 (블록 안 선은 쓰지 않음 — 관리자 결정)
(setq ed:TAB:*filter* '((0 . "TEXT,MTEXT,LINE,LWPOLYLINE")))

;;; ---------- 표 선 모으기 ----------
;;; 결과: (가로선목록 . 세로선목록)
;;;  가로선 = (y xmin xmax),  세로선 = (x ymin ymax)

;;; 선분 하나를 가로/세로 목록에 넣기 (기울어진 선분은 버림)
(defun ed:TAB:add-seg (p q hv / dx dy len)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p))
        len (sqrt (+ (* dx dx) (* dy dy))))
  (cond
    ((< len ed:TAB:*eps*) hv)
    ((<= (abs dy) (* len ed:TAB:*slope*))
      (cons (cons (list (/ (+ (cadr p) (cadr q)) 2.0) (min (car p) (car q)) (max (car p) (car q)))
                  (car hv))
            (cdr hv)))
    ((<= (abs dx) (* len ed:TAB:*slope*))
      (cons (car hv)
            (cons (list (/ (+ (car p) (car q)) 2.0) (min (cadr p) (cadr q)) (max (cadr p) (cadr q)))
                  (cdr hv))))
    (T hv))
)

;;; 폴리선 꼭짓점·볼록 값 → 직선 구간만 선분으로 (호 구간은 버림)
(defun ed:TAB:add-pline (ed hv / pts bul n i p q)
  (setq pts nil bul nil)
  (foreach g ed
    (cond ((= (car g) 10) (setq pts (cons (cdr g) pts) bul (cons 0.0 bul)))
          ((and (= (car g) 42) bul) (setq bul (cons (cdr g) (cdr bul))))))
  (setq pts (reverse pts) bul (reverse bul) n (length pts) i 0)
  (repeat (if (= 1 (logand 1 (cdr (assoc 70 ed)))) n (1- n))
    (setq p (nth i pts) q (nth (rem (1+ i) n) pts))
    (if (and q (< (abs (nth i bul)) ed:TAB:*eps*)) (setq hv (ed:TAB:add-seg p q hv)))
    (setq i (1+ i)))
  hv
)

(defun ed:TAB:lines (ss / i e ed typ hv)
  (setq hv (cons nil nil) i 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) ed (entget e) typ (cdr (assoc 0 ed)) i (1+ i))
    (cond
      ((= typ "LINE") (setq hv (ed:TAB:add-seg (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) hv)))
      ((= typ "LWPOLYLINE") (setq hv (ed:TAB:add-pline ed hv)))))
  hv
)

;;; ---------- 칸 찾기 ----------
;;; 점 c 를 둘러싼 칸 → (왼 오른 아래 위) / 한쪽이라도 선이 없으면 nil
(defun ed:TAB:cell (c hv / x y l r b t1)
  (setq x (car c) y (cadr c) l nil r nil b nil t1 nil)
  (foreach s (cdr hv)   ; 세로선: c 높이를 지나는 것
    (if (and (<= (- (cadr s) ed:TAB:*eps*) y) (<= y (+ (caddr s) ed:TAB:*eps*)))
      (cond ((< (car s) (- x ed:TAB:*eps*)) (if (or (null l) (> (car s) l)) (setq l (car s))))
            ((> (car s) (+ x ed:TAB:*eps*)) (if (or (null r) (< (car s) r)) (setq r (car s)))))))
  (foreach s (car hv)   ; 가로선: c 좌우 위치를 지나는 것
    (if (and (<= (- (cadr s) ed:TAB:*eps*) x) (<= x (+ (caddr s) ed:TAB:*eps*)))
      (cond ((< (car s) (- y ed:TAB:*eps*)) (if (or (null b) (> (car s) b)) (setq b (car s))))
            ((> (car s) (+ y ed:TAB:*eps*)) (if (or (null t1) (< (car s) t1)) (setq t1 (car s)))))))
  (if (and l r b t1) (list l r b t1))
)

;;; ---------- 문자 보조 ----------

(defun ed:TAB:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 회전·뒤집힘 없이 바로 놓인 문자인가 (돌아간 표는 다루지 않음)
(defun ed:TAB:flat-p (e / ed r z)
  (setq ed (entget e)
        r (vl-catch-all-apply 'vla-get-Rotation (list (ed:TAB:obj e)))
        z (cdr (assoc 210 ed)))
  (and (numberp r)
       (or (< (abs r) 1e-6) (< (abs (- r (* 2 pi))) 1e-6))
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (= (cdr (assoc 0 ed)) "MTEXT") (= 0 (cond ((cdr (assoc 71 ed))) (0)))))
)

;;; 문자의 가운데 점 (WCS). 회전 없는 문자만 부름
;;;  TEXT : 그룹 10(왼쪽 아래 기준) + textbox 상자의 가운데
;;;  MTEXT: 붙임점(10) + 붙임 위치(71)와 실제 글자 폭(42)·높이(43)
(defun ed:TAB:center (e / ed p tb a col row w h)
  (setq ed (entget e) p (cdr (assoc 10 ed)))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (progn
      (setq a (cdr (assoc 71 ed)) col (rem (1- a) 3) row (/ (1- a) 3)
            w (cond ((cdr (assoc 42 ed))) (0.0)) h (cond ((cdr (assoc 43 ed))) (0.0)))
      (list (+ (car p) (* w (- 0.5 (* 0.5 col))))
            (- (cadr p) (* h (- 0.5 (* 0.5 row))))))
    (progn
      (setq tb (textbox ed))
      (list (+ (car p) (/ (+ (car (car tb)) (car (cadr tb))) 2.0))
            (+ (cadr p) (/ (+ (cadr (car tb)) (cadr (cadr tb))) 2.0)))))
)

;;; 문자의 현재 정렬점 (WCS) — ED_TAL 방식
(defun ed:TAB:apt (e / ed h v)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (cdr (assoc 10 ed))
    (progn
      (setq h (cond ((cdr (assoc 72 ed))) (0))
            v (cond ((cdr (assoc 73 ed))) (0)))
      (trans (cdr (assoc (if (and (= h 0) (= v 0)) 10 11) ed)) e 0)))
)

;;; 같은 칸 묶기: ((칸 ename ...) ...)
(defun ed:TAB:group (pairs / out hit)
  (setq out nil)
  (foreach pr pairs
    (setq hit (vl-some '(lambda (g) (if (equal (car g) (car pr) ed:TAB:*eps*) g)) out))
    (if hit
      (setq out (subst (append hit (list (cadr pr))) hit out))
      (setq out (cons (list (car pr) (cadr pr)) out))))
  out
)

;;; 나란한 문자 찾기 (0.1.9): 자리맞추기를 바꾼 뒤의 문자 하나 → (ename 왼쪽x 오른쪽x 아래y 위y)
;;;  정렬점이 왼쪽 중간·중간 중심·오른쪽 중간이므로 정렬점에서 폭·높이만큼 잡음
(defun ed:TAB:ext (e jp / ed p w h tb)
  (setq ed (entget e) p (ed:TAB:apt e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (setq w (cond ((cdr (assoc 42 ed))) (0.0)) h (cond ((cdr (assoc 43 ed))) (0.0)))
    (setq tb (textbox ed) w (if tb (- (car (cadr tb)) (car (car tb))) 0.0) h 0.0))
  (if (<= h 0.0) (setq h (cdr (assoc 40 ed))))
  (list e
        (- (car p) (* w (cond ((= jp "L") 0.0) ((= jp "R") 1.0) (T 0.5))))
        (+ (car p) (* w (cond ((= jp "L") 1.0) ((= jp "R") 0.0) (T 0.5))))
        (- (cadr p) (* 0.5 h)) (+ (cadr p) (* 0.5 h)))
)
;;; 같은 줄인가 — 세로로 겹친 길이가 낮은 쪽 높이의 절반을 넘음
(defun ed:TAB:side-p (a b)
  (> (- (min (nth 4 a) (nth 4 b)) (max (nth 3 a) (nth 3 b)))
     (* 0.5 (min (- (nth 4 a) (nth 3 a)) (- (nth 4 b) (nth 3 b)))))
)
;;; 한 칸의 문자들 → 줄마다 묶음 (((ename 왼쪽x 오른쪽x 아래y 위y) ...) ...)
(defun ed:TAB:rows (ens jp / out b hit rest)
  (foreach en ens
    (setq b (ed:TAB:ext en jp) hit (list b) rest nil)
    (foreach r out
      (if (vl-some '(lambda (a) (ed:TAB:side-p a b)) r)
        (setq hit (append r hit))
        (setq rest (cons r rest))))
    (setq out (cons hit rest)))
  out
)
;;; 한 줄에 나란한 문자 묶음의 가로 옮길 거리
(defun ed:TAB:row-dx (row cell jp mul / xl xr h)
  (setq xl (apply 'min (mapcar 'cadr row)) xr (apply 'max (mapcar 'caddr row))
        ;; 표 선과 간격은 선에 닿는 쪽 문자의 높이로
        h (cdr (assoc 40 (entget (car (vl-some '(lambda (b) (if (= (if (= jp "R") (caddr b) (cadr b)) (if (= jp "R") xr xl)) b)) row))))))
  (cond ((= jp "L") (- (+ (nth 0 cell) (* h mul)) xl))
        ((= jp "R") (- (nth 1 cell) (* h mul) xr))
        (T (/ (- (+ (nth 0 cell) (nth 1 cell)) xl xr) 2.0)))
)

;;; ---------- [블록 JT] JUSTIFYTEXT 가 없는 CAD 용 자리맞추기 (TAL·TAB·TSB 같은 내용, 2026-12-09) ----------
;;; BricsCAD·ZWCAD 에는 JUSTIFYTEXT 명령이 없음 (ZWCAD 는 부르면 말없이 아무 일 안 함) → 객체 특성으로 바꿈. AutoCAD·LT 는 JUSTIFYTEXT 그대로
(defun ed:TAB:nojt-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*,ZWCAD*"))
;;; 외곽 왼쪽 아래 점 / nil
(defun ed:TAB:jbox (o / a b r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'a 'b)))
  (if (not (vl-catch-all-error-p r)) (vlax-safearray->list a))
)
;;; 문자 하나(TEXT·MTEXT) 자리맞추기를 opt 로 — 화면 위치 그대로 (바꾸기 전·뒤 외곽 왼쪽 아래가 같도록 다시 옮김)
;;;  opt = JUSTIFYTEXT 옵션 ("_TL" … "_BR" "_Left" "_Center" "_Right" "_Middle") → T / nil
(defun ed:TAB:just1 (en opt / k o mt a b0 b1 p r)
  (setq k (strcase (vl-string-left-trim "_" opt))
        o (vlax-ename->vla-object en)
        mt (= (cdr (assoc 0 (entget en))) "MTEXT")
        a (cdr (assoc k (if mt
                          '(("TL" . 1) ("TC" . 2) ("TR" . 3) ("ML" . 4) ("MC" . 5) ("MR" . 6) ("BL" . 7) ("BC" . 8) ("BR" . 9)
                            ("LEFT" . 7) ("CENTER" . 8) ("RIGHT" . 9) ("MIDDLE" . 5))
                          '(("LEFT" . 0) ("CENTER" . 1) ("RIGHT" . 2) ("MIDDLE" . 4) ("TL" . 6) ("TC" . 7) ("TR" . 8)
                            ("ML" . 9) ("MC" . 10) ("MR" . 11) ("BL" . 12) ("BC" . 13) ("BR" . 14))))))
  (if (and a (setq b0 (ed:TAB:jbox o)))
    (progn
      (setq r (vl-catch-all-apply
                '(lambda ()
                   (if mt
                     (vla-put-AttachmentPoint o a)
                     (progn
                       (setq p (vla-get-InsertionPoint o))
                       (vla-put-Alignment o a)
                       (if (/= a 0) (vla-put-TextAlignmentPoint o p))))
                   (if (setq b1 (ed:TAB:jbox o)) (vla-Move o (vlax-3d-point b1) (vlax-3d-point b0))))))
      (not (vl-catch-all-error-p r))))
)
;;; 선택 묶음 모두 (JUSTIFYTEXT ss "" opt 와 같은 일)
(defun ed:TAB:just-ss (ss opt / i)
  (setq i 0)
  (repeat (sslength ss) (ed:TAB:just1 (ssname ss i) opt) (setq i (1+ i)))
)
;;; ---------- [블록 JT 끝] ----------
;;; ---------- 처리 ----------
;;; 결과: (정렬 건너뜀(잠김) 실패 칸없음 회전)
(defun ed:TAB:apply (ss cfg / hv i e ed typ txt pairs cell skip nocell rot fail done
                              js opt mul jp ys ymid tgt pt h x to dx en)
  (setq hv (ed:TAB:lines ss) i 0 pairs nil skip 0 nocell 0 rot 0 fail 0 done 0
        jp (ed:c1:cfg-get cfg "jp")
        mul (cond ((distof (ed:c1:cfg-get cfg "mul"))) (0.5)))
  ;; 1. 문자마다 칸 찾기 (도면은 아직 바꾸지 않음)
  (repeat (sslength ss)
    (setq e (ssname ss i) ed (entget e) typ (cdr (assoc 0 ed)) i (1+ i))
    (if (member typ '("TEXT" "MTEXT"))
      (cond
        ((ed:c1:locked-p e) (setq skip (1+ skip)))
        ((not (ed:TAB:flat-p e)) (setq rot (1+ rot)))
        ((setq cell (ed:TAB:cell (ed:TAB:center e) hv)) (setq pairs (cons (list cell e) pairs)))
        (T (setq nocell (1+ nocell))))))
  (if pairs
    (progn
      ;; 2. 칸을 찾은 문자만 자리맞추기 변경 (화면 위치는 그대로) — LT 기본 명령 JUSTIFYTEXT
      ;; [호환 구역]
      (setq js (ssadd) opt (cond ((= jp "L") "_ML") ((= jp "R") "_MR") (T "_MC")))
      (foreach pr pairs (ssadd (cadr pr) js))
      (if (ed:TAB:nojt-p) (ed:TAB:just-ss js opt) (command "_.JUSTIFYTEXT" js "" opt))
      ;; 3. 칸마다: 세로는 묶음 가운데를 칸 가운데로, 가로는 줄마다 (한 줄에 여럿이면 간격을 지켜 묶음째, 0.1.9)
      (foreach g (ed:TAB:group pairs)
        (setq cell (car g)
              ys (mapcar '(lambda (en) (cadr (ed:TAB:apt en))) (cdr g))
              ymid (/ (+ (apply 'max ys) (apply 'min ys)) 2.0)
              tgt (/ (+ (nth 2 cell) (nth 3 cell)) 2.0))
        (foreach row (ed:TAB:rows (cdr g) jp)
         (setq dx (if (cdr row) (ed:TAB:row-dx row cell jp mul)))
         (foreach b row
          (setq en (car b)
                pt (ed:TAB:apt en)
                h (cdr (assoc 40 (entget en)))
                x (cond (dx (+ (car pt) dx))
                        ((= jp "L") (+ (nth 0 cell) (* h mul)))
                        ((= jp "R") (- (nth 1 cell) (* h mul)))
                        (T (/ (+ (nth 0 cell) (nth 1 cell)) 2.0)))
                to (list x (+ (cadr pt) (- tgt ymid)) (caddr pt)))
          (cond
            ((equal pt to 1e-9) (setq done (1+ done)))
            ((vl-catch-all-error-p
               (vl-catch-all-apply 'vla-Move
                 (list (ed:TAB:obj en) (vlax-3d-point pt) (vlax-3d-point to))))
              (setq fail (1+ fail)))
            (T (setq done (1+ done)))))))))
  (list done skip fail nocell rot)
)

;;; ---------- 설정 ----------

(defun ed:TAB:jp-label (jp)
  (cond ((= jp "L") "왼쪽") ((= jp "R") "오른쪽") (T "가운데"))
)

(defun ed:TAB:label (cfg)
  (strcat "정렬: " (ed:TAB:jp-label (ed:c1:cfg-get cfg "jp"))
          ", 표 선과 간격: 문자 높이 × " (ed:c1:cfg-get cfg "mul"))
)

;;; 정렬 묻기 — Enter = 지금 설정 그대로
(defun ed:TAB:ask-jp (cfg / v)
  (initget "L C R")
  (setq v (getkword (strcat "\n가로 정렬 [왼쪽(L)/가운데(C)/오른쪽(R)] <"
                            (ed:TAB:jp-label (ed:c1:cfg-get cfg "jp")) ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "jp" v)))
  cfg
)

(defun ed:TAB:settings (cfg / kw v)
  (initget "J G")
  (setq kw (getkword "\n설정 [가로 정렬(J)/표 선과 간격(G)] <가로 정렬>: "))
  (if (= kw "G")
    (progn
      (initget 4)   ; 음수는 받지 않음
      (setq v (getreal (strcat "\n왼쪽·오른쪽 정렬 때 표 선과 간격 = 문자 높이 × <"
                               (ed:c1:cfg-get cfg "mul") ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "mul" (ed:TAB:num-str v)))))
    (setq cfg (ed:TAB:ask-jp cfg)))
  (ed:c1:cfg-save "ED_TAB" cfg)
  (ed:c1:say (strcat "  " (ed:TAB:label cfg)))
  cfg
)

;;; 입력한 숫자를 필요한 소수 자리만큼의 문자열로 (ED_TN 방식)
(defun ed:TAB:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (vl-string-right-trim "." s))
    s)
)

;;; ---------- 명령 ----------
(defun c:ED_TAB (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TAB] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TAB" ed:TAB:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "jp") '("L" "C" "R")))
    (setq cfg (ed:c1:cfg-set cfg "jp" "C")))
  (if (null (distof (ed:c1:cfg-get cfg "mul")))
    (setq cfg (ed:c1:cfg-set cfg "mul" "0.5")))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq tot (list 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TAB] 표 문자 정렬 — " (ed:TAB:label cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:TAB:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TAB] 표를 문자와 표 선이 함께 들어가게 선택 (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TAB:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cfg (ed:TAB:ask-jp cfg))
        (ed:c1:cfg-save "ED_TAB" cfg)
        (setq cnt (ed:TAB:apply ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 정렬 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 칸을 못 찾음 " (itoa (nth 3 cnt))) "")
                           (if (> (nth 4 cnt) 0) (strcat ", 회전된 문자 " (itoa (nth 4 cnt))) "")
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) "")))
        (if (and (= (car cnt) 0) (> (nth 3 cnt) 0))
          (ed:c1:say "  표 선(선·폴리선)이 문자와 함께 선택됐는지 확인하세요. 블록 안의 선은 쓰지 않습니다.")))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TAB:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TAB" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 표 문자 정렬 로드 완료 — 명령: ED_TAB")
(princ)
