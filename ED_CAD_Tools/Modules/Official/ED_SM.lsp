;;;@ID        ED_SM
;;;@이름      여러 객체 크기 바꾸기
;;;@분류      Modify
;;;@명령      ED_SM
;;;@유형      A
;;;@버전      0.1.4
;;;@기준버전  0.1.3
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-31)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 기능 이름만 바꿈 - '객체 축척 일괄 변경' → '여러 객체 크기 바꾸기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 객체의 크기를 한 번에 바꿉니다. 같은 기준점으로 함께, 또는 객체마다 자기 기준점으로.
;;; 사용법 : ED_SM → 객체 선택 → 기준점 지정(함께) 또는 Enter(객체별) → 계속 선택 …
;;; 객체별 기준점: 문자·블록 = 삽입점 / 원·호·타원 = 중심 / 선 = 중점 / 그 밖 = 외곽 사각형 중심
;;; 비율   : 0.5, 2, 1/100 처럼 입력. 기준점 질문에서 R 로 바꿀 수 있음
;;; 기억   : 비율
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SM — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   ratio : 축척 비율 (1/100 같은 분수로 넣어도 소수로 저장) — 기억함
(setq ed:SM:*defaults* '(("ratio" . "2")))
(setq ed:SM:*hl* nil)

(defun ed:SM:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:SM:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))
(defun ed:SM:wcs (p) (if p (trans p 1 0)))
(defun ed:SM:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 숫자 → 문자열 (소수 6자리, 끝 0 제거)
(defun ed:SM:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (setq s (vl-string-right-trim "." s))))
  s
)

;;; "0.5" 또는 "1/100" → 양수 / nil
(defun ed:SM:parse (s / p a b)
  (setq s (vl-string-trim " " s))
  (if (setq p (vl-string-search "/" s))
    (progn
      (setq a (distof (substr s 1 p) 2) b (distof (substr s (+ p 2)) 2))
      (if (and a b (> a 0.0) (> b 0.0)) (/ a b)))
    (progn
      (setq a (distof s 2))
      (if (and a (> a 0.0)) a)))
)

(defun ed:SM:ask-ratio (cur / s v)
  (setq v nil)
  (while (null v)
    (setq s (getstring (strcat "\n축척 비율 입력 (예: 0.5, 2, 1/100) <" (ed:SM:str cur) ">: ")))
    (if (= s "")
      (setq v cur)
      (if (null (setq v (ed:SM:parse s))) (ed:c1:say "  → 0보다 큰 숫자 또는 분수를 넣으세요."))))
  v
)

;;; 객체별 기준점 (월드 좌표)
;;;  문자: 삽입점(자리맞추기 점) / 여러 줄 문자·블록: 삽입점 / 원·호·타원: 중심 / 선: 중점
;;;  그 밖(폴리선 등): 외곽 사각형의 중심
(defun ed:SM:base (e / ed tp o mn mx)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((wcmatch tp "TEXT,ATTDEF")
      (if (and (assoc 11 ed) (or (/= 0 (cdr (assoc 72 ed))) (/= 0 (cdr (assoc 73 ed)))))
        (trans (cdr (assoc 11 ed)) e 0) (trans (cdr (assoc 10 ed)) e 0)))
    ((= tp "MTEXT") (cdr (assoc 10 ed)))
    ((= tp "INSERT") (trans (cdr (assoc 10 ed)) e 0))
    ((wcmatch tp "CIRCLE,ARC") (trans (cdr (assoc 10 ed)) e 0))
    ((= tp "ELLIPSE") (cdr (assoc 10 ed)))
    ((= tp "LINE")
      (mapcar '(lambda (a b) (/ (+ a b) 2.0)) (cdr (assoc 10 ed)) (cdr (assoc 11 ed))))
    (T
      (setq o (ed:SM:obj e))
      (if (and o (ed:SM:try 'vla-GetBoundingBox (list o 'mn 'mx)))
        (mapcar '(lambda (a b) (/ (+ a b) 2.0)) (vlax-safearray->list mn) (vlax-safearray->list mx)))))
)

;;; 객체 하나를 기준점 p 로 비율 k 만큼 → T / nil
(defun ed:SM:scale (e p k / o)
  (and p (setq o (ed:SM:obj e))
       (ed:SM:try 'vla-ScaleEntity (list o (vlax-3d-point p) k)))
)

;;; ---------- 명령 ----------
(defun c:ED_SM (/ *error* st cfg run ss first r lst k kw p done skip fail i e worked mode)
  (defun *error* (msg)
    (ed:SM:hl ed:SM:*hl* nil)
    (setq ed:SM:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SM] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_SM" ed:SM:*defaults*))
  (setq k (cond ((ed:SM:parse (ed:c1:cfg-get cfg "ratio"))) (2.0)))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T first T worked nil)
  (ed:c1:say "[ED_SM] 여러 객체 크기 바꾸기 — 객체 선택 → 기준점 지정(같은 점으로 함께) 또는 Enter(객체마다 자기 기준점)")
  (while run
    (setq ss (if first (ssget "_I")))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_SM] 비율 " (ed:SM:str k) " — 축척을 바꿀 객체 선택 (빈 상태 Enter = "
                           (if worked "끝" "비율 변경·종료 메뉴") ")"))
        (setq ss (ssget))))
    (setq first nil)
    (if ss
      (progn
        (setq lst nil i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (if (ed:c1:locked-p e) (setq skip (1+ skip)) (setq lst (cons e lst))))
        (if lst
          (progn
            (ed:SM:hl lst T)
            (setq ed:SM:*hl* lst mode nil)
            ;; 기준점 또는 객체별 — 비율도 여기서 바꿀 수 있음
            (while (null mode)
              (initget "E R")
              (setq p (getpoint (strcat "\n기준점 지정 또는 [객체별 기준점(E)/비율 변경(R)] — 비율 "
                                        (ed:SM:str k) " <객체별 기준점>: ")))
              (cond
                ((= p "R")
                  (setq k (ed:SM:ask-ratio k) cfg (ed:c1:cfg-set cfg "ratio" (ed:SM:str k)))
                  (ed:c1:cfg-save "ED_SM" cfg))
                ((or (null p) (= p "E")) (setq mode 'each))
                (T (setq mode 'point p (ed:SM:wcs p)))))
            (ed:SM:hl lst nil)
            (setq ed:SM:*hl* nil r 0)
            (foreach e lst
              (if (ed:SM:scale e (if (eq mode 'point) p (ed:SM:base e)) k)
                (setq r (1+ r)) (setq fail (1+ fail))))
            (setq done (+ done r) worked T)
            (ed:c1:say (strcat "  → " (if (eq mode 'point) "지정한 기준점으로" "객체마다 자기 기준점으로")
                               " 비율 " (ed:SM:str k) ", 객체 " (itoa r))))))
      (if worked
        (setq run nil)
        (progn
          (initget "R X")
          (setq kw (getkword (strcat "\n[비율 변경(R)/종료(X)] — 지금 비율 " (ed:SM:str k) " <종료>: ")))
          (if (= kw "R")
            (progn (setq k (ed:SM:ask-ratio k) cfg (ed:c1:cfg-set cfg "ratio" (ed:SM:str k)))
                   (ed:c1:cfg-save "ED_SM" cfg))
            (setq run nil))))))
  (if worked (ed:c1:report "ED_SM" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 여러 객체 크기 바꾸기 로드 완료 — 명령: ED_SM")
(princ)
