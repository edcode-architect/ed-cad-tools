;;;@ID        ED_FOD
;;;@이름      중복 객체 찾기
;;;@분류      Utility
;;;@명령      ED_FOD
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 FO)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.2.1 명령 함수에 UNDO 묶음·시스템 변수 저장(ed:c1:begin/end)을 넣음, 오류·취소 때도 되돌림 — 선택해 두기 전에 묶음을 닫음 (동작 같음, 검증 1단계 11-13) / 0.2.0 기능 ID·명령 변경 ED_FOB → ED_FOD, 블록 말고도 해치·치수·지시선·표·OLE·이미지·가리기·스플라인·타원·영역·솔리드·여러 줄·공차 중복까지 찾음, 결과에 종류별 개수·중복 OLE 알림 (관리자 2026-11-07) / 0.1.0 ED_FOB 최초 작성 (블록만, 관리자 화면 확인)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 블록·해치·치수 등 '덩어리' 객체가 같은 자리에 완전히 겹쳐 중복된 것을 찾아 선택해 둡니다 (지우지 않음 — 확인 뒤 Delete).
;;; 사용법 : ED_FOD → 찾을 범위 [전체(A)/범위 선택(W)/설정(S)] (Enter = 현재 공간 전체)
;;;           → 결과 개수(종류별) → 선택할 묶음 [A/B/AB/선택 안 함(X)]
;;; 대상   : 블록·외부참조·해치·치수·지시선·표·OLE·이미지·가리기·스플라인·타원·영역·솔리드·여러 줄·공차
;;;           (선·호·원·폴리선·문자·점의 겹침은 ED_FOJ)
;;; 중복   : 블록은 이름·삽입점·축척·회전·속성값, 그 밖은 객체 정보 전체(레이어·색·선종류 제외)가 같은 것
;;;           A = 같은 레이어, B = 레이어만 다름. 묶음마다 가장 먼저 만든 하나는 남깁니다.
;;;           속성값만 다른 겹친 블록은 개수만 알립니다. 중복 OLE 는 용량이 커서 따로 알립니다.
;;; 제외   : 제외 레이어(기본 FOM)와 꺼짐·동결·잠긴 레이어의 객체는 보지 않습니다.
;;; 기억   : 좌표 오차(기본 0.1)·제외 레이어. 명령 전에 선택해 두었으면 그 안에서만 찾습니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:FOD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_FOD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_FOD 중복 객체 찾기 ----------
;;; 근거: Docs/DECISIONS.md [11-07] FOJ·FOB, FOB → FOD (관리자 결정, 권장안)
;;;  · 목적: 같은 자리에 완전히 겹쳐 중복된 '덩어리' 객체를 찾아 선택해 둠. 지우지 않음
;;;  · 맡는 객체: 블록·외부참조, 해치, 치수, 지시선(LEADER·MLEADER), 표, OLE, 이미지, 가리기, 스플라인, 타원, 영역,
;;;              2D 솔리드, 여러 줄(MLINE), 공차. (선·호·원·폴리선·문자·점은 ED_FOJ 가 맡음 — 둘이 겹치지 않음)
;;;  · 중복 판단
;;;    - 블록: 같은 블록 이름 · 삽입점 · 축척 · 회전 · 속성값 (동적 블록은 원래 이름 + 동적 특성값, MINSERT 행·열·간격)
;;;    - 그 밖: 객체 정보를 통째로 비교. 핸들·소유·연결(반응) 정보, 레이어·색·선종류·선가중치, 치수·표의 숨은 블록 이름은 뺌
;;;      좌표는 오차 눈금, 그 밖의 숫자는 0.000001 눈금으로 맞춤. OLE 원본 데이터는 크기와 앞·뒤 일부로 비교
;;;  · A = 같은 레이어에 또 있는 것, B = 레이어만 다른 것. 묶음마다 가장 먼저 만든 하나는 남기고 나머지를 고름
;;;  · 속성값만 다른 겹친 블록(예: 도면 번호가 다른 도곽)은 중복으로 보지 않고 개수만 알림
;;;  · 제외 레이어(기본 FOM)와 꺼짐·동결·잠긴 레이어의 객체는 보지 않고 개수만 알림. 블록 안은 보지 않음
;;;  설정 (ED_FOD.txt, 기억함): tol = 좌표 오차, skip = 제외 레이어
(setq ed:FOD:*defaults* '(("tol" . "0.1") ("skip" . "FOM")))
(setq ed:FOD:*types* "INSERT,HATCH,DIMENSION,LEADER,MULTILEADER,ACAD_TABLE,OLE2FRAME,IMAGE,WIPEOUT,SPLINE,ELLIPSE,REGION,SOLID,MLINE,TOLERANCE")
(setq ed:FOD:*atol* 1e-6)   ; 좌표가 아닌 숫자·축척·각도(라디안)·법선 비교 눈금
;;; 비교에서 빼는 그룹 코드: 객체 이름·핸들·반응(102)·소유·사전, 레이어·선종류·색·선가중치·선종류 축척·보이기·배치·공간
(setq ed:FOD:*skip-codes* '(-1 5 102 330 360 8 6 62 370 420 430 440 48 60 410 67))
;;; 종류 → 보일 이름
(setq ed:FOD:*names* '(("INSERT" . "블록") ("HATCH" . "해치") ("DIMENSION" . "치수") ("LEADER" . "지시선")
                       ("MULTILEADER" . "지시선") ("ACAD_TABLE" . "표") ("OLE2FRAME" . "OLE") ("IMAGE" . "이미지")
                       ("WIPEOUT" . "가리기") ("SPLINE" . "스플라인") ("ELLIPSE" . "타원") ("REGION" . "영역")
                       ("SOLID" . "솔리드") ("MLINE" . "여러 줄") ("TOLERANCE" . "공차")))

;;; ---------- [겹침 찾기 공통부] — ED_FOJ·ED_FOD 같은 코드 (함수 접두사 ed:FOD: 만 다름) ----------
;;;  고칠 때는 ED_FOJ·ED_FOD 두 파일을 함께 고쳐야 동작이 같아집니다.
(defun ed:FOD:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)
;;; 현재 공간 이름 (객체 그룹 410): 모형 공간이면 "Model"
(defun ed:FOD:space ()
  (if (or (= (getvar "TILEMODE") 1) (/= (getvar "CVPORT") 1)) "Model" (getvar "CTAB"))
)
;;; 레이어 상태: 'hide(꺼짐·동결) / 'locked / nil(보통)
(defun ed:FOD:lstate (nm / r f)
  (setq r (tblsearch "LAYER" nm) f (if r (cdr (assoc 70 r)) 0))
  (cond ((null r) nil)
        ((= 1 (logand 1 f)) 'hide)
        ((< (cdr (assoc 62 r)) 0) 'hide)
        ((= 4 (logand 4 f)) 'locked))
)
;;; "FOM, 도곽*" → ("FOM" "도곽*") (대문자, 앞뒤 공백 없앰)
(defun ed:FOD:pats (pat / parts p i c)
  (setq parts nil p "" i 1)
  (while (<= i (strlen pat))
    (setq c (substr pat i 1) i (1+ i))
    (if (= c ",") (setq parts (cons p parts) p "") (setq p (strcat p c))))
  (vl-remove "" (mapcar '(lambda (x) (strcase (vl-string-trim " " x))) (reverse (cons p parts))))
)
;;; 숫자 → 눈금 g 로 반올림한 글자 (비교용 열쇠). "-0" 은 "0"
(defun ed:FOD:num (x g / s)
  (setq s (rtos (/ x g) 2 0))
  (if (= s "-0") "0" s)
)
;;; 점 → "x,y,z" 열쇠
(defun ed:FOD:pt (p g)
  (strcat (ed:FOD:num (car p) g) "," (ed:FOD:num (cadr p) g) "," (ed:FOD:num (if (caddr p) (caddr p) 0.0) g))
)
;;; 핸들 a 가 b 보다 먼저 만든 객체인가 (16진 글자: 짧으면 먼저, 같은 길이면 글자순)
(defun ed:FOD:older-p (a b)
  (if (= (strlen a) (strlen b)) (< a b) (< (strlen a) (strlen b)))
)
;;; 범위 ss (nil = 현재 공간 전체) 에서 종류 types 의 객체만
;;;  → (볼 객체 목록  제외 레이어라 뺀 수  꺼짐·동결·잠김이라 뺀 수)
(defun ed:FOD:gather (ss types pats / out nsk nhd cache e d ly st c)
  (setq nsk 0 nhd 0)
  (if (null ss) (setq ss (ssget "_X" (list (cons 0 types) (cons 410 (ed:FOD:space))))))
  (foreach e (ed:FOD:ss-list ss)
    (setq d (entget e))
    (if (wcmatch (cdr (assoc 0 d)) types)
      (progn
        (setq ly (strcase (cdr (assoc 8 d))))
        (cond
          ((vl-some '(lambda (q) (wcmatch ly q)) pats) (setq nsk (1+ nsk)))
          (T
            (if (setq c (assoc ly cache))
              (setq st (cdr c))
              (setq st (ed:FOD:lstate ly) cache (cons (cons ly st) cache)))
            (if st (setq nhd (1+ nhd)) (setq out (cons e out))))))))
  (list (reverse out) nsk nhd)
)
;;; items = ((열쇠 레이어 핸들 객체) …) → (A 목록  B 목록)
;;;  같은 열쇠(같은 모양) 묶음마다 가장 먼저 만든 것 하나만 남김
;;;  A = 같은 레이어에 또 있는 것, B = 레이어마다 하나씩 남긴 것 중 가장 먼저 만든 것을 뺀 나머지
(defun ed:FOD:split (items / srt a b grp k r)
  (setq srt (vl-sort items '(lambda (x y) (if (= (car x) (car y)) (ed:FOD:older-p (caddr x) (caddr y)) (< (car x) (car y))))))
  (while srt
    (setq k (caar srt) grp nil)
    (while (and srt (= (caar srt) k)) (setq grp (cons (car srt) grp) srt (cdr srt)))
    (if (cdr grp)
      (setq r (ed:FOD:split1 (reverse grp)) a (append (car r) a) b (append (cadr r) b))))
  (list a b)
)
(defun ed:FOD:split1 (grp / seen reps a)
  (foreach x grp
    (if (member (cadr x) seen)
      (setq a (cons (cadddr x) a))
      (setq seen (cons (cadr x) seen) reps (cons x reps))))
  (list a (mapcar 'cadddr (cdr (reverse reps))))
)
;;; 오차 설정값 → 숫자 (잘못된 값이면 0.1)
(defun ed:FOD:tol (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "tol")))
  (if (and v (> v 0)) v 0.1)
)
(defun ed:FOD:show (cfg / s)
  (setq s (ed:c1:cfg-get cfg "skip"))
  (strcat "오차 " (ed:c1:cfg-get cfg "tol") " · 제외 레이어 " (if (= (vl-string-trim " " s) "") "없음" s))
)
;;; 설정: 오차(T) · 제외 레이어(L). 바꾸면 바로 기억
(defun ed:FOD:settings (id cfg / run k v s)
  (setq run T)
  (while run
    (initget "T L")
    (setq k (getkword (strcat "\n[" id " 설정 " (ed:FOD:show cfg) "] [오차(T)/제외 레이어(L)] <끝>: ")))
    (cond
      ((null k) (setq run nil))
      ((= k "T")
        (initget 6)
        (if (setq v (getdist (strcat "\n오차 (이 거리 안이면 같은 자리로 봄) <" (ed:c1:cfg-get cfg "tol") ">: ")))
          (setq cfg (ed:c1:cfg-set cfg "tol" (vl-princ-to-string v)))))
      ((= k "L")
        (setq s (getstring T (strcat "\n제외 레이어 (와일드카드 * ?, 여러 개는 쉼표, - = 없음) <"
                                     (ed:c1:cfg-get cfg "skip") ">: ")))
        (setq s (vl-string-trim " " s))
        (cond ((= s "") nil)
              ((= s "-") (setq cfg (ed:c1:cfg-set cfg "skip" "")))
              (T (setq cfg (ed:c1:cfg-set cfg "skip" s)))))))
  (ed:c1:cfg-save id cfg)
  cfg
)
;;; 찾을 범위 묻기 → (진행할까 범위ss cfg). 명령 전에 선택한 객체가 있으면 그것이 범위
(defun ed:FOD:scope (id cfg / pre ss run k)
  (setq pre (ssget "_I"))
  (if pre
    (progn (sssetfirst nil nil) (list T pre cfg))
    (progn
      (setq run T)
      (while run
        (initget "A W S")
        (setq k (getkword (strcat "\n[" id " " (ed:FOD:show cfg) "] 찾을 범위 [전체(A)/범위 선택(W)/설정(S)] <전체>: ")))
        (cond
          ((= k "S") (setq cfg (ed:FOD:settings id cfg)))
          ((= k "W")
            (ed:c1:say "  → 범위를 선택하세요 (Enter = 돌아가기)")
            (if (setq ss (ssget)) (setq run nil)))
          (T (setq ss nil run nil))))
      (list T ss cfg)))
)
;;; 객체 목록 → 선택 세트 / nil
(defun ed:FOD:ss (ens / s)
  (setq s (ssadd))
  (foreach e ens (if (entget e) (ssadd e s)))
  (if (> (sslength s) 0) s)
)
;;; 걸린 시간 (초) 글자
(defun ed:FOD:secs (t0)
  (rtos (* 86400.0 (- (getvar "DATE") t0)) 2 1)
)

;;; ---------- 블록 열쇠 ----------
;;; 동적 특성값 (Origin 제외) → "이름=값;…"
(defun ed:FOD:dyn (o / s)
  (setq s "")
  (foreach p (vlax-invoke o 'GetDynamicBlockProperties)
    (if (/= (strcase (vla-get-PropertyName p)) "ORIGIN")
      (setq s (strcat s (vla-get-PropertyName p) "=" (vl-princ-to-string (vlax-get p 'Value)) ";"))))
  s
)
;;; 블록 이름 (동적 블록의 *U 이름이면 원래 이름 + 동적 특성값)
(defun ed:FOD:bname (e d / nm r)
  (setq nm (cdr (assoc 2 d)))
  (if (wcmatch nm "`*U*")
    (progn
      (setq r (vl-catch-all-apply
                '(lambda (/ o) (setq o (vlax-ename->vla-object e))
                   (strcat (vla-get-EffectiveName o) "{" (ed:FOD:dyn o) "}"))))
      (if (vl-catch-all-error-p r) nm r))
    nm)
)
;;; 속성값 "태그=값;…" (태그순)
(defun ed:FOD:attrs (e / n d out)
  (setq n (entnext e))
  (while (and n (= "ATTRIB" (cdr (assoc 0 (setq d (entget n))))))
    (setq out (cons (strcat (strcase (cdr (assoc 2 d))) "=" (cdr (assoc 1 d))) out) n (entnext n)))
  (apply 'strcat (mapcar '(lambda (s) (strcat s ";")) (acad_strlsort out)))
)
;;; 회전 0~2π
(defun ed:FOD:ang (a)
  (while (< a 0) (setq a (+ a pi pi)))
  (while (>= a (- (+ pi pi) 1e-9)) (setq a (- a pi pi)))
  a
)
;;; 블록 → (자리 열쇠 . 속성 열쇠)
(defun ed:FOD:ins-key (e d g / k)
  (setq k (strcat "INSERT|" (strcase (ed:FOD:bname e d)) "|" (ed:FOD:pt (cdr (assoc 10 d)) g)
                  "|" (ed:FOD:num (cond ((cdr (assoc 41 d))) (1.0)) ed:FOD:*atol*)
                  "|" (ed:FOD:num (cond ((cdr (assoc 42 d))) (1.0)) ed:FOD:*atol*)
                  "|" (ed:FOD:num (cond ((cdr (assoc 43 d))) (1.0)) ed:FOD:*atol*)
                  "|" (ed:FOD:num (ed:FOD:ang (cond ((cdr (assoc 50 d))) (0.0))) ed:FOD:*atol*)
                  "|" (itoa (cond ((cdr (assoc 70 d))) (0))) "x" (itoa (cond ((cdr (assoc 71 d))) (0)))
                  "|" (ed:FOD:num (cond ((cdr (assoc 44 d))) (0.0)) g) "x" (ed:FOD:num (cond ((cdr (assoc 45 d))) (0.0)) g)
                  (if (assoc 210 d) (strcat "|" (ed:FOD:pt (cdr (assoc 210 d)) ed:FOD:*atol*)) "")))
  (cons k (if (= 1 (cond ((cdr (assoc 66 d))) (0))) (ed:FOD:attrs e) ""))
)

;;; ---------- 그 밖의 객체 열쇠 (객체 정보 통째로) ----------
;;; 그룹 코드 c 의 값 하나 → 글자 (좌표 코드는 오차 g, 그 밖 숫자는 *atol*)
(defun ed:FOD:val (c v g / rg r)
  (setq rg (if (or (<= 10 c 18) (<= 20 c 28) (<= 30 c 37) (<= 110 c 112)) g ed:FOD:*atol*))
  (cond
    ((= (type v) 'REAL) (ed:FOD:num v rg))
    ((= (type v) 'INT) (itoa v))
    ((= (type v) 'STR) v)
    ((= (type v) 'ENAME)
      (setq r (vl-catch-all-apply 'entget (list v)))
      (if (and (not (vl-catch-all-error-p r)) (assoc 5 r)) (strcat "#" (cdr (assoc 5 r))) "#?"))
    ((= (type v) 'LIST)
      (apply 'strcat (mapcar '(lambda (x) (strcat (if (numberp x) (ed:FOD:num (float x) rg) (vl-princ-to-string x)) ",")) v)))
    (T (vl-princ-to-string v)))
)
(defun ed:FOD:gen-key (d g / ty out n310 first last c)
  (setq ty (cdr (assoc 0 d)) out (list ty) n310 0)
  (foreach x d
    (setq c (car x))
    (cond
      ((member c ed:FOD:*skip-codes*) nil)
      ((and (= c 2) (member ty '("DIMENSION" "ACAD_TABLE"))) nil)   ; 숨은 블록 이름 (*D… *T…) 은 객체마다 다름
      ((and (= c 343) (= ty "ACAD_TABLE")) nil)                       ; 표의 숨은 블록 정의 연결 (객체마다 다름)
      ((= c 310)                                                      ; OLE·그림 원본 데이터: 크기와 앞·뒤 일부만
        (setq n310 (+ n310 (strlen (cdr x))))
        (if (null first) (setq first (cdr x)))
        (setq last (cdr x)))
      (T (setq out (cons (strcat (itoa c) "=" (ed:FOD:val c (cdr x) g)) out)))))
  (if (> n310 0) (setq out (cons (strcat "310=" (itoa n310) ":" first ":" last) out)))
  (apply 'strcat (mapcar '(lambda (s) (strcat s "|")) (reverse out)))
)

;;; ---------- 찾기 (엔진) ----------
;;; 객체 목록 ens, 오차 g → (A 목록  B 목록  속성값만 다른 겹친 블록 수)
(defun ed:FOD:scan (ens g / items base d kk ab srt k grp nd)
  (foreach e ens
    (setq d (entget e))
    (if (= (cdr (assoc 0 d)) "INSERT")
      (progn
        (setq kk (ed:FOD:ins-key e d g))
        (setq items (cons (list (strcat (car kk) "#" (cdr kk)) (strcase (cdr (assoc 8 d))) (cdr (assoc 5 d)) e) items)
              base (cons (list (car kk) (cdr kk) (cdr (assoc 5 d))) base)))
      (setq items (cons (list (ed:FOD:gen-key d g) (strcase (cdr (assoc 8 d))) (cdr (assoc 5 d)) e) items))))
  (setq ab (ed:FOD:split items))
  ;; 속성값만 다른 블록: 자리 열쇠가 같은 묶음 안에서 속성 열쇠가 혼자인 블록 수
  (setq srt (vl-sort base '(lambda (x y) (if (= (car x) (car y)) (ed:FOD:older-p (caddr x) (caddr y)) (< (car x) (car y)))))
        nd 0)
  (while srt
    (setq k (caar srt) grp nil)
    (while (and srt (= (caar srt) k)) (setq grp (cons (cadr (car srt)) grp) srt (cdr srt)))
    (if (cdr grp)
      (foreach x grp
        (if (= 1 (length (vl-remove-if-not '(lambda (y) (= y x)) grp))) (setq nd (1+ nd))))))
  (list (car ab) (cadr ab) nd)
)
;;; 객체 목록 → "블록 3 · 해치 7" (많은 순)
(defun ed:FOD:kinds (ens / al nm c s)
  (foreach e ens
    (setq nm (cdr (assoc 0 (entget e))) nm (cond ((cdr (assoc nm ed:FOD:*names*))) (nm)))
    (if (setq c (assoc nm al)) (setq al (subst (cons nm (1+ (cdr c))) c al)) (setq al (cons (cons nm 1) al))))
  (setq s "")
  (foreach p (vl-sort al '(lambda (a b) (> (cdr a) (cdr b))))
    (setq s (strcat s (if (= s "") "" " · ") (car p) " " (itoa (cdr p)))))
  s
)
(defun ed:FOD:count-ole (ens / n)
  (setq n 0)
  (foreach e ens (if (= "OLE2FRAME" (cdr (assoc 0 (entget e)))) (setq n (1+ n))))
  n
)

;;; ---------- 명령 ----------
(defun c:ED_FOD (/ *error* st cfg sc g got res t0 a b kw sel n no)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_FOD] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setq cfg (ed:c1:cfg-load "ED_FOD" ed:FOD:*defaults*))
  (setq sc (ed:FOD:scope "ED_FOD" cfg) cfg (caddr sc))
  (setq g (ed:FOD:tol cfg) t0 (getvar "DATE"))
  (ed:c1:say "  중복 객체를 찾는 중 …")
  (setq got (ed:FOD:gather (cadr sc) ed:FOD:*types* (ed:FOD:pats (ed:c1:cfg-get cfg "skip"))))
  (setq res (ed:FOD:scan (car got) g) a (car res) b (cadr res))
  (ed:c1:say (strcat "[ED_FOD] 본 객체 " (itoa (length (car got))) "개 (블록·해치·치수 등)"
                     (if (> (cadr got) 0) (strcat " · 제외 레이어라 뺌 " (itoa (cadr got))) "")
                     (if (> (caddr got) 0) (strcat " · 꺼짐·동결·잠김이라 뺌 " (itoa (caddr got))) "")
                     " · " (ed:FOD:secs t0) "초"))
  (ed:c1:say (strcat "  A 같은 레이어 중복 " (itoa (length a)) "개" (if a (strcat " (" (ed:FOD:kinds a) ")") "")
                     " · B 레이어만 다른 중복 " (itoa (length b)) "개" (if b (strcat " (" (ed:FOD:kinds b) ")") "")))
  (if (> (caddr res) 0) (ed:c1:say (strcat "  속성값만 다른 겹친 블록 " (itoa (caddr res)) "개는 중복으로 보지 않았습니다.")))
  (if (> (setq no (ed:FOD:count-ole (append a b))) 0)
    (ed:c1:say (strcat "  ※ 중복 OLE 객체 " (itoa no) "개 — 도면 용량을 크게 차지합니다.")))
  (if (= 0 (+ (length a) (length b)))
    (ed:c1:say "  중복 객체가 없습니다.")
    (progn
      (initget "A B AB X")
      (setq kw (getkword (strcat "\n[ED_FOD] 선택할 묶음 [A/B/AB/선택 안 함(X)] <" (if a "A" "B") ">: ")))
      (if (null kw) (setq kw (if a "A" "B")))
      (if (/= kw "X")
        (progn
          (setq sel (ed:FOD:ss (append (if (vl-string-search "A" kw) a) (if (vl-string-search "B" kw) b))))
          (setq n (if sel (sslength sel) 0))
          (setq st (ed:c1:end st))
          (if sel (sssetfirst nil sel))
          (ed:c1:say (strcat "[ED_FOD] " kw " 묶음 " (itoa n) "개를 선택해 두었습니다."
                             (if (> n 0) " 지우려면 Delete, 확인은 ZOOM 의 객체(O)로." "")))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 중복 객체 찾기 로드 완료 - 명령: ED_FOD")
(princ)
