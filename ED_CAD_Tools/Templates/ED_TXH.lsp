;;;@ID        ED_TXH
;;;@이름      문자 높이 일괄 변경
;;;@분류      Text
;;;@명령      ED_TXH
;;;@유형      A
;;;@버전      1.0.0
;;;@기준버전  0.1.1
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 시험 항목 전체 통과)
;;;@시험CAD   AutoCAD LT 2027 한글판 (acadlt 26.0)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      1.0.0 A형 템플릿 v1 동결 (2026-10-27)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; [A형 템플릿 예제] 선택한 TEXT/MTEXT의 높이를 설정값으로 바꿉니다.
;;; 사용법 : ED_TXH → 문자 선택 → 계속 선택 반복
;;;          빈 상태에서 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 기억   : 높이 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TXH: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TXH — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
(setq ed:TXH:*defaults* '(("height" . "2.5")))

;;; 설정 변경
(defun ed:TXH:settings (cfg / cur new)
  (setq cur (distof (ed:c1:cfg-get cfg "height")))
  (if (or (null cur) (<= cur 0)) (setq cur 2.5))
  (initget 6)
  (setq new (getdist (strcat "\n새 문자 높이 <" (rtos cur 2 2) ">: ")))
  (if new
    (progn
      (setq cfg (ed:c1:cfg-set cfg "height" (rtos new 2 4)))
      (ed:c1:cfg-save "ED_TXH" cfg)))
  cfg
)

;;; 문자 1개 처리: 'done / 'skip / 'fail 을 돌려준다
(defun ed:TXH:apply-one (e h / ed)
  (setq ed (entget e))
  (cond
    ((ed:c1:locked-p e) 'skip)
    ((entmod (subst (cons 40 h) (assoc 40 ed) ed)) 'done)
    (T 'fail))
)

;;; 명령
(defun c:ED_TXH (/ *error* st cfg h ss i r kw run done skip fail)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TXH] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TXH" ed:TXH:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T)
  (while run
    (setq h (distof (ed:c1:cfg-get cfg "height")))
    (if (or (null h) (<= h 0)) (setq h 2.5))
    (ed:c1:say (strcat "[ED_TXH] 현재 높이 " (rtos h 2 2)
                       " — 문자를 선택하세요 (빈 상태 Enter = 설정·종료 메뉴)"))
    (setq ss (ssget '((0 . "TEXT,MTEXT"))))
    (if ss
      (progn
        (setq i 0)
        (repeat (sslength ss)
          (setq r (ed:TXH:apply-one (ssname ss i) h) i (1+ i))
          (cond ((= r 'done) (setq done (1+ done)))
                ((= r 'skip) (setq skip (1+ skip)))
                (T (setq fail (1+ fail))))))
      (progn
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S")
          (setq cfg (ed:TXH:settings cfg))
          (setq run nil)))))
  (ed:c1:report "ED_TXH" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 높이 일괄 변경 로드 완료 — 명령: ED_TXH")
(princ)
