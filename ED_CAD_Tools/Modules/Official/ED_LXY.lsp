;;;@ID        ED_LXY
;;;@이름      지정 선그리기
;;;@분류      Modify
;;;@명령      ED_LXY
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 화면 확인 '확인했고 올리며') / 0.1.2 이름 '기준점에서 떨어져 선 시작' → '지정 선그리기' + 두 점 중간(T) 옵션 — 기준점 묻기에서 T → 두 점을 찍으면 그 중간에서 바로 선 시작 (X·Y 묻지 않음, 기억한 X·Y 그대로, 관리자 2026-11-18) / 0.1.1@상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-17 화면 확인 '확인했다. 올린다') / 0.1.0 최초 작성 — 찍은 기준점에서 X·Y 로 입력한 거리만큼 떨어진 점에서 선(LINE)을 시작. X·Y 는 현재 UCS 방향·음수(-)로 방향·지난 값 기억, 그다음은 CAD 선 그리기 그대로 (관리자 2026-11-17)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 기준점에서 X, Y 만큼 떨어진 점에서 선을 시작합니다.
;;; 사용법 : ED_LXY → 기준점 → X 거리 <지난 값> → Y 거리 <지난 값>
;;;          → 그 점에서 선 시작 → 다음 점 … (CAD 선 그리기와 같음, Enter = 끝, U = 선 하나 되돌리기)
;;; 두 점 중간: 기준점 묻기에서 T → 첫 점 → 둘째 점 → 두 점의 중간에서 바로 선 시작 (X·Y 묻지 않음)
;;; 방향   : X 는 오른쪽 +, 왼쪽 -  /  Y 는 위 +, 아래 -  (현재 UCS 기준)
;;; 기억   : X 거리 · Y 거리 (두 점 중간은 쓸 때마다 T).  끝난 뒤 U 한 번 = 이번에 그린 선 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LXY: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; 제공 함수
;;;   ed:c1:say        명령창에 한 줄 출력
;;;   ed:c1:begin/end  시스템 변수 저장·복원 + UNDO 한 번에 되돌리기 묶음
;;;   ed:c1:cancel-p   ESC 취소인지 판별
;;;   ed:c1:locked-p   잠긴 레이어 객체인지 판별
;;;   ed:c1:report     "처리 n / 건너뜀 m / 실패 k" 출력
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

(defun ed:c1:cfg-file (id / base dir)
  (setq base (getenv "APPDATA"))
  (if (or (null base) (= base "")) (setq base (getvar "TEMPPREFIX")))
  (setq dir (strcat (vl-string-right-trim "\\/" base) "\\ED_CAD_Tools"))
  (vl-mkdir dir)
  (setq dir (strcat dir "\\settings"))
  (vl-mkdir dir)
  (strcat dir "\\" id ".txt")
)

(defun ed:c1:cfg-load (id defaults / f h ln pos key out)
  (setq out defaults f (ed:c1:cfg-file id))
  (if (and (findfile f) (setq h (open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (if (setq pos (vl-string-search "=" ln))
          (progn
            (setq key (substr ln 1 pos))
            (if (assoc key out)
              (setq out (subst (cons key (substr ln (+ pos 2))) (assoc key out) out))))))
      (close h)))
  out
)

(defun ed:c1:cfg-save (id alist / h)
  (if (setq h (open (ed:c1:cfg-file id) "w" "utf8"))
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
  (if (setq h (open path "w" "utf8-bom"))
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
;;; [기능 구역] ED_LXY — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_LXY 지정 선그리기 ----------
;;; 근거: 관리자 2026-11-17 '기준점을 선택하고 X,Y 거리를 입력하면 그 위치에서 선이 시작되도록 한다.
;;;       X,Y는 -로 방향을 정할 수 있도록 한다. 명령어는 LXY'
;;;  · 시작점 = 기준점 + (X, Y). X·Y 는 현재 UCS 방향, 음수 = 왼쪽·아래, 0 가능, 지난 값 기억 (ED_MXY 와 같은 묻기)
;;;  · 시작점이 정해지면 CAD LINE 을 그 점에서 시작하고, 다음 점부터는 사용자가 그대로 그림 (객체 스냅·직교·U·닫기 C 모두 CAD 그대로)
;;;    시작점은 객체 스냅이 끌어가지 않게 _non 으로 넣음
;;;  · 단일 동작이라 대화창 없음. 끝난 뒤 U 한 번 = 이번에 그린 선 전체 (UNDO 묶음)
;;;  · 0.1.2 두 점 중간(T): 관리자 2026-11-18 '두 점을 선택하면 그 두 점의 중간에서 바로 선이 시작' → 'LXY 옵션에 두 점의 중간 추가'
;;;    기준점 묻기에서 T → 첫 점 → 둘째 점(첫 점에서 고무줄) → 중간점(UCS 좌표 평균, Z 포함)에서 바로 LINE.
;;;    X·Y 는 묻지도 바꾸지도 않음. 점 하나라도 Enter 로 비우면 선을 그리지 않고 끝
;;;  설정 (ED_LXY.txt): x = X 거리, y = Y 거리
(setq ed:LXY:*defaults* '(("x" . "0") ("y" . "0")))

;;; 숫자 → 문자열 (끝 0 제거)
(defun ed:LXY:str (v / s)
  (setq s (rtos v 2 6))
  (if (= (substr s 1 1) ".") (setq s (strcat "0" s)))
  (if (wcmatch s "-.*") (setq s (strcat "-0" (substr s 2))))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (or (= s "") (= s "-0")) "0" s)
)
;;; 설정의 숫자 (없거나 잘못된 값이면 0)
(defun ed:LXY:num (cfg key / v)
  (setq v (distof (cond ((ed:c1:cfg-get cfg key)) ("")) 2))
  (if v v 0.0)
)
;;; 시작점 (UCS): 기준점 b (UCS) 에서 UCS 방향으로 x, y
(defun ed:LXY:start (b x y)
  (list (+ (car b) x) (+ (cadr b) y) (if (caddr b) (caddr b) 0.0))
)
;;; 두 점 a, b (UCS) 의 중간점 (Z 없으면 0)
(defun ed:LXY:mid (a b)
  (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)
        (/ (+ (if (caddr a) (caddr a) 0.0) (if (caddr b) (caddr b) 0.0)) 2.0))
)
;;; 두 점 묻기 → 중간점 (UCS) / 비우면 nil
(defun ed:LXY:ask-mid (/ a b)
  (if (and (setq a (getpoint "\n[ED_LXY] 두 점 중간 - 첫 점: "))
           (setq b (getpoint a "\n[ED_LXY] 두 점 중간 - 둘째 점: ")))
    (ed:LXY:mid a b))
)
;;; X·Y 거리 묻기 <지난 값> (음수·0 가능, 빈 Enter = 지난 값)
(defun ed:LXY:ask (lbl dir dv / v)
  (setq v (getdist (strcat "\n[ED_LXY] " lbl " 거리 (" dir ") <" (ed:LXY:str dv) ">: ")))
  (if v v dv)
)

;;; ---------- 명령 ----------
(defun c:ED_LXY (/ *error* ust cfg x y b p)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LXY] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LXY" ed:LXY:*defaults*)
        x (ed:LXY:num cfg "x") y (ed:LXY:num cfg "y"))
  ;; ① 기준점 또는 두 점 중간(T)
  (initget "T")
  (setq b (getpoint "\n[ED_LXY 지정 선그리기] 기준점 또는 [두 점 중간(T)]: "))
  (cond
    ((= b "T")
      (if (setq p (ed:LXY:ask-mid))
        (ed:c1:say "[ED_LXY] 두 점의 중간에서 선을 시작합니다.")))
    (b
      ;; ② X · Y 거리 (기억)
      (setq x (ed:LXY:ask "X" "오른쪽 +, 왼쪽 -" x)
            y (ed:LXY:ask "Y" "위 +, 아래 -" y)
            cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "x" (ed:LXY:str x)) "y" (ed:LXY:str y)))
      (ed:c1:cfg-save "ED_LXY" cfg)
      (setq p (ed:LXY:start b x y))
      (ed:c1:say (strcat "[ED_LXY] 기준점에서 X " (ed:LXY:str x) ", Y " (ed:LXY:str y) " 떨어진 점에서 선을 시작합니다."))))
  ;; ③ 그 점에서 선 — 다음 점부터는 CAD 선 그리기 그대로
  (if p
    (progn
      (setq ust (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 1)
      (command "_.LINE" "_non" p)
      (while (> (logand 1 (getvar "CMDACTIVE")) 0) (command pause))
      (setq ust (ed:c1:end ust))))
  (princ)
)

(prompt "\n[ED] 지정 선그리기 로드 완료 - 명령: ED_LXY")
(princ)
