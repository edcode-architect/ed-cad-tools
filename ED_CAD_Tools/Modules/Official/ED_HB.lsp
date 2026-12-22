;;;@ID        ED_HB
;;;@이름      해치 뒤로
;;;@분류      Modify
;;;@명령      ED_HB
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.5 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.4 명령 실행 공통(CMD) 블록을 BP·BT·BW·BDC 와 같게 - 빠져 있던 ed:HB:brk(끊기) 넣음, 이 명령은 쓰지 않음 (동작 같음, 검증 1단계 11-13) / 0.1.3 기능 이름만 바꿈 - '해치를 뒤로 보내기' → '해치 뒤로' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 주석·안내 문구만 바꿈 - 다른 도구 이름 빼기, REGEN 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 명령 실행 공통(CMD) 블록 갱신 — ED_BP 0.1.4와 같은 수정 (이 명령의 동작은 바뀌지 않음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 해치(또는 지금 공간의 해치 전체)를 다른 객체 뒤로 보냅니다.
;;; 사용법 : ED_HB → 해치 선택 (Enter = 지금 공간 전체, 확인 질문)
;;; 동작   : DRAWORDER 뒤로 (LT 2027 사전 시험 P5). 잠긴 레이어 해치·블록 안 해치는 그대로
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_HB — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 명령 실행 공통 (CMD — 그룹 4 묶음 1b, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(BP·BT·HB)을 함께 고칩니다.

;;; CAD 명령 실행 → T / nil. command-s 를 vl-catch-all-apply 로 감싸 오류가 나도 멈추지 않음
;;; (LT 2027 사전 확인 시험 ED_MODPROBE 0.1.1: BREAK·BREAKATPOINT·DRAWORDER 동작 확인)
(defun ed:HB:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; BREAK: 객체 e 를 월드 좌표 점 p1 ~ p2 사이에서 끊음 (p2 가 nil 이면 한 점) → T / nil
;;;  0.1.0~0.1.1 은 (BREAK e "_F" "_non" p1 "_non" p2) 로 넘겨 객체마다 "유효하지 않은 점"이
;;;  한 번씩 나왔음 (끊기는 됨, 관리자 CAD 시험 2026-10-31). 원인 토큰은 확정 못함
;;;  → AutoLISP 표준 방식: 객체를 (객체 첫점) 으로 넘기면 그 점이 첫 끊기점이 됨. "_F"·"_non" 을 쓰지 않음
;;;  → 점이 오스냅에 끌려가지 않게 명령 동안만 OSMODE 0, 끝나면 바로 되돌림
;;;  2026-11-01: 둘째 점이 없을 때 "@"(= LASTPOINT) 대신 첫 점을 다시 넘김 — getpoint 는 LASTPOINT 를
;;;  바꾸지 않아, 직전 명령의 마지막 점까지 엉뚱한 범위가 잘렸음 (자동 시험 LP-X1·BP-X2)
(defun ed:HB:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:HB:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans (if p2 p2 p1) 0 1))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:HB:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; 끊을 수 있는 곡선인가: 선·호·열린 폴리선·스플라인·타원호 (원·닫힌 객체는 closed 로 따로)
;;;  → 'open / 'closed / nil
(defun ed:HB:curve-kind (e / ed tp)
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
(defun ed:HB:around (e p d / q dist len a b)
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

;;; 해치를 다른 객체 뒤로 보냅니다 (DRAWORDER 뒤로 — 사전 시험 P5에서 동작 확인)
;;; 블록 안 해치는 바꾸지 않습니다 (블록 정의를 고치면 같은 블록이 모두 바뀜)

;;; ---------- 명령 ----------
(defun c:ED_HB (/ *error* st ss i e keep skip n kw)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HB] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq skip 0 n 0)
  (setq ss (ssget "_I" '((0 . "HATCH"))))
  (if ss
    (sssetfirst nil nil)
    (progn
      (ed:c1:say "[ED_HB] 해치 뒤로 — 뒤로 보낼 해치 선택 (Enter = 지금 공간의 해치 전체)")
      (setq ss (ssget '((0 . "HATCH"))))
      (if (null ss)
        (progn
          (initget "Y N")
          (setq kw (getkword "\n지금 공간의 해치를 모두 뒤로 보낼까요? [예(Y)/아니오(N)] <예>: "))
          (if (/= kw "N")
            (setq ss (ssget "_X" (list '(0 . "HATCH") (cons 410 (getvar "CTAB"))))))))))
  (if ss
    (progn
      ;; 잠긴 레이어 해치는 DRAWORDER 가 고르지 못하므로 미리 빼고 셈
      (setq keep (ssadd) i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (if (ed:c1:locked-p e) (setq skip (1+ skip)) (progn (ssadd e keep) (setq n (1+ n)))))
      (if (> n 0)
        (if (ed:HB:cmd (list "_.DRAWORDER" keep "" "_B"))
          (ed:c1:report "ED_HB" n skip 0)
          (ed:c1:report "ED_HB" 0 skip n))
        (ed:c1:report "ED_HB" 0 skip 0))
      ;; 화면에 바로 안 보이면 REGEN 안내
      (if (> n 0) (ed:c1:say "  → 해치가 여전히 위에 그려져 보이면 REGEN 으로 화면을 새로 그리세요."))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 해치 뒤로 로드 완료 — 명령: ED_HB")
(princ)
