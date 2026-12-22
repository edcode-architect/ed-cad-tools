;;;@ID        ED_FOJ
;;;@이름      겹친 객체 찾기
;;;@분류      Utility
;;;@명령      ED_FOJ
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-07)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 명령 함수에 UNDO 묶음·시스템 변수 저장(ed:c1:begin/end)을 넣음, 오류·취소 때도 되돌림 — 선택해 두기 전에 묶음을 닫음 (동작 같음, 검증 1단계 11-13) / 0.1.1 머리말·주석만 바꿈 - @상태 CAD 실행 검증(관리자 화면 확인), 짝 명령 이름 ED_FOB → ED_FOD (동작 같음, 관리자 2026-11-07) / 0.1.0 최초 작성 (관리자 2026-11-07)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 도면 용량만 늘리는 쓸모없는 겹친 객체를 찾아 선택해 둡니다 (지우지 않음 — 확인 뒤 Delete).
;;; 사용법 : ED_FOJ → 찾을 범위 [전체(A)/범위 선택(W)/설정(S)] (Enter = 현재 공간 전체)
;;;           → 결과 개수 → 선택할 묶음 [A/B/C/AB/ABC/선택 안 함(X)]
;;; 찾는 것: A 완전 중복(같은 모양·같은 레이어) · B 같은 모양인데 레이어만 다름
;;;           · C 다른 선 위에 통째로 얹혀 있고 양 끝이 다른 객체와 이어지지 않은 짧은 선
;;;           같은 모양 묶음마다 가장 먼저 그린 하나는 남깁니다. 색·선종류는 보지 않습니다.
;;; 대상   : 선·호·원·폴리선·문자·여러 줄 문자·점 (블록 안은 보지 않음, 블록·해치·치수 등 중복은 ED_FOD)
;;; 제외   : 제외 레이어(기본 FOM)와 꺼짐·동결·잠긴 레이어의 객체는 보지 않고 개수만 알립니다.
;;; 기억   : 오차(기본 0.1)·제외 레이어. 명령 전에 객체를 선택해 두었으면 그 안에서만 찾습니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:FOJ: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_FOJ — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_FOJ 겹친 객체 찾기 ----------
;;; 근거: Docs/DECISIONS.md [11-07] FOJ·FOB (관리자 결정, 권장안 Q1~Q6)
;;;  · 목적: 도면 용량만 늘리는 쓸모없는 겹친 객체를 찾아 선택해 둠. 지우지 않음 (지우기는 사용자가 Delete)
;;;  · A 완전 중복  : 같은 종류·같은 모양·같은 레이어 (색·선종류는 보지 않음)
;;;  · B 다른 레이어: 같은 종류·같은 모양인데 레이어만 다름 (일부러 겹쳐 그린 것일 수 있음)
;;;    A·B 모두 같은 모양 묶음마다 가장 먼저 그린 하나는 남기고 나머지를 고름
;;;  · C 얹힌 조각  : 다른 곧은 선(선 또는 폴리선의 곧은 구간) 위에 통째로 올라앉은 더 짧은 선(LINE)인데,
;;;                   양 끝이 같은 직선 위에 있지 않은 다른 객체의 끝점·꼭짓점과 이어지지 않은 것
;;;  · 보는 객체: 선·호·원·폴리선(LWPOLYLINE)·문자·여러 줄 문자·점. 블록·외부참조 안은 보지 않음 (블록·해치·치수 등은 ED_FOD)
;;;  · 제외 레이어(기본 FOM, 와일드카드·쉼표)와 꺼짐·동결·잠긴 레이어의 객체는 보지 않고 개수만 알림
;;;  · 모양 비교: 좌표를 오차(기본 0.1) 눈금으로 반올림해 비교. 선 방향·닫힌 폴리선의 시작점이 달라도 같은 모양
;;;    (눈금 경계에 걸린 아주 가까운 두 점은 다른 모양으로 볼 수 있음 — 놓치는 쪽이라 안전)
;;;  · 이어짐(C) 판단은 오차 거리 안을 모두 봄 (이웃 눈금까지) — 이어진 선을 잘못 고르지 않게
;;;  설정 (ED_FOJ.txt, 기억함): tol = 오차, skip = 제외 레이어
(setq ed:FOJ:*defaults* '(("tol" . "0.1") ("skip" . "FOM")))
(setq ed:FOJ:*types* "LINE,ARC,CIRCLE,LWPOLYLINE,TEXT,MTEXT,POINT")
(setq ed:FOJ:*atol* 1e-6)   ; 각도(라디안)·볼록 정도(bulge)·법선 비교 눈금

;;; ---------- [겹침 찾기 공통부] — ED_FOJ·ED_FOD 같은 코드 (함수 접두사 ed:FOJ: 만 다름) ----------
;;;  고칠 때는 ED_FOJ·ED_FOD 두 파일을 함께 고쳐야 동작이 같아집니다.
(defun ed:FOJ:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)
;;; 현재 공간 이름 (객체 그룹 410): 모형 공간이면 "Model"
(defun ed:FOJ:space ()
  (if (or (= (getvar "TILEMODE") 1) (/= (getvar "CVPORT") 1)) "Model" (getvar "CTAB"))
)
;;; 레이어 상태: 'hide(꺼짐·동결) / 'locked / nil(보통)
(defun ed:FOJ:lstate (nm / r f)
  (setq r (tblsearch "LAYER" nm) f (if r (cdr (assoc 70 r)) 0))
  (cond ((null r) nil)
        ((= 1 (logand 1 f)) 'hide)
        ((< (cdr (assoc 62 r)) 0) 'hide)
        ((= 4 (logand 4 f)) 'locked))
)
;;; "FOM, 도곽*" → ("FOM" "도곽*") (대문자, 앞뒤 공백 없앰)
(defun ed:FOJ:pats (pat / parts p i c)
  (setq parts nil p "" i 1)
  (while (<= i (strlen pat))
    (setq c (substr pat i 1) i (1+ i))
    (if (= c ",") (setq parts (cons p parts) p "") (setq p (strcat p c))))
  (vl-remove "" (mapcar '(lambda (x) (strcase (vl-string-trim " " x))) (reverse (cons p parts))))
)
;;; 숫자 → 눈금 g 로 반올림한 글자 (비교용 열쇠). "-0" 은 "0"
(defun ed:FOJ:num (x g / s)
  (setq s (rtos (/ x g) 2 0))
  (if (= s "-0") "0" s)
)
;;; 점 → "x,y,z" 열쇠
(defun ed:FOJ:pt (p g)
  (strcat (ed:FOJ:num (car p) g) "," (ed:FOJ:num (cadr p) g) "," (ed:FOJ:num (if (caddr p) (caddr p) 0.0) g))
)
;;; 핸들 a 가 b 보다 먼저 만든 객체인가 (16진 글자: 짧으면 먼저, 같은 길이면 글자순)
(defun ed:FOJ:older-p (a b)
  (if (= (strlen a) (strlen b)) (< a b) (< (strlen a) (strlen b)))
)
;;; 범위 ss (nil = 현재 공간 전체) 에서 종류 types 의 객체만
;;;  → (볼 객체 목록  제외 레이어라 뺀 수  꺼짐·동결·잠김이라 뺀 수)
(defun ed:FOJ:gather (ss types pats / out nsk nhd cache e d ly st c)
  (setq nsk 0 nhd 0)
  (if (null ss) (setq ss (ssget "_X" (list (cons 0 types) (cons 410 (ed:FOJ:space))))))
  (foreach e (ed:FOJ:ss-list ss)
    (setq d (entget e))
    (if (wcmatch (cdr (assoc 0 d)) types)
      (progn
        (setq ly (strcase (cdr (assoc 8 d))))
        (cond
          ((vl-some '(lambda (q) (wcmatch ly q)) pats) (setq nsk (1+ nsk)))
          (T
            (if (setq c (assoc ly cache))
              (setq st (cdr c))
              (setq st (ed:FOJ:lstate ly) cache (cons (cons ly st) cache)))
            (if st (setq nhd (1+ nhd)) (setq out (cons e out))))))))
  (list (reverse out) nsk nhd)
)
;;; items = ((열쇠 레이어 핸들 객체) …) → (A 목록  B 목록)
;;;  같은 열쇠(같은 모양) 묶음마다 가장 먼저 만든 것 하나만 남김
;;;  A = 같은 레이어에 또 있는 것, B = 레이어마다 하나씩 남긴 것 중 가장 먼저 만든 것을 뺀 나머지
(defun ed:FOJ:split (items / srt a b grp k r)
  (setq srt (vl-sort items '(lambda (x y) (if (= (car x) (car y)) (ed:FOJ:older-p (caddr x) (caddr y)) (< (car x) (car y))))))
  (while srt
    (setq k (caar srt) grp nil)
    (while (and srt (= (caar srt) k)) (setq grp (cons (car srt) grp) srt (cdr srt)))
    (if (cdr grp)
      (setq r (ed:FOJ:split1 (reverse grp)) a (append (car r) a) b (append (cadr r) b))))
  (list a b)
)
(defun ed:FOJ:split1 (grp / seen reps a)
  (foreach x grp
    (if (member (cadr x) seen)
      (setq a (cons (cadddr x) a))
      (setq seen (cons (cadr x) seen) reps (cons x reps))))
  (list a (mapcar 'cadddr (cdr (reverse reps))))
)
;;; 오차 설정값 → 숫자 (잘못된 값이면 0.1)
(defun ed:FOJ:tol (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "tol")))
  (if (and v (> v 0)) v 0.1)
)
(defun ed:FOJ:show (cfg / s)
  (setq s (ed:c1:cfg-get cfg "skip"))
  (strcat "오차 " (ed:c1:cfg-get cfg "tol") " · 제외 레이어 " (if (= (vl-string-trim " " s) "") "없음" s))
)
;;; 설정: 오차(T) · 제외 레이어(L). 바꾸면 바로 기억
(defun ed:FOJ:settings (id cfg / run k v s)
  (setq run T)
  (while run
    (initget "T L")
    (setq k (getkword (strcat "\n[" id " 설정 " (ed:FOJ:show cfg) "] [오차(T)/제외 레이어(L)] <끝>: ")))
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
(defun ed:FOJ:scope (id cfg / pre ss run k)
  (setq pre (ssget "_I"))
  (if pre
    (progn (sssetfirst nil nil) (list T pre cfg))
    (progn
      (setq run T)
      (while run
        (initget "A W S")
        (setq k (getkword (strcat "\n[" id " " (ed:FOJ:show cfg) "] 찾을 범위 [전체(A)/범위 선택(W)/설정(S)] <전체>: ")))
        (cond
          ((= k "S") (setq cfg (ed:FOJ:settings id cfg)))
          ((= k "W")
            (ed:c1:say "  → 범위를 선택하세요 (Enter = 돌아가기)")
            (if (setq ss (ssget)) (setq run nil)))
          (T (setq ss nil run nil))))
      (list T ss cfg)))
)
;;; 객체 목록 → 선택 세트 / nil
(defun ed:FOJ:ss (ens / s)
  (setq s (ssadd))
  (foreach e ens (if (entget e) (ssadd e s)))
  (if (> (sslength s) 0) s)
)
;;; 걸린 시간 (초) 글자
(defun ed:FOJ:secs (t0)
  (rtos (* 86400.0 (- (getvar "DATE") t0)) 2 1)
)

;;; ---------- A·B: 모양 열쇠 ----------
;;; 폴리선 꼭짓점 글자 목록 pts · 볼록 정도 bs(숫자) → "점/볼록;점/볼록;…"
(defun ed:FOJ:seq (pts bs / s)
  (setq s "")
  (while pts
    (setq s (strcat s (car pts) "/" (ed:FOJ:num (car bs) ed:FOJ:*atol*) ";") pts (cdr pts) bs (cdr bs)))
  s
)
;;; 닫힌 폴리선: 가장 작은 꼭짓점에서 시작하는 모든 경우 중 가장 작은 글자
(defun ed:FOJ:ring (pts bs / m n i best s)
  (setq m (car pts))
  (foreach p pts (if (< p m) (setq m p)))
  (setq n (length pts) i 0)
  (while (< i n)
    (if (= (car pts) m)
      (progn (setq s (ed:FOJ:seq pts bs)) (if (or (null best) (< s best)) (setq best s))))
    (setq pts (append (cdr pts) (list (car pts))) bs (append (cdr bs) (list (car bs))) i (1+ i)))
  best
)
;;; 폴리선 모양 열쇠 (방향·시작점 무관)
(defun ed:FOJ:pl-key (d g / pts bs f r)
  (foreach x d
    (cond ((= (car x) 10) (setq pts (cons (ed:FOJ:pt (list (cadr x) (caddr x)) g) pts) bs (cons 0.0 bs)))
          ((= (car x) 42) (setq bs (cons (cdr x) (cdr bs))))))
  (setq pts (reverse pts) bs (reverse bs))
  (if (= 1 (logand 1 (cdr (assoc 70 d))))
    (progn
      (setq f (ed:FOJ:ring pts bs)
            r (ed:FOJ:ring (reverse pts) (mapcar '- (reverse (cons (last bs) (reverse (cdr (reverse bs))))))))
      (strcat "c" (if (< r f) r f)))
    (progn
      (setq f (ed:FOJ:seq pts (reverse (cons 0.0 (cdr (reverse bs)))))
            r (ed:FOJ:seq (reverse pts) (append (mapcar '- (cdr (reverse bs))) '(0.0))))
      (strcat "o" (if (< r f) r f))))
)
;;; 객체 정보 d → 모양 열쇠 (레이어·색·선종류 제외)
(defun ed:FOJ:key (d g / ty n nk p1 p2 c r a)
  (setq ty (cdr (assoc 0 d)) n (cdr (assoc 210 d))
        nk (if n (strcat "|" (ed:FOJ:pt n ed:FOJ:*atol*)) ""))
  (cond
    ((= ty "LINE")
      (setq p1 (ed:FOJ:pt (cdr (assoc 10 d)) g) p2 (ed:FOJ:pt (cdr (assoc 11 d)) g))
      (strcat "L|" (if (< p1 p2) (strcat p1 "|" p2) (strcat p2 "|" p1))))
    ((= ty "CIRCLE")
      (strcat "C|" (ed:FOJ:pt (cdr (assoc 10 d)) g) "|" (ed:FOJ:num (cdr (assoc 40 d)) g) nk))
    ((= ty "ARC")
      (setq c (cdr (assoc 10 d)) r (cdr (assoc 40 d)))
      (strcat "A|" (ed:FOJ:pt c g) "|" (ed:FOJ:num r g) "|" (ed:FOJ:pt (polar c (cdr (assoc 50 d)) r) g)
              "|" (ed:FOJ:pt (polar c (cdr (assoc 51 d)) r) g) nk))
    ((= ty "POINT") (strcat "P|" (ed:FOJ:pt (cdr (assoc 10 d)) g)))
    ((= ty "LWPOLYLINE")
      (strcat "W|" (ed:FOJ:pl-key d g) "|" (ed:FOJ:num (cond ((cdr (assoc 38 d))) (0.0)) g) nk))
    ((= ty "TEXT")
      (setq a (cond ((cdr (assoc 50 d))) (0.0)))
      (strcat "T|" (ed:FOJ:pt (cdr (assoc 10 d)) g) "|" (ed:FOJ:pt (cond ((cdr (assoc 11 d))) ((cdr (assoc 10 d)))) g)
              "|" (ed:FOJ:num (cdr (assoc 40 d)) g) "|" (ed:FOJ:num a ed:FOJ:*atol*)
              "|" (strcase (cdr (assoc 7 d))) "|" (itoa (cond ((cdr (assoc 72 d))) (0)))
              "|" (itoa (cond ((cdr (assoc 73 d))) (0))) nk "|" (cdr (assoc 1 d))))
    ((= ty "MTEXT")
      (setq a "")
      (foreach x d (if (= (car x) 3) (setq a (strcat a (cdr x)))))
      (strcat "M|" (ed:FOJ:pt (cdr (assoc 10 d)) g) "|" (ed:FOJ:num (cdr (assoc 40 d)) g)
              "|" (ed:FOJ:num (cond ((cdr (assoc 50 d))) (0.0)) ed:FOJ:*atol*)
              "|" (if (assoc 11 d) (ed:FOJ:pt (cdr (assoc 11 d)) ed:FOJ:*atol*) "")
              "|" (itoa (cond ((cdr (assoc 71 d))) (0))) nk "|" a (cdr (assoc 1 d))))
    (T (strcat "?" (cdr (assoc 5 d)))))
)

;;; ---------- C: 얹힌 조각 ----------
(defun ed:FOJ:flat-p (n) (or (null n) (equal n '(0.0 0.0 1.0) 1e-9)))
;;; 곧은 구간 p→q 를 묶음 기록에 더함: (직선 열쇠  t1  t2  객체  선인가  번호)
;;;  직선 열쇠 = 방향각(0~π) · 원점에서의 수직 거리 · 높이. t = 방향으로 잰 위치
(defun ed:FOJ:seg+ (p q e line g out / x1 y1 z1 x2 y2 z2 a c s t1 t2)
  (setq x1 (car p) y1 (cadr p) z1 (cond ((caddr p)) (0.0))
        x2 (car q) y2 (cadr q) z2 (cond ((caddr q)) (0.0)))
  (if (and (<= (abs (- z1 z2)) g) (> (distance (list x1 y1) (list x2 y2)) g))
    (progn
      (setq a (atan (- y2 y1) (- x2 x1)))
      (if (< a 0) (setq a (+ a pi)))
      (if (>= a (- pi 1e-9)) (setq a 0.0))
      (setq c (cos a) s (sin a)
            t1 (+ (* x1 c) (* y1 s)) t2 (+ (* x2 c) (* y2 s)))
      (setq segn (1+ segn))   ; segn = ed:FOJ:segs 의 지역 변수 (구간 번호)
      (cons (list (strcat (ed:FOJ:num a ed:FOJ:*atol*) "|" (ed:FOJ:num (- (* y1 c) (* x1 s)) g) "|" (ed:FOJ:num z1 g))
                  (min t1 t2) (max t1 t2) e line segn)
            out))
    out)
)
;;; 객체 목록 → 곧은 구간 기록 목록 (선, 평면 폴리선의 곧은 구간)
(defun ed:FOJ:segs (ens g / out d ty z pts bs segn)
  (setq segn 0)
  (foreach e ens
    (setq d (entget e) ty (cdr (assoc 0 d)))
    (cond
      ((= ty "LINE") (setq out (ed:FOJ:seg+ (cdr (assoc 10 d)) (cdr (assoc 11 d)) e T g out)))
      ((and (= ty "LWPOLYLINE") (ed:FOJ:flat-p (cdr (assoc 210 d))))
        (setq z (cond ((cdr (assoc 38 d))) (0.0)) pts nil bs nil)
        (foreach x d
          (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x) z) pts) bs (cons 0.0 bs)))
                ((= (car x) 42) (setq bs (cons (cdr x) (cdr bs))))))
        (setq pts (reverse pts) bs (reverse bs))
        (if (= 1 (logand 1 (cdr (assoc 70 d)))) (setq pts (append pts (list (car pts)))))
        (while (cdr pts)
          (if (equal (car bs) 0.0 1e-9) (setq out (ed:FOJ:seg+ (car pts) (cadr pts) e nil g out)))
          (setq pts (cdr pts) bs (cdr bs))))))
  out
)
;;; 같은 직선 묶음에서 다른 구간 위에 통째로 올라앉은 선(LINE) 찾기 (skip = A·B 로 이미 고른 것)
;;;  → ((객체  끝점1  끝점2  같은묶음객체목록) …)
(defun ed:FOJ:onto (segs g skip / srt k grp out near d)
  (setq srt (vl-sort segs '(lambda (x y) (if (= (car x) (car y)) (< (nth 5 x) (nth 5 y)) (< (car x) (car y))))))
  (while srt
    (setq k (caar srt) grp nil)
    (while (and srt (= (caar srt) k)) (setq grp (cons (car srt) grp) srt (cdr srt)))
    (if (cdr grp)
      (progn
        (setq near nil)
        (foreach y grp (if (not (member (cadddr y) near)) (setq near (cons (cadddr y) near))))
        (foreach x grp
          (if (and (nth 4 x)
                   (vl-some '(lambda (y)
                               (and (not (eq (cadddr y) (cadddr x)))
                                    (<= (cadr y) (+ (cadr x) g))
                                    (>= (caddr y) (- (caddr x) g))
                                    (> (- (caddr y) (cadr y)) (+ (- (caddr x) (cadr x)) g))))
                            grp)
                   (not (member (cadddr x) skip)))
            (progn
              (setq d (entget (cadddr x)))
              (setq out (cons (list (cadddr x) (cdr (assoc 10 d)) (cdr (assoc 11 d)) near) out))))))))
  out
)
;;; 끝점·꼭짓점 (WCS) — 이어짐 판단용
(defun ed:FOJ:ends (e / d ty c r z out)
  (setq d (entget e) ty (cdr (assoc 0 d)))
  (cond
    ((= ty "LINE") (list (cdr (assoc 10 d)) (cdr (assoc 11 d))))
    ((= ty "ARC")
      (setq c (cdr (assoc 10 d)) r (cdr (assoc 40 d)))
      (list (trans (polar c (cdr (assoc 50 d)) r) e 0) (trans (polar c (cdr (assoc 51 d)) r) e 0)))
    ((= ty "LWPOLYLINE")
      (setq z (cond ((cdr (assoc 38 d))) (0.0)))
      (foreach x d (if (= (car x) 10) (setq out (cons (trans (list (cadr x) (caddr x) z) e 0) out))))
      out))
)
;;; 2D 눈금 열쇠 (반올림), 이웃 9칸
(defun ed:FOJ:k2 (v / s) (setq s (rtos v 2 0)) (if (= s "-0") "0" s))
(defun ed:FOJ:cell (p g) (strcat (ed:FOJ:num (car p) g) "," (ed:FOJ:num (cadr p) g)))
(defun ed:FOJ:cells9 (p g / rx ry out)
  (setq rx (atof (ed:FOJ:num (car p) g)) ry (atof (ed:FOJ:num (cadr p) g)))
  (foreach dx '(-1 0 1)
    (foreach dy '(-1 0 1)
      (setq out (cons (strcat (ed:FOJ:k2 (+ rx dx)) "," (ed:FOJ:k2 (+ ry dy))) out))))
  out
)
;;; 후보 중 끝이 같은 직선 밖의 다른 객체와 이어진 것 → 객체 목록
(defun ed:FOJ:linked (cands ens g / qs rs n k qg rg c hit)
  (setq n 0)
  (foreach c cands
    (foreach p (list (cadr c) (caddr c))
      (foreach k (ed:FOJ:cells9 p g) (setq n (1+ n) qs (cons (list k p c n) qs)))))
  (foreach e ens
    (foreach p (ed:FOJ:ends e) (setq n (1+ n) rs (cons (list (ed:FOJ:cell p g) p e n) rs))))
  (setq qs (vl-sort qs '(lambda (a b) (if (= (car a) (car b)) (< (cadddr a) (cadddr b)) (< (car a) (car b)))))
        rs (vl-sort rs '(lambda (a b) (if (= (car a) (car b)) (< (cadddr a) (cadddr b)) (< (car a) (car b))))))
  (while (and qs rs)
    (cond
      ((< (caar qs) (caar rs)) (setq qs (cdr qs)))
      ((< (caar rs) (caar qs)) (setq rs (cdr rs)))
      (T
        (setq k (caar qs) qg nil rg nil)
        (while (and qs (= (caar qs) k)) (setq qg (cons (car qs) qg) qs (cdr qs)))
        (while (and rs (= (caar rs) k)) (setq rg (cons (car rs) rg) rs (cdr rs)))
        (foreach q qg
          (setq c (caddr q))
          (if (not (member (car c) hit))
            (foreach r rg
              (if (and (not (member (caddr r) (cadddr c)))
                       (<= (distance (cadr q) (cadr r)) g))
                (setq hit (cons (car c) hit)))))))))
  hit
)

;;; ---------- 찾기 (엔진) ----------
;;; 객체 목록 ens, 오차 g → (A 목록  B 목록  C 목록)
(defun ed:FOJ:scan (ens g / items d ab skip cands hit)
  (foreach e ens
    (setq d (entget e))
    (setq items (cons (list (ed:FOJ:key d g) (strcase (cdr (assoc 8 d))) (cdr (assoc 5 d)) e) items)))
  (setq ab (ed:FOJ:split items) skip (append (car ab) (cadr ab)))
  (setq cands (ed:FOJ:onto (ed:FOJ:segs ens g) g skip))
  (setq hit (ed:FOJ:linked cands ens g))
  (list (car ab) (cadr ab) (vl-remove-if '(lambda (x) (member x hit)) (mapcar 'car cands)))
)

;;; ---------- 명령 ----------
(defun c:ED_FOJ (/ *error* st cfg sc g got res t0 a b c kw sel n)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_FOJ] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setq cfg (ed:c1:cfg-load "ED_FOJ" ed:FOJ:*defaults*))
  (setq sc (ed:FOJ:scope "ED_FOJ" cfg) cfg (caddr sc))
  (setq g (ed:FOJ:tol cfg) t0 (getvar "DATE"))
  (ed:c1:say "  겹친 객체를 찾는 중 …")
  (setq got (ed:FOJ:gather (cadr sc) ed:FOJ:*types* (ed:FOJ:pats (ed:c1:cfg-get cfg "skip"))))
  (setq res (ed:FOJ:scan (car got) g) a (car res) b (cadr res) c (caddr res))
  (ed:c1:say (strcat "[ED_FOJ] 본 객체 " (itoa (length (car got))) "개"
                     (if (> (cadr got) 0) (strcat " · 제외 레이어라 뺌 " (itoa (cadr got))) "")
                     (if (> (caddr got) 0) (strcat " · 꺼짐·동결·잠김이라 뺌 " (itoa (caddr got))) "")
                     " · " (ed:FOJ:secs t0) "초"))
  (ed:c1:say (strcat "  A 완전 중복 " (itoa (length a)) "개 · B 같은 모양 다른 레이어 " (itoa (length b))
                     "개 · C 다른 선 위에 얹힌 조각 " (itoa (length c)) "개"))
  (if (= 0 (+ (length a) (length b) (length c)))
    (ed:c1:say "  겹친 객체가 없습니다.")
    (progn
      (initget "A B C AB AC BC ABC X")
      (setq kw (getkword (strcat "\n[ED_FOJ] 선택할 묶음 [A/B/C/AB/ABC/선택 안 함(X)] <"
                                 (cond ((> (length a) 0) "A") ((> (length b) 0) "B") (T "C")) ">: ")))
      (if (null kw) (setq kw (cond ((> (length a) 0) "A") ((> (length b) 0) "B") (T "C"))))
      (if (/= kw "X")
        (progn
          (setq sel (ed:FOJ:ss (append (if (vl-string-search "A" kw) a)
                                       (if (vl-string-search "B" kw) b)
                                       (if (vl-string-search "C" kw) c))))
          (setq n (if sel (sslength sel) 0))
          (setq st (ed:c1:end st))
          (if sel (sssetfirst nil sel))
          (ed:c1:say (strcat "[ED_FOJ] " kw " 묶음 " (itoa n) "개를 선택해 두었습니다."
                             (if (> n 0) " 지우려면 Delete, 확인은 ZOOM 의 객체(O)로." "")))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 겹친 객체 찾기 로드 완료 - 명령: ED_FOJ")
(princ)
