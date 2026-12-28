;;;@ID        ED_AM
;;;@이름      모양 따라 가리기
;;;@분류      Architecture
;;;@명령      ED_AM
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   (미시험)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 BricsCAD 에서 그리기 순서(문자 바로 아래) 뒤에 직전 명령이 다시 돌던 문제 - BricsCAD 의 DRAWORDER _U 는 기준 객체를 받으면 끝나므로 끝 Enter 를 보내지 않음 (AutoCAD·LT 는 그대로, 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 대화창 - 명령을 치면 대화창(레이어·그리기 순서·MTEXT 처리·문자 여백·원본 지우기·가리기 테두리)이 먼저 뜨고, S·가리기 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰, R·F 는 그대로 (관리자 2026-11-11) / 0.1.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.1 기능 이름만 바꿈 - '간편 객체 가리기' → '모양 따라 가리기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 객체 모양대로 가리기(WIPEOUT)를 만듭니다.
;;; 사용법 : ED_AM → 대화창(레이어·그리기 순서·MTEXT·문자 여백·원본 지우기·테두리) → [시작] → 객체 하나 클릭
;;;          (빈 곳 클릭 = 여러 개 선택) / R = 사각형 / F = 테두리 / S = 대화창 → 가린 뒤 Enter = 끝
;;;          가리기 전 빈 Enter = 대화창 다시 (스크립트 실행 중에는 대화창 없이)
;;; 대상   : 닫힌 폴리선·원·타원·스플라인 (곡선은 잘게 나눠 직선으로), 문자 둘레(여백), 사각형
;;; 순서   : 원본 바로 아래(기본) / 맨 뒤 / 그대로 맨 앞. 문자는 항상 문자 바로 아래
;;; MTEXT  : 가리기 객체(기본) 또는 문자 자체의 배경 가리기 (설정)
;;; 테두리 : F 로 이 도면 가리기 테두리 켬 → 끔 → 보이되 플롯 안 됨 (WIPEOUTFRAME, 도면 전체)
;;; 레이어 : 현재(기본) / 원본과 같게. 잠긴 레이어 객체는 건너뜀
;;; 기억   : 레이어, 그리기 순서, 원본 지우기, 문자 여백, MTEXT 처리
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:AM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_AM — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:AM:*scl-def* '(("scl" . "100")))

(defun ed:AM:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:AM:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:AM:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:AM:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
;;; BricsCAD 인가 - DRAWORDER _U 는 기준 객체를 받으면 바로 끝나므로 끝 Enter 를 보내지 않음 (보내면 직전 명령이 다시 돎, 0.2.3)
(defun ed:AM:bcad-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*"))
(defun ed:AM:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:AM:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:AM:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:AM:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:AM:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:AM:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:AM:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:AM:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:AM:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:AM:scl () (ed:AM:num (ed:c1:cfg-load "ED_QE" ed:AM:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:AM:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:AM:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:AM:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:AM:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AM:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:AM:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:AM:3 p)) (cons 11 (ed:AM:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:AM:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- ED_AM 모양 따라 가리기 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-9 (결정 19) · 사전 시험 P1 (2026-11-02, LT 2027)
;;;  · 닫힌 객체(폴리선·원·타원·스플라인) / 문자 둘레(여백) / 사각형(두 모서리) → WIPEOUT
;;;  · 곡선은 잘게 나눠 직선으로 (WIPEOUT 은 직선 경계만 가짐)
;;;  · 문자(TEXT·MTEXT)는 가리기를 항상 문자 바로 아래에 둠 (위에 두면 문자가 가려짐)
;;;  · MTEXT 는 '배경 가리기'(문자 객체 자체 설정)로 처리할 수도 있음 (설정 T)
;;;  · 테두리(F): WIPEOUTFRAME (도면 전체의 가리기 테두리) 켬 → 끔 → 보이되 플롯 안 됨 → 켬
;;; P1 사실: ① 도면에서 WIPEOUT 명령을 한 번도 쓰지 않았으면 entmake 가 nil → 작은 가리기를 명령으로 한 번
;;;          만들고 지운 뒤 다시 만듦 ② 경계 좌표 = 아래 왼쪽 기준, 긴 변 = 1, y 는 뒤집음 (0.5 − 비율)
;;;          ③ 좌표 계산은 반드시 실수로 (정수 나눗셈이면 경계가 납작해짐) ④ 잠긴 레이어에도 만들어지므로 직접 검사
;;;  설정 (모두 기억함): lay 레이어 cur 현재 / obj 원본과 같게, ord 그리기 순서 src 원본 바로 아래 / back 맨 뒤 / none 그대로(맨 앞),
;;;    del 원본 지우기(문자는 지우지 않음), mg 문자 여백(문자 높이 배수), mt MTEXT 처리 wo 가리기 객체 / bg 배경 가리기
(setq ed:AM:*defaults* '(("lay" . "cur") ("ord" . "src") ("del" . "0") ("mg" . "0.25") ("mt" . "wo")))
(setq ed:AM:*rules* '(("lay" "cur" "obj") ("ord" "src" "back" "none") ("del" "0" "1") ("mt" "wo" "bg")))
;;; 원 한 바퀴를 나누는 수 (호는 각도 비율만큼)
(setq ed:AM:*seg* 64)
(setq ed:AM:*types* "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,TEXT,MTEXT")

(defun ed:AM:mg (cfg / v) (setq v (distof (ed:c1:cfg-get cfg "mg") 2)) (if (and v (>= v 0)) v 0.25))
(defun ed:AM:show (cfg)
  (strcat (cdr (assoc (ed:c1:cfg-get cfg "ord") '(("src" . "원본 아래") ("back" . "맨 뒤") ("none" . "맨 앞"))))
          (if (ed:AM:yes-p cfg "del") " · 원본 지움" ""))
)
(defun ed:AM:frame-s (/ v)
  (setq v (vl-catch-all-apply 'getvar (list "WIPEOUTFRAME")))
  (cond ((eq v 0) "끔") ((eq v 2) "보이되 플롯 안 됨") ((eq v 1) "켬") (T "?"))
)
;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [시작] → 명령창에서 객체 선택 반복 (R 사각형 · F 테두리 · S 대화창), 가리기 전 빈 Enter = 대화창 다시
(setq ed:AM:*dcl*
  '("ed_am : dialog {"
    "  label = \"모양 따라 가리기 (ED_AM)\";"
    "  : boxed_radio_row {"
    "    key = \"lay\"; label = \"가리기 레이어\";"
    "    : radio_button { key = \"cur\"; label = \"현재 레이어\"; }"
    "    : radio_button { key = \"obj\"; label = \"원본과 같게\"; }"
    "  }"
    "  : boxed_radio_column {"
    "    key = \"ord\"; label = \"그리기 순서 (문자는 늘 문자 바로 아래)\";"
    "    : radio_button { key = \"src\"; label = \"원본 바로 아래\"; }"
    "    : radio_button { key = \"back\"; label = \"맨 뒤\"; }"
    "    : radio_button { key = \"none\"; label = \"그대로 맨 앞\"; }"
    "  }"
    "  : boxed_radio_row {"
    "    key = \"mt\"; label = \"MTEXT\";"
    "    : radio_button { key = \"wo\"; label = \"가리기 객체를 만듦\"; }"
    "    : radio_button { key = \"bg\"; label = \"문자 자체의 배경 가리기\"; }"
    "  }"
    "  : row { fixed_width = true; alignment = left;"
    "    : edit_box { key = \"mg\"; label = \"문자 여백 (문자 높이의 배수)\"; edit_width = 6; fixed_width = true; }"
    "  }"
    "  : toggle { key = \"del\"; label = \"가린 뒤 원본 지우기 (문자는 지우지 않음)\"; }"
    "  : boxed_radio_row {"
    "    key = \"fr\"; label = \"가리기 테두리 (이 도면의 모든 가리기)\";"
    "    : radio_button { key = \"f1\"; label = \"켬\"; }"
    "    : radio_button { key = \"f0\"; label = \"끔\"; }"
    "    : radio_button { key = \"f2\"; label = \"보이되 플롯 안 됨\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:AM:*nodlg* 를 켬
(defun ed:AM:no-dlg-p () (or ed:AM:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(defun ed:AM:dlg-init (cfg / k v)
  (foreach k '("lay" "ord" "mt") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "mg" (ed:AM:str (ed:AM:mg cfg)))
  (set_tile "del" (if (ed:AM:yes-p cfg "del") "1" "0"))
  (setq v (vl-catch-all-apply 'getvar (list "WIPEOUTFRAME")))
  (set_tile "fr" (cond ((eq v 0) "f0") ((eq v 2) "f2") (T "f1")))
  (set_tile "msg" "")
)

;;; 대화창 칸 → cfg (검사 없이). 테두리는 cfg 의 "fr" 로 잠깐 들고 감 (기억하지 않음 — 도면 설정)
(defun ed:AM:dlg-grab (cfg / k v)
  (foreach k '("lay" "ord" "mt") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  (setq cfg (ed:c1:cfg-set cfg "mg" (vl-string-trim " " (get_tile "mg")))
        cfg (ed:c1:cfg-set cfg "del" (if (= (get_tile "del") "1") "1" "0")))
  (ed:c1:cfg-set cfg "fr" (substr (get_tile "fr") 2))
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:AM:dlg-check (cfg / v)
  (if (not (and (setq v (distof (ed:c1:cfg-get cfg "mg") 2)) (>= v 0.0))) "문자 여백은 0 이상의 숫자로 넣으세요.")
)

;;; 대화창 → 고친 cfg (기억함, 테두리는 도면에 바로 적용) / nil (취소·열지 못함)
(defun ed:AM:dlg (cfg / path id st er f)
  (setq path (ed:c1:dcl-write ed:AM:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_am" id))
    (progn
      (ed:AM:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:AM:dlg-grab cfg) er (ed:AM:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_AM] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (setq f (ed:c1:cfg-get cfg "fr") cfg (vl-remove (assoc "fr" cfg) cfg))
      (if (member f '("0" "1" "2")) (vl-catch-all-apply 'setvar (list "WIPEOUTFRAME" (atoi f))))
      (setq cfg (ed:c1:cfg-set cfg "mg" (ed:AM:str (ed:AM:mg cfg))))
      (ed:c1:cfg-save "ED_AM" (ed:AM:fix cfg ed:AM:*rules*))
      cfg))
)

;;; 테두리: 켬 → 끔 → 보이되 플롯 안 됨 → 켬 (도면 전체)
(defun ed:AM:frame (/ v)
  (setq v (vl-catch-all-apply 'getvar (list "WIPEOUTFRAME")))
  (vl-catch-all-apply 'setvar (list "WIPEOUTFRAME" (cond ((eq v 1) 0) ((eq v 0) 2) (T 1))))
  (ed:c1:say (strcat "  → 가리기 테두리: " (ed:AM:frame-s) " (이 도면의 모든 가리기)"))
)

;;; ---------- 경계 점 ----------
(defun ed:AM:closed-p (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond ((= tp "CIRCLE") T)
        ((= tp "ELLIPSE") (equal (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2 pi) 1e-6))
        ((member tp '("LWPOLYLINE" "POLYLINE")) (or (= 1 (logand 1 (cdr (assoc 70 ed))))
                                                    (equal (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e) 1e-6)))
        ((= tp "SPLINE") (vlax-curve-isClosed e))
        (T nil))
)
;;; 경량 폴리선: 꼭짓점 + 호 구간은 나눈 점 (월드)
(defun ed:AM:lw-pts (e / ed bs n i k m b out)
  (setq ed (entget e) bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed)) n (length bs))
  ;; 닫힘 표시 없이 끝점 = 시작점이면 마지막 꼭짓점은 시작점과 같은 점 → 구간 수 n-1
  (if (and (/= 1 (logand 1 (cdr (assoc 70 ed)))) (> n 1)) (setq n (1- n)))
  (setq i 0)
  (while (< i n)
    (setq out (cons (vlax-curve-getPointAtParam e i) out) b (nth i bs))
    (if (> (abs b) 1e-9)
      (progn
        (setq m (max 2 (fix (+ 0.999 (* (/ (abs (* 4.0 (atan b))) (* 2.0 pi)) ed:AM:*seg*)))) k 1)
        (while (< k m)
          (setq out (cons (vlax-curve-getPointAtParam e (+ i (/ (float k) m))) out) k (1+ k)))))
    (setq i (1+ i)))
  (reverse out)
)
;;; 원·타원·스플라인·옛 폴리선: 길이를 고르게 나눈 점 (월드)
(defun ed:AM:sample (e / tp m len k out)
  (setq tp (cdr (assoc 0 (entget e))))
  (if (= tp "POLYLINE")
    (progn
      (setq m (fix (+ (vlax-curve-getEndParam e) 1e-9)) k 0)
      (while (< k (* m 8)) (setq out (cons (vlax-curve-getPointAtParam e (/ k 8.0)) out) k (1+ k))))
    (progn
      (setq m (if (= tp "SPLINE") (* 2 ed:AM:*seg*) ed:AM:*seg*)
            len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)) k 0)
      (while (< k m) (setq out (cons (vlax-curve-getPointAtDist e (* len (/ (float k) m))) out) k (1+ k)))))
  (reverse out)
)
;;; 점 p0 에서 각도 a 로 돌린 지역 좌표 q → 월드
(defun ed:AM:xf (p0 a q)
  (list (+ (car p0) (- (* (cos a) (car q)) (* (sin a) (cadr q))))
        (+ (cadr p0) (+ (* (sin a) (car q)) (* (cos a) (cadr q))))
        (if (caddr p0) (caddr p0) 0.0))
)
(defun ed:AM:box4 (p0 a x1 y1 x2 y2)
  (mapcar '(lambda (q) (ed:AM:xf p0 a q)) (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2)))
)
;;; TEXT 둘레: 높이는 0~문자 높이, 폭은 글자 잉크 범위 (지침 9장), 여백 = 문자 높이 × mg
(defun ed:AM:text-box (e mg / ed tb h m)
  (setq ed (entget e) tb (textbox ed) h (cdr (assoc 40 ed)) m (* h mg))
  (if tb
    (ed:AM:box4 (trans (cdr (assoc 10 ed)) e 0) (cdr (assoc 50 ed))
               (- (car (car tb)) m) (- (min (cadr (car tb)) 0.0) m)
               (+ (car (cadr tb)) m) (+ (max (cadr (cadr tb)) h) m)))
)
;;; MTEXT 둘레: 실제 폭·높이(42·43)와 붙는 점(71), 방향(11)
(defun ed:AM:mtext-box (e mg / ed w h m a col row x0 yt o mn mx)
  (setq ed (entget e) w (cdr (assoc 42 ed)) h (cdr (assoc 43 ed)) m (* (cdr (assoc 40 ed)) mg))
  (if (and w h (> w 0) (> h 0))
    (progn
      (setq a (if (assoc 11 ed) (angle '(0 0) (cdr (assoc 11 ed))) (cond ((cdr (assoc 50 ed))) (0.0)))
            col (rem (1- (cdr (assoc 71 ed))) 3) row (/ (1- (cdr (assoc 71 ed))) 3)
            x0 (* -0.5 col w) yt (* 0.5 row h))
      (ed:AM:box4 (cdr (assoc 10 ed)) a (- x0 m) (- yt h m) (+ x0 w m) (+ yt m)))
    ;; 폭·높이를 못 읽으면 범위 상자
    (if (and (setq o (ed:AM:obj e))
             (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (ed:AM:box4 '(0.0 0.0 0.0) 0.0 (- (car mn) m) (- (cadr mn) m) (+ (car mx) m) (+ (cadr mx) m)))))
)
;;; 객체 → 경계 점 목록 (월드) / nil (열렸거나 다룰 수 없음)
(defun ed:AM:outline (e cfg / tp)
  (setq tp (cdr (assoc 0 (entget e))))
  (cond ((= tp "TEXT") (ed:AM:text-box e (ed:AM:mg cfg)))
        ((= tp "MTEXT") (ed:AM:mtext-box e (ed:AM:mg cfg)))
        ((not (wcmatch tp ed:AM:*types*)) nil)
        ((not (ed:AM:closed-p e)) nil)
        ((= tp "LWPOLYLINE") (ed:AM:lw-pts e))
        (T (ed:AM:sample e)))
)

;;; ---------- WIPEOUT 만들기 ----------
;;; 점 목록(월드) → WIPEOUT (entmake). 경계: 아래 왼쪽 기준, 긴 변 s, x' = (x−x0)/s − 0.5, y' = 0.5 − (y−y0)/s (P1-b)
(defun ed:AM:wo (pts lay / xs ys x0 y0 s cl)
  (setq pts (mapcar '(lambda (p) (list (float (car p)) (float (cadr p)))) pts)
        xs (mapcar 'car pts) ys (mapcar 'cadr pts)
        x0 (apply 'min xs) y0 (apply 'min ys)
        s (max (- (apply 'max xs) x0) (- (apply 'max ys) y0)))
  (if (and (>= (length pts) 3) (> s 1e-9))
    (progn
      (setq cl (mapcar '(lambda (p) (list 14 (- (/ (- (car p) x0) s) 0.5) (- 0.5 (/ (- (cadr p) y0) s))))
                       (append pts (list (car pts)))))
      (entmakex (append (list '(0 . "WIPEOUT") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbWipeout") '(90 . 0)
                              (list 10 x0 y0 0.0) (list 11 s 0.0 0.0) (list 12 0.0 s 0.0)
                              '(13 1.0 1.0 0.0) '(70 . 7) '(280 . 1) '(281 . 50) '(282 . 50) '(283 . 0) '(71 . 2)
                              (cons 91 (length cl)))
                        cl))))
)
;;; 이 도면에서 WIPEOUT 명령을 한 번도 쓰지 않았으면 entmake 가 안 됨 (P1-a) → 작은 가리기를 명령으로 만들고 지움
(defun ed:AM:warm (/ c d e0 e)
  (setq c (getvar "VIEWCTR") d (/ (getvar "VIEWSIZE") 100.0) e0 (entlast))
  (ed:AM:cmd (list "_.WIPEOUT" "_non" c "_non" (polar c 0.0 d) "_non" (polar c (* 0.5 pi) d) ""))
  (setq e (entlast))
  (if (and e (not (eq e e0)) (= (cdr (assoc 0 (entget e))) "WIPEOUT")) (entdel e))
)
(defun ed:AM:make (pts lay / e)
  (if (and pts (null (setq e (ed:AM:wo pts lay))))
    (progn (ed:AM:warm) (setq e (ed:AM:wo pts lay))))
  e
)
;;; 그리기 순서: 문자는 항상 문자 바로 아래, 그 밖은 설정대로
(defun ed:AM:order (wo src cfg / md)
  (setq md (ed:c1:cfg-get cfg "ord"))
  (cond
    ((and src (entget src) (or (= md "src") (wcmatch (cdr (assoc 0 (entget src))) "TEXT,MTEXT")))
      (ed:AM:cmd (append (list "_.DRAWORDER" (ed:AM:ss (list wo)) "" "_U" (ed:AM:ss (list src))) (if (ed:AM:bcad-p) nil (list "")))))
    ((= md "back") (ed:AM:cmd (list "_.DRAWORDER" (ed:AM:ss (list wo)) "" "_B")))
    (T T))
)
;;; MTEXT 배경 가리기 (P1-g: 90=3 화면 배경색, 45 = 여백 배수)
(defun ed:AM:mask (e cfg / ed)
  (setq ed (vl-remove-if '(lambda (x) (member (car x) '(90 63 45 441 421 431))) (entget e)))
  (entmod (append ed (list '(90 . 3) '(63 . 256) (cons 45 (max 1.0 (min 5.0 (+ 1.0 (* 2.0 (ed:AM:mg cfg)))))) '(441 . 0))))
)
;;; 객체 하나 → 'done / 'open(열림·다룰 수 없음) / 'fail
(defun ed:AM:one (e cfg / tp pts wo)
  (setq tp (cdr (assoc 0 (entget e))))
  (cond
    ((and (= tp "MTEXT") (= (ed:c1:cfg-get cfg "mt") "bg")) (if (ed:AM:mask e cfg) 'done 'fail))
    ((null (setq pts (ed:AM:outline e cfg))) 'open)
    ((null (setq wo (ed:AM:make pts (if (= (ed:c1:cfg-get cfg "lay") "obj") (cdr (assoc 8 (entget e))) (getvar "CLAYER"))))) 'fail)
    (T
      (ed:AM:order wo e cfg)
      (if (and (ed:AM:yes-p cfg "del") (not (wcmatch tp "TEXT,MTEXT"))) (entdel e))
      'done))
)
;;; 사각형 두 모서리(UCS) → WIPEOUT (현재 레이어, 순서 '맨 뒤'일 때만 뒤로)
(defun ed:AM:rect (p q cfg / wo)
  (if (and (> (abs (- (car q) (car p))) 1e-6) (> (abs (- (cadr q) (cadr p))) 1e-6)
           (setq wo (ed:AM:make (mapcar 'ed:AM:wcs (list p (list (car q) (cadr p) (caddr p)) q (list (car p) (cadr q) (caddr p))))
                               (getvar "CLAYER"))))
    (progn (if (= (ed:c1:cfg-get cfg "ord") "back") (ed:AM:order wo nil cfg)) wo))
)

;;; ---------- 명령 ----------
(defun c:ED_AM (/ *error* st cfg c2 run sel lst p q r done skip fail nop acted)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_AM] 오류: " msg)))
    (princ))
  (setq cfg (ed:AM:fix (ed:c1:cfg-load "ED_AM" ed:AM:*defaults*) ed:AM:*rules*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 nop 0 run T acted nil)
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (cond ((ed:AM:no-dlg-p))
        ((setq c2 (ed:AM:dlg cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq lst nil
          sel (ed:AM:pick (strcat "\n[ED_AM " (ed:AM:show cfg) " · 테두리 " (ed:AM:frame-s)
                                 "] 가릴 객체 선택 (빈 곳 = 여러 개) 또는 [사각형(R)/테두리(F)/대화창(S)] <"
                                 (if (or acted (ed:AM:no-dlg-p)) "끝" "대화창") ">: ")
                         "R F S"))
    (cond
      ;; 가리기 전 빈 Enter = 대화창 다시 (취소 = 끝), 가린 뒤 = 끝
      ((and (null sel) (or acted (ed:AM:no-dlg-p))) (setq run nil))
      ((or (null sel) (= sel "S"))
        (if (setq c2 (ed:AM:dlg cfg)) (setq cfg c2) (if (null sel) (setq run nil))))
      ((= sel "R")
        (if (and (setq p (getpoint "\n가릴 사각형 첫 모서리 점: "))
                 (setq q (getcorner p "\n반대쪽 모서리 점: ")))
          (if (ed:AM:rect p q cfg) (setq done (1+ done) acted T) (ed:c1:say "  → 가로나 세로 길이가 0 입니다."))))
      ((= sel "F") (ed:AM:frame) (setq acted T))
      ((= sel 'empty)
        (ed:c1:say "가릴 객체를 선택하세요 (닫힌 폴리선·원·타원·스플라인·문자).")
        (setq lst (ed:AM:ss-list (ssget (list (cons 0 ed:AM:*types*))))))
      (T (setq lst (list (car sel)))))
    (if lst (setq acted T))
    (foreach e lst
      (cond
        ((ed:c1:locked-p e) (setq skip (1+ skip)))
        (T (setq r (ed:AM:one e cfg))
           (cond ((= r 'done) (setq done (1+ done)))
                 ((= r 'open) (setq nop (1+ nop)))
                 (T (setq fail (1+ fail))))))))
  (if (> nop 0) (ed:c1:say (strcat "[ED_AM] 열린 객체·다룰 수 없는 객체 " (itoa nop) "개는 건너뜀 (닫힌 것만 가림)")))
  (ed:c1:report "ED_AM" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 모양 따라 가리기 로드 완료 — 명령: ED_AM")
(princ)
