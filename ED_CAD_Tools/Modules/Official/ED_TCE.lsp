;;;@ID        ED_TCE
;;;@이름      사각 중심 문자 정렬
;;;@분류      Text
;;;@명령      ED_TCE
;;;@유형      A
;;;@버전      0.2.3
;;;@기준버전  0.2.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 @상태 CAD 실행 검증 (동작 같음, 관리자 2026-11-24) / 0.2.0 문자와 함께 선택한 객체도 같이 옮김 - 가운데 기준은 문자 묶음, 다른 객체(회전된 문자 포함)는 같은 거리만큼 따라 옮김, 문자가 없으면 객체 묶음 가운데 (가운데 계산은 ED_M2C 와 같은 공통 CT, 관리자 2026-11-18) / 0.1.2 기능 이름만 바꿈 - '사각 두 점 중심 정렬' → '사각 중심 문자 정렬' (명령·단축키·동작 같음, 관리자 2026-11-18) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 두 점(또는 객체 E)의 가운데로 문자 묶음 이동, 자리맞추기 중간 중심
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 문자들을 두 점으로 정한 사각형(또는 객체 하나)의 가운데로 옮깁니다. 함께 선택한 객체도 같이 옮깁니다.
;;; 사용법 : ED_TCE → 문자 선택 (함께 옮길 객체도 같이, 미리 선택해 두어도 됨) → 첫 번째 구석 또는 [객체 선택(E)] → 반대 구석 → 바로 옮김 → 다음 선택 … 빈 상태 Enter = 끝. 설정 없음
;;; 객체(E): 원·호·타원은 중심, 그 밖(사각 폴리선·블록 등)은 외곽 상자의 가운데
;;; 여러 문자: 문자 묶음의 가운데를 맞추고 묶음째 옮겨 서로 간격은 그대로. 옮긴 뒤 문자의 자리맞추기는 중간 중심으로 바뀝니다
;;;            (나중에 내용을 고쳐도 가운데가 유지되게)
;;; 함께 옮김: 문자가 아닌 객체·회전된 문자는 가운데 기준에 넣지 않고 같은 거리만큼 따라 옮깁니다 (자리맞추기는 그대로).
;;;            바로 놓인 문자가 하나도 없으면 선택한 객체 묶음의 가운데로 옮깁니다 (ED_M2C 와 같음)
;;; 대상   : 모든 객체. 잠긴 레이어 객체는 건너뜁니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TCE: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TCE — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정: 없음 (설정 파일을 쓰지 않음)

;;; ---------- [가운데 공통 CT] ED_M2C·ED_TCE 같은 코드 (고칠 때 함께, 함수 접두사만 다름) ----------
(defun ed:TCE:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 회전·뒤집힘 없이 바로 놓인 문자(TEXT·MTEXT)인가
(defun ed:TCE:flat-p (e / ed r z)
  (setq ed (entget e))
  (if (wcmatch (cdr (assoc 0 ed)) "TEXT,MTEXT")
    (progn
      (setq r (vl-catch-all-apply 'vla-get-Rotation (list (ed:TCE:obj e)))
            z (cdr (assoc 210 ed)))
      (and (numberp r)
           (or (< (abs r) 1e-6) (< (abs (- r (* 2 pi))) 1e-6))
           (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
           (or (= (cdr (assoc 0 ed)) "MTEXT") (= 0 (cond ((cdr (assoc 71 ed))) (0)))))))
)

;;; 바로 놓인 문자의 외곽 (xmin ymin xmax ymax), WCS
;;;  TEXT : 그룹 10 + textbox / MTEXT: 붙임점(10) + 붙임 위치(71) + 실제 글자 폭(42)·높이(43)
(defun ed:TCE:text-ext (e / ed p tb a col row w h l top)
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

;;; 객체 하나의 외곽 (xmin ymin xmax ymax), WCS / nil (무한선 등 범위를 알 수 없음)
;;;  바로 놓인 문자는 실제 글자 범위, 그 밖은 외곽 상자
(defun ed:TCE:ext (e / o mn mx)
  (if (ed:TCE:flat-p e)
    (ed:TCE:text-ext e)
    (progn
      (setq o (ed:TCE:obj e))
      (if (and o (not (wcmatch (cdr (assoc 0 (entget e))) "XLINE,RAY"))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))))
        (progn
          (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
          (list (car mn) (cadr mn) (car mx) (cadr mx))))))
)

;;; 여러 객체 외곽의 합 → (xmin ymin xmax ymax) / nil
(defun ed:TCE:box (lst / b ex)
  (foreach en lst
    (if (setq ex (ed:TCE:ext en))
      (setq b (if b
                (list (min (nth 0 b) (nth 0 ex)) (min (nth 1 b) (nth 1 ex))
                      (max (nth 2 b) (nth 2 ex)) (max (nth 3 b) (nth 3 ex)))
                ex))))
  b
)

;;; 외곽 b 의 가운데를 점 c 로 보내는 이동량 (Z 는 그대로)
(defun ed:TCE:delta (b c)
  (list (- (car c) (/ (+ (nth 0 b) (nth 2 b)) 2.0)) (- (cadr c) (/ (+ (nth 1 b) (nth 3 b)) 2.0)) 0.0)
)

;;; 객체들을 d 만큼 옮김 → (옮김 실패)
(defun ed:TCE:move (lst d / n f)
  (setq n 0 f 0)
  (foreach en lst
    (if (vl-catch-all-error-p
          (vl-catch-all-apply 'vla-Move
            (list (ed:TCE:obj en) (vlax-3d-point '(0.0 0.0 0.0)) (vlax-3d-point d))))
      (setq f (1+ f))
      (setq n (1+ n))))
  (list n f)
)

;;; 두 점 또는 객체 하나 → 가운데 점 (WCS) / 취소 nil
(defun ed:TCE:target (title / p1 p2 r o c mn mx)
  (initget "E")
  (setq p1 (getpoint (strcat "\n[" title "] 첫 번째 구석 지정 또는 [객체 선택(E)] <다시 선택>: ")))
  (cond
    ((= p1 "E")
      (setq r (entsel "\n  기준 객체 선택: "))
      (if r
        (progn
          (setq o (ed:TCE:obj (car r))
                c (vl-catch-all-apply 'vla-get-Center (list o)))
          (if (and c (not (vl-catch-all-error-p c)))
            (vlax-safearray->list (vlax-variant-value c))
            (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx))))
              (progn
                (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
                (mapcar '(lambda (a b) (/ (+ a b) 2.0)) mn mx)))))))
    ((= (type p1) 'LIST)
      (setq p2 (getcorner p1 "\n  반대 구석 지정: "))
      (if p2 (trans (mapcar '(lambda (a b) (/ (+ a b) 2.0)) p1 p2) 1 0))))
)
;;; ---------- [가운데 공통 CT 끝] ----------

;;; ---------- 처리 ----------
;;; 선택 → (바로 놓인 문자 목록  함께 옮길 객체 목록  잠김수)
(defun ed:TCE:split (ss / i e txt oth skip)
  (setq i 0 skip 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (cond
      ((ed:c1:locked-p e) (setq skip (1+ skip)))
      ((ed:TCE:flat-p e) (setq txt (cons e txt)))
      (T (setq oth (cons e oth)))))
  (list (reverse txt) (reverse oth) skip)
)

;;; 가운데 기준 외곽: 문자가 있으면 문자 묶음, 없으면 객체 묶음 / nil
(defun ed:TCE:base (txt oth) (if txt (ed:TCE:box txt) (ed:TCE:box oth)))

;;; 문자 묶음(없으면 객체 묶음)의 가운데를 점 c 로, 나머지는 따라 옮김
;;;  문자 자리맞추기는 중간 중심으로 → (옮긴 문자 실패 함께 옮긴 객체) / nil (범위를 알 수 없음)
(defun ed:TCE:shift (txt oth c / b d r1 r2 js)
  (if (setq b (ed:TCE:base txt oth))
    (progn
      (setq d (ed:TCE:delta b c)
            r1 (ed:TCE:move txt d)
            r2 (ed:TCE:move oth d))
      (if txt
        (progn
          ;; 자리맞추기를 중간 중심으로 (화면 위치는 그대로) — LT 기본 명령 JUSTIFYTEXT
          ;; [호환 구역]
          (setq js (ssadd))
          (foreach en txt (ssadd en js))
          (command "_.JUSTIFYTEXT" js "" "_MC")))
      (list (car r1) (+ (cadr r1) (cadr r2)) (car r2))))
)

;;; 결과: (옮긴 문자 잠김 실패 함께 옮긴 객체)
(defun ed:TCE:apply (ss / sp txt oth skip c r)
  (setq sp (ed:TCE:split ss) txt (car sp) oth (cadr sp) skip (caddr sp))
  (cond
    ((and (null txt) (null oth)) (list 0 skip 0 0))
    ((null (ed:TCE:base txt oth))
      (ed:c1:say "  선택한 객체의 범위를 알 수 없어 옮기지 않았습니다 (무한선만 선택됨).")
      (list 0 skip 0 0))
    (T
      (if (null txt) (ed:c1:say "  바로 놓인 문자가 없어 선택한 객체 묶음의 가운데로 옮깁니다."))
      (foreach en (append txt oth) (redraw en 3))
      (setq c (ed:TCE:target "ED_TCE"))
      (foreach en (append txt oth) (redraw en 4))
      (if (and c (setq r (ed:TCE:shift txt oth c)))
        (list (car r) skip (cadr r) (caddr r))
        (progn
          (ed:c1:say "  기준을 정하지 않아 옮기지 않았습니다.")
          (list 0 skip 0 0)))))
)

;;; ---------- 명령 ----------
(defun c:ED_TCE (/ *error* st run ss first cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TCE] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0) run T first T)
  (ed:c1:say "[ED_TCE] 사각 중심 문자 정렬")
  (while run
    (setq ss (if first (ssget "_I")))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say "[ED_TCE] 가운데로 옮길 문자 선택 - 함께 옮길 객체도 같이 선택 (빈 상태 Enter = 끝)")
        (setq ss (ssget))))
    (setq first nil)
    (if ss
      (progn
        (setq cnt (ed:TCE:apply ss) tot (mapcar '+ tot cnt))
        (if (> (+ (car cnt) (nth 3 cnt)) 0)
          (ed:c1:say (strcat "  → 옮긴 문자 " (itoa (car cnt))
                             (if (> (nth 3 cnt) 0) (strcat " · 함께 옮긴 객체 " (itoa (nth 3 cnt))) ""))))
        (if (> (cadr cnt) 0) (ed:c1:say (strcat "  잠긴 레이어 " (itoa (cadr cnt)) "개는 건너뜀"))))
      (setq run nil)))
  (ed:c1:report "ED_TCE" (+ (car tot) (nth 3 tot)) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 사각 중심 문자 정렬 로드 완료 — 명령: ED_TCE")
(princ)
