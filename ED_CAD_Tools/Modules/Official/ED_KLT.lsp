;;;@ID        ED_KLT
;;;@이름      블록 선종류 변경
;;;@분류      Block
;;;@명령      ED_KLT
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 @상태 CAD 실행 검증 (동작 같음, 관리자 2026-11-24) / 0.1.1 공유 블록 KP 정리 - ED_KCH 와 함께 쓰려고 블록 공통 BK 와 겹치는 함수(doc·obj·eff)를 KP 밖으로, 외부참조 판별 이름 xr-p (동작 같음, 2026-11-18) / 0.1.0 최초 작성 — 선택한 블록 안의 객체(중첩 블록·속성 포함) 선종류를 지정한 선종류 하나로, 같은 블록 모두 바뀜 (실행 때 확인, 관리자 2026-11-18)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 블록 안의 객체 선종류를 지정한 선종류 하나로 한꺼번에 바꿉니다.
;;; 사용법 : ED_KLT → 블록 선택 (미리 선택해 두어도 됨) → 새 선종류 이름 입력 (Enter = 지난 선종류, ? = 도면의 선종류 목록) → 바꿀까요 <예> → 끝
;;; 선종류 : 도면에 있는 이름, ByLayer, ByBlock. 도면에 없으면 선종류 파일(acadltiso.lin 등)에서 불러옵니다. ByBlock 으로 바꾸면 블록마다 특성 창에서 정한 선종류로 보입니다
;;; 범위   : 블록 정의 안의 모든 객체·중첩 블록과 그 안, 도면에 놓인 같은 블록의 속성 값. 같은 블록은 도면 전체에서 모두 바뀌므로 실행 때 개수를 알리고 확인합니다
;;; 동적 블록: 원래 이름이 같은 블록을 모두 바꿉니다. 외부참조는 건드리지 않습니다
;;; 잠긴 레이어: 블록 안 객체·속성이 잠긴 레이어에 있으면 잠깐 풀고 바꾼 뒤 다시 잠급니다
;;; 선종류 축척은 그대로 둡니다 (축척은 ED_LSF)
;;; 기억   : 지난 선종류
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KLT: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KLT — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   lt : 지난 선종류 이름 (처음은 빈 값) — 기억함
(setq ed:KLT:*defaults* '(("lt" . "")))
;;; 도면에 없는 선종류를 찾아 불러올 파일 (앞에서부터)
(setq ed:KLT:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "acad.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)

;;; 블록 공통 BK 와 같은 내용 (블록 안 특성 공통 KP 가 씀)
(defun ed:KLT:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:KLT:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:KLT:eff (e / o r)
  (setq o (ed:KLT:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)

;;; ---------- [블록 안 특성 공통 KP] ED_KCO·ED_KLT 같은 코드 (고칠 때 함께, 함수 접두사만 다름) ----------
;;; 블록 정의를 바꾸므로 도면에 놓인 같은 블록이 모두 바뀝니다.
;;; 동적 블록은 원래 이름이 같은 정의(*U…)를 모두 바꿉니다. 외부참조는 건드리지 않습니다.
;;; 각 파일은 ed:KLT:one (객체 하나 바꾸기 → 'done / 'same / 'fail) 과
;;; ed:KLT:doc · ed:KLT:obj · ed:KLT:eff (블록 공통 BK 와 같은 내용) 를 이 블록 밖에 둡니다.
(setq ed:KLT:*max-depth* 32)

;;; 외부참조이거나 외부참조에 딸린 블록인가
(defun ed:KLT:xr-p (nm / b)
  (and nm (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 20 (cdr (assoc 70 b)))))
)
;;; 대소문자 없이 겹치지 않게 더하기
(defun ed:KLT:add-u (lst x)
  (if (or (null x) (member (strcase x) (mapcar 'strcase lst))) lst (append lst (list x)))
)
(defun ed:KLT:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; [호환 구역] 레이어 잠금 (ED_LCX 와 같은 방식)
(defun ed:KLT:lay-locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name)) (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:KLT:lay-lock (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e) fl (cdr (assoc 70 ed)) fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)
;;; 잠긴 레이어면 잠깐 풀고 바꾼 뒤 다시 잠금 → 'done / 'same / 'fail
(defun ed:KLT:one-safe (e val / lay lk r)
  (setq lay (cdr (assoc 8 (entget e))) lk (ed:KLT:lay-locked-p lay))
  (if lk (ed:KLT:lay-lock lay nil))
  (setq r (vl-catch-all-apply 'ed:KLT:one (list e val)))
  (if lk (ed:KLT:lay-lock lay T))
  (if (vl-catch-all-error-p r) 'fail r)
)
(defun ed:KLT:tally (cnt r)
  (cond ((eq r 'done) (list (1+ (car cnt)) (cadr cnt) (caddr cnt)))
        ((eq r 'same) (list (car cnt) (1+ (cadr cnt)) (caddr cnt)))
        (T (list (car cnt) (cadr cnt) (1+ (caddr cnt)))))
)

;;; 블록 선택 (미리 선택해 두어도 됨) → 선택 / nil
(defun ed:KLT:pick (msg / ss)
  (if (setq ss (ssget "_I" '((0 . "INSERT"))))
    (sssetfirst nil nil)
    (progn
      (ed:c1:say msg)
      (setq ss (ssget '((0 . "INSERT"))))))
  ss
)

;;; 선택한 삽입 → (보이는 이름 목록  바꿀 정의 이름 목록  도면의 같은 블록 삽입 목록  외부참조 수)
;;;  보이는 이름이 같은 삽입을 도면 전체(모형·모든 배치)에서 모음
(defun ed:KLT:collect (ss / i e effs xr s defs ins)
  (setq i 0 xr 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (if (ed:KLT:xr-p (cdr (assoc 2 (entget e))))
      (setq xr (1+ xr))
      (setq effs (ed:KLT:add-u effs (ed:KLT:eff e)))))
  (if (and effs (setq s (ssget "_X" '((0 . "INSERT")))))
    (progn
      (setq i 0)
      (repeat (sslength s)
        (setq e (ssname s i) i (1+ i))
        (if (member (strcase (ed:KLT:eff e)) (mapcar 'strcase effs))
          (setq ins (cons e ins) defs (ed:KLT:add-u defs (cdr (assoc 2 (entget e)))))))))
  (foreach x effs (if (tblsearch "BLOCK" x) (setq defs (ed:KLT:add-u defs x))))
  (list effs defs (reverse ins) xr)
)

;;; 블록 정의 안 객체 모두 (중첩 블록 정의 포함, 외부참조 제외) → ((바꿈 같음 실패) seen)
(defun ed:KLT:walk (bname val seen depth cnt / b e ed tp res)
  (if (and bname (< depth ed:KLT:*max-depth*)
           (not (member (strcase bname) seen)) (not (ed:KLT:xr-p bname))
           (setq b (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen) e (entnext b))
      (while e
        (setq ed (entget e) tp (cdr (assoc 0 ed)))
        (if (= tp "ENDBLK")
          (setq e nil)
          (progn
            (if (not (member tp '("SEQEND" "VERTEX")))
              (setq cnt (ed:KLT:tally cnt (ed:KLT:one-safe e val))))
            (if (= tp "INSERT")
              (setq res (ed:KLT:walk (cdr (assoc 2 ed)) val seen (1+ depth) cnt)
                    cnt (car res) seen (cadr res)))
            (setq e (entnext e)))))))
  (list cnt seen)
)

;;; 도면에 놓인 삽입의 속성 → (바꿈 같음 실패)
(defun ed:KLT:attribs (ins val / cnt e ed)
  (setq cnt (list 0 0 0))
  (foreach x ins
    (if (= 1 (cdr (assoc 66 (entget x))))
      (progn
        (setq e (entnext x))
        (while (and e (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
          (setq cnt (ed:KLT:tally cnt (ed:KLT:one-safe e val)) e (entnext e))))))
  cnt
)

;;; 바꾸기 전 확인 → T / nil
(defun ed:KLT:confirm (title effs cnt / kw)
  (ed:c1:say (strcat "[" title "] 블록 정의를 바꿉니다: " (ed:KLT:join effs)))
  (ed:c1:say (strcat "  → 도면에 놓인 같은 블록 " (itoa cnt) "개가 모두 바뀝니다. (중첩 블록 포함, 외부참조 제외)"))
  (initget "Y N")
  (setq kw (getkword "\n바꿀까요? [예(Y)/아니오(N)] <예>: "))
  (/= kw "N")
)

;;; 실행 → (보이는 이름 목록  삽입 수  정의 안 (바꿈 같음 실패)  속성 (바꿈 같음 실패)  외부참조 수) / nil (바꿀 것 없음·그만둠)
;;;  ask = T 이면 바꾸기 전에 확인
(defun ed:KLT:run (title ss val ask / col effs defs ins xr cnt res seen at)
  (setq col (ed:KLT:collect ss) effs (car col) defs (cadr col) ins (caddr col) xr (cadddr col))
  (cond
    ((null defs)
      (ed:c1:say (strcat "[" title "] 바꿀 블록이 없습니다" (if (> xr 0) " (외부참조는 건드리지 않음)." ".")))
      nil)
    ((and ask (not (ed:KLT:confirm title effs (length ins))))
      (ed:c1:say (strcat "[" title "] 바꾸지 않았습니다."))
      nil)
    (T
      (setq cnt (list 0 0 0))
      (foreach d defs
        (setq res (ed:KLT:walk d val seen 0 cnt) cnt (car res) seen (cadr res)))
      (setq at (ed:KLT:attribs ins val))
      (vl-catch-all-apply 'vla-Regen (list (ed:KLT:doc) acAllViewports))
      (list effs (length ins) cnt at xr)))
)

;;; 결과 한 줄
(defun ed:KLT:report (title res what / cnt at)
  (setq cnt (nth 2 res) at (nth 3 res))
  (ed:c1:say (strcat "[" title "] 블록 " (itoa (length (car res))) "종 (도면에 놓인 " (itoa (cadr res)) "개) → " what
                     " · 블록 안 바꿈 " (itoa (car cnt)) " / 이미 그 값 " (itoa (cadr cnt)) " / 실패 " (itoa (caddr cnt))
                     (if (> (+ (car at) (cadr at) (caddr at)) 0)
                       (strcat " · 속성 바꿈 " (itoa (car at)) (if (> (caddr at) 0) (strcat " (실패 " (itoa (caddr at)) ")") ""))
                       "")))
  (if (> (nth 4 res) 0) (ed:c1:say (strcat "  외부참조 " (itoa (nth 4 res)) "개는 건너뜀")))
)
;;; ---------- [블록 안 특성 공통 KP 끝] ----------

;;; ── 선종류 ──
;;; 객체의 선종류 (없으면 BYLAYER), 대문자
(defun ed:KLT:cur (ed) (strcase (cond ((cdr (assoc 6 ed))) ("BYLAYER"))))

;;; 입력 이름 → 쓸 이름 ("ByLayer" / "ByBlock" / 도면 선종류 이름) / nil (없음)
;;;  load = T 이면 도면에 없을 때 선종류 파일에서 불러봄
(defun ed:KLT:norm (s load / u t1 f)
  (setq s (vl-string-trim " " (if s s "")) u (strcase s))
  (cond
    ((= s "") nil)
    ((member u '("BYLAYER" "BL")) "ByLayer")
    ((member u '("BYBLOCK" "BB")) "ByBlock")
    ((or (vl-string-search "*" s) (vl-string-search "?" s) (vl-string-search "|" s)) nil)
    ((setq t1 (tblsearch "LTYPE" s)) (cdr (assoc 2 t1)))
    (load
      (foreach fl ed:KLT:*lin-files*
        (if (and (not (tblsearch "LTYPE" s)) (setq f (findfile fl)))
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:KLT:doc)) s f))))
      (if (setq t1 (tblsearch "LTYPE" s)) (cdr (assoc 2 t1)))))
)

;;; 도면의 선종류 이름 목록 (외부참조 것 빼고, ByLayer·ByBlock 빼고)
(defun ed:KLT:names (/ t1 out nm)
  (setq t1 (tblnext "LTYPE" T))
  (while t1
    (setq nm (cdr (assoc 2 t1)))
    (if (not (or (wcmatch nm "*|*") (member (strcase nm) '("BYLAYER" "BYBLOCK"))))
      (setq out (cons nm out)))
    (setq t1 (tblnext "LTYPE")))
  (reverse out)
)

;;; 객체 하나를 선종류 nm 으로 → 'done / 'same(이미 그 선종류) / 'fail (바꾼 뒤 다시 읽어 확인)
(defun ed:KLT:one (e nm / o)
  (cond
    ((= (ed:KLT:cur (entget e)) (strcase nm)) 'same)
    ((and (setq o (ed:KLT:obj e))
          (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Linetype (list o nm))))
          (= (ed:KLT:cur (entget e)) (strcase nm)))
      'done)
    (T 'fail))
)

;;; 새 선종류 묻기 (Enter = 지난 선종류, 지난 것이 없으면 그만둠, ? = 목록) → 이름 / nil
(defun ed:KLT:ask (cfg / last nm v)
  (setq last (ed:KLT:norm (ed:c1:cfg-get cfg "lt") nil))
  (while (null nm)
    (setq v (getstring T (strcat "\n블록 안 객체의 새 선종류 이름 입력 (ByLayer, ByBlock, ? = 목록)"
                                 (if last (strcat " <" last ">") " <그만두기>") ": ")))
    (setq v (vl-string-trim " " v))
    (cond ((and (= v "") last) (setq nm last))
          ((= v "") (setq nm 'quit))
          ((= v "?") (ed:c1:say (strcat "  도면의 선종류: " (ed:KLT:join (ed:KLT:names)))))
          ((null (setq nm (ed:KLT:norm v T)))
            (ed:c1:say (strcat "  → '" v "' 선종류가 도면에 없고 선종류 파일에서도 찾지 못했습니다.")))))
  (if (eq nm 'quit) nil nm)
)

;;; ---------- 명령 ----------
(defun c:ED_KLT (/ *error* st cfg ss nm res)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KLT] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_KLT" ed:KLT:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (ed:c1:say "[ED_KLT] 블록 선종류 변경 — 블록 안 객체의 선종류를 한꺼번에 (같은 블록은 모두 바뀜)")
  (if (and (setq ss (ed:KLT:pick "[ED_KLT] 선종류를 바꿀 블록 선택"))
           (setq nm (ed:KLT:ask cfg)))
    (progn
      (if (setq res (ed:KLT:run "ED_KLT" ss nm T))
        (progn
          ;; 바꾼 때만 지난 선종류로 기억
          (setq cfg (ed:c1:cfg-set cfg "lt" nm))
          (ed:c1:cfg-save "ED_KLT" cfg)
          (ed:KLT:report "ED_KLT" res (strcat "선종류 " nm))
          (if (= nm "ByBlock")
            (ed:c1:say "  블록 안이 ByBlock 이 되어, 블록마다 특성 창에서 정한 선종류로 보입니다."))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 선종류 변경 로드 완료 — 명령: ED_KLT")
(princ)
