;;;@ID        ED_ADV
;;;@이름      평행선 등분
;;;@분류      Architecture
;;;@명령      ED_ADV
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 기능 이름만 바꿈 - '두 선 사이 등분선' → '평행선 등분' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 두 선 사이에 등분선을 그립니다. 평행이 아니면 양 끝을 각각 등분해 잇습니다(사다리꼴 등분).
;;; 사용법 : ED_ADV → 첫째(기준) 선 → 둘째 선 → 반복 (N = 개수, D = 간격, E = 끝선 포함) → Enter = 끝
;;; 대상   : 선(LINE), 폴리선의 고른 직선 구간 (호 구간은 안 됨)
;;; 개수   : N 등분 (기본 2). 간격: 첫째 선부터 일정 간격, 남는 폭은 둘째 선 쪽
;;; 방향   : 두 선의 그린 방향이 반대여도 엇갈리지 않게 자동으로 맞춤
;;; 레이어 : 현재 레이어, 색·선종류 ByLayer
;;; 기억   : 개수/간격 방식, 개수, 간격, 끝선 포함
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ADV: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ADV — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:ADV:*scl-def* '(("scl" . "100")))

(defun ed:ADV:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:ADV:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:ADV:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:ADV:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:ADV:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:ADV:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:ADV:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:ADV:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:ADV:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:ADV:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:ADV:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:ADV:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:ADV:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:ADV:scl () (ed:ADV:num (ed:c1:cfg-load "ED_QE" ed:ADV:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:ADV:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:ADV:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:ADV:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:ADV:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:ADV:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:ADV:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:ADV:3 p)) (cons 11 (ed:ADV:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:ADV:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- ED_ADV 평행선 등분 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-8 (결정 19 권장안)
;;;  · 두 선(LINE 또는 폴리선의 직선 구간)을 차례로 고르면 그 사이에 등분선을 그림
;;;  · 개수(N 등분) / 간격(첫째 선부터 일정 간격, 남는 폭은 둘째 선 쪽)
;;;  · 방향 자동 맞춤: 두 선의 그린 방향이 반대여도 엇갈리지 않음
;;;  · 평행이 아니면 양 끝을 각각 등분해 이음 (사다리꼴 등분). 간격 모드의 거리는 두 선 가운데점 사이 거리
;;;  · 끝선 포함: 두 선 자리에도 겹쳐 그림 (다른 레이어 선을 현재 레이어로 한 벌 더 만들 때)
;;;  · 레이어 = 현재 레이어, 색·선종류 ByLayer
;;;  설정 (모두 기억함): mode n 개수 / d 간격, n 개수, d 간격, ends 끝선 포함
(setq ed:ADV:*defaults* '(("mode" . "n") ("n" . "2") ("d" . "100") ("ends" . "0")))
(setq ed:ADV:*rules* '(("mode" "n" "d") ("ends" "0" "1")))
;;; 간격 모드에서 한 번에 그리는 선의 최대 개수 (간격을 너무 작게 넣은 실수 방지)
(setq ed:ADV:*max* 1000)
(setq ed:ADV:*hl* nil)

(defun ed:ADV:cnt (cfg / v) (setq v (atoi (ed:c1:cfg-get cfg "n"))) (if (< v 2) 2 v))
(defun ed:ADV:show (cfg)
  (strcat (if (= (ed:c1:cfg-get cfg "mode") "d")
            (strcat "간격 " (ed:ADV:str (ed:ADV:num cfg "d" 100.0)))
            (strcat (itoa (ed:ADV:cnt cfg)) "등분"))
          (if (ed:ADV:yes-p cfg "ends") " · 끝선 포함" ""))
)
;;; 설정 한 가지 바꾸고 저장 → cfg
(defun ed:ADV:set (cfg kw / v)
  (cond
    ((= kw "N")
      (initget 6)
      (setq v (getint (strcat "\n등분 개수 (2 이상) <" (itoa (ed:ADV:cnt cfg)) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "n" (itoa (max 2 v)))))
      (setq cfg (ed:c1:cfg-set cfg "mode" "n")))
    ((= kw "D")
      (initget 6)
      (setq v (getdist (strcat "\n간격 (첫째 선부터) <" (ed:ADV:str (ed:ADV:num cfg "d" 100.0)) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "d" (ed:ADV:str v))))
      (setq cfg (ed:c1:cfg-set cfg "mode" "d")))
    ((= kw "E") (setq cfg (ed:ADV:flip cfg "ends"))))
  (ed:c1:cfg-save "ED_ADV" cfg)
  cfg
)

;;; ---------- 계산 ----------
(defun ed:ADV:cross (u v) (- (* (car u) (cadr v)) (* (cadr u) (car v))))
(defun ed:ADV:unit (p q / d)
  (setq d (distance p q))
  (if (> d 1e-9) (list (/ (- (car q) (car p)) d) (/ (- (cadr q) (cadr p)) d)))
)
(defun ed:ADV:mid (p q) (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (ed:ADV:3 p) (ed:ADV:3 q)))
(defun ed:ADV:lerp (p q u) (mapcar '(lambda (x y) (+ x (* u (- y x)))) (ed:ADV:3 p) (ed:ADV:3 q)))

;;; 등분선 목록. a1 a2 = 첫째(기준) 선, b1 b2 = 둘째 선 (월드 좌표)
;;;  mode "n" = n 등분 / "d" = 첫째 선부터 간격 d,  ends "1" = 두 선 자리에도
;;;  → ((시작 끝) ...) 또는 안내 문자열
(defun ed:ADV:calc (a1 a2 b1 b2 mode n d ends / tmp ua ub par dist ts k)
  ;; 방향 맞춤: 끝끼리 이은 길이의 합이 짧은 쪽으로
  (if (> (+ (distance a1 b1) (distance a2 b2)) (+ (distance a1 b2) (distance a2 b1)))
    (setq tmp b1 b1 b2 b2 tmp))
  (setq ua (ed:ADV:unit a1 a2) ub (ed:ADV:unit b1 b2))
  (cond
    ((or (null ua) (null ub)) "길이가 0 인 선입니다.")
    (T
      (setq par (< (abs (ed:ADV:cross ua ub)) 1e-9)
            dist (if par
                   (abs (ed:ADV:cross ua (list (- (car b1) (car a1)) (- (cadr b1) (cadr a1)))))
                   (distance (ed:ADV:mid a1 a2) (ed:ADV:mid b1 b2))))
      (cond
        ((< dist 1e-6) "두 선이 같은 자리(한 줄 위)에 있습니다.")
        ((and (= mode "d") (> (/ dist d) ed:ADV:*max*))
          (strcat "간격이 너무 작습니다 (선 " (itoa ed:ADV:*max*) "개 넘음)."))
        (T
          (setq k 1)
          (if (= mode "d")
            (while (< (* k d) (- dist 1e-6)) (setq ts (cons (/ (* k d) dist) ts) k (1+ k)))
            (while (< k n) (setq ts (cons (/ (float k) n) ts) k (1+ k))))
          (setq ts (reverse ts))
          (if (= ends "1") (setq ts (append (list 0.0) ts (list 1.0))))
          (if (null ts)
            "간격이 두 선 사이 거리보다 큽니다."
            (mapcar '(lambda (u) (list (ed:ADV:lerp a1 b1 u) (ed:ADV:lerp a2 b2 u))) ts))))))
)

;;; 고른 것 (객체 점) → 선분 (시작 끝, 월드) / 'arc (폴리선 호 구간) / nil (선이 아님)
(defun ed:ADV:seg (sel / e ed tp p i ep bs)
  (setq e (car sel) ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed))))
    ((= tp "LWPOLYLINE")
      (setq p (vlax-curve-getClosestPointTo e (trans (cadr sel) 1 0))
            ep (fix (+ (vlax-curve-getEndParam e) 1e-9))
            i (fix (+ (vlax-curve-getParamAtPoint e p) 1e-9)))
      (if (>= i ep) (setq i (1- ep)))
      (setq bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed)))
      (if (> (abs (cond ((nth i bs)) (0.0))) 1e-9)
        'arc
        (list (vlax-curve-getPointAtParam e i) (vlax-curve-getPointAtParam e (1+ i)))))
    (T nil))
)
(defun ed:ADV:seg-p (x) (and x (listp x)))

;;; 두 선분 사이에 그림 → 만든 선 수 / 안내 문자열
(defun ed:ADV:draw (a b cfg / r lay n)
  (setq r (ed:ADV:calc (car a) (cadr a) (car b) (cadr b) (ed:c1:cfg-get cfg "mode")
                     (ed:ADV:cnt cfg) (ed:ADV:num cfg "d" 100.0) (ed:c1:cfg-get cfg "ends")))
  (if (= (type r) 'STR)
    r
    (progn
      (setq lay (getvar "CLAYER") n 0)
      (foreach x r (if (ed:ADV:line (car x) (cadr x) lay) (setq n (1+ n))))
      n))
)
;;; 고른 것이 쓸 수 없는 것일 때 안내
(defun ed:ADV:why (x)
  (ed:c1:say (if (= x 'arc) "  → 폴리선의 호 구간은 쓸 수 없습니다. 직선 구간을 선택하세요."
                             "  → 선(LINE)이나 폴리선의 직선 구간을 선택하세요."))
)

;;; ---------- 명령 ----------
(defun c:ED_ADV (/ *error* st cfg run s1 s2 a b r go done)
  (defun *error* (msg)
    (if ed:ADV:*hl* (vl-catch-all-apply 'redraw (list ed:ADV:*hl* 4)))
    (setq ed:ADV:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ADV] 오류: " msg)))
    (princ))
  (setq cfg (ed:ADV:fix (ed:c1:cfg-load "ED_ADV" ed:ADV:*defaults*) ed:ADV:*rules*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 run T)
  (while run
    (setq s1 (ed:ADV:pick (strcat "\n[ED_ADV " (ed:ADV:show cfg) "] 첫째(기준) 선 선택 또는 [개수(N)/간격(D)/끝선 포함(E)] <끝>: ")
                        "N D E"))
    (cond
      ((null s1) (setq run nil))
      ((= s1 'empty) nil)
      ((= (type s1) 'STR) (setq cfg (ed:ADV:set cfg s1)))
      ((not (ed:ADV:seg-p (setq a (ed:ADV:seg s1)))) (ed:ADV:why a))
      (T
        (setq ed:ADV:*hl* (car s1))
        (redraw ed:ADV:*hl* 3)
        (setq go T)
        (while go
          (setq s2 (ed:ADV:pick (strcat "\n[ED_ADV " (ed:ADV:show cfg) "] 둘째 선 선택 또는 [개수(N)/간격(D)/끝선 포함(E)] <취소>: ")
                              "N D E"))
          (cond
            ((null s2) (setq go nil))
            ((= s2 'empty) nil)
            ((= (type s2) 'STR) (setq cfg (ed:ADV:set cfg s2)))
            ((not (ed:ADV:seg-p (setq b (ed:ADV:seg s2)))) (ed:ADV:why b))
            (T
              (setq r (ed:ADV:draw a b cfg) go nil)
              (if (= (type r) 'STR)
                (ed:c1:say (strcat "  → " r))
                (progn (setq done (+ done r)) (ed:c1:say (strcat "  → 등분선 " (itoa r) "개")))))))
        (redraw ed:ADV:*hl* 4)
        (setq ed:ADV:*hl* nil))))
  (ed:c1:say (strcat "[ED_ADV] 만든 등분선 " (itoa done) "개 (현재 레이어 " (getvar "CLAYER") ")"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 평행선 등분 로드 완료 — 명령: ED_ADV")
(princ)
