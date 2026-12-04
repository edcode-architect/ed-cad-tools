;;;@ID        ED_LMV
;;;@이름      객체 레이어 이동
;;;@분류      Layer
;;;@명령      ED_LMV
;;;@유형      B
;;;@버전      1.0.0
;;;@기준버전  0.1.1
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 시험 항목 전체 통과)
;;;@시험CAD   AutoCAD LT 2027 한글판 (acadlt 26.0)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      1.0.0 B형 템플릿 v1 동결 (2026-10-27)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; [B형 템플릿 예제] 대화창에서 레이어를 고르고, 선택한 객체를 그 레이어로 옮깁니다.
;;; 사용법 : ED_LMV → 대화창에서 레이어 선택 (또는 [도면에서 가져오기])
;;;          → [확인] → 창이 닫히면 객체 선택
;;; 대화창 철칙: 대화창 버튼에서는 값만 읽는다. 도면 수정은 창이 닫힌 뒤에 한다.
;;; 기억   : 레이어·옵션은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 한 번의 실행이 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LMV: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LMV — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)   토글 값은 "1"=켬 / "0"=끔
(setq ed:LMV:*defaults*
  '(("layer" . "0") ("bylayer" . "1") ("reopen" . "0")))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다 (별도 .dcl 파일 없음)
(setq ed:LMV:*dcl*
  '("ed_lmv : dialog {"
    "  label = \"객체 레이어 이동 (ED_LMV)\";"
    "  : boxed_column {"
    "    label = \"이동할 레이어\";"
    "    : row {"
    "      : popup_list { key = \"layer\"; width = 34; }"
    "      : button { key = \"pick\"; label = \"도면에서 가져오기\"; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"설정\";"
    "    : toggle { key = \"bylayer\"; label = \"색상을 ByLayer로 바꾸기\"; }"
    "    : toggle { key = \"reopen\"; label = \"완료 후 창 다시 보이기\"; }"
    "  }"
    "  : text { label = \"[확인]을 누르면 창이 닫히고 객체를 선택합니다.\"; }"
    "  ok_cancel;"
    "}"))

;;; 도면의 레이어 이름 목록 (외부참조 레이어 제외, 가나다순)
(defun ed:LMV:layers (/ rec out first)
  (setq first T)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil)
    (if (not (wcmatch (cdr (assoc 2 rec)) "*|*"))
      (setq out (cons (cdr (assoc 2 rec)) out))))
  (acad_strlsort out)
)

;;; 대화창의 현재 값을 설정에 읽어 들인다 (대화창 버튼 안에서 호출)
(defun ed:LMV:read (cfg lays)
  (setq cfg (ed:c1:cfg-set cfg "layer" (nth (atoi (get_tile "layer")) lays)))
  (setq cfg (ed:c1:cfg-set cfg "bylayer" (get_tile "bylayer")))
  (ed:c1:cfg-set cfg "reopen" (get_tile "reopen"))
)

;;; 대화창: (상태 설정) 을 돌려준다.  상태 1=확인, 0=취소
(defun ed:LMV:dialog (cfg / id st lays idx e lay again)
  (setq lays (ed:LMV:layers) again T st 0)
  (setq ed:LMV:*tmp* (ed:c1:dcl-write ed:LMV:*dcl*))
  (if (null ed:LMV:*tmp*)
    (progn (ed:c1:say "[ED_LMV] 대화창 파일을 만들 수 없습니다.") (setq again nil)))
  (while again
    (setq id (load_dialog ed:LMV:*tmp*))
    (if (or (< id 0) (not (new_dialog "ed_lmv" id)))
      (progn
        (if (>= id 0) (unload_dialog id))
        (ed:c1:say "[ED_LMV] 대화창을 열 수 없습니다.")
        (setq again nil st 0))
      (progn
        (start_list "layer")
        (mapcar 'add_list lays)
        (end_list)
        (setq idx (vl-position (ed:c1:cfg-get cfg "layer") lays))
        (set_tile "layer" (itoa (if idx idx 0)))
        (set_tile "bylayer" (ed:c1:cfg-get cfg "bylayer"))
        (set_tile "reopen" (ed:c1:cfg-get cfg "reopen"))
        (action_tile "pick"   "(setq cfg (ed:LMV:read cfg lays)) (done_dialog 2)")
        (action_tile "accept" "(setq cfg (ed:LMV:read cfg lays)) (done_dialog 1)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog))
        (unload_dialog id)
        (if (= st 2)
          (progn
            (setq e (entsel "\n[ED_LMV] 레이어를 가져올 객체 선택 (빈 곳 = 그대로): "))
            (if e
              (progn
                (setq lay (cdr (assoc 8 (entget (car e)))))
                (if (not (member lay lays)) (setq lays (ed:LMV:layers)))
                (setq cfg (ed:c1:cfg-set cfg "layer" lay)))))
          (setq again nil)))))
  (setq ed:LMV:*tmp* (ed:c1:dcl-delete ed:LMV:*tmp*))
  (list st cfg)
)

;;; 실행: 창이 닫힌 뒤 객체 선택 → 레이어 이동
(defun ed:LMV:apply (cfg / ss i e lay byl done skip fail)
  (setq lay (ed:c1:cfg-get cfg "layer")
        byl (= "1" (ed:c1:cfg-get cfg "bylayer"))
        done 0 skip 0 fail 0)
  (ed:c1:say (strcat "[ED_LMV] 레이어 '" lay "'(으)로 옮길 객체를 선택하세요."))
  (if (setq ss (ssget))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (cond
          ((ed:c1:locked-p e) (setq skip (1+ skip)))
          ((vl-catch-all-error-p
             (vl-catch-all-apply
               '(lambda (/ o)
                  (setq o (vlax-ename->vla-object e))
                  (vla-put-Layer o lay)
                  (if byl (vla-put-Color o 256)))
               nil))
            (setq fail (1+ fail)))
          (T (setq done (1+ done)))))))
  (ed:c1:report "ED_LMV" done skip fail)
)

;;; 명령
(defun c:ED_LMV (/ *error* st cfg res run)
  (defun *error* (msg)
    (setq ed:LMV:*tmp* (ed:c1:dcl-delete ed:LMV:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LMV] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LMV" ed:LMV:*defaults*) run T)
  (while run
    (setq res (ed:LMV:dialog cfg)
          cfg (cadr res))
    (if (= (car res) 1)
      (progn
        (ed:c1:cfg-save "ED_LMV" cfg)
        (setq st (ed:c1:begin '("CMDECHO")))
        (setvar "CMDECHO" 0)
        (ed:LMV:apply cfg)
        (setq st (ed:c1:end st))
        (if (/= "1" (ed:c1:cfg-get cfg "reopen")) (setq run nil)))
      (setq run nil)))
  (princ)
)

(prompt "\n[ED] 객체 레이어 이동 로드 완료 — 명령: ED_LMV")
(princ)
