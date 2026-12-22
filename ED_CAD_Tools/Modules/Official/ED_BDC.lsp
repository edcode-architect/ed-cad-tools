;;;@ID        ED_BDC
;;;@이름      경계 바깥 잘라 복사
;;;@분류      Modify
;;;@명령      ED_BDC
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.5 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.4 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.3 객체 하나 고르기를 entsel+ERRNO 로 — 빈 곳 클릭은 다시 묻고 Enter 만 메뉴·끝 (관리자 CAD 시험 2026-11-01)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 경계 안쪽을 복사해 바깥을 잘라 낸 사본을 만듭니다. 원본은 그대로입니다 (부분 상세도 등).
;;; 사용법 : ED_BDC → 경계 하나 선택 → 놓을 위치 (계속 …)  작업 전 빈 Enter = 사각 두 점(R)·설정
;;; 동작   : 경계 안·걸친 객체만 복사 → 사본에서 경계 밖을 지움 (경계 안·밖 지우기와 같은 방식)
;;;          걸친 문자·블록·해치·스플라인은 통째로 복사. 잠긴·꺼진·동결 레이어 객체는 복사하지 않음
;;; 놓기   : 위치 찍기(기본, 기준점 = 경계 왼쪽 아래, 미리보기) 또는 같은 자리. 블록으로 묶기 선택 (기본 끔)
;;; 기억   : 놓는 방식, 블록으로
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [명령 실행 공통 CMD]은 ED_BP·BT·HB·BW·BDC가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; [경계 공통 BD]은 ED_BDE·BDC가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:BDC: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_BDC — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 명령 실행 공통 (CMD — 그룹 4 묶음 1b, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BT·HB·BW·BDC)을 함께 고칩니다.

;;; CAD 명령 실행 → T / nil. command-s 를 vl-catch-all-apply 로 감싸 오류가 나도 멈추지 않음
;;; (LT 2027 사전 확인 시험 ED_MODPROBE 0.1.1: BREAK·BREAKATPOINT·DRAWORDER 동작 확인)
(defun ed:BDC:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; BREAK: 객체 e 를 월드 좌표 점 p1 ~ p2 사이에서 끊음 (p2 가 nil 이면 한 점) → T / nil
;;;  0.1.0~0.1.1 은 (BREAK e "_F" "_non" p1 "_non" p2) 로 넘겨 객체마다 "유효하지 않은 점"이
;;;  한 번씩 나왔음 (끊기는 됨, 관리자 CAD 시험 2026-10-31). 원인 토큰은 확정 못함
;;;  → AutoLISP 표준 방식: 객체를 (객체 첫점) 으로 넘기면 그 점이 첫 끊기점이 됨. "_F"·"_non" 을 쓰지 않음
;;;  → 점이 오스냅에 끌려가지 않게 명령 동안만 OSMODE 0, 끝나면 바로 되돌림
;;;  2026-11-01: 둘째 점이 없을 때 "@"(= LASTPOINT) 대신 첫 점을 다시 넘김 — getpoint 는 LASTPOINT 를
;;;  바꾸지 않아, 직전 명령의 마지막 점까지 엉뚱한 범위가 잘렸음 (자동 시험 LP-X1·BP-X2)
(defun ed:BDC:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:BDC:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans (if p2 p2 p1) 0 1))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:BDC:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; 끊을 수 있는 곡선인가: 선·호·열린 폴리선·스플라인·타원호 (원·닫힌 객체는 closed 로 따로)
;;;  → 'open / 'closed / nil
(defun ed:BDC:curve-kind (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((wcmatch tp "LINE,ARC") 'open)
    ((= tp "CIRCLE") 'closed)
    ((wcmatch tp "LWPOLYLINE,POLYLINE,SPLINE")
      (if (= 1 (logand 1 (cdr (assoc 70 ed)))) 'closed 'open))
    ((= tp "ELLIPSE")
      (if (equal (rem (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2.0 pi)) 0.0 1e-9) 'closed 'open)))
)

;;; 곡선 위 점 p 에서 앞뒤로 d 만큼 떨어진 두 점 (곡선 길이 기준) → (p1 p2) / nil
;;;  열린 곡선은 끝을 넘지 않게 자름. 닫힌 곡선은 시작점을 넘으면 한 바퀴 돌려 이어감
;;;  (2026-11-01: 닫힌 곡선도 끝에서 잘라 시작점 근처의 틈이 한쪽만 생겼음 — 자동 시험 BP-X1)
(defun ed:BDC:around (e p d / q dist len a b)
  (setq q (vlax-curve-getClosestPointTo e p)
        dist (vlax-curve-getDistAtPoint e q)
        len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))
  (if (and dist len)
    (progn
      (setq a (- dist d) b (+ dist d))
      (if (and (vlax-curve-isClosed e) (< (* 2.0 d) len))
        (progn
          (if (< a 0.0) (setq a (+ a len)))
          (if (> b len) (setq b (- b len))))
        (setq a (max 0.0 a) b (min len b)))
      (if (> (abs (- b a)) 1e-9)
        (list (vlax-curve-getPointAtDist e a) (vlax-curve-getPointAtDist e b)))))
)
;;; ---------- 명령 실행 공통 끝 ----------

;;; ---------- 경계 공통 (BD — 그룹 4 묶음 3, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BDE·BDC)을 함께 고칩니다.
;;; 경계 = 닫힌 폴리선·원·닫힌 타원·닫힌 스플라인 (평면 객체)
;;; 안·밖 판정: 경계를 점 목록(다각형)으로 바꿔 짝홀 규칙 (폴리선의 호 구간·원·타원은 잘게 나눔)
;;; 걸친 곡선: 경계와 만나는 점(IntersectWith, 사전 시험 P8)의 매개변수로 구간을 나누고, 구간 가운데 점으로
;;;           안·밖을 가려 남길 구간만 원래 객체를 본떠 새로 만듦 (0.1.1 — BREAK 쓰지 않음). 경계 위 구간은 남김

;;; 같은 점·경계 위로 보는 거리 (도면 단위)
(setq ed:BDC:*tol* 1e-4)
;;; 폴리선 호 구간을 나누는 수, 원·타원·스플라인 경계를 나누는 수
(setq ed:BDC:*arc-div* 32)
(setq ed:BDC:*curve-div* 360)

(defun ed:BDC:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:BDC:p2 (p) (list (car p) (cadr p)))
(defun ed:BDC:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:BDC:ss (lst / s e)
  (setq s (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e s)))
  s
)

;;; 지금 작업 공간 이름 (배치의 뷰포트 안에서 모형 공간 작업 중이면 Model)
(defun ed:BDC:space ()
  (if (and (= (getvar "TILEMODE") 0) (> (getvar "CVPORT") 1)) "Model" (getvar "CTAB"))
)

;;; 꺼지거나 동결된 레이어의 객체인가 (보이지 않는 객체는 지우지 않음)
(defun ed:BDC:hidden-p (e / tb)
  (setq tb (tblsearch "LAYER" (cdr (assoc 8 (entget e)))))
  (and tb (or (/= 0 (logand 1 (cdr (assoc 70 tb)))) (< (cdr (assoc 62 tb)) 0)))
)

;;; 경계로 쓸 수 있는가: 닫힌 평면 곡선
(defun ed:BDC:bnd-ok (e / ed tp z r)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) z (cdr (assoc 210 ed)))
  (setq r (vl-catch-all-apply 'vlax-curve-isClosed (list e)))
  (and (wcmatch tp "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE")
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (/= tp "POLYLINE") (= 0 (logand 88 (cdr (assoc 70 ed)))))
       (not (vl-catch-all-error-p r)) r)
)

(defun ed:BDC:mid2 (a b) (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)))

;;; 경계 → 점 목록 (월드 2D). 폴리선은 곧은 구간은 꼭짓점만, 호 구간은 잘게 나눔
(defun ed:BDC:bnd-pts (e / tp en i k out len a b m)
  (setq tp (cdr (assoc 0 (entget e))))
  (if (wcmatch tp "LWPOLYLINE,POLYLINE")
    (progn
      (setq en (fix (+ 0.5 (vlax-curve-getEndParam e))) i 0)
      (while (< i en)
        (setq a (vlax-curve-getPointAtParam e i)
              b (vlax-curve-getPointAtParam e (+ i 1.0))
              m (vlax-curve-getPointAtParam e (+ i 0.5)))
        (if (and a b m (> (distance (ed:BDC:p2 m) (ed:BDC:mid2 a b)) ed:BDC:*tol*))
          (progn
            (setq k 0)
            (repeat ed:BDC:*arc-div*
              (setq out (cons (ed:BDC:p2 (vlax-curve-getPointAtParam e (+ i (/ (float k) ed:BDC:*arc-div*)))) out)
                    k (1+ k))))
          (if a (setq out (cons (ed:BDC:p2 a) out))))
        (setq i (1+ i))))
    (progn
      (setq len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)) k 0)
      (repeat ed:BDC:*curve-div*
        (setq out (cons (ed:BDC:p2 (vlax-curve-getPointAtDist e (* len (/ (float k) ed:BDC:*curve-div*)))) out)
              k (1+ k)))))
  (reverse out)
)

;;; 점 목록의 외곽 사각 (minx miny maxx maxy)
(defun ed:BDC:pbox (pts / p x0 y0 x1 y1)
  (setq x0 (car (car pts)) y0 (cadr (car pts)) x1 x0 y1 y0)
  (foreach p pts
    (setq x0 (min x0 (car p)) y0 (min y0 (cadr p)) x1 (max x1 (car p)) y1 (max y1 (cadr p))))
  (list x0 y0 x1 y1)
)

;;; 경계 정보 B = (경계객체 점목록 외곽사각)
(defun ed:BDC:bnd-info (e / pts)
  (setq pts (ed:BDC:bnd-pts e))
  (if (>= (length pts) 3) (list e pts (ed:BDC:pbox pts)))
)

;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:BDC:in-poly (p pts / x y a b in)
  (setq x (car p) y (cadr p) a (last pts) in nil)
  (foreach b pts
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq a b))
  in
)

;;; 사각 두 개가 겹치는가
(defun ed:BDC:box-over (a b)
  (and (<= (car a) (caddr b)) (<= (car b) (caddr a))
       (<= (cadr a) (cadddr b)) (<= (cadr b) (cadddr a)))
)
(defun ed:BDC:pt-in-box (p bx)
  (and (<= (car bx) (car p) (caddr bx)) (<= (cadr bx) (cadr p) (cadddr bx)))
)

;;; 객체의 외곽 사각 (월드) → (minx miny maxx maxy) / nil (무한선 등)
(defun ed:BDC:bbox (e / o mn mx r)
  (setq o (ed:BDC:obj e))
  (if o (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx))))
  (if (and o mn mx (not (vl-catch-all-error-p r)))
    (progn
      (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
      (list (car mn) (cadr mn) (car mx) (cadr mx))))
)

;;; 외곽 사각 bx 를 경계와 비교 → 'in (모두 안) / 'out (모두 밖) / 'cross (걸침)
;;;  경계 선이 사각의 변과 만나거나 경계 꼭짓점이 사각 안에 있으면 걸침 (오목한 경계도 안전하게)
(defun ed:BDC:box-class (bx bi / poly cs n a b hit c)
  (if (not (ed:BDC:box-over bx (caddr bi)))
    'out
    (progn
      (setq poly (cadr bi)
            cs (list (list (car bx) (cadr bx)) (list (caddr bx) (cadr bx))
                     (list (caddr bx) (cadddr bx)) (list (car bx) (cadddr bx)))
            n 0 a (last poly) hit nil)
      (foreach c cs (if (ed:BDC:in-poly c poly) (setq n (1+ n))))
      (foreach b poly
        (if (and (not hit)
                 (or (ed:BDC:pt-in-box b bx)
                     (inters a b (nth 0 cs) (nth 1 cs) T) (inters a b (nth 1 cs) (nth 2 cs) T)
                     (inters a b (nth 2 cs) (nth 3 cs) T) (inters a b (nth 3 cs) (nth 0 cs) T)))
          (setq hit T))
        (setq a b))
      (cond (hit 'cross) ((= n 4) 'in) ((= n 0) 'out) (T 'cross))))
)

;;; 경계와 비교할 객체들 → ((객체 . 분류) …) 와 다룰 수 없는 객체 수
(defun ed:BDC:classify (lst bi / e bx out bad)
  (setq bad 0)
  (foreach e lst
    (if (setq bx (ed:BDC:bbox e))
      (setq out (cons (cons e (ed:BDC:box-class bx bi)) out))
      (setq bad (1+ bad))))
  (list (reverse out) bad)
)

;;; 지금 공간의 객체 (경계·뷰포트 제외) → (보통목록 잠김목록 숨김목록)
(defun ed:BDC:gather (bnd / ss i e tp lst lk hd)
  (setq ss (ssget "_X" (list (cons 410 (ed:BDC:space)))) i 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i) tp (cdr (assoc 0 (entget e))))
      (cond ((eq e bnd))
            ((= tp "VIEWPORT"))
            ((ed:c1:locked-p e) (setq lk (cons e lk)))
            ((ed:BDC:hidden-p e) (setq hd (cons e hd)))
            (T (setq lst (cons e lst))))))
  (list lst lk hd)
)

;;; 분류 목록 중 이번 작업에 걸리는 것만 (안쪽 지우기 = 안·걸침 / 바깥 지우기 = 밖·걸침)
(defun ed:BDC:relevant (items side)
  (vl-remove-if '(lambda (x) (eq (cdr x) (if (eq side 'in) 'out 'in))) items)
)

;;; 가까운 점들을 하나로
(defun ed:BDC:uniq (pts / p out)
  (foreach p pts
    (if (not (vl-some '(lambda (q) (< (distance p q) ed:BDC:*tol*)) out))
      (setq out (cons p out))))
  (reverse out)
)

;;; 객체 e 와 경계가 만나는 점 (월드) 목록 — 연장 없음
(defun ed:BDC:xpts (e bnd / r out)
  (setq r (vl-catch-all-apply 'vlax-invoke (list (ed:BDC:obj e) 'IntersectWith (ed:BDC:obj bnd) 0)))
  (if (and r (not (vl-catch-all-error-p r)))
    (while r
      (setq out (cons (list (car r) (cadr r) (caddr r)) out) r (cdddr r))))
  (ed:BDC:uniq out)
)

;;; ---- 걸친 곡선 자르기 (0.1.1) ----
;;; 0.1.0 은 BREAK 한 점(@)으로 조각냈으나, BREAK 는 넘긴 점으로 객체를 다시 골라
;;; 같은 자리에 겹친 객체(BDC 의 사본과 원본)에서는 다른 객체를 끊었음 (관리자 CAD 시험 BDC-1, 2026-11-01)
;;; → 0.1.1: 경계와 만나는 점의 매개변수로 구간을 나누고, 남길 구간만 원래 객체를 본떠 새로 만든 뒤 원래 객체를 지움
;;;   대상: 선·호·원·경량 폴리선(열림·닫힘)·타원(호 포함). 스플라인·옛 폴리선은 자르지 않음 (걸친 문자처럼)

;;; 자를 수 있는 곡선인가 (평면 객체만)
(defun ed:BDC:cuttable-p (e / ed z)
  (setq ed (entget e) z (cdr (assoc 210 ed)))
  (and (wcmatch (cdr (assoc 0 ed)) "LINE,ARC,CIRCLE,LWPOLYLINE,ELLIPSE")
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9)))
)

;;; 매개변수 목록 ps(오름차순, 중복 없음)로 구간 나누기 → ((a b) …) / nil (자를 것 없음)
;;;  s0·s1 = 시작·끝 매개변수, closed = 닫힌 곡선 (마지막 구간은 끝을 넘어 처음으로 이어짐)
(defun ed:BDC:intervals (ps s0 s1 closed / tol in out pr x)
  (setq tol 1e-7)
  (if closed
    (if (>= (length ps) 2)
      (progn
        (setq pr (car ps))
        (foreach x (cdr ps) (setq out (cons (list pr x) out) pr x))
        (reverse (cons (list pr (+ (car ps) (- s1 s0))) out))))
    (progn
      (setq in (vl-remove-if-not '(lambda (x) (and (> x (+ s0 tol)) (< x (- s1 tol)))) ps))
      (if in
        (progn
          (setq pr s0)
          (foreach x (append in (list s1)) (setq out (cons (list pr x) out) pr x))
          (reverse out)))))
)

;;; 구간 목록 + 남김 여부 → 남길 구간 (이어진 것은 하나로). keeps = (T nil …), 닫힌 곡선은 per = 한 바퀴
(defun ed:BDC:keep-runs (ivs keeps closed per / items j i x out cur)
  (setq i 0)
  (foreach x ivs (setq items (cons (list (car x) (cadr x) (nth i keeps)) items) i (1+ i)))
  (setq items (reverse items))
  ;; 닫힌 곡선: 지울 구간 바로 다음부터 시작하도록 돌림 (처음·끝 구간이 이어져 있으므로)
  (if (and closed (setq j (vl-position nil keeps)))
    (setq items (append (ed:BDC:drop items (1+ j))
                        (mapcar '(lambda (x) (list (+ (car x) per) (+ (cadr x) per) (caddr x))) (ed:BDC:take items (1+ j))))))
  (foreach x items
    (cond ((not (caddr x)) (if cur (setq out (cons cur out))) (setq cur nil))
          ((and cur (equal (cadr cur) (car x) 1e-9)) (setq cur (list (car cur) (cadr x))))
          (T (if cur (setq out (cons cur out))) (setq cur (list (car x) (cadr x))))))
  (if cur (setq out (cons cur out)))
  (reverse out)
)
(defun ed:BDC:take (l n / out) (repeat n (setq out (cons (car l) out) l (cdr l))) (reverse out))
(defun ed:BDC:drop (l n) (repeat n (setq l (cdr l))) l)

;;; 각도를 0 ~ 2π 로
(defun ed:BDC:norm (a)
  (while (< a 0.0) (setq a (+ a (* 2.0 pi))))
  (while (>= a (* 2.0 pi)) (setq a (- a (* 2.0 pi))))
  a
)
(defun ed:BDC:tan (x) (/ (sin x) (cos x)))

;;; 볼록 b 인 폴리선 구간 p1→p2 의 호 중심
(defun ed:BDC:arc-center (p1 p2 b / th)
  (setq th (* 4.0 (atan b)))
  (polar p1 (+ (angle p1 p2) (/ pi 2.0) (- (/ th 2.0))) (/ (distance p1 p2) (* 2.0 (sin (/ th 2.0)))))
)

;;; 원래 볼록 b 인 구간의 일부 pu→pv 의 볼록 값 (중심 c 기준, 같은 방향)
(defun ed:BDC:sub-bulge (b c pu pv / d)
  (if (equal b 0.0 1e-12)
    0.0
    (progn
      (setq d (if (> b 0.0) (ed:BDC:norm (- (angle c pv) (angle c pu))) (ed:BDC:norm (- (angle c pu) (angle c pv)))))
      (* (if (> b 0.0) 1.0 -1.0) (ed:BDC:tan (/ d 4.0)))))
)

;;; 원래 객체의 특성 (레이어·선종류·색·선가중치·선종류 축척·트루컬러·투명도·두께·도면 공간)
(defun ed:BDC:props (ed)
  (vl-remove-if-not '(lambda (x) (member (car x) '(8 6 62 370 48 420 440 39 67))) ed)
)

;;; 곡선 위 매개변수 u 의 점 (닫힌 곡선은 한 바퀴를 넘으면 처음으로)
(defun ed:BDC:pt-at (e u per)
  (if (and per (> u (+ (vlax-curve-getEndParam e) 1e-9))) (setq u (- u per)))
  (vlax-curve-getPointAtParam e u)
)

;;; 경량 폴리선의 매개변수 a~b 구간 → 새 폴리선
(defun ed:BDC:lw-piece (e ed a b per / vs bs n x us u v k s p0 p1 c out pts)
  (foreach x ed
    (cond ((= (car x) 10) (setq vs (cons (list (cadr x) (caddr x)) vs) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (setq vs (reverse vs) bs (reverse bs) n (length vs))
  ;; 나눔 매개변수: a, 사이의 정수(정점), b
  (setq us (list a) k (1+ (fix (+ a 1e-9))))
  (while (< k (- b 1e-9)) (setq us (cons (float k) us) k (1+ k)))
  (setq us (reverse (cons b us)))
  (setq pts (mapcar '(lambda (u) (ed:BDC:p2 (ed:BDC:pt-at e u per))) us))
  (setq u us p0 pts)
  (while (cdr u)
    (setq s (rem (fix (+ (car u) 1e-9)) n)
          p1 (cadr p0))
    (setq c (if (equal (nth s bs) 0.0 1e-12) nil
              (ed:BDC:arc-center (nth s vs) (nth (rem (1+ s) n) vs) (nth s bs))))
    (setq out (cons (cons (car p0) (if c (ed:BDC:sub-bulge (nth s bs) c (car p0) p1) 0.0)) out))
    (setq u (cdr u) p0 (cdr p0)))
  (setq out (reverse (cons (cons (last pts) 0.0) out)))
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity")) (ed:BDC:props ed)
                    (list '(100 . "AcDbPolyline") (cons 90 (length out)) (cons 70 (logand 128 (cdr (assoc 70 ed)))))
                    (if (assoc 43 ed) (list (assoc 43 ed)))
                    (if (assoc 38 ed) (list (assoc 38 ed)))
                    (apply 'append (mapcar '(lambda (x) (list (list 10 (car (car x)) (cadr (car x))) (cons 42 (cdr x)))) out))
                    (if (assoc 210 ed) (list (assoc 210 ed)))))
)

;;; 매개변수 a~b 구간 → 원래 객체를 본뜬 새 객체 / nil
(defun ed:BDC:piece (e a b per / ed tp pa pb c)
  (setq ed (entget e) tp (cdr (assoc 0 ed))
        pa (ed:BDC:pt-at e a per) pb (ed:BDC:pt-at e b per))
  (cond
    ((= tp "LINE")
      (entmakex (append (list '(0 . "LINE")) (ed:BDC:props ed) (list (cons 10 pa) (cons 11 pb)))))
    ((wcmatch tp "ARC,CIRCLE")
      (setq c (cdr (assoc 10 ed)))
      (entmakex (append (list '(0 . "ARC")) (ed:BDC:props ed)
                        (list (cons 10 c) (assoc 40 ed) (cons 50 (angle c pa)) (cons 51 (angle c pb))))))
    ((= tp "ELLIPSE")
      (entmakex (append (list '(0 . "ELLIPSE") '(100 . "AcDbEntity")) (ed:BDC:props ed)
                        (list '(100 . "AcDbEllipse") (assoc 10 ed) (assoc 11 ed) (assoc 40 ed)
                              (cons 41 (ed:BDC:norm a)) (cons 42 (ed:BDC:norm b)))
                        (if (assoc 210 ed) (list (assoc 210 ed))))))
    ((= tp "LWPOLYLINE") (ed:BDC:lw-piece e ed a b per)))
)

;;; 구간 가운데 점의 안·밖 → 'in / 'out / 'on
(defun ed:BDC:pt-side (p bi / q)
  (setq q (vlax-curve-getClosestPointTo (car bi) p))
  (cond ((< (distance (ed:BDC:p2 p) (ed:BDC:p2 q)) ed:BDC:*tol*) 'on)
        ((ed:BDC:in-poly (ed:BDC:p2 p) (cadr bi)) 'in)
        (T 'out))
)

;;; 곡선 e 전체의 가운데 점으로 경계 안·밖 → 'in / 'out / 'on (경계 위)
(defun ed:BDC:curve-side (e bi / len m)
  (setq len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e))
        m (if len (vlax-curve-getPointAtDist e (/ len 2.0))))
  (if m (ed:BDC:pt-side m bi) 'on)
)

;;; 걸친 곡선 e 를 경계로 잘라 side 쪽을 없앰
;;;  → ('whole 남음여부) 자를 것 없음 / ('cut 새조각목록) 잘라 새로 만들고 원래 객체 지움 / ('fail) 못 자름
(defun ed:BDC:cut (e bi side / s0 s1 closed per ps ivs keeps runs new ok r x)
  (setq s0 (vlax-curve-getStartParam e) s1 (vlax-curve-getEndParam e)
        closed (vlax-curve-isClosed e) per (if closed (- s1 s0)))
  (setq ps (vl-remove-if 'null (mapcar '(lambda (x) (vlax-curve-getParamAtPoint e (vlax-curve-getClosestPointTo e x)))
                                        (ed:BDC:xpts e (car bi))))
        ps (vl-sort ps '<))
  (setq ivs (ed:BDC:intervals (ed:BDC:uniq-n ps) s0 s1 closed))
  (if (null ivs)
    (list 'whole (not (eq (ed:BDC:curve-side e bi) side)))
    (progn
      (setq keeps (mapcar '(lambda (x) (not (eq (ed:BDC:pt-side (ed:BDC:pt-at e (/ (+ (car x) (cadr x)) 2.0) per) bi) side))) ivs))
      (cond
        ((not (member nil keeps)) (list 'whole T))
        ((not (member T keeps)) (list 'whole nil))
        (T
          (setq runs (ed:BDC:keep-runs ivs keeps closed per) ok T)
          (foreach x runs
            (if ok (if (setq r (ed:BDC:piece e (car x) (cadr x) per)) (setq new (cons r new)) (setq ok nil))))
          (if ok
            (progn (entdel e) (list 'cut (reverse new)))
            (progn (foreach x new (entdel x)) (list 'fail)))))))
)
(defun ed:BDC:uniq-n (ps / out x)
  (foreach x ps (if (not (and out (equal x (car out) 1e-9))) (setq out (cons x out))))
  (reverse out)
)

;;; 분류 목록을 경계 기준으로 정리
;;;  side : 'in = 안쪽을 지움 / 'out = 바깥을 지움
;;;  xdel : T 면 경계에 걸친 문자·블록·해치 등(자를 수 없는 객체)도 지움
;;;  → (지운객체수 자른곡선수 걸쳐남긴수 남은객체목록)
(defun ed:BDC:erase (items bi side xdel / x e cls r dl ct kp left)
  (setq dl 0 ct 0 kp 0)
  (foreach x items
    (setq e (car x) cls (cdr x))
    (cond
      ((eq cls side) (entdel e) (setq dl (1+ dl)))
      ((not (eq cls 'cross)) (setq left (cons e left)))
      ((and (ed:BDC:cuttable-p e) (not (eq (car (setq r (ed:BDC:cut e bi side))) 'fail)))
        (cond ((eq (car r) 'cut) (setq ct (1+ ct) left (append (cadr r) left)))
              ((cadr r) (setq left (cons e left)))
              (T (entdel e) (setq dl (1+ dl)))))
      (xdel (entdel e) (setq dl (1+ dl)))
      (T (setq kp (1+ kp) left (cons e left)))))
  (list dl ct kp (vl-remove-if-not 'entget left))
)
;;; ---------- 경계 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   place : pick = 복사본을 놓을 위치를 찍음 (기본) / same = 원본과 같은 자리
;;;   blk   : 1 = 복사본을 블록 하나로 묶어 넣음 / 0 = 낱개 객체 (기본)
(setq ed:BDC:*defaults* '(("place" . "pick") ("blk" . "0")))
(setq ed:BDC:*bfilter* '((0 . "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE")))
;;; 블록 이름 앞부분 (뒤에 001, 002 … 비어 있는 번호)
(setq ed:BDC:*blk-prefix* "ED_BDC_")

(defun ed:BDC:place-txt (cfg)
  (strcat (if (= (ed:c1:cfg-get cfg "place") "same") "같은 자리" "위치 찍기")
          (if (ed:BDC:yes-p cfg "blk") " · 블록으로" " · 낱개 객체"))
)

;;; 두 점 사각 → 임시 경계 폴리선 (월드)
(defun ed:BDC:rect (p1 p2 / a b)
  (setq a (trans p1 1 0) b (trans p2 1 0))
  (entmakex (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (getvar "CLAYER"))
                  '(100 . "AcDbPolyline") '(90 . 4) '(70 . 1)
                  (list 10 (car a) (cadr a)) (list 10 (car b) (cadr a))
                  (list 10 (car b) (cadr b)) (list 10 (car a) (cadr b))))
)

;;; 비어 있는 블록 이름
(defun ed:BDC:blk-name (/ i nm)
  (setq i 1 nm (strcat ed:BDC:*blk-prefix* "001"))
  (while (tblsearch "BLOCK" nm)
    (setq i (1+ i)
          nm (strcat ed:BDC:*blk-prefix* (substr (itoa (+ 1000 i)) 2))))
  nm
)

;;; 경계 안쪽 객체를 복사해 바깥을 잘라 냄 → (복사본목록 자른수 걸쳐남긴수 잠김수 숨김수 다룰수없음) / nil
(defun ed:BDC:cut-copy (bnd / bi g cls items x e o c copies r lk hd)
  (setq bi (ed:BDC:bnd-info bnd))
  (if bi
    (progn
      (setq g (ed:BDC:gather bnd)
            cls (ed:BDC:classify (car g) bi)
            items (ed:BDC:relevant (car cls) 'in)
            lk (length (ed:BDC:relevant (car (ed:BDC:classify (cadr g) bi)) 'in))
            hd (length (ed:BDC:relevant (car (ed:BDC:classify (caddr g) bi)) 'in)))
      ;; 경계 안·걸침 객체만 복사 (원본은 건드리지 않음). 복사본에 분류를 그대로 붙임
      ;; 0.1.0 은 여기서 'out 을 넘겨 경계 밖·걸침 객체를 복사하고 안의 객체를 빠뜨렸음 (CAD 시험 BDC-1)
      (foreach x items
        (setq o (ed:BDC:obj (car x))
              c (if o (vl-catch-all-apply 'vla-Copy (list o))))
        (if (and c (not (vl-catch-all-error-p c)))
          (setq copies (cons (cons (vlax-vla-object->ename c) (cdr x)) copies))))
      ;; 복사본의 바깥 지우기 (걸친 문자·블록·해치는 그대로)
      (setq r (ed:BDC:erase (reverse copies) bi 'out nil))
      (list (nth 3 r) (cadr r) (caddr r) lk hd (cadr cls))))
)

;;; 결과를 옮김: 기준점(경계 왼쪽 아래)에서 찍은 위치로. CAD MOVE 미리보기 사용 (ED_RCP 와 같은 방식)
;;;  → 놓은 점 (사용자 좌표) / nil (같은 자리)
(defun ed:BDC:move (lst base / dest)
  (ed:c1:say "  놓을 위치 지정 — 기준점은 경계 왼쪽 아래, 미리보기를 보며 찍으세요. (Enter = 같은 자리)")
  (command "_.MOVE" (ed:BDC:ss lst) "" "_non" base pause)
  (while (> (getvar "CMDACTIVE") 0) (command ""))
  (setq dest (getvar "LASTPOINT"))
  ;; 위치에서 Enter 를 누르면 CAD 는 기준점 좌표를 이동량으로 써서 엉뚱한 곳으로 옮김 → 되돌림
  (if (equal dest base 1e-9)
    (progn
      (command "_.MOVE" (ed:BDC:ss lst) "" "_non" base "_non" '(0.0 0.0 0.0))
      (ed:c1:say "  → 위치를 찍지 않아 같은 자리에 두었습니다.")
      nil)
    dest)
)

;;; 결과를 블록 하나로: -BLOCK 으로 정의한 뒤 같은 자리에 삽입 → 블록 이름 / nil
(defun ed:BDC:make-block (lst base / nm os ref doc spc)
  (setq nm (ed:BDC:blk-name) os (getvar "OSMODE")
        doc (vla-get-ActiveDocument (vlax-get-acad-object))
        spc (if (= (ed:BDC:space) "Model") (vla-get-ModelSpace doc) (vla-get-PaperSpace doc)))
  (setvar "OSMODE" 0)
  (ed:BDC:cmd (list "_.-BLOCK" nm base (ed:BDC:ss lst) ""))
  (setvar "OSMODE" os)
  (if (tblsearch "BLOCK" nm)
    (progn
      ;; 정의할 때 원래 객체가 남는 CAD 설정이면 지운 뒤 삽입 (화면은 같음)
      (foreach e lst (if (entget e) (entdel e)))
      (setq ref (vl-catch-all-apply 'vla-InsertBlock
                  (list spc (vlax-3d-point (trans base 1 0)) nm 1.0 1.0 1.0 0.0)))
      (if (vl-catch-all-error-p ref)
        (progn (ed:c1:say (strcat "  → 블록 [" nm "] 은 정의했으나 삽입하지 못했습니다. CAD INSERT 로 넣으세요.")) nil)
        nm)))
)

;;; ---------- 객체 하나 고르기 공통 (PK — 그룹 4, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BDE·BDC·OM·OL)을 함께 고칩니다.
;;; 객체 하나 고르기 → 객체 / nil (Enter)
;;;  빈 곳 클릭(ERRNO 7)이나 이 명령이 다루지 않는 종류의 객체는 다시 묻고, Enter 일 때만 nil
;;;  (ssget "_:S") 는 빈 곳 클릭과 Enter 를 구분하지 못해, 헛클릭에 설정 메뉴로 넘어가거나 명령이
;;;  끝났음 (관리자 CAD 시험 2026-11-01). ERRNO 방식은 ED_LCX 에서 LT 2027 동작 확인
(defun ed:BDC:pick1 (msg types / s e done)
  (while (not done)
    (setvar "ERRNO" 0)
    (setq s (entsel msg))
    (cond
      (s
        (setq e (car s))
        (if (wcmatch (cdr (assoc 0 (entget e))) types)
          (setq done T)
          (progn (setq e nil) (ed:c1:say "  → 이 명령에서 다룰 수 없는 종류의 객체입니다. 다시 선택하세요."))))
      ((= (getvar "ERRNO") 7) nil)
      (T (setq done T e nil))))
  e
)
;;; ---------- 객체 하나 고르기 공통 끝 ----------

;;; ---------- 명령 ----------
(defun c:ED_BDC (/ *error* st cfg run ss bnd tmp kw p1 p2 r base dest nm done skip worked bi)
  (defun *error* (msg)
    (if (and tmp (entget tmp)) (entdel tmp))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_BDC] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_BDC" ed:BDC:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil done 0 skip 0)
  (while run
    (setq bnd nil tmp nil)
    (ed:c1:say (strcat "[ED_BDC] 경계 바깥 잘라 복사 — " (ed:BDC:place-txt cfg)
                       " — 경계(닫힌 폴리선·원·타원) 하나 선택 (빈 상태 Enter = "
                       (if worked "끝" "사각 두 점·설정·종료 메뉴") ")"))
    (setq ss (ed:BDC:pick1 "\n경계 선택: " (cdr (assoc 0 ed:BDC:*bfilter*))))
    (cond
      (ss (setq bnd ss))
      (worked (setq run nil))
      (T
        (initget "R P B X")
        (setq kw (getkword (strcat "\n[사각 두 점(R)/놓는 방식 바꾸기(P)/블록으로 " (if (ed:BDC:yes-p cfg "blk") "끄기" "켜기")
                                   "(B)/종료(X)] <종료>: ")))
        (cond
          ((= kw "R")
            (if (and (setq p1 (getpoint "\n사각 첫 구석 지정: "))
                     (setq p2 (getcorner p1 "\n반대 구석 지정: ")))
              (setq tmp (ed:BDC:rect p1 p2) bnd tmp)))
          ((= kw "P")
            (setq cfg (ed:c1:cfg-set cfg "place" (if (= (ed:c1:cfg-get cfg "place") "same") "pick" "same")))
            (ed:c1:cfg-save "ED_BDC" cfg))
          ((= kw "B")
            (setq cfg (ed:c1:cfg-set cfg "blk" (if (ed:BDC:yes-p cfg "blk") "0" "1")))
            (ed:c1:cfg-save "ED_BDC" cfg))
          (T (setq run nil)))))
    (cond
      ((null bnd))
      ((not (ed:BDC:bnd-ok bnd))
        (ed:c1:say "  → 닫힌 평면 곡선(닫힌 폴리선·원·타원·닫힌 스플라인)만 경계로 쓸 수 있습니다."))
      ((null (setq r (ed:BDC:cut-copy bnd)))
        (ed:c1:say "  → 경계 모양을 읽지 못했습니다."))
      ((null (car r))
        (ed:c1:say "  → 경계 안에 복사할 객체가 없습니다."))
      (T
        (setq bi (ed:BDC:pbox (ed:BDC:bnd-pts bnd))
              base (trans (list (car bi) (cadr bi) 0.0) 0 1)
              worked T done (+ done (length (car r))) skip (+ skip (nth 3 r)))
        (ed:c1:say (strcat "  → 복사 " (itoa (length (car r))) " · 경계에서 자른 선 " (itoa (cadr r))
                           (if (> (caddr r) 0) (strcat " · 경계에 걸친 문자·블록·해치 등은 통째로 " (itoa (caddr r))) "")
                           (if (> (nth 3 r) 0) (strcat " · 잠긴 레이어(복사 안 함) " (itoa (nth 3 r))) "")
                           (if (> (nth 4 r) 0) (strcat " · 꺼지거나 동결된 레이어(복사 안 함) " (itoa (nth 4 r))) "")))
        ;; 임시 사각은 놓기 전에 지움 (복사본과 섞이지 않게)
        (if (and tmp (entget tmp)) (entdel tmp))
        (setq tmp nil dest nil)
        (if (/= (ed:c1:cfg-get cfg "place") "same") (setq dest (ed:BDC:move (car r) base)))
        (if (ed:BDC:yes-p cfg "blk")
          (if (setq nm (ed:BDC:make-block (car r) (if dest dest base)))
            (ed:c1:say (strcat "  → 블록 [" nm "] 으로 넣었습니다."))
            (if (vl-some 'entget (car r)) (ed:c1:say "  → 블록을 만들지 못해 낱개 객체로 두었습니다."))))))
    (if (and tmp (entget tmp)) (entdel tmp)))
  (if worked (ed:c1:report "ED_BDC" done skip 0))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 경계 바깥 잘라 복사 로드 완료 — 명령: ED_BDC")
(princ)
