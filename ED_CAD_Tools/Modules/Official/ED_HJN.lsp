;;;@ID        ED_HJN
;;;@이름      해치 합치기
;;;@분류      Modify
;;;@명령      ED_HJN
;;;@유형      A
;;;@버전      0.1.1
;;;@기준버전  0.1.0
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 KLH)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.1 BricsCAD: 경계선 만들기(B)를 켜도 경계선이 그려지지 않던 것 고침 (합친 영역의 선을 이어서 그림) / GstarCAD: 그라데이션 해치를 기준으로 쓰면 단색으로 바뀌어 기준으로 받지 않음. AutoCAD·LT·ZWCAD 는 동작 같음 (2026-12-25) / 0.1.0 처음 만듦 - 여러 해치를 기준 해치의 무늬·레이어로 하나로 합침 (관리자 2026-12-24)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 해치를 기준 해치의 무늬·축척·각도·레이어·색으로 하나의 해치로 합칩니다.
;;; 사용법 : ED_HJN → 기준 해치 선택 → 합칠 해치 선택 → 바로 합침 → 다음 기준 해치 …  Enter = 끝
;;;          해치를 미리 선택해 두면 기준 해치만 클릭
;;; 합치기 : 맞닿거나 겹친 해치는 사이 경계가 없어지고 하나의 모양이 됨. 떨어진 해치는 떨어진 채 한 객체가 됨. 구멍은 그대로
;;; 경계선 : [경계선(B)] 을 켜면 합친 모양의 경계선(폴리선)을 지금 레이어에 함께 그림 (켜고 끄기, 기억)
;;; 연관   : 합친 해치는 원래 경계선과 연관이 풀림. 원래 경계선은 지우지 않음
;;; 건너뜀 : 잠긴 레이어의 해치, 기준 해치와 높이(Z)·평면이 다른 해치. GstarCAD 는 그라데이션 해치를 기준으로 쓸 수 없음
;;; 기억   : 경계선 만들기
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HJN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_HJN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  bnd : 1 = 합친 모양의 경계선도 그림 / 0 = 그리지 않음
(setq ed:HJN:*defaults* '(("bnd" . "0")))
;;; 합친 뒤 면적이 영역 면적과 이 비율보다 더 다르면 잘못된 것으로 보고 되돌림
(setq ed:HJN:*tol* 1e-4)
;;; 합치는 동안만 바꾸는 해치 설정 (끝나면 원래대로) — 하나로 만들기·연관 끔·틈 허용 0·구멍 모두 인식
(setq ed:HJN:*vars* '(("HPSEPARATE" . 0) ("HPASSOC" . 0) ("HPGAPTOL" . 0.0) ("HPISLANDDETECTION" . 0) ("OSMODE" . 0)))
(setq ed:HJN:*hl* nil)

;;; ---------- 보조 ----------
(defun ed:HJN:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:HJN:area (e / r)
  (setq r (vl-catch-all-apply 'vla-get-Area (list (ed:HJN:obj e))))
  (if (numberp r) r)
)
(defun ed:HJN:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:HJN:hl (lst on) (foreach e lst (if (entget e) (vl-catch-all-apply 'redraw (list e (if on 3 4))))))
(defun ed:HJN:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e (setq r (cons e r) e (entnext e)))
  (reverse r)
)
(defun ed:HJN:ss (lst / s) (setq s (ssadd)) (foreach e lst (ssadd e s)) s)
(defun ed:HJN:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; 해치의 높이. 도면 평면(0,0,1)에 있지 않으면 nil
(defun ed:HJN:elev (e / d)
  (setq d (entget e))
  (if (equal (cdr (assoc 210 d)) '(0.0 0.0 1.0) 1e-9) (cadddr (assoc 10 d)))
)
(defun ed:HJN:near (a b) (and a b (<= (abs (- a b)) (* ed:HJN:*tol* (max (abs a) (abs b))))))

;;; ---------- 영역 ----------
;;; 해치 하나의 경계를 영역으로 → 영역 목록 (구멍은 뺀 것) / nil
;;;  -HATCHEDIT 의 경계 다시 만들기(영역). 구멍이 따로 된 영역으로 나오면 큰 것에서 작은 것을 뺌
(defun ed:HJN:region (h / e0 r a big rest s)
  (setq e0 (entlast))
  (ed:HJN:cmd (list "_.-HATCHEDIT" h "_B" "_R" "_N"))
  (setq r (vl-remove-if-not '(lambda (e) (= (cdr (assoc 0 (entget e))) "REGION")) (ed:HJN:after e0))
        a (ed:HJN:area h))
  (if (and r (cdr r) a (not (ed:HJN:near (apply '+ (mapcar 'ed:HJN:area r)) a)))
    (progn
      (setq r (vl-sort r '(lambda (x y) (> (ed:HJN:area x) (ed:HJN:area y)))) big (car r) rest (cdr r))
      (ed:HJN:cmd (list "_.SUBTRACT" big "" (ed:HJN:ss rest) ""))
      (setq r (vl-remove-if-not 'entget r))))
  (setq s (if r (apply '+ (mapcar 'ed:HJN:area r))))
  (if (or (null r) (and a (not (ed:HJN:near s a))))
    (progn (foreach e r (entdel e)) nil)
    r)
)

;;; ---------- 해치 자료 ----------
;;; 해치 자료에서 경계 부분 (91 ~ 75 앞) → (앞 경계 뒤)
(defun ed:HJN:split (d / a b c st)
  (setq st 0)
  (foreach p d
    (if (and (= st 0) (= (car p) 91)) (setq st 1))
    (if (and (= st 1) (= (car p) 75)) (setq st 2))
    (cond ((= st 0) (setq a (cons p a))) ((= st 1) (setq b (cons p b))) (T (setq c (cons p c)))))
  (list (reverse a) (reverse b) (reverse c))
)
;;; 경계 부분에서 원래 객체 연결(97·330)을 끊음
(defun ed:HJN:unlink (b / out)
  (foreach p b
    (cond ((= (car p) 330)) ((= (car p) 97) (setq out (cons (cons 97 0) out))) (T (setq out (cons p out)))))
  (reverse out)
)
;;; 기준 해치 자료 + 새 경계 → 새 해치 / nil
(defun ed:HJN:make (base tmp / s b)
  (setq s (ed:HJN:split (entget base)) b (cadr (ed:HJN:split (entget tmp))))
  (entmakex
    (append
      (mapcar '(lambda (p) (if (= (car p) 71) (cons 71 0) p))
              (vl-remove-if '(lambda (p) (member (car p) '(-1 330 5 102 360))) (car s)))
      (ed:HJN:unlink b)
      (caddr s)))
)

;;; ---------- 경계선 (BricsCAD) ----------
;;; BricsCAD 는 -HATCHEDIT 로 경계 폴리선을 만들지 못함 → 합친 영역을 낱개 선으로 나눈 뒤 이음
(defun ed:HJN:edges (e / l out)
  (setq l (vl-catch-all-apply '(lambda () (vlax-safearray->list (vlax-variant-value (vla-Explode (ed:HJN:obj e)))))))
  (if (not (vl-catch-all-error-p l))
    (foreach x (mapcar 'vlax-vla-object->ename l)
      (if (= (cdr (assoc 0 (entget x))) "REGION")
        (progn (setq out (append (ed:HJN:edges x) out)) (entdel x))
        (setq out (cons x out)))))
  out
)
;;; 영역 → 테두리 (닫힌 폴리선·원) 목록, 지금 레이어
(defun ed:HJN:outline (reg / e0 ed pa out)
  (setq e0 (entlast) ed (vl-remove-if '(lambda (e) (= (cdr (assoc 0 (entget e))) "CIRCLE")) (ed:HJN:edges reg)) pa (getvar "PEDITACCEPT"))
  (setvar "PEDITACCEPT" 1)
  (if ed (ed:HJN:cmd (list "_.PEDIT" "_M" (ed:HJN:ss ed) "" "_J" 0.0 "")))
  (setvar "PEDITACCEPT" pa)
  (setq out (vl-remove-if '(lambda (e) (or (null (entget e)) (= (cdr (assoc 0 (entget e))) "REGION"))) (ed:HJN:after e0)))
  (foreach e out (entmod (subst (cons 8 (getvar "CLAYER")) (assoc 8 (entget e)) (entget e))))
  out
)

;;; ---------- 합치기 ----------
;;; hs = 해치 목록 (첫째가 기준) → 새 해치 / 문자열(안 된 이유). 안 되면 도면은 그대로
(defun ed:HJN:join (hs bnd / e0 rs r bad tmp new a sv hn e1 bc ol)
  (setq e0 (entlast) hn (getvar "HPNAME")
        sv (mapcar '(lambda (v) (cons (car v) (getvar (car v)))) ed:HJN:*vars*))
  (foreach v ed:HJN:*vars* (if (getvar (car v)) (vl-catch-all-apply 'setvar (list (car v) (cdr v)))))
  (foreach h hs
    (if (not bad)
      (if (setq r (ed:HJN:region h)) (setq rs (append rs r)) (setq bad "해치 경계를 만들지 못했습니다 (경계가 겹치거나 끊긴 해치)"))))
  (if (and (not bad) (cdr rs))
    (progn (ed:HJN:cmd (list "_.UNION" (ed:HJN:ss rs) "")) (setq rs (vl-remove-if-not 'entget rs))
           (if (cdr rs) (setq bad "해치를 하나로 더하지 못했습니다"))))
  (if (not bad)
    (progn
      (setq a (ed:HJN:area (car rs)) e1 (entlast))
      (ed:HJN:cmd (list "_.-HATCH" "_P" "_SOLID" "_S" (car rs) "" ""))
      (setq tmp (car (vl-remove-if-not '(lambda (e) (= (cdr (assoc 0 (entget e))) "HATCH")) (ed:HJN:after e1))))
      (if (or (null tmp) (not (ed:HJN:near (ed:HJN:area tmp) a)))
        (setq bad "합친 모양으로 해치를 만들지 못했습니다")
        (progn
          (setq new (ed:HJN:make (car hs) tmp))
          (if (or (null new) (not (ed:HJN:near (ed:HJN:area new) a))) (setq bad "합친 해치를 만들지 못했습니다"))))))
  (if (and bnd (not bad) (setq bc (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*"))) (setq ol (ed:HJN:outline (car rs))))
  ;; 임시 객체 지우기 (실패면 새 해치도)
  (foreach e (ed:HJN:after e0) (if (and (entget e) (or bad (not (or (eq e new) (member e ol))))) (entdel e)))
  (if (not bad)
    (progn
      ;; 그리기 순서: 기준 해치 바로 아래로 옮긴 뒤 원래 해치를 지움 (선·문자를 가리지 않게)
      (ed:HJN:cmd (list "_.DRAWORDER" new "" "_U" (car hs) ""))
      (foreach h hs (entdel h))
      (if (and bnd (not bc)) (ed:HJN:cmd (list "_.-HATCHEDIT" new "_B" "_P" "_N")))))
  (foreach v sv (if (cdr v) (vl-catch-all-apply 'setvar (list (car v) (cdr v)))))
  (vl-catch-all-apply 'setvar (list "HPNAME" hn))
  (if bad bad new)
)

;;; 기준 해치 클릭 → (객체 점) / "B" / 'empty / nil
(defun ed:HJN:pick (cfg / r)
  (setvar "ERRNO" 0)
  (initget "B")
  (setq r (entsel (strcat "\n[ED_HJN] 기준 해치 선택 또는 [경계선 만들기 바꾸기(B)] — 경계선 "
                          (if (= (ed:c1:cfg-get cfg "bnd") "1") "만듦" "안 만듦") " <끝>: ")))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty))
)

;;; ---------- 명령 ----------
(defun c:ED_HJN (/ *error* st cfg run pre base r lst z hs lk df done fail)
  (defun *error* (msg)
    (ed:HJN:hl ed:HJN:*hl* nil)
    (setq ed:HJN:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HJN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_HJN" ed:HJN:*defaults*))
  (setq pre (ed:HJN:ss-list (ssget "_I" '((0 . "HATCH")))))
  (if pre (sssetfirst nil nil))
  (setq st (ed:c1:begin (append '("CMDECHO") (vl-remove-if-not 'getvar (mapcar 'car ed:HJN:*vars*)))))
  (setvar "CMDECHO" 0)
  (setq done 0 lk 0 df 0 fail 0 run T)
  (ed:c1:say "[ED_HJN] 해치 합치기 — 기준 해치의 무늬·레이어로 하나로 합칩니다")
  (while run
    (setq r (ed:HJN:pick cfg))
    (cond
      ((null r) (setq run nil))
      ((eq r 'empty) (ed:c1:say "  → 빈 곳입니다. 해치를 클릭하세요."))
      ((= r "B")
        (setq cfg (ed:c1:cfg-set cfg "bnd" (if (= (ed:c1:cfg-get cfg "bnd") "1") "0" "1")))
        (ed:c1:cfg-save "ED_HJN" cfg))
      ((/= (cdr (assoc 0 (entget (setq base (car r))))) "HATCH") (ed:c1:say "  → 해치가 아닙니다."))
      ((ed:c1:locked-p base) (ed:c1:say "  → 잠긴 레이어의 해치는 기준으로 쓸 수 없습니다."))
      ;; GstarCAD 는 그라데이션 표시(450)를 주지 않아 새 해치가 단색이 됨
      ((and (assoc 470 (entget base)) (null (assoc 450 (entget base)))) (ed:c1:say "  → 이 CAD 에서는 그라데이션 해치를 기준으로 쓸 수 없습니다. 다른 해치를 기준으로 선택하세요."))
      ((null (setq z (ed:HJN:elev base))) (ed:c1:say "  → 기울어지거나 뒤집힌 해치는 합칠 수 없습니다."))
      (T
        (ed:HJN:hl (setq ed:HJN:*hl* (list base)) T)
        (if pre
          (setq lst pre)
          (progn
            (ed:c1:say "  합칠 해치 선택 (Enter = 선택 끝)")
            (setq lst (ed:HJN:ss-list (ssget '((0 . "HATCH")))))))
        (ed:HJN:hl ed:HJN:*hl* nil)
        (setq ed:HJN:*hl* nil pre nil hs nil)
        (foreach h lst
          (cond ((eq h base))
                ((ed:c1:locked-p h) (setq lk (1+ lk)))
                ((or (null (ed:HJN:elev h)) (not (equal (ed:HJN:elev h) z 1e-6))) (setq df (1+ df)))
                (T (setq hs (cons h hs)))))
        (if (null hs)
          (ed:c1:say "  → 합칠 다른 해치가 없습니다.")
          (progn
            (setq r (ed:HJN:join (cons base (reverse hs)) (= (ed:c1:cfg-get cfg "bnd") "1")))
            (if (= (type r) 'STR)
              (progn (setq fail (+ fail 1 (length hs))) (ed:c1:say (strcat "  → " r ". 해치는 그대로 두었습니다.")))
              (progn
                (setq done (+ done 1 (length hs)))
                (ed:c1:say (strcat "  → 해치 " (itoa (1+ (length hs))) "개를 하나로 합쳤습니다."
                                   (if (= (ed:c1:cfg-get cfg "bnd") "1") " 경계선은 지금 레이어에 그렸습니다." ""))))))))))
  (if (> df 0) (ed:c1:say (strcat "[ED_HJN] 기준 해치와 높이·평면이 다른 해치 " (itoa df) "개는 합치지 않았습니다.")))
  (ed:c1:report "ED_HJN" done (+ lk df) fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 해치 합치기 로드 완료 — 명령: ED_HJN")
(princ)
