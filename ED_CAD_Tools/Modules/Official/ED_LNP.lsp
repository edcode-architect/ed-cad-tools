;;;@ID        ED_LNP
;;;@이름      인쇄 안 되는 레이어만 보기
;;;@분류      Layer
;;;@명령      ED_LNP
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-27)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 기능 이름만 바꿈 - '플롯 안 되는 레이어만 켜기' → '인쇄 안 되는 레이어만 보기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 설명 문구만 바꿈 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 플롯 안 되는 레이어(Defpoints 포함)만 켜고 다른 레이어는 모두 끕니다.
;;; 사용법 : ED_LNP → 바로 실행 (선택·설정 없음)
;;; 현재 레이어가 꺼질 대상이면 플롯 안 되는 레이어 중 동결 안 된 첫 레이어로 바꿉니다.
;;; 동결된 레이어는 풀지 않습니다 (켜기만 함).
;;; 되돌리기: U 한 번으로 원래 켜기·끄기 상태로 돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LNP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LNP — 이 아래만 수정합니다
;;; ==========================================================================

;;; Defpoints 는 플롯 설정과 관계없이 출력되지 않으므로 '플롯 안 되는 레이어'로 봅니다
(setq ed:LNP:*noplot-names* '("DEFPOINTS"))

;;; 레이어 하나가 플롯 안 되는 레이어인지
(defun ed:LNP:noplot-p (lay)
  (or (eq (vla-get-Plottable lay) :vlax-false)
      (member (strcase (vla-get-Name lay)) ed:LNP:*noplot-names*))
)

(defun ed:LNP:frozen-p (lay) (eq (vla-get-Freeze lay) :vlax-true))
(defun ed:LNP:xref-p (lay) (wcmatch (vla-get-Name lay) "*|*"))

;;; 명령
(defun c:ED_LNP (/ *error* st doc lays cur keep curlay newcur on off frz fail)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LNP] 오류: " msg)))
    (princ))
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object))
        lays (vla-get-Layers doc)
        cur (strcase (getvar "CLAYER")))
  ;; 1. 플롯 안 되는 레이어 모으기
  (vlax-for l lays (if (ed:LNP:noplot-p l) (setq keep (cons l keep))))
  (cond
    ((null keep)
      (ed:c1:say "[ED_LNP] 플롯 안 되는 레이어가 없습니다. 아무것도 바꾸지 않았습니다."))
    (T
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq on 0 off 0 frz 0 fail 0)
      ;; 2. 현재 레이어가 꺼질 대상이면, 켜 둘 레이어 중 동결 안 된 첫 레이어로 바꿈
      ;;    (setvar 대신 vla — ed:c1:end 가 되돌리지 않도록)
      (setq curlay (vla-item lays (getvar "CLAYER")))
      (if (not (ed:LNP:noplot-p curlay))
        (progn
          (foreach l (reverse keep)
            (if (and (null newcur) (not (ed:LNP:frozen-p l)) (not (ed:LNP:xref-p l)))
              (setq newcur l)))
          (if (and newcur (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-ActiveLayer (list doc newcur)))))
            (ed:c1:say (strcat "[ED_LNP] 현재 레이어를 [" (vla-get-Name newcur) "]로 바꿨습니다"))
            (progn
              (setq newcur nil)
              (ed:c1:say (strcat "[ED_LNP] 현재 레이어 [" (getvar "CLAYER") "]는 바꿀 수 없어 켜 둡니다"))))))
      ;; 3. 켜고 끄기
      (vlax-for l lays
        (cond
          ((ed:LNP:noplot-p l)
            (if (eq (vla-get-LayerOn l) :vlax-false)
              (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-LayerOn (list l :vlax-true)))
                (setq fail (1+ fail))
                (setq on (1+ on))))
            (if (ed:LNP:frozen-p l) (setq frz (1+ frz))))
          ((and (= (strcase (vla-get-Name l)) (strcase (getvar "CLAYER"))) (null newcur))
            nil)   ; 바꾸지 못한 현재 레이어는 켜 둠
          ((eq (vla-get-LayerOn l) :vlax-true)
            (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-LayerOn (list l :vlax-false)))
              (setq fail (1+ fail))
              (setq off (1+ off))))))
      ;; 4. 결과
      (ed:c1:say (strcat "[ED_LNP] 플롯 안 되는 레이어 " (itoa (length keep)) "개만 보이게 했습니다"
                         " (새로 켬 " (itoa on) " / 끔 " (itoa off)
                         (if (> fail 0) (strcat " / 실패 " (itoa fail)) "") ")"))
      (if (> frz 0)
        (ed:c1:say (strcat "[ED_LNP] 그중 " (itoa frz) "개는 동결되어 있어 보이지 않습니다 (동결은 풀지 않음)")))
      (ed:c1:say "[ED_LNP] 원래대로: 바로 U")
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 인쇄 안 되는 레이어만 보기 로드 완료 — 명령: ED_LNP")
(princ)
