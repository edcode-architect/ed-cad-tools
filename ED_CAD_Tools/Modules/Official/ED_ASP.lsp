;;;@ID        ED_ASP
;;;@이름      계단 평면
;;;@분류      Architecture
;;;@명령      ED_ASP
;;;@유형      B
;;;@버전      0.2.9
;;;@기준버전  0.2.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 문자 높이 직접 입력, 기본 300 — 문자 크기(출력 mm) 칸 뺌. 원·화살촉·끊김 기호는 견본 크기 그대로(문자 높이 × 0.5), 글자 위치 = 원 중심에서 문자 높이 × 7/6 / UP·DN 글자 직접 입력(올라감·내려감 글자, 비우면 안 씀). 기억한 값: 옛 기본 1.5 는 300, 바꾼 값은 크기 × 축척으로 (관리자 2026-11-18) / 0.2.1 문자 크기 기본 3 → 1.5 (견본은 1/100, 문자 150) / 0.2.0 다시 만듦 — 견본 STR2.dxf 기준: 돌림·일자 × 최하층·중간층·최상층, 벽·점 선택, 논슬립·난간, 레이어 선택 / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 계단의 평면(단 선, 옆선, 논슬립, 난간, 진행 화살표, UP/DN, 절단선)을 최하층·중간층·최상층에 맞게 그립니다.
;;; 사용법 : ED_ASP → 대화창(단너비·형식·층·레이어) [확인] → 점 선택 → 반복 (S = 대화창) → Enter = 끝
;;; 돌림   : 올라가는 계단 시작점(첫 단 선, 벽 쪽 끝) → 계단참 쪽 벽 모서리 → 반대편 계단이 면하는 벽
;;;          계단은 벽에서 계단참 너비만큼 앞에서 끝남. 계단 폭 = (벽 사이 − 계단 사이) ÷ 2, 양쪽 같은 단 수
;;; 일자   : 첫 단 선 오른쪽 끝 → 왼쪽 끝 → 마무리 점(마지막 단 선). 최하층은 마무리 점이 방향만 정함
;;; 단너비 : 단 수 = 길이 ÷ 단너비 반올림, 단너비를 길이 ÷ 단 수로 맞춤 (일자 최하층은 입력 단너비 그대로)
;;; 층     : 최하층 = UP, 절단선 너머 안 그림 / 중간층 = UP·DN, 모두 그림 / 최상층 = DN, 절단선 없음, 돌림 첫 계단 시작에 가로 난간
;;; 절단선 : 20° 기울기. 돌림 = 둘째 계단 계단참 쪽에서 4.5단, 일자 = 첫 단 선에서 2700 (설정)
;;; 문자   : UP·DN 글자(직접 입력)·문자 높이(기본 300, 직접 입력). 원·화살촉·끊김 표시 크기 = 문자 높이 × 0.5 (견본 크기)
;;; 레이어 : 단 선·논슬립·난간·화살표·절단선·문자를 각각 선택, 기본 = 현재 레이어. 객체는 ByLayer
;;; 기억   : 대화창 값 모두 (설정 파일 ED_ASP.txt)
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 법규 판정·경고는 하지 않음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·ASE·ASP 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ASP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ASP — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:ASP:*scl-def* '(("scl" . "100")))

(defun ed:ASP:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:ASP:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:ASP:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:ASP:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:ASP:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:ASP:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:ASP:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:ASP:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:ASP:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:ASP:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:ASP:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:ASP:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:ASP:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:ASP:scl () (ed:ASP:num (ed:c1:cfg-load "ED_QE" ed:ASP:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:ASP:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:ASP:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:ASP:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:ASP:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:ASP:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:ASP:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:ASP:3 p)) (cons 11 (ed:ASP:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:ASP:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- 계단 평면: 기본 설정 ----------
;;; 견본 도면 STR2.dxf (11-12) 기준. 법규 판정·경고는 넣지 않음 (그룹 6 결정 10)
;;;   type U 돌림 / I 일자,  fl B 최하층 / M 중간층 / T 최상층
;;;   land 계단참 너비, gap 계단 사이, cutn 돌림 절단선(둘째 계단 계단참 쪽에서 단 수)
;;;   mland 일자 중간 계단참(0 = 없음), cutl 일자 절단선(첫 단 선에서 길이)
;;;   ly_* 레이어 (빈 값 = 현재 레이어)
(setq ed:ASP:*def*
  '(("tw" . "270") ("type" . "U") ("fl" . "B")
    ("land" . "1200") ("gap" . "210") ("cutn" . "4.5")
    ("mland" . "0") ("cutl" . "2700")
    ("rail" . "1") ("ns" . "1") ("th" . "1.5") ("tht" . "") ("wu" . "UP") ("wd" . "DN")
    ("ly_s" . "") ("ly_n" . "") ("ly_r" . "") ("ly_y" . "") ("ly_t" . "")))
(setq ed:ASP:*kinds* '(("type" "U" "I") ("fl" "B" "M" "T") ("rail" "1" "0") ("ns" "1" "0")))
(setq ed:ASP:*num* '("tw" "land" "gap" "cutn" "mland" "cutl" "tht"))
;;; 글자 칸 (직접 입력, 비우면 그 글자는 쓰지 않음) — 올라감·내려감
(setq ed:ASP:*txt* '("wu" "wd"))
;;; 레이어 칸 (설정 키 . 대화창 이름) — 그리기 함수의 레이어 목록도 이 순서
(setq ed:ASP:*lays* '(("ly_s" . "단 선·옆선") ("ly_n" . "논슬립") ("ly_r" . "난간") ("ly_y" . "화살표·절단선") ("ly_t" . "문자")))
(setq ed:ASP:*fl-name* '(("B" . "최하층") ("M" . "중간층") ("T" . "최상층")))
;;; 고정값 (도면 단위 mm) — 견본 도면 치수
(setq ed:ASP:*edge* 100.0)    ; 옆선이 첫·끝 단 밖으로 나가는 길이 / 절단선이 계단 밖으로 나가는 길이
(setq ed:ASP:*r-out* 50.0)    ; 난간 바깥선: 옆선에서 50, 단 밖으로 50
(setq ed:ASP:*r-in* 80.0)     ; 손잡이선: 옆선에서 80 (첫 단 ~ 끝 단)
(setq ed:ASP:*ns-w* 45.0)     ; 논슬립 폭
(setq ed:ASP:*ns-in* 100.0)   ; 논슬립 양 끝 띄움
(setq ed:ASP:*cut-tan* (/ (sin (/ pi 9.0)) (cos (/ pi 9.0))))  ; 절단선 기울기 20°
;;; 문자 높이 기본값과 기호 기준 크기 (관리자 2026-11-18: 글자만 300, 기호는 견본 크기 그대로)
(setq ed:ASP:*tht* 300.0)     ; 문자 높이 기본값
(setq ed:ASP:*sym-k* 0.5)     ; 기호 기준 크기 = 문자 높이 × 이 값 (300 → 150, 견본 1/100 과 같음)
;;; 기호 크기 = 기호 기준 크기 h × 배수: 원 반지름, 화살촉 날개 길이·두께, N자 끊김 반폭. 원 중심 ~ 글자 중심 = 문자 높이 × s-td
(setq ed:ASP:*s-r* (/ 1.0 3.0) ed:ASP:*s-al* 0.96 ed:ASP:*s-at* 0.24 ed:ASP:*s-z* 0.278 ed:ASP:*s-td* (/ 7.0 6.0))

;;; ---------- 숫자·설정 ----------
(defun ed:ASP:g (c k) (cdr (assoc k c)))
(defun ed:ASP:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:ASP:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:ASP:rnd (x) (fix (+ x 0.5)))
(defun ed:ASP:f0 (x) (rtos x 2 0))
(defun ed:ASP:f1 (x) (ed:ASP:str (/ (fix (+ (* x 10.0) 0.5)) 10.0)))
(defun ed:ASP:u-p (cfg) (= (ed:c1:cfg-get cfg "type") "U"))
(defun ed:ASP:fl (cfg) (ed:c1:cfg-get cfg "fl"))
(defun ed:ASP:yes (cfg k) (= (ed:c1:cfg-get cfg k) "1"))
;;; 문자 높이 (설정 tht) / 기호 기준 크기 = 문자 높이 × *sym-k*
(defun ed:ASP:th (cfg) (ed:ASP:val cfg "tht"))
(defun ed:ASP:hgt (cfg) (* ed:ASP:*sym-k* (ed:ASP:val cfg "tht")))
;;; 글자 (설정 wu·wd, 앞뒤 빈칸 뺌)
(defun ed:ASP:word (cfg k) (vl-string-trim " " (cond ((ed:c1:cfg-get cfg k)) (""))))
;;; 설정 불러오기 — 문자 높이(tht)가 비어 있으면 옛 기억값을 한 번 옮김
;;;   옛 기본 1.5 그대로면 새 기본 300, 바꾼 값이면 출력 크기 × 도면 축척 (관리자 2026-11-18 Q2·Q7)
(defun ed:ASP:load (/ cfg v)
  (setq cfg (ed:ASP:fix (ed:c1:cfg-load "ED_ASP" ed:ASP:*def*) ed:ASP:*kinds*))
  (if (not (ed:ASP:val cfg "tht"))
    (setq v (ed:ASP:val cfg "th")
          cfg (ed:c1:cfg-set cfg "tht" (ed:ASP:str (if (or (null v) (<= v 0) (equal v 1.5 1e-9)) ed:ASP:*tht* (* v (ed:ASP:scl)))))))
  cfg
)

;;; 설정 값 검사 → nil(맞음) / 안내 문자열
(defun ed:ASP:chk (cfg / u v)
  (setq u (ed:ASP:u-p cfg))
  (cond
    ((not (and (setq v (ed:ASP:val cfg "tw")) (> v 0))) "단너비는 0보다 큰 숫자")
    ((not (and (setq v (ed:ASP:val cfg "tht")) (> v 0))) "문자 높이는 0보다 큰 숫자")
    ((and u (not (and (setq v (ed:ASP:val cfg "land")) (> v 0)))) "계단참 너비는 0보다 큰 숫자")
    ((and u (not (and (setq v (ed:ASP:val cfg "gap")) (>= v 0)))) "계단 사이는 0 이상")
    ((and u (ed:ASP:yes cfg "rail") (<= (ed:ASP:val cfg "gap") (* 2 ed:ASP:*r-in*)))
     (strcat "난간을 그리려면 계단 사이가 " (ed:ASP:f0 (* 2 ed:ASP:*r-in*)) "보다 커야 합니다"))
    ((and u (not (and (setq v (ed:ASP:val cfg "cutn")) (> v 0)))) "절단선 위치(단)는 0보다 큰 숫자")
    ((and (not u) (not (and (setq v (ed:ASP:val cfg "mland")) (>= v 0)))) "중간 계단참 너비는 0(없음) 이상")
    ((and (not u) (not (and (setq v (ed:ASP:val cfg "cutl")) (> v 0)))) "절단선 위치(길이)는 0보다 큰 숫자"))
)

;;; ---------- 계산 ----------
;;; 돌림: dd = 시작점 ~ 계단참 쪽 벽, ww = 벽 사이 → 연관 목록 / 안내 문자열
;;;   L 계단 길이 = dd − 계단참, n 한쪽 단 수(단 선 n+1), t 맞춘 단너비, w 계단 폭, xc 절단선 위치(첫 단 선에서)
(defun ed:ASP:calc-u (cfg dd ww / e tw land gap ll w n tt xc a)
  (if (setq e (ed:ASP:chk cfg))
    e
    (progn
      (setq tw (ed:ASP:val cfg "tw") land (ed:ASP:val cfg "land") gap (ed:ASP:val cfg "gap")
            ll (- dd land) w (* 0.5 (- ww gap)) a (* ed:ASP:*s-z* (ed:ASP:hgt cfg)))
      (cond
        ((<= ll 1e-6) (strcat "벽까지 거리 " (ed:ASP:f0 dd) " 가 계단참 너비 " (ed:ASP:f0 land) " 보다 짧습니다"))
        ((<= w 1e-6) (strcat "벽 사이 " (ed:ASP:f0 ww) " 가 계단 사이 " (ed:ASP:f0 gap) " 보다 좁습니다"))
        (T
         (setq n (max 1 (ed:ASP:rnd (/ ll tw))) tt (/ ll n) xc (- ll (* (ed:ASP:val cfg "cutn") tt)))
         (if (and (/= (ed:ASP:fl cfg) "T") (< xc (* 2 a)))
           (strcat "절단선 위치 " (ed:ASP:cs cfg "cutn") "단이 계단 " (itoa n) "단에 비해 깁니다")
           (list (cons "L" ll) (cons "n" n) (cons "t" tt) (cons "w" w) (cons "g" gap) (cons "land" land)
                 (cons "xc" xc) (cons "tw0" tw)))))))
)
;;; 일자: ll = 첫 단 선 ~ 마무리 점(진행 방향 거리), ww = 계단 폭 → 연관 목록 / 안내 문자열
;;;   xs 단 선 위치 목록, n 단 수, m 중간 계단참, xc 절단선 위치
;;;   최하층: 입력 단너비 그대로, 절단선 너머 조금까지 (보이는 부분만 그림)
;;;   중간 계단참: 첫 계단 = 단 수의 반(내림), 나머지는 계단참 뒤
(defun ed:ASP:calc-i (cfg ll ww / e tw m fl run n n1 tt xs xc xmax i x0 a)
  (cond
    ((setq e (ed:ASP:chk cfg)) e)
    ((<= ww 1e-6) "계단 폭(두 끝점 사이)이 0 입니다")
    ((<= ll 1e-6) "마무리 점이 첫 단 선 위에 있습니다")
    (T
     (setq tw (ed:ASP:val cfg "tw") m (ed:ASP:val cfg "mland") fl (ed:ASP:fl cfg)
           a (* ed:ASP:*s-z* (ed:ASP:hgt cfg)) run (if (> m 1e-6) (- ll m) ll))
     (if (<= run 1e-6)
       (strcat "길이 " (ed:ASP:f0 ll) " 가 중간 계단참 " (ed:ASP:f0 m) " 보다 짧습니다")
       (progn
         (setq n (max (if (> m 1e-6) 2 1) (ed:ASP:rnd (/ run tw)))
               tt (if (= fl "B") tw (/ run n))
               n1 (if (> m 1e-6) (/ n 2) n)
               xc (ed:ASP:val cfg "cutl"))
         ;; 중간층: 전체가 절단선 길이보다 짧으면 가운데
         (if (and (= fl "M") (>= (+ xc (* 2 a)) ll)) (setq xc (* 0.5 ll)))
         (setq i 0)
         (repeat (1+ n1) (setq xs (cons (* i tt) xs) i (1+ i)))
         (if (> m 1e-6)
           (progn
             (setq x0 (+ (* n1 tt) m) i 0)
             (repeat (1+ (- n n1)) (setq xs (cons (+ x0 (* i tt)) xs) i (1+ i)))))
         (if (and (= fl "B") (<= m 1e-6))
           (progn
             (setq xs nil i 0 xmax (+ xc (* (+ (* 0.5 ww) ed:ASP:*edge*) ed:ASP:*cut-tan*) a))
             (while (<= (* i tt) xmax) (setq xs (cons (* i tt) xs) i (1+ i)))))
         (if (and (/= fl "T") (<= xc (* 2 a)))
           "절단선 위치(길이)가 너무 짧습니다"
           (list (cons "xs" (reverse xs)) (cons "n" n) (cons "t" tt) (cons "w" ww) (cons "ll" ll)
                 (cons "m" m) (cons "xc" xc) (cons "tw0" tw)))))))
)
;;; 그린 결과 한 줄
(defun ed:ASP:info (cfg c / u fl)
  (setq u (ed:ASP:u-p cfg) fl (ed:ASP:fl cfg))
  (strcat (if u "돌림 " "일자 ") (cdr (assoc fl ed:ASP:*fl-name*))
          (if u
            (strcat " · 한쪽 " (itoa (ed:ASP:g c "n")) "단(단 선 " (itoa (1+ (ed:ASP:g c "n"))) "개) · 계단 폭 "
                    (ed:ASP:f1 (ed:ASP:g c "w")) " · 계단참 " (ed:ASP:f1 (ed:ASP:g c "land")))
            (strcat (if (and (= fl "B") (<= (ed:ASP:g c "m") 1e-6)) "" (strcat " · " (itoa (ed:ASP:g c "n")) "단"))
                    " · 계단 폭 " (ed:ASP:f1 (ed:ASP:g c "w"))
                    (if (> (ed:ASP:g c "m") 1e-6) (strcat " · 중간 계단참 " (ed:ASP:f1 (ed:ASP:g c "m"))) "")))
          " · 단너비 " (ed:ASP:f1 (ed:ASP:g c "t"))
          (if (> (abs (- (ed:ASP:g c "t") (ed:ASP:g c "tw0"))) 0.05)
            (strcat " (입력 " (ed:ASP:f1 (ed:ASP:g c "tw0")) " 을 길이에 맞춤)") ""))
)
;;; 설정 한 줄 (명령창)
(defun ed:ASP:brief (cfg / u e fl)
  (setq u (ed:ASP:u-p cfg) e (ed:ASP:chk cfg) fl (ed:ASP:fl cfg))
  (if e
    (strcat "설정 확인 필요: " e " — S 로 고치세요")
    (strcat (if u "돌림 " "일자 ") (cdr (assoc fl ed:ASP:*fl-name*)) " · 단너비 " (ed:ASP:cs cfg "tw")
            (if u
              (strcat " · 계단참 " (ed:ASP:cs cfg "land") " · 계단 사이 " (ed:ASP:cs cfg "gap"))
              (if (> (ed:ASP:val cfg "mland") 1e-6) (strcat " · 중간 계단참 " (ed:ASP:cs cfg "mland")) ""))
            (cond ((= fl "T") "")
                  (u (strcat " · 절단선 계단참 쪽 " (ed:ASP:cs cfg "cutn") "단"))
                  (T (strcat " · 절단선 " (ed:ASP:cs cfg "cutl"))))))
)

;;; ---------- 레이어 ----------
;;; 설정 값이 도면에 있으면 그 이름, 비었거나 없으면 현재 레이어
(defun ed:ASP:ly (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if (and v (/= v "") (tblsearch "LAYER" v)) v (getvar "CLAYER"))
)
;;; (단 선 논슬립 난간 화살표·절단선 문자) 레이어 이름 목록
(defun ed:ASP:lays (cfg) (mapcar '(lambda (p) (ed:ASP:ly cfg (car p))) ed:ASP:*lays*))
;;; 이번 설정이 쓰는 레이어 중 잠긴 것
(defun ed:ASP:locked (cfg / out r)
  (foreach nm (ed:ASP:lays cfg)
    (setq r (tblsearch "LAYER" nm))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r)))) (not (member nm out))) (setq out (cons nm out))))
  (reverse out)
)
;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:ASP:dwg-lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

;;; ---------- 대화창 ----------
(defun ed:ASP:eb (key lab) (strcat "      : edit_box { key = \"" key "\"; label = \"" lab "\"; edit_width = 8; }"))
(defun ed:ASP:rb (key lab) (strcat "        : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
(defun ed:ASP:dcl ()
  (append
    (list "ed_asp : dialog {"
          "  label = \"계단 평면 (ED_ASP)\";"
          "  : boxed_column {"
          "    label = \"계단\";"
          (ed:ASP:eb "tw" "단너비 (단 수 = 길이 ÷ 단너비 반올림)")
          "    : row {"
          "      : boxed_radio_column {"
          "        label = \"형식\"; key = \"type\";"
          (ed:ASP:rb "U" "돌림") (ed:ASP:rb "I" "일자")
          "      }"
          "      : boxed_radio_column {"
          "        label = \"층\"; key = \"fl\";"
          (ed:ASP:rb "B" "최하층 (UP, 절단선 너머 안 그림)") (ed:ASP:rb "M" "중간층 (UP·DN)") (ed:ASP:rb "T" "최상층 (DN, 절단선 없음)")
          "      }"
          "    }"
          "  }"
          "  : row {"
          "    : boxed_column {"
          "      label = \"돌림\";"
          (ed:ASP:eb "land" "계단참 너비") (ed:ASP:eb "gap" "계단 사이") (ed:ASP:eb "cutn" "절단선: 계단참 쪽에서 (단)")
          "    }"
          "    : boxed_column {"
          "      label = \"일자\";"
          (ed:ASP:eb "mland" "중간 계단참 너비 (0 = 없음)") (ed:ASP:eb "cutl" "절단선: 첫 단 선에서 (길이)")
          "    }"
          "  }"
          "  : boxed_column {"
          "    label = \"그리기\";"
          "    : row {"
          "      : toggle { key = \"rail\"; label = \"난간 (돌림)\"; }"
          "      : toggle { key = \"ns\"; label = \"논슬립\"; }"
          (ed:ASP:eb "tht" "문자 높이")
          "    }"
          "    : row {"
          (ed:ASP:eb "wu" "올라감 글자") (ed:ASP:eb "wd" "내려감 글자")
          "    }"
          "  }"
          "  : boxed_column {"
          "    label = \"레이어\";")
    (mapcar '(lambda (p) (strcat "    : popup_list { key = \"" (car p) "\"; label = \"" (cdr p) "\"; edit_width = 28; }")) ed:ASP:*lays*)
    (list "  }"
          "  : text { key = \"msg\"; width = 66; }"
          "  : text { key = \"how\"; width = 66; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
;;; 대화창 칸 → 설정 (버튼 처리 안에서만 부름)
(defun ed:ASP:d-read (cfg / i)
  (foreach k (append ed:ASP:*num* ed:ASP:*txt*) (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "type" (if (= (get_tile "type") "I") "I" "U"))
        cfg (ed:c1:cfg-set cfg "fl" (cond ((= (get_tile "fl") "M") "M") ((= (get_tile "fl") "T") "T") (T "B"))))
  (foreach k '("rail" "ns") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  (foreach p ed:ASP:*lays*
    (setq i (atoi (get_tile (car p)))
          cfg (ed:c1:cfg-set cfg (car p) (if (> i 0) (nth (1- i) ed:ASP:*dl*) ""))))
  cfg
)
;;; 쓰지 않는 칸은 흐리게, 점 선택 순서 안내 → nil(맞음) / 안내 문자열
(defun ed:ASP:d-show (cfg / e u fl)
  (setq e (ed:ASP:chk cfg) u (ed:ASP:u-p cfg) fl (ed:ASP:fl cfg))
  (foreach k '("land" "gap" "cutn" "rail") (mode_tile k (if u 0 1)))
  (foreach k '("mland" "cutl") (mode_tile k (if u 1 0)))
  (if (= fl "T") (foreach k '("cutn" "cutl") (mode_tile k 1)))
  (set_tile "msg" (if e (strcat "확인 필요: " e) ""))
  (set_tile "how" (if u
                    "[확인] 뒤: 올라가는 계단 시작점(첫 단 선, 벽 쪽 끝) → 계단참 쪽 벽 모서리 → 반대편 벽"
                    (strcat "[확인] 뒤: 첫 단 선 오른쪽 끝 → 왼쪽 끝 → "
                            (if (= fl "B") "올라가는 쪽(아무 점)" "마무리 점(마지막 단 선)"))))
  e
)
;;; 대화창 → 새 설정 / nil(취소)
(defun ed:ASP:dialog (cfg / id st i)
  (setq st 0 id -1 ed:ASP:*dl* (ed:ASP:dwg-lays) ed:ASP:*tmp* (ed:c1:dcl-write (ed:ASP:dcl)))
  (cond
    ((null ed:ASP:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:ASP:*tmp*)) 0) (not (new_dialog "ed_asp" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (foreach k (append ed:ASP:*num* ed:ASP:*txt*) (set_tile k (ed:c1:cfg-get cfg k)))
     (set_tile "type" (ed:c1:cfg-get cfg "type"))
     (set_tile "fl" (ed:c1:cfg-get cfg "fl"))
     (foreach k '("rail" "ns") (set_tile k (ed:c1:cfg-get cfg k)))
     (foreach p ed:ASP:*lays*
       (start_list (car p))
       (add_list "(현재 레이어)")
       (mapcar 'add_list ed:ASP:*dl*)
       (end_list)
       (setq i (vl-position (ed:c1:cfg-get cfg (car p)) ed:ASP:*dl*))
       (set_tile (car p) (itoa (if i (1+ i) 0))))
     (foreach k (append ed:ASP:*num* ed:ASP:*txt* '("type" "U" "I" "fl" "B" "M" "T" "rail" "ns") (mapcar 'car ed:ASP:*lays*))
       (action_tile k "(setq cfg (ed:ASP:d-read cfg)) (ed:ASP:d-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:ASP:d-read cfg)) (if (null (ed:ASP:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:ASP:d-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:ASP:*tmp* (ed:c1:dcl-delete ed:ASP:*tmp*))
  (if (= st 1) cfg)
)
;;; 대화창 → 확인이면 저장하고 새 설정, 취소면 nil
(defun ed:ASP:ask (cfg / r)
  (if (setq r (ed:ASP:dialog cfg)) (progn (ed:c1:cfg-save "ED_ASP" r) r))
)

;;; ---------- 그리기 도우미 ----------
;;; UCS 가 평면(XY)과 나란한가 — 아니면 그리지 않음
(defun ed:ASP:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:ASP:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
;;; 지역 좌표 (x, y) → 도면 좌표. fr = (원점 x방향 y방향), 방향은 단위 벡터(WCS)
;;;   x = 진행 방향(첫 계단이 올라가는 쪽, 최상층 일자는 내려가는 쪽), y = 계단 폭 쪽
(defun ed:ASP:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
;;; 지역 좌표 선 (p q = (x y), 길이 0 이면 nil)
(defun ed:ASP:ln (fr p q lay)
  (if (> (distance p q) 1e-6)
    (ed:ASP:line (ed:ASP:lp fr (car p) (cadr p)) (ed:ASP:lp fr (car q) (cadr q)) lay))
)
;;; 지역 좌표 폴리선 (cl = 닫힘)
(defun ed:ASP:pl (fr xys cl lay)
  (if (cdr xys)
    (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                            (cons 90 (length xys)) (cons 70 (if cl 1 0)) (cons 38 (float (caddr (car fr)))))
                      (mapcar '(lambda (q / p) (setq p (ed:ASP:lp fr (car q) (cadr q))) (list 10 (car p) (cadr p))) xys))))
)
(defun ed:ASP:circle (fr p r lay)
  (entmakex (list '(0 . "CIRCLE") (cons 8 lay) (cons 10 (ed:ASP:lp fr (car p) (cadr p))) (cons 40 (float r))))
)
;;; 문자 (가운데 중간 정렬, 현재 문자 스타일). p = 도면 좌표
(defun ed:ASP:text (p hgt s ang lay)
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 10 (ed:ASP:3 p)) (cons 11 (ed:ASP:3 p)) (cons 40 (float hgt))
                  (cons 1 s) (cons 50 ang) (cons 7 (getvar "TEXTSTYLE")) '(72 . 1) '(73 . 2)))
)

;;; ---------- 절단선 너머 감추기 ----------
;;; cs = (쪽 xc ym a k y0): 절단선 x = xc + k(y − ym), 진행 길 위 끊김 띠(ym ± a)에서는 끊김 표시 끝(xc ± a)
;;;   쪽 'gt = x 가 절단선보다 클 때 보임(돌림 둘째 계단), 'lt = 작을 때 보임(일자). y0 보다 작은 y 는 늘 보임
;;;   cs = nil 이면 감추지 않음
(defun ed:ASP:fy (cs y / xc ym a)
  (setq xc (nth 1 cs) ym (nth 2 cs) a (nth 3 cs))
  (if (and (>= y (- ym a)) (<= y (+ ym a)))
    (if (eq (car cs) 'gt) (+ xc a) (- xc a))
    (+ xc (* (nth 4 cs) (- y ym))))
)
(defun ed:ASP:vis (cs x y)
  (cond ((null cs) T)
        ((< y (nth 5 cs)) T)
        ((eq (car cs) 'gt) (> x (ed:ASP:fy cs y)))
        (T (< x (ed:ASP:fy cs y))))
)
(defun ed:ASP:at (p dx dy s) (list (+ (car p) (* s dx)) (+ (cadr p) (* s dy))))
;;; 선분 p-q 의 보이는 조각 목록 ((p1 q1) ...)
(defun ed:ASP:clip (cs p q / dx dy xc ym a k ts s e m out)
  (if (null cs)
    (list (list p q))
    (progn
      (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p))
            xc (nth 1 cs) ym (nth 2 cs) a (nth 3 cs) k (nth 4 cs) ts (list 0.0 1.0))
      ;; 나뉘는 곳: 끊김 띠·y0 를 지나는 곳, 기울어진 선·띠 안 끝선과 만나는 곳
      (if (> (abs dy) 1e-12)
        (foreach yb (list (- ym a) (+ ym a) (nth 5 cs)) (setq ts (cons (/ (- yb (cadr p)) dy) ts))))
      (if (> (abs (- dx (* k dy))) 1e-12)
        (setq ts (cons (/ (- (+ xc (* k (- (cadr p) ym))) (car p)) (- dx (* k dy))) ts)))
      (if (> (abs dx) 1e-12)
        (foreach cx (list (+ xc a) (- xc a)) (setq ts (cons (/ (- cx (car p)) dx) ts))))
      (setq ts (vl-sort (vl-remove-if '(lambda (v) (or (< v 0.0) (> v 1.0))) ts) '<))
      ;; 조각마다 가운데 점이 보이면 남김 (이어지면 합침)
      (while (cdr ts)
        (setq s (car ts) e (cadr ts) ts (cdr ts))
        (if (> (- e s) 1e-9)
          (progn
            (setq m (* 0.5 (+ s e)))
            (if (ed:ASP:vis cs (+ (car p) (* m dx)) (+ (cadr p) (* m dy)))
              (if (and out (equal (cadr (car out)) s 1e-9))
                (setq out (cons (list (car (car out)) e) (cdr out)))
                (setq out (cons (list s e) out)))))))
      (mapcar '(lambda (se) (list (ed:ASP:at p dx dy (car se)) (ed:ASP:at p dx dy (cadr se)))) (reverse out))))
)
;;; 점 목록(열린 선)의 보이는 조각들 → 점 목록의 목록
(defun ed:ASP:clip-pl (cs pts / out cur)
  (while (cdr pts)
    (foreach sg (ed:ASP:clip cs (car pts) (cadr pts))
      (if (and cur (< (distance (last cur) (car sg)) 1e-6))
        (setq cur (append cur (list (cadr sg))))
        (progn (if cur (setq out (cons cur out))) (setq cur sg))))
    (setq pts (cdr pts)))
  (if cur (setq out (cons cur out)))
  (reverse out)
)
;;; 감추기를 거친 선·폴리선 → 객체 목록
(defun ed:ASP:cln (fr cs p q lay / out)
  (foreach sg (ed:ASP:clip cs p q) (setq out (cons (ed:ASP:ln fr (car sg) (cadr sg) lay) out)))
  out
)
(defun ed:ASP:cpl (fr cs pts lay / out)
  (foreach ps (ed:ASP:clip-pl cs pts) (setq out (cons (ed:ASP:pl fr ps nil lay) out)))
  out
)

;;; ---------- 기호 ----------
;;; 논슬립 점: 단 선 x 에서 디딤판 쪽(sg = +1/−1)으로 폭 45, 계단 폭 ya~yb 양 끝 100 띄움. 너무 좁으면 nil
(defun ed:ASP:ns-pts (x sg ya yb / d)
  (setq d (* sg ed:ASP:*ns-w*))
  (if (> (- yb ya) (* 2 ed:ASP:*ns-in*))
    (list (list x (+ ya ed:ASP:*ns-in*)) (list (+ x d) (+ ya ed:ASP:*ns-in*))
          (list (+ x d) (- yb ed:ASP:*ns-in*)) (list x (- yb ed:ASP:*ns-in*))))
)
;;; 꺾쇠 화살촉 (닫힌 폴리선): tip 끝점, (ux uy) 진행 방향(지역 단위 벡터), h 문자 높이
;;;   날개는 끝점에서 뒤로 30°, 길이 0.96h · 두께 0.24h
(defun ed:ASP:chev (fr tip ux uy h lay / al at px py s c o1 i1 o2 i2 it)
  (setq al (* ed:ASP:*s-al* h) at (* ed:ASP:*s-at* h) px (- uy) py ux s 0.5 c (/ (sqrt 3.0) 2.0))
  (setq o1 (list (+ (car tip) (* al (+ (* (- s) ux) (* c px)))) (+ (cadr tip) (* al (+ (* (- s) uy) (* c py)))))
        i1 (list (+ (car o1) (* at (- (* (- c) ux) (* s px)))) (+ (cadr o1) (* at (- (* (- c) uy) (* s py)))))
        o2 (list (+ (car tip) (* al (- (* (- s) ux) (* c px)))) (+ (cadr tip) (* al (- (* (- s) uy) (* c py)))))
        i2 (list (+ (car o2) (* at (+ (* (- c) ux) (* s px)))) (+ (cadr o2) (* at (+ (* (- c) uy) (* s py)))))
        it (list (- (car tip) (* (/ at c) ux)) (- (cadr tip) (* (/ at c) uy))))
  (ed:ASP:pl fr (list tip o1 i1 it i2 o2) T lay)
)
;;; 진행 표시: 시작 원 + 길(폴리선) + 끝 꺾쇠 + 시작 바깥 글자 (UCS 가로). pts = 지역 점 (첫 = 시작, 끝 = 화살촉 끝)
;;;   h 기호 기준 크기, th 문자 높이 (글자 중심 = 원 중심에서 th × s-td 바깥), word 가 비면 글자 없음
(defun ed:ASP:arrow (fr pts word h ly lt th / p0 p1 q0 q1 d out tp)
  (setq p0 (car pts) p1 (cadr pts) q1 (last pts) q0 (nth (- (length pts) 2) pts))
  (setq out (list (ed:ASP:circle fr p0 (* ed:ASP:*s-r* h) ly) (ed:ASP:pl fr pts nil ly)))
  (if (> (setq d (distance q0 q1)) 1e-6)
    (setq out (cons (ed:ASP:chev fr q1 (/ (- (car q1) (car q0)) d) (/ (- (cadr q1) (cadr q0)) d) h ly) out)))
  (if (and (/= word "") (> (setq d (distance p0 p1)) 1e-6))
    (setq tp (list (- (car p0) (/ (* ed:ASP:*s-td* th (- (car p1) (car p0))) d))
                   (- (cadr p0) (/ (* ed:ASP:*s-td* th (- (cadr p1) (cadr p0))) d)))
          out (cons (ed:ASP:text (ed:ASP:lp fr (car tp) (cadr tp)) th word
                                 (ed:ASP:read-ang (angle '(0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T))) lt)
                    out)))
  out
)
;;; 절단선: 기울어진 선 두 조각(y1 ~ 끊김 띠, 끊김 띠 ~ y2) + 진행 길 위 N자 끊김. x = xc + k(y − ym)
;;;   zs = N자 방향 (돌림 +1, 일자 −1 — 견본 그대로)
(defun ed:ASP:cut (fr xc ym y1 y2 k a zs ly / b1 b2)
  ;; 끊김 띠 가장자리 (각 끝 쪽)
  (setq b1 (if (< y1 ym) (- ym a) (+ ym a)) b2 (if (< y2 ym) (- ym a) (+ ym a)))
  (list (ed:ASP:ln fr (list (+ xc (* k (- y1 ym))) y1) (list (+ xc (* k (- b1 ym))) b1) ly)
        (ed:ASP:ln fr (list (+ xc (* k (- b2 ym))) b2) (list (+ xc (* k (- y2 ym))) y2) ly)
        (ed:ASP:pl fr (list (list (+ xc (* zs a)) (- ym a)) (list (- xc (* zs a)) (- ym a))
                            (list (+ xc (* zs a)) (+ ym a)) (list (- xc (* zs a)) (+ ym a))) nil ly))
)

;;; ---------- 돌림 그리기 ----------
;;; 지역 좌표: 원점 = 시작점(첫 단 선, 바깥 벽 쪽 끝), x = 첫 계단이 올라가는 쪽(계단참 쪽 벽), y = 반대편 벽 쪽
;;;   첫 계단 y 0~w, 계단 사이 w~w+g, 둘째 계단 w+g~2w+g. 단 선은 두 계단 같은 x (0, t, … L), 계단참 L ~ L+계단참
;;;   lays = (단 선 논슬립 난간 기호 문자) → 만든 객체 목록
(defun ed:ASP:draw-u (fr c cfg lays / ll n tt w g land xc fl rl ns h a k e ro ls ln lr lyy lt
                                     y2 y3 ym yg ro1 ri1 ri2 ro2 xl cs i x out)
  (setq ll (ed:ASP:g c "L") n (ed:ASP:g c "n") tt (ed:ASP:g c "t") w (ed:ASP:g c "w") g (ed:ASP:g c "g")
        land (ed:ASP:g c "land") xc (ed:ASP:g c "xc") fl (ed:ASP:fl cfg)
        rl (ed:ASP:yes cfg "rail") ns (ed:ASP:yes cfg "ns")
        h (ed:ASP:hgt cfg) a (* ed:ASP:*s-z* h) k (- ed:ASP:*cut-tan*) e ed:ASP:*edge* ro ed:ASP:*r-out*
        ls (nth 0 lays) ln (nth 1 lays) lr (nth 2 lays) lyy (nth 3 lays) lt (nth 4 lays)
        y2 (+ w g) y3 (+ w w g) ym (+ y2 (* 0.5 w)) yg (+ w (* 0.5 g))
        ro1 (+ w ro) ri1 (+ w ed:ASP:*r-in*) ri2 (- y2 ed:ASP:*r-in*) ro2 (- y2 ro)
        xl (+ ll (* 0.5 land)))
  ;; 최하층: 둘째 계단은 절단선까지 (계단 사이 가운데부터 바깥 벽 쪽만 감춤)
  (setq cs (if (= fl "B") (list 'gt xc ym a k yg)))
  ;; 1. 단 선 + 논슬립 (첫 계단은 +x 쪽, 둘째 계단은 −x 쪽이 디딤판)
  (setq i 0)
  (repeat (1+ n)
    (setq x (* i tt)
          out (append (list (ed:ASP:ln fr (list x 0.0) (list x w) ls)) (ed:ASP:cln fr cs (list x y2) (list x y3) ls) out))
    (if (and ns (ed:ASP:ns-pts x 1.0 0.0 w))
      (setq out (append (list (ed:ASP:pl fr (ed:ASP:ns-pts x 1.0 0.0 w) nil ln)) (ed:ASP:cpl fr cs (ed:ASP:ns-pts x -1.0 y2 y3) ln) out)))
    (setq i (1+ i)))
  ;; 2. 옆선(계단 사이 쪽): 첫·끝 단 밖으로 100, 계단참 쪽 끝막음. 최상층 + 난간이면 첫 계단 옆선은 가로 난간(−50)에서
  (setq out (append (list (ed:ASP:ln fr (list (if (and (= fl "T") rl) (- ro) (- e)) w) (list (+ ll e) w) ls))
                    (ed:ASP:cln fr cs (list (- e) y2) (list (+ ll e) y2) ls)
                    (ed:ASP:cln fr cs (list (+ ll e) w) (list (+ ll e) y2) ls)
                    out))
  ;; 시작 쪽 끝막음: 중간층, 최상층(난간 없음) = 계단 사이 전체
  (if (or (= fl "M") (and (= fl "T") (not rl)))
    (setq out (cons (ed:ASP:ln fr (list (- e) w) (list (- e) y2) ls) out)))
  ;; 3. 난간 (계단 사이): 바깥선(옆선에서 50, 단 밖 50) · 손잡이선(옆선에서 80, 첫~끝 단) · 단 선이 사이로 보임
  (if rl
    (progn
      (setq out (append (list (ed:ASP:ln fr (list (if (= fl "B") (- e) (- ro)) ro1) (list (+ ll ro) ro1) lr)
                              (ed:ASP:ln fr (list 0.0 ri1) (list ll ri1) lr))
                        (ed:ASP:cln fr cs (list (- ro) ro2) (list (+ ll ro) ro2) lr)
                        (ed:ASP:cln fr cs (list 0.0 ri2) (list ll ri2) lr)
                        (ed:ASP:cln fr cs (list (+ ll ro) ro1) (list (+ ll ro) ro2) lr)
                        (ed:ASP:cln fr cs (list ll ro1) (list ll ro2) lr)
                        out))
      (setq i 0)
      (repeat n
        (setq x (* i tt))
        (if (and (= i 0) (/= fl "B"))
          (setq out (cons (ed:ASP:ln fr (list x ro1) (list x ro2) lr) out))
          (setq out (append (list (ed:ASP:ln fr (list x ro1) (list x ri1) lr)) (ed:ASP:cln fr cs (list x ri2) (list x ro2) lr) out)))
        (setq i (1+ i)))
      (cond
        ;; 최하층: 첫 계단 쪽만 옆선까지 닫음
        ((= fl "B") (setq out (cons (ed:ASP:ln fr (list (- e) w) (list (- e) ro1) lr) out)))
        ;; 중간층: 바깥선끼리 닫음 (아래층 계단과 이어짐)
        ((= fl "M") (setq out (cons (ed:ASP:ln fr (list (- ro) ro1) (list (- ro) ro2) lr) out)))
        ;; 최상층: 첫 계단 시작에 가로 난간 (계단 사이 ~ 바깥 벽)
        (T (setq out (append (list (ed:ASP:ln fr (list (- e) y2) (list (- e) 0.0) lr)
                                   (ed:ASP:ln fr (list (- ro) ro2) (list (- ro) 0.0) lr))
                             out))))))
  ;; 4. 절단선 (최하층·중간층): 둘째 계단 바깥 100 ~ 계단 사이 가운데
  (if (/= fl "T") (setq out (append (ed:ASP:cut fr xc ym (+ y3 e) yg k a 1.0 lyy) out)))
  ;; 5. 진행 표시
  (if (/= fl "T")
    (setq out (append (ed:ASP:arrow fr (list (list 0.0 (* 0.5 w)) (list xl (* 0.5 w)) (list xl ym) (list (+ xc a) ym)) (ed:ASP:word cfg "wu") h lyy lt (ed:ASP:th cfg)) out)))
  (if (= fl "M")
    (setq out (append (ed:ASP:arrow fr (list (list 0.0 ym) (list (- xc a) ym)) (ed:ASP:word cfg "wd") h lyy lt (ed:ASP:th cfg)) out)))
  (if (= fl "T")
    (setq out (append (ed:ASP:arrow fr (list (list 0.0 ym) (list xl ym) (list xl (* 0.5 w)) (list (if rl (- ro) 0.0) (* 0.5 w)))
                                    (ed:ASP:word cfg "wd") h lyy lt (ed:ASP:th cfg))
                      out)))
  (vl-remove nil out)
)

;;; ---------- 일자 그리기 ----------
;;; 지역 좌표: 원점 = 첫 단 선 오른쪽 끝, y = 왼쪽 끝 쪽(계단 폭 w), x = 마무리 점 쪽
;;;   최상층은 위층(DN 시작)에서 그리므로 디딤판 쪽이 −x
(defun ed:ASP:draw-i (fr c cfg lays / xs w ll xc fl ns h a k ls ln lyy lt ym sg cs out)
  (setq xs (ed:ASP:g c "xs") w (ed:ASP:g c "w") ll (ed:ASP:g c "ll") xc (ed:ASP:g c "xc") fl (ed:ASP:fl cfg)
        ns (ed:ASP:yes cfg "ns") h (ed:ASP:hgt cfg) a (* ed:ASP:*s-z* h) k ed:ASP:*cut-tan*
        ls (nth 0 lays) ln (nth 1 lays) lyy (nth 3 lays) lt (nth 4 lays) ym (* 0.5 w)
        sg (if (= fl "T") -1.0 1.0)
        cs (if (= fl "B") (list 'lt xc ym a k -1e99)))
  (foreach x xs
    (setq out (append (ed:ASP:cln fr cs (list x 0.0) (list x w) ls) out))
    (if (and ns (ed:ASP:ns-pts x sg 0.0 w))
      (setq out (append (ed:ASP:cpl fr cs (ed:ASP:ns-pts x sg 0.0 w) ln) out))))
  (if (/= fl "T")
    (setq out (append (ed:ASP:cut fr xc ym (- ed:ASP:*edge*) (+ w ed:ASP:*edge*) k a -1.0 lyy) out)))
  (cond
    ((= fl "B") (setq out (append (ed:ASP:arrow fr (list (list 0.0 ym) (list (- xc a) ym)) (ed:ASP:word cfg "wu") h lyy lt (ed:ASP:th cfg)) out)))
    ((= fl "M") (setq out (append (ed:ASP:arrow fr (list (list 0.0 ym) (list (- xc a) ym)) (ed:ASP:word cfg "wu") h lyy lt (ed:ASP:th cfg))
                                  (ed:ASP:arrow fr (list (list ll ym) (list (+ xc a) ym)) (ed:ASP:word cfg "wd") h lyy lt (ed:ASP:th cfg))
                                  out)))
    (T (setq out (append (ed:ASP:arrow fr (list (list 0.0 ym) (list ll ym)) (ed:ASP:word cfg "wd") h lyy lt (ed:ASP:th cfg)) out))))
  (vl-remove nil out)
)

;;; ---------- 점 → 틀 ----------
(defun ed:ASP:2 (p) (list (car p) (cadr p)))
(defun ed:ASP:sub (p q) (list (- (car p) (car q)) (- (cadr p) (cadr q))))
(defun ed:ASP:unit (v / d) (setq d (distance '(0.0 0.0) v)) (if (> d 1e-9) (list (/ (car v) d) (/ (cadr v) d))))
(defun ed:ASP:cross (u v) (- (* (car u) (cadr v)) (* (cadr u) (car v))))
(defun ed:ASP:dot (u v) (+ (* (car u) (car v)) (* (cadr u) (cadr v))))
;;; UCS 원점·방향 → 틀 (WCS)
(defun ed:ASP:frame (o ux vy)
  (list (trans (list (car o) (cadr o) (if (caddr o) (caddr o) 0.0)) 1 0)
        (trans (list (car ux) (cadr ux) 0.0) 1 0 T) (trans (list (car vy) (cadr vy) 0.0) 1 0 T))
)
;;; 돌림: 시작점 s, 계단참 쪽 벽 모서리 cw, 반대편 벽 점 pw (UCS) → (틀 계산) / 안내 문자열
;;;   진행 = s → cw, 거리 = 계단참 쪽 벽까지, 벽 사이 = s-cw 줄에서 pw 까지 수직 거리
(defun ed:ASP:geo-u (cfg s cw pw / ux cr vy c)
  (setq ux (ed:ASP:unit (ed:ASP:sub (ed:ASP:2 cw) (ed:ASP:2 s))))
  (cond
    ((null ux) "시작점과 벽 모서리가 같은 점입니다")
    ((< (abs (setq cr (ed:ASP:cross ux (ed:ASP:sub (ed:ASP:2 pw) (ed:ASP:2 s))))) 1e-6)
     "반대편 벽 점이 시작점·벽 모서리 줄 위에 있습니다")
    (T
     (setq vy (if (> cr 0) (list (- (cadr ux)) (car ux)) (list (cadr ux) (- (car ux))))
           c (ed:ASP:calc-u cfg (distance (ed:ASP:2 s) (ed:ASP:2 cw)) (abs cr)))
     (if (= (type c) 'STR) c (list (ed:ASP:frame s ux vy) c))))
)
;;; 일자: 첫 단 선 오른쪽 끝 p1, 왼쪽 끝 p2, 마무리 점 p3 (UCS) → (틀 계산) / 안내 문자열
;;;   진행 = p1-p2 줄에 직각으로 p3 쪽, 길이 = p3 까지 진행 방향 거리
(defun ed:ASP:geo-i (cfg p1 p2 p3 / vy ux ll c)
  (setq vy (ed:ASP:unit (ed:ASP:sub (ed:ASP:2 p2) (ed:ASP:2 p1))))
  (if (null vy)
    "두 끝점이 같은 점입니다"
    (progn
      (setq ux (list (cadr vy) (- (car vy))) ll (ed:ASP:dot ux (ed:ASP:sub (ed:ASP:2 p3) (ed:ASP:2 p1))))
      (if (< ll 0) (setq ux (list (- (car ux)) (- (cadr ux))) ll (- ll)))
      (setq c (ed:ASP:calc-i cfg ll (distance (ed:ASP:2 p1) (ed:ASP:2 p2))))
      (if (= (type c) 'STR) c (list (ed:ASP:frame p1 ux vy) c))))
)
;;; 점 세 개(UCS)로 그림 → (계산 객체목록) / 안내 문자열 (대화창·점 묻기 없음)
(defun ed:ASP:make (cfg pts / u gm)
  (setq u (ed:ASP:u-p cfg)
        gm (if u (ed:ASP:geo-u cfg (car pts) (cadr pts) (caddr pts)) (ed:ASP:geo-i cfg (car pts) (cadr pts) (caddr pts))))
  (if (= (type gm) 'STR)
    gm
    (list (cadr gm) (if u (ed:ASP:draw-u (car gm) (cadr gm) cfg (ed:ASP:lays cfg))
                          (ed:ASP:draw-i (car gm) (cadr gm) cfg (ed:ASP:lays cfg)))))
)

;;; ---------- ED_ASP 명령 ----------
;;; 점 세 개를 받아 계단 평면 그리기를 반복 (S = 대화창, Enter = 끝) → 그린 계단 수
(defun ed:ASP:loop (cfg / run u p q r res n lk)
  (setq run T n 0)
  (while run
    (setq u (ed:ASP:u-p cfg))
    (ed:c1:say (strcat "[ED_ASP] " (ed:ASP:brief cfg)))
    (initget "S")
    (setq p (getpoint (strcat "\n[ED_ASP] " (if u "올라가는 계단 시작점 — 첫 단 선, 벽 쪽 끝" "첫 단 선의 오른쪽 끝점")
                              " [설정(S)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (if (setq res (ed:ASP:ask cfg)) (setq cfg res)))
      ((ed:ASP:chk cfg) nil)
      ((setq lk (ed:ASP:locked cfg))
       (ed:c1:say (strcat "[ED_ASP] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
      ((null (setq q (getpoint p (if u "\n[ED_ASP] 계단참 쪽 벽 모서리 (시작점과 같은 벽): " "\n[ED_ASP] 첫 단 선의 왼쪽 끝점: ")))) nil)
      ((null (setq r (if u
                       (getpoint "\n[ED_ASP] 반대편 계단이 면하는 벽 (벽 위의 점): ")
                       (getpoint q (if (= (ed:ASP:fl cfg) "B") "\n[ED_ASP] 올라가는 쪽 (아무 점): "
                                                               "\n[ED_ASP] 계단이 마무리되는 점 (마지막 단 선): ")))))
       nil)
      (T
       (setq res (ed:ASP:make cfg (list p q r)))
       (if (= (type res) 'STR)
         (ed:c1:say (strcat "[ED_ASP] 그리지 않았습니다: " res))
         (progn
           (setq n (1+ n))
           (ed:c1:say (strcat "[ED_ASP] " (ed:ASP:info cfg (car res)) " — 객체 " (itoa (length (cadr res))) "개")))))))
  n
)

(defun c:ED_ASP (/ *error* st cfg n)
  (defun *error* (msg)
    (setq ed:ASP:*tmp* (ed:c1:dcl-delete ed:ASP:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ASP] 오류: " msg)))
    (princ))
  (if (not (ed:ASP:ucs-ok))
    (ed:c1:say "[ED_ASP] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      (setq cfg (ed:ASP:load))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:ASP:script-p)) (setq cfg (ed:ASP:ask cfg)))
      (if cfg (setq n (ed:ASP:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_ASP" n 0 0))))
  (princ)
)

(prompt "\n[ED] 계단 평면 로드 완료 — 명령: ED_ASP")
(princ)
