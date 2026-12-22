;;;@ID        ED_QR
;;;@이름      빠른 사각형
;;;@분류      Architecture
;;;@명령      ED_QR
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-07)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.2.1 머리말만 바꿈 - @상태 CAD 실행 검증 (동작 같음, 관리자 화면 확인 2026-11-07) / 0.2.0 시작하면 가로→세로를 바로 물음(지난 크기를 <800*900> 처럼 보이고 Enter = 그대로, 1200*600 한 번에 가능), 점을 찍으면 각도 단계(CAD ROTATE 미리보기, Enter = 그대로·마우스·각도 숫자) (관리자 2026-11-07) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 가로·세로를 정해 두고 점을 찍을 때마다 그 자리에 사각형(닫힌 폴리선)을 바로 그립니다.
;;; 사용법 : ED_QR → 가로 → 세로 (또는 가로 칸에 1200*600) → 놓을 점 → 각도(미리보기) → 놓을 점 → 각도 …
;;;          (U = 마지막 하나 지우기) → Enter = 끝
;;; 각도   : Enter = 그대로 · 마우스로 돌려 클릭 · 각도 숫자 · 참조(R) (직교 F8 등 CAD ROTATE 그대로)
;;; 옵션   : 크기(D) 가로·세로 다시 / 기준(B) 찍은 점 = 왼쪽 아래(기본)·가운데·왼쪽 위·오른쪽 아래·오른쪽 위
;;; 그리기 : 현재 레이어, 색·선종류 ByLayer, 현재 UCS 방향
;;; 기억   : 기준점, 지난 가로·세로 (<800*900> 처럼 보이고 Enter = 그대로). 각도는 사각형마다 묻기
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·AW·AI·AF·QR가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QR — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:QR:*scl-def* '(("scl" . "100")))

(defun ed:QR:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QR:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QR:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:QR:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:QR:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:QR:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:QR:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:QR:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:QR:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:QR:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:QR:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:QR:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:QR:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:QR:scl () (ed:QR:num (ed:c1:cfg-load "ED_QE" ed:QR:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:QR:scl-set (v / f h ln pos al ls)
  (setq f (ed:c1:cfg-file "ED_QE"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (setq pos (vl-string-search "=" ln))
          (setq al (cons (cons (substr ln 1 pos) (substr ln (+ pos 2))) al))))))
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:QR:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:QR:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:QR:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:QR:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:QR:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:QR:3 p)) (cons 11 (ed:QR:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:QR:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- ED_QR 빠른 사각형 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 결정 36·43, Docs/DECISIONS.md [11-07] QR 0.2.0
;;;  · 시작하면 가로 → 세로를 바로 물음 (지난 크기를 <800*900> 처럼 보임, 가로 칸에 1200*600 처럼 한 번에도 됨)
;;;  · 점을 찍을 때마다 그 자리에 사각형(닫힌 폴리선)을 바로 그림. Enter = 끝
;;;  · 기준점 = 찍은 점이 사각형의 어디인지: 왼쪽 아래(기본) / 가운데 / 왼쪽 위 / 오른쪽 아래 / 오른쪽 위
;;;  · 점을 찍으면 사각형을 보여 주며 각도 단계로 감 (CAD ROTATE 미리보기, 찍은 점 중심)
;;;    Enter = 그대로 · 마우스로 돌려 클릭 · 각도 숫자 · 참조(R). 직교·극좌표·객체 스냅 모두 CAD 그대로 (ED_RCP 와 같은 방식)
;;;  · 현재 레이어, 색·선종류 ByLayer, 현재 UCS 방향
;;;  · 반복 중 U = 마지막 하나 지우기, 끝난 뒤 U = 이번 실행 전체
;;;  설정 (ED_QR.txt): base 기준점 ll/c/ul/lr/ur, w·h 지난 가로·세로 (< > 안에 800*900 처럼 보이고 Enter = 그대로)
;;;  각도는 사각형마다 묻기
(setq ed:QR:*defaults* '(("base" . "ll") ("w" . "") ("h" . "")))
(setq ed:QR:*rules* '(("base" "ll" "c" "ul" "lr" "ur")))
(setq ed:QR:*base-names* '(("ll" . "왼쪽 아래") ("c" . "가운데") ("ul" . "왼쪽 위") ("lr" . "오른쪽 아래") ("ur" . "오른쪽 위")))

(defun ed:QR:show (cfg)
  (strcat "기준 " (cdr (assoc (ed:c1:cfg-get cfg "base") ed:QR:*base-names*)))
)

;;; ---------- 계산 ----------
;;; 찍은 점 p(UCS) → 네 꼭짓점 (UCS, 시계 반대 방향, 첫 점 = 왼쪽 아래)
(defun ed:QR:corners (p w h base / dx dy z o)
  (setq dx (cond ((member base '("lr" "ur")) (- w)) ((= base "c") (- (/ w 2.0))) (T 0.0))
        dy (cond ((member base '("ul" "ur")) (- h)) ((= base "c") (- (/ h 2.0))) (T 0.0))
        z (if (caddr p) (float (caddr p)) 0.0)
        o (list (+ (car p) dx) (+ (cadr p) dy) z))
  (list o (list (+ (car o) w) (cadr o) z) (list (+ (car o) w) (+ (cadr o) h) z) (list (car o) (+ (cadr o) h) z))
)
;;; "1200*600" · "1200x600" · "1200×600" → (가로 . 세로) / nil
(defun ed:QR:parse (s / i a b)
  (foreach c '("×" "x" "X")
    (while (vl-string-search c s) (setq s (vl-string-subst "*" c s))))
  (if (and (setq i (vl-string-search "*" s))
           (setq a (distof (vl-string-trim " " (substr s 1 i))))
           (setq b (distof (vl-string-trim " " (substr s (+ i 2)))))
           (> a 0) (> b 0))
    (cons a b))
)
;;; 네 꼭짓점(UCS) → 닫힌 경량 폴리선 (현재 UCS 평면, 현재 레이어, ByLayer) → 객체 / nil
;;;  폴리선 꼭짓점은 객체 좌표계(OCS)로 넣음: 법선 = 현재 UCS 의 Z 방향
(defun ed:QR:rect (cs / n oc)
  (setq n (trans '(0.0 0.0 1.0) 1 0 T)
        oc (mapcar '(lambda (q) (trans q 1 n)) cs))
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (getvar "CLAYER")) '(100 . "AcDbPolyline")
                          '(90 . 4) '(70 . 1) (cons 38 (caddr (car oc))))
                    (mapcar '(lambda (q) (list 10 (car q) (cadr q))) oc)
                    (list (cons 210 n))))
)

;;; ---------- 묻기 ----------
;;; 지난 크기 (가로 . 세로) / nil
(defun ed:QR:last (cfg / w h)
  (setq w (ed:QR:num cfg "w" nil) h (ed:QR:num cfg "h" nil))
  (if (and w h) (cons w h))
)
(defun ed:QR:wh (sz) (strcat (ed:QR:str (car sz)) "*" (ed:QR:str (cdr sz))))
;;; 크기 기억
(defun ed:QR:keep (cfg sz)
  (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "w" (ed:QR:str (car sz))) "h" (ed:QR:str (cdr sz))))
  (ed:c1:cfg-save "ED_QR" cfg)
  cfg
)
;;; 가로 → 세로. 가로 칸에 "가로*세로" 한 번에도 됨 (쉼표는 CAD 가 점 좌표로 읽어 쓸 수 없음)
;;; dflt = 지난 크기 (가로 . 세로) / nil. Enter = 지난 크기 그대로 (지난 크기가 없으면 끝)
;;; → (가로 . 세로) / nil
(defun ed:QR:size (dflt / go v h r)
  (setq go T)
  (while go
    (initget 134)
    (setq v (getdist (strcat "\n[ED_QR] 가로 (한 번에: 가로*세로, 예 1200*600) <" (if dflt (ed:QR:wh dflt) "끝") ">: ")))
    (cond
      ((or (null v) (= v "")) (setq r dflt go nil))
      ((= (type v) 'STR)
        (if (setq r (ed:QR:parse v))
          (setq go nil)
          (ed:c1:say "  → 숫자 또는 가로*세로(예 1200*600)로 넣으세요.")))
      (T
        (initget 6)
        (setq h (getdist (strcat "\n[ED_QR] 세로 <" (if dflt (ed:QR:str (cdr dflt)) "끝") ">: ")))
        (cond (h (setq r (cons v h))) (dflt (setq r (cons v (cdr dflt)))))
        (setq go nil))))
  r
)
;;; 기준점 (기억함)
(defun ed:QR:set-base (cfg / b)
  (initget "LL C UL LR UR")
  (setq b (getkword (strcat "\n기준점 [왼쪽 아래(LL)/가운데(C)/왼쪽 위(UL)/오른쪽 아래(LR)/오른쪽 위(UR)] <"
                            (cdr (assoc (ed:c1:cfg-get cfg "base") ed:QR:*base-names*)) ">: ")))
  (if b (progn (setq cfg (ed:c1:cfg-set cfg "base" (strcase b T))) (ed:c1:cfg-save "ED_QR" cfg)))
  cfg
)
;;; 각도 단계: 방금 만든 사각형 e 를 찍은 점 p 중심으로 CAD ROTATE 미리보기
;;;  ROTATE 의 Enter 기본값은 지난 회전 각도이므로, 먼저 0도로 한 번 돌려 기본값을 0 으로 맞춤 (Enter = 그대로)
(defun ed:QR:spin (e p)
  (setvar "CMDECHO" 0)
  (ed:QR:cmd (list "_.ROTATE" e "" "_non" p 0))
  (ed:c1:say "  각도 — Enter = 그대로, 마우스로 돌려 클릭 또는 각도 숫자 (직교 F8, R = 참조)")
  (command "_.ROTATE" e "" "_non" p pause)
  ;; CMDACTIVE 1·2 = 명령 진행 중 (4 = 스크립트는 보지 않음 — 스크립트에서도 끝나게)
  (while (> (logand (getvar "CMDACTIVE") 3) 0) (command pause))
  (setvar "CMDECHO" 0)
)

;;; ---------- 명령 ----------
(defun c:ED_QR (/ *error* st cfg sz run p v e lst)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QR] 오류: " msg)))
    (princ))
  (setq cfg (ed:QR:fix (ed:c1:cfg-load "ED_QR" ed:QR:*defaults*) ed:QR:*rules*))
  (if (setq sz (ed:QR:size (ed:QR:last cfg)))
    (progn
      (setq cfg (ed:QR:keep cfg sz))
      (setq run T)
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (while run
        (initget (if lst "D B U" "D B"))
        (setq p (getpoint (strcat "\n[ED_QR " (ed:QR:show cfg) "] 놓을 점 또는 [크기(D)/기준(B)"
                                  (if lst "/되돌리기(U)" "") "] <끝>: ")))
        (cond
          ((null p) (setq run nil))
          ((= p "U")
            (if (entget (car lst)) (entdel (car lst)))
            (setq lst (cdr lst)))
          ((= p "D") (if (setq v (ed:QR:size sz)) (setq sz v cfg (ed:QR:keep cfg v))))
          ((= p "B") (setq cfg (ed:QR:set-base cfg)))
          ((setq e (ed:QR:rect (ed:QR:corners p (car sz) (cdr sz) (ed:c1:cfg-get cfg "base"))))
            (setq lst (cons e lst))
            (ed:QR:spin e p))
          (T (ed:c1:say "  → 사각형을 만들지 못했습니다 (현재 레이어 상태를 확인하세요)."))))
      (ed:c1:say (strcat "[ED_QR] 사각형 " (itoa (length lst)) "개 (가로 " (ed:QR:str (car sz)) " × 세로 " (ed:QR:str (cdr sz))
                         " · " (ed:QR:show cfg) ", 레이어 " (getvar "CLAYER") ")"))
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 빠른 사각형 로드 완료 — 명령: ED_QR")
(princ)
