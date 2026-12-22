;;;@ID        ED_MAR
;;;@이름      등간격 배치
;;;@분류      Modify
;;;@명령      ED_MAR
;;;@유형      A
;;;@버전      0.2.6
;;;@기준버전  0.2.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-17)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 기능 ID·명령 ED_MF → ED_MAR (multi fillet 으로 오해할 수 있어), 이름 '간격 채우기' → '등간격 배치', 놓는 방식 셋으로: 첫 점부터(S) · 중심정렬(C) · 중심대칭(H = 두 점 가운데에서 간격 절반 떨어진 곳부터 양쪽으로). 설정 파일 ED_MF.txt → ED_MAR.txt (관리자 2026-11-17). 옵션 이름 가운데 맞춤 → 중심정렬, 가운데 반 간격 → 중심대칭 (관리자 2026-11-17) / 0.1.0 (ED_MF) 최초 작성 — 선택한 객체(블록 포함)를 두 점 사이에 입력한 간격으로 반복해 채움. 간격 그대로·첫 점부터·끝에 남는 길이는 둠(C = 가운데 맞춤), 간격에 딱 맞으면 끝점에도, 원본 자리는 건너뜀, 회전 없음 (관리자 2026-11-16 Q1~Q4 권장안)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체를 두 점 사이에 같은 간격으로 반복해 채웁니다 (선택한 객체는 블록이어도 됩니다).
;;; 사용법 : ED_MAR → 객체 선택 → 기준점 (블록 하나만 선택했으면 Enter = 삽입점) → 간격 <지난 간격>
;;;          → 첫 점 → 둘째 점 → 바로 채움 → 다시 첫 점 (반복) …  빈 Enter = 끝
;;;          첫 점에서 D = 간격 바꾸기, S·C·H = 놓는 방식, U = 마지막 채우기 되돌리기.
;;; 놓는 법: S 첫 점부터 = 첫 점부터 간격마다, 둘째 점이 간격에 딱 맞으면 둘째 점에도. 남는 길이는 끝에.
;;;          C 중심정렬 = 첫 점부터와 같은 개수를 남는 길이가 양쪽에 반씩 되게.
;;;          H 중심대칭 = 두 점 가운데에서 간격 절반 떨어진 곳부터 양쪽으로 간격마다 (가운데는 비움).
;;;          원본은 그대로 두고, 놓을 자리가 원본 자리와 같으면 그 자리는 건너뜁니다. 객체는 돌리지 않습니다.
;;; 기억   : 간격 · 놓는 방식
;;; 잠긴 레이어 객체는 복사하지 않습니다. 끝난 뒤 U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:MAR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_MAR — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_MAR 등간격 배치 ----------
;;; 근거: 관리자 2026-11-16 '객체를 선택하고 반복될 간격을 입력한 다음 두 점을 찍으면 그 거리 안에서
;;;       입력한 간격으로 반복. 선택한 객체는 블록이 될 수도 있음' → Q1~Q4 권장안 '권장안대로 만든다'
;;;       → 2026-11-17 '가운데에 입력한 간격의 절반이 시작하는 것도 필요. 명령어 MAR, 설명 등간격 배치' (0.2.0, 옛 ED_MF)
;;;  · 놓는 방식 (설정 c): 0 = S 첫 점부터 (기본) · 1 = C 중심정렬 · 2 = H 중심대칭
;;;  · Q1 간격은 입력값 그대로. S = 첫 점부터 놓고 끝에 남는 길이는 둠. C = S 와 같은 개수를 남는 길이가 양쪽에 반씩 되게
;;;  · Q2 둘째 점이 간격에 딱 맞으면 둘째 점에도 놓음 (1000 을 200 간격 → 0·200·…·1000 = 6개)
;;;       거리가 간격보다 짧으면 첫 점에 하나 (중심정렬이면 두 점 가운데에 하나)
;;;  · H = 두 점 가운데 ± 간격/2 에서 시작해 양쪽으로 간격마다, 두 점 안(끝점 포함)에 드는 자리만 → 늘 짝수, 가운데는 비움
;;;       (1000 을 300 간격 → 50·350·650·950). 거리가 간격보다 짧으면 놓을 자리가 없어 안내만
;;;  · Q3 원본은 그대로. 놓을 자리가 원본 자리(기준점)와 같으면 그 자리는 복사하지 않음 (제자리 겹침 방지)
;;;  · Q4 회전 없음 - 두 점 방향으로 위치만 옮김
;;;  · 기준점: 블록(삽입 객체) 하나만 선택했으면 Enter = 그 삽입점
;;;  · 잠긴 레이어 객체는 복사하지 않고 개수 안내 · 복사는 vla-Copy + vla-Move (속성·치수가 함께 따라옴, ED_MC 와 같은 방식)
;;;  · 점은 현재 UCS 로 찍고 WCS 로 바꿔 계산 (UCS 를 돌려 두어도 찍은 자리 그대로)
;;;  · 한 번에 ed:MAR:*warn* 자리보다 많이 놓을 때는 먼저 물어봄 (간격을 잘못 넣었을 때 도면이 무거워지지 않게)
;;;  설정 (ED_MAR.txt): s = 지난 간격 (처음 실행이면 비어 있음 → 꼭 입력), c = 놓는 방식 (0 첫 점부터 / 1 중심정렬 / 2 중심대칭)
;;;   ED_MAR.txt 가 없고 옛 ED_MF.txt 가 있으면 그 값을 이어 씀 (0.1.0 의 c = 0·1 은 뜻이 같음)
(setq ed:MAR:*defaults* '(("s" . "") ("c" . "0")))
(setq ed:MAR:*tol* 1e-6)
(setq ed:MAR:*warn* 500)

(defun ed:MAR:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없음)
(defun ed:MAR:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
;;; 표시용: 정수 부분에 천 단위 쉼표 (15000 → "15,000"), 소수 둘째 자리까지
(defun ed:MAR:show (v / s p ip fp out)
  (setq s (rtos (abs v) 2 2))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (setq p (vl-string-search "." s))
  (if p (setq ip (substr s 1 p) fp (substr s (1+ p))) (setq ip s fp ""))
  (setq out "")
  (while (> (strlen ip) 3)
    (setq out (strcat "," (substr ip (- (strlen ip) 2)) out) ip (substr ip 1 (- (strlen ip) 3))))
  (strcat (if (< v 0) "-" "") ip out fp)
)
;;; 지난 간격 (없거나 잘못된 값이면 nil)
(defun ed:MAR:last-s (cfg / v)
  (setq v (distof (cond ((ed:c1:cfg-get cfg "s")) ("")) 2))
  (if (and v (> v 0)) v)
)
;;; 놓는 방식 0·1·2 (없거나 잘못된 값이면 0)
(defun ed:MAR:mode (cfg / v)
  (setq v (ed:c1:cfg-get cfg "c"))
  (cond ((= v "1") 1) ((= v "2") 2) (T 0))
)
;;; 놓는 방식 이름 (안내용)
(defun ed:MAR:mode-name (m)
  (cond ((= m 1) "중심정렬") ((= m 2) "중심대칭") (T "첫 점부터"))
)
;;; 설정 읽기: ED_MAR.txt 가 없으면 옛 ED_MF.txt (0.1.0) 를 읽음
(defun ed:MAR:cfg-load ()
  (if (and (not (findfile (ed:c1:cfg-file "ED_MAR"))) (findfile (ed:c1:cfg-file "ED_MF")))
    (ed:c1:cfg-load "ED_MF" ed:MAR:*defaults*)
    (ed:c1:cfg-load "ED_MAR" ed:MAR:*defaults*))
)

;;; ---------- 계산 ----------
;;; 선택 세트 → (복사할 vla 객체 목록 . 잠긴 레이어라 뺀 개수)
(defun ed:MAR:objs (ss / i e o out skip)
  (setq skip 0 i 0)
  (if ss
    (while (< i (sslength ss))
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
            ((setq o (ed:MAR:obj e)) (setq out (cons o out))))))
  (cons (reverse out) skip)
)
;;; 블록(삽입 객체) 하나만이면 그 삽입점 (WCS) / 아니면 nil
(defun ed:MAR:ins-pt (objs / r)
  (if (and (= (length objs) 1) (= (vla-get-ObjectName (car objs)) "AcDbBlockReference"))
    (progn
      (setq r (vl-catch-all-apply '(lambda () (vlax-safearray->list (vlax-variant-value (vla-get-InsertionPoint (car objs)))))))
      (if (not (vl-catch-all-error-p r)) r)))
)
;;; 길이 len 을 간격 s 로 채울 자리 → (첫 점에서 잰 거리 목록(작은 것부터) . 남는 길이(양 끝 합))
;;;  mode 0 = 첫 점부터: 자리 수 = 간격 수 + 1 (끝점이 간격에 딱 맞으면 끝점 포함), 남는 길이는 끝에
;;;  mode 1 = 중심정렬: 0 과 같은 자리를 남는 길이의 절반만큼 밀어 양쪽 같게
;;;  mode 2 = 중심대칭: 가운데 ± (s/2 + k·s), 두 점 안(끝점 포함)에 드는 것만. 하나도 안 들면 자리 없음
(defun ed:MAR:offsets (len s mode / n rest off k out half d)
  (if (= mode 2)
    (progn
      (setq half (/ len 2.0) k 0 d (/ s 2.0))
      (while (<= d (+ half ed:MAR:*tol*))
        (setq out (append (list (- half d)) out (list (+ half d))) k (1+ k) d (+ (/ s 2.0) (* k s))))
      (setq rest (if out (- len (* (1- (length out)) s)) len))
      (if (< rest ed:MAR:*tol*) (setq rest 0.0))
      (cons out rest))
    (progn
      (setq n (fix (/ (+ len ed:MAR:*tol*) s))
            rest (- len (* n s)))
      (if (< rest ed:MAR:*tol*) (setq rest 0.0))
      (setq off (if (= mode 1) (/ rest 2.0) 0.0) k n)
      (while (>= k 0) (setq out (cons (+ off (* k s)) out) k (1- k)))
      (cons out rest)))
)
;;; 객체마다 vla-Copy 뒤 mv(WCS 벡터) 만큼 vla-Move → 만든 복사본 목록
;;;  옮기기에 실패한 복사본은 지움 (제자리 겹친 사본을 남기지 않음)
(defun ed:MAR:copy (objs mv / c r out)
  (foreach o objs
    (setq c (vl-catch-all-apply 'vla-Copy (list o)))
    (if (not (vl-catch-all-error-p c))
      (progn
        (setq r (vl-catch-all-apply 'vla-Move (list c (vlax-3d-point '(0.0 0.0 0.0)) (vlax-3d-point mv))))
        (if (vl-catch-all-error-p r)
          (vl-catch-all-apply 'vla-Delete (list c))
          (setq out (cons c out))))))
  (reverse out)
)
;;; 한 번 채우기 (점은 모두 WCS): base = 원본 기준점, p1 → p2 를 간격 s 로, mode = 놓는 방식 0·1·2
;;;  → (만든 복사본 목록  놓은 자리 수  원본 자리라 뺀 수  남는 길이  두 점 거리) / 두 점이 같으면 nil
(defun ed:MAR:fill (objs base p1 p2 s mode / len u r pos n skip out)
  (setq len (distance p1 p2))
  (if (> len ed:MAR:*tol*)
    (progn
      (setq u (mapcar '(lambda (a b) (/ (- b a) len)) p1 p2)
            r (ed:MAR:offsets len s mode) n 0 skip 0)
      (foreach d (car r)
        (setq pos (mapcar '(lambda (a x) (+ a (* d x))) p1 u))
        (if (< (distance pos base) ed:MAR:*tol*)
          (setq skip (1+ skip))
          (setq n (1+ n) out (append out (ed:MAR:copy objs (mapcar '- pos base))))))
      (list out n skip (cdr r) len)))
)
;;; 복사본 묶음 하나 지우기 (U)
(defun ed:MAR:drop (lst)
  (foreach c lst (vl-catch-all-apply 'vla-Delete (list c)))
  nil
)
;;; 채우기 한 번 안내
(defun ed:MAR:say1 (res s)
  (if (and (= (cadr res) 0) (= (caddr res) 0))
    (ed:c1:say (strcat "[ED_MAR] 놓을 자리가 없습니다 (거리 " (ed:MAR:show (nth 4 res)) " 이 간격 " (ed:MAR:show s)
                       " 보다 짧아 중심대칭으로는 놓지 못함)"))
    (ed:c1:say (strcat "[ED_MAR] " (itoa (cadr res)) "곳에 놓음 (거리 " (ed:MAR:show (nth 4 res)) ", 간격 " (ed:MAR:show s)
                       (if (> (nth 3 res) 0) (strcat ", 남은 길이 " (ed:MAR:show (nth 3 res))) "")
                       (if (> (caddr res) 0) ", 원본 자리 1곳은 건너뜀" "") ")")))
)
;;; 끝 보고 (명령 끝과 *error* 에서 같이 씀). fills = 채우기 결과 목록 (최근 것이 앞)
(defun ed:MAR:report (fills nobj / k)
  (setq k 0)
  (foreach f fills (setq k (+ k (cadr f))))
  (if (> k 0)
    (ed:c1:say (strcat "[ED_MAR] 채우기 " (itoa (length fills)) "번, 놓은 자리 " (itoa k) "곳 (한 자리에 객체 "
                       (itoa nobj) "개) - 만든 복사본은 남겼습니다"))
    (ed:c1:say "[ED_MAR] 복사한 것이 없습니다."))
)

;;; ---------- 명령 ----------
(defun c:ED_MAR (/ *error* ust cfg ss r objs skip ip b bw s ds mode run p1 p2 w1 w2 k res fills started)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_MAR] 오류: " msg)))
    (if started (ed:MAR:report fills (length objs)))
    (princ))
  (setq cfg (ed:MAR:cfg-load) mode (ed:MAR:mode cfg))
  ;; ① 객체 선택 (미리 선택한 객체가 있으면 그것)
  (setq ss (ssget "_I"))
  (if ss
    (sssetfirst nil nil)
    (progn
      (ed:c1:say "[ED_MAR 등간격 배치] 반복할 객체를 선택하세요 (오른쪽 클릭 또는 Space = 선택 끝)")
      (setq ss (ssget))))
  (setq r (ed:MAR:objs ss) objs (car r) skip (cdr r))
  (if (> skip 0) (ed:c1:say (strcat "  → 잠긴 레이어 객체 " (itoa skip) "개는 복사하지 않습니다.")))
  (cond
    ((null objs) (ed:c1:say "[ED_MAR] 반복할 객체가 없습니다."))
    (T
      ;; ② 기준점 (블록 하나만이면 Enter = 삽입점)
      (setq ip (ed:MAR:ins-pt objs))
      (setq b (getpoint (if ip "\n[ED_MAR] 기준점 <블록 삽입점>: " "\n[ED_MAR] 기준점: ")))
      (setq bw (cond (b (trans b 1 0)) (ip)))
      (if bw
        (progn
          (if (null b) (setq b (trans bw 0 1)))
          ;; ③ 간격 <지난 간격> (처음 실행이면 꼭 입력)
          (setq ds (ed:MAR:last-s cfg))
          (initget (if ds 6 7))
          (setq s (getdist b (if ds (strcat "\n[ED_MAR] 간격 <" (ed:MAR:str ds) ">: ") "\n[ED_MAR] 간격: ")))
          (if (null s) (setq s ds))
          (setq cfg (ed:c1:cfg-set cfg "s" (ed:MAR:str s)))
          (ed:c1:cfg-save "ED_MAR" cfg)
          (setq ust (ed:c1:begin '("CMDECHO")) started T run T)
          (setvar "CMDECHO" 0)
          ;; ④ 첫 점 → 둘째 점 → 채우기, 반복 (빈 Enter = 끝)
          (while run
            (initget "D S C H U")
            (setq p1 (getpoint (strcat "\n[ED_MAR] 첫 점 (간격 " (ed:MAR:str s) ", " (ed:MAR:mode-name mode)
                                       ") [간격(D)/첫점부터(S)/중심정렬(C)/중심대칭(H)/되돌리기(U)] <끝>: ")))
            (cond
              ((null p1) (setq run nil))
              ((= p1 "D")
                (initget 6)
                (if (setq ds (getdist (strcat "\n[ED_MAR] 새 간격 <" (ed:MAR:str s) ">: ")))
                  (progn (setq s ds cfg (ed:c1:cfg-set cfg "s" (ed:MAR:str s)))
                         (ed:c1:cfg-save "ED_MAR" cfg))))
              ((member p1 '("S" "C" "H"))
                (setq mode (cdr (assoc p1 '(("S" . 0) ("C" . 1) ("H" . 2))))
                      cfg (ed:c1:cfg-set cfg "c" (itoa mode)))
                (ed:c1:cfg-save "ED_MAR" cfg)
                (ed:c1:say (strcat "  → " (ed:MAR:mode-name mode)
                                   (cond ((= mode 1) " (남는 길이를 양쪽에 반씩)")
                                         ((= mode 2) " (가운데에서 간격 절반 떨어진 곳부터 양쪽으로)")
                                         (T " (첫 점부터, 남는 길이는 끝에)")))))
              ((= p1 "U")
                (if fills
                  (progn (ed:MAR:drop (car (car fills)))
                         (ed:c1:say (strcat "  → 마지막 채우기 " (itoa (cadr (car fills))) "곳을 되돌렸습니다."))
                         (setq fills (cdr fills)))
                  (ed:c1:say "  → 되돌릴 채우기가 없습니다.")))
              ((setq p2 (getpoint p1 "\n[ED_MAR] 둘째 점: "))
                (setq w1 (trans p1 1 0) w2 (trans p2 1 0))
                (cond
                  ((< (distance w1 w2) ed:MAR:*tol*) (ed:c1:say "  → 첫 점과 다른 점을 지정하세요."))
                  ((and (> (setq k (length (car (ed:MAR:offsets (distance w1 w2) s mode)))) ed:MAR:*warn*)
                        (progn (initget "Y N")
                               (= "N" (getkword (strcat "\n[ED_MAR] " (itoa k) "곳에 놓습니다. 계속할까요? [예(Y)/아니오(N)] <Y>: ")))))
                    (ed:c1:say "  → 놓지 않았습니다."))
                  (T
                    (setq res (ed:MAR:fill objs bw w1 w2 s mode))
                    (if (or (> (cadr res) 0) (> (caddr res) 0)) (setq fills (cons res fills)))
                    (ed:MAR:say1 res s))))))
          (setq ust (ed:c1:end ust))
          (ed:MAR:report fills (length objs))))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 등간격 배치 로드 완료 - 명령: ED_MAR")
(princ)
