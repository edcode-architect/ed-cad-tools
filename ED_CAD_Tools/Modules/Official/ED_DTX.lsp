;;;@ID        ED_DTX
;;;@이름      좁은 치수 문자 엇갈려 놓기
;;;@분류      Dimension
;;;@명령      ED_DTX
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-29)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 기능 이름만 바꿈 - '좁은 치수 문자 자동 위·아래' → '좁은 치수 문자 엇갈려 놓기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 이웃 좁은 치수만 위·아래 번갈아, 배수 기억
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 치수 중 좁은 치수가 이웃해 있으면 문자를 위·아래 번갈아 놓아 겹치지 않게 합니다.
;;; 사용법 : ED_DTX → 치수 선택 (여러 줄을 한꺼번에 골라도 됨) → 바로 정리 → 계속 선택 …
;;;          정리한 뒤 빈 상태 Enter = 끝. 정리 전 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 판단   : 좁음 = 치수 길이 < 문자 폭 × 배수(기본 1.2, 설정에서 바꾸면 기억함)
;;;          같은 방향·같은 치수선 위에서 끝이 맞닿은 좁은 치수끼리 한 묶음 → 앞에서부터 위·아래·위 …
;;;          혼자 떨어진 좁은 치수와 넓은 치수는 그대로. 묶음의 문자는 보조선 안쪽으로 고정
;;; 대상   : 선형(회전·수평·수직)·정렬 치수. 다른 종류·잠긴 레이어는 건너뛰고 개수 안내
;;; 되돌리기: U 한 번 / 원래 스타일 값으로는 ED_DRT
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:DTX: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_DTX — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 치수 공통 (DIM — 그룹 3 치수 파일에 같은 내용 복사, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 치수 파일을 함께 고칩니다.

(defun ed:DTX:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 선형(회전)·정렬 치수인가 — 70 하위 3비트 0(회전·수평·수직) 1(정렬)
(defun ed:DTX:lin-p (e)
  (member (logand (cdr (assoc 70 (entget e))) 7) '(0 1))
)

;;; 치수 방향 각도 (0 ~ π): 회전 치수 = 그룹 50, 정렬 치수 = 원점1→원점2
;;; 원점 순서·180° 회전과 관계없이 같은 줄의 치수는 같은 각도가 됨
(defun ed:DTX:dir (d / a)
  (setq a (if (= (logand (cdr (assoc 70 d)) 7) 0)
            (cond ((cdr (assoc 50 d))) (0.0))
            (angle (cdr (assoc 13 d)) (cdr (assoc 14 d)))))
  (while (< a 0.0) (setq a (+ a pi)))
  (while (>= a (- pi 1e-9)) (setq a (- a pi)))
  a
)

;;; 점 p를 방향 a 로 잰 값(진행 방향) / 수직 방향 값
(defun ed:DTX:along (p a) (+ (* (car p) (cos a)) (* (cadr p) (sin a))))
(defun ed:DTX:across (p a) (- (* (cadr p) (cos a)) (* (car p) (sin a))))

;;; vla 속성 읽기 (실패하면 nil) / 쓰기 (성공하면 T)
(defun ed:DTX:vget (o prop / r)
  (setq r (vl-catch-all-apply 'vlax-get-property (list o prop)))
  (if (vl-catch-all-error-p r) nil r)
)
(defun ed:DTX:vput (o prop v / r)
  (setq r (vl-catch-all-apply 'vlax-put-property (list o prop v)))
  (vl-catch-all-apply 'vla-Update (list o))
  (not (vl-catch-all-error-p r))
)

;;; 문자 중심(11)이 두 보조선 사이에 있는가
(defun ed:DTX:text-in-p (e / d a t1 t2 t0)
  (setq d  (entget e)
        a  (ed:DTX:dir d)
        t1 (ed:DTX:along (cdr (assoc 13 d)) a)
        t2 (ed:DTX:along (cdr (assoc 14 d)) a)
        t0 (ed:DTX:along (cdr (assoc 11 d)) a))
  (and (>= t0 (- (min t1 t2) 1e-6)) (<= t0 (+ (max t1 t2) 1e-6)))
)

;;; 문자를 손으로 옮긴 치수인가 (70 의 128)
(defun ed:DTX:moved-p (e)
  (= 128 (logand 128 (cdr (assoc 70 (entget e)))))
)

;;; 옮긴 문자를 원래 자리로 — DIMEDIT 원래대로(H). 목록이 비면 아무것도 안 함
;;; (LT 2027 사전 확인 시험 P5에서 여러 치수 한 번에 동작 확인)
(defun ed:DTX:home (lst / ss e)
  (if lst
    (progn
      (setq ss (ssadd))
      (foreach e lst (ssadd e ss))
      (command "_.DIMEDIT" "_H" ss "")
      (if (> (getvar "CMDACTIVE") 0) (command))
      T))
)

;;; 치수 블록 안 문자(MTEXT)의 (폭 높이) — 못 찾으면 nil (사전 확인 시험 P8)
(defun ed:DTX:text-size (e / x d r)
  (setq x (tblobjname "BLOCK" (cdr (assoc 2 (entget e)))))
  (while (and x
              (setq x (entnext x))
              (/= (cdr (assoc 0 (setq d (entget x)))) "ENDBLK"))
    (if (and (null r) (= (cdr (assoc 0 d)) "MTEXT") (cdr (assoc 42 d)))
      (setq r (list (cdr (assoc 42 d)) (cdr (assoc 40 d))))))
  r
)

;;; 건수 더하기: (처리 잠김 실패 해당없음 종류제외)
(defun ed:DTX:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0))
          ((eq r 'none) '(0 0 0 1 0))
          (T '(0 0 0 0 1))))
)
;;; ---------- 치수 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값) — 기억함
;;;  factor : 좁은 치수 기준 배수. 치수 길이 < 문자 폭 × factor 이면 좁음 (1 이상)
(setq ed:DTX:*defaults* '(("factor" . "1.2")))

;;; 선택 필터: 치수 (선형·정렬만 처리)
(setq ed:DTX:*filter* '((0 . "DIMENSION")))

;;; 문자 세로 위치 값 (VerticalTextPosition, 사전 확인 시험 P4): 1 = 위, 4 = 아래
(setq ed:DTX:*up* 1
      ed:DTX:*down* 4)

;;; 같은 줄·이웃 판단 허용 오차 = 문자 높이 × 이 값
(setq ed:DTX:*tol* 0.5)

;;; ---------- 설정 ----------
(defun ed:DTX:load () (ed:c1:cfg-load "ED_DTX" ed:DTX:*defaults*))

(defun ed:DTX:factor (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "factor") 2))
  (if (and v (>= v 1.0)) v 1.2)
)

(defun ed:DTX:label (cfg)
  (strcat "좁음 기준: 문자 폭 × " (ed:c1:cfg-get cfg "factor"))
)

(defun ed:DTX:settings (cfg / v)
  (initget 6)
  (setq v (getreal (strcat "\n좁은 치수 기준 배수 (치수 길이 < 문자 폭 × 배수) <"
                           (ed:c1:cfg-get cfg "factor") ">: ")))
  (if v
    (progn
      (if (< v 1.0) (progn (ed:c1:say "  1보다 작은 값은 1로 맞춥니다.") (setq v 1.0)))
      (setq cfg (ed:c1:cfg-set cfg "factor" (vl-princ-to-string v)))
      (ed:c1:cfg-save "ED_DTX" cfg)))
  (ed:c1:say (strcat "  " (ed:DTX:label cfg)))
  cfg
)

;;; ---------- 계산 ----------
;;; 치수 1개 → (e 각도 줄위치 시작 끝 문자폭 문자높이 좁음) / 문자를 못 읽으면 nil
(defun ed:DTX:rec (e fac / d a s1 s2 ts)
  (setq d  (entget e)
        a  (ed:DTX:dir d)
        s1 (ed:DTX:along (cdr (assoc 13 d)) a)
        s2 (ed:DTX:along (cdr (assoc 14 d)) a)
        ts (ed:DTX:text-size e))
  (if ts
    (list e a (ed:DTX:across (cdr (assoc 10 d)) a) (min s1 s2) (max s1 s2)
          (car ts) (cadr ts) (< (abs (- s2 s1)) (* (car ts) fac))))
)

;;; 각도 정수 열쇠 (같은 방향 묶기)
(defun ed:DTX:akey (r) (fix (+ 0.5 (* (cadr r) 100000.0))))

;;; 같은 방향·같은 치수선 줄로 나누고, 줄 안은 진행 방향 순서로
(defun ed:DTX:rows (recs / out row r0 tol)
  (setq recs (vl-sort recs
               '(lambda (p q)
                  (or (< (ed:DTX:akey p) (ed:DTX:akey q))
                      (and (= (ed:DTX:akey p) (ed:DTX:akey q)) (< (caddr p) (caddr q)))))))
  (foreach r recs
    (if (and r0
             (= (ed:DTX:akey r) (ed:DTX:akey r0))
             (<= (abs (- (caddr r) (caddr r0))) (* ed:DTX:*tol* (nth 6 r0))))
      (setq row (cons r row))
      (progn
        (if row (setq out (cons row out)))
        (setq row (list r) r0 r))))
  (if row (setq out (cons row out)))
  (mapcar '(lambda (w) (vl-sort w '(lambda (p q) (< (nth 3 p) (nth 3 q))))) out)
)

;;; 한 줄에서 "이웃한 좁은 치수" 묶음들
(defun ed:DTX:runs (row / out cur prev)
  (foreach r row
    (if (and (nth 7 r) cur prev
             (<= (abs (- (nth 3 r) (nth 4 prev))) (* ed:DTX:*tol* (nth 6 r))))
      (setq cur (cons r cur))
      (progn
        (if cur (setq out (cons (reverse cur) out)))
        (setq cur (if (nth 7 r) (list r)))))
    (setq prev r))
  (if cur (setq out (cons (reverse cur) out)))
  (reverse out)
)

;;; ---------- 처리 ----------
;;; 결과 목록: (처리 잠김 실패 넓음 종류제외 묶음수 혼자좁음)
(defun ed:DTX:apply-ss (ss cfg / fac i e r recs cnt nrun alone grps grp todo k o ok)
  (setq fac (ed:DTX:factor cfg) i 0 cnt (list 0 0 0 0 0) nrun 0 alone 0)
  (repeat (sslength ss)
    (setq e (ssname ss i))
    (cond
      ((ed:c1:locked-p e) (setq cnt (ed:DTX:count cnt 'skip)))
      ((not (ed:DTX:lin-p e)) (setq cnt (ed:DTX:count cnt 'kind)))
      ((setq r (ed:DTX:rec e fac)) (setq recs (cons r recs)))
      (T (setq cnt (ed:DTX:count cnt 'fail))))
    (setq i (1+ i)))
  ;; 묶음 찾기
  (foreach row (ed:DTX:rows recs)
    (foreach grp (ed:DTX:runs row)
      (if (> (length grp) 1)
        (setq grps (cons grp grps) nrun (1+ nrun))
        (setq alone (1+ alone)))))
  ;; 넓은 치수 = 손대지 않음
  (foreach r recs (if (not (nth 7 r)) (setq cnt (ed:DTX:count cnt 'none))))
  ;; 손으로 옮긴 문자는 먼저 원래 자리로
  (foreach grp grps (foreach r grp (setq todo (cons (car r) todo))))
  (ed:DTX:home (vl-remove-if-not 'ed:DTX:moved-p todo))
  ;; 묶음마다 앞에서부터 위 · 아래 · 위 … , 모두 보조선 안쪽으로
  (foreach grp grps
    (setq k 0)
    (foreach r grp
      (setq o (ed:DTX:obj (car r)))
      (setq ok (and o
                    (ed:DTX:vput o 'VerticalTextPosition (if (= (rem k 2) 0) ed:DTX:*up* ed:DTX:*down*))
                    (ed:DTX:vput o 'TextInside :vlax-true)))
      (setq cnt (ed:DTX:count cnt (if ok 'done 'fail)) k (1+ k))))
  (append cnt (list nrun alone))
)

;;; ---------- 명령 ----------
(defun c:ED_DTX (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_DTX] 오류: " msg)))
    (princ))
  (setq cfg (ed:DTX:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_DTX] 좁은 치수 문자 엇갈려 놓기 — " (ed:DTX:label cfg) " (되돌리기: ED_DRT)"))
  (while run
    (setq ss (if first (ssget "_I" ed:DTX:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_DTX] 치수 선택 — 여러 줄을 한꺼번에 선택해도 됨 (" (ed:DTX:label cfg)
                           ", 빈 상태 Enter = " (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:DTX:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cnt (ed:DTX:apply-ss ss cfg) tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 이웃한 좁은 치수 묶음 " (itoa (nth 5 cnt))
                           "개 (치수 " (itoa (car cnt)) "개) 위·아래 정리"
                           (if (> (nth 6 cnt) 0) (strcat ", 혼자 좁은 치수(그대로) " (itoa (nth 6 cnt))) "") (if (> (nth 3 cnt) 0) (strcat ", 넓은 치수(그대로) " (itoa (nth 3 cnt))) "") (if (> (nth 4 cnt) 0) (strcat ", 선형·정렬 아님 " (itoa (nth 4 cnt))) "") (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "") (if (> (caddr cnt) 0) (strcat ", 문자 못 읽음 " (itoa (caddr cnt))) ""))))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:DTX:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_DTX" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 좁은 치수 문자 엇갈려 놓기 로드 완료 — 명령: ED_DTX")
(princ)
