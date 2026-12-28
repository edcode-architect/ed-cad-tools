;;;@ID        ED_PKS
;;;@이름      주차 구획
;;;@분류      Architecture
;;;@명령      ED_PKS
;;;@유형      B
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 PKS — GstarCAD 는 스크립트 U 한 번만 다름, 키보드 U 는 관리자 확인)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.2 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.1 @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-11, 대안 CAD 3종 포함). 미리보기 중 F8·Ctrl+L = 직교 켜기/끄기, F3 = 객체 스냅 켜기/끄기 (미리보기(grread)에서는 CAD 가 이 키를 처리하지 않아 모든 CAD 에서 직교를 바꿀 수 없었음, Ctrl+L 은 미리보기를 끝내 버렸음). GstarCAD 는 미리보기를 XOR 로 그리고 앞 그림을 한 번 더 그려 지움 (redraw 로 지워지지 않아 커서를 따라 자국이 남았음, 겹치는 선은 한 번만). [0.1.0] 처음 만듦 -대화창에서 구획 종류(일반형 2.5×5.0 · 경형 2.0×3.6 · 장애인전용 3.3×5.0 · 전기차 2.5×5.0)·배치(두 점 / 연접 3·4·5대)·스토퍼·번호를 정하고 구획을 그림. 모양은 관리자 예시 도면(2026-12-11) 그대로 - 칸마다 닫힌 폴리선, 스토퍼가 없으면 / 대각선, 장애인은 보조 공간 1.0(빗금)·휠체어 기호·보조 표시, 전기차는 충전 기호, 번호 P1 꼴(/ 가 닿지 않는 아래쪽 모서리, 장애인은 차 자리 — 보조 공간에는 쓰지 않음). 연접은 일반형만 앞뒤로 세움(/ 형식). 구획 끝에서 차로 쪽으로 6m 떨어진 곳에 차로선(Defpoints 레이어, 선종류 HID, 151번색). 클릭하기 전까지 구획이 커서를 따라다니는 미리보기
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 주차 구획을 그리고 번호를 매깁니다. 차로선(6m)을 함께 그립니다.
;;; 사용법 : ED_PKS → 대화창(종류·배치·스토퍼·번호) → [그리기 시작] → 아래 → 다음 줄 …
;;;          그리기 전 빈 Enter = 대화창 다시, 그린 뒤 빈 Enter = 끝. 첫 물음에서 S = 대화창 (스크립트 실행 중에는 대화창 없이)
;;; 두 점  : 구획 줄 첫 점 → 둘째 점 (벽·대지 경계선 쪽 구획 끝 선 위) → 차로 쪽 지정
;;;          두 점 사이에 들어가는 만큼 그림 (짧으면 1대). 둘째 점·차로 쪽을 정할 때 구획이 미리 보임
;;;          차로 쪽 빈 Enter = 지난번과 같은 쪽 (첫 점에서 둘째 점을 볼 때 왼쪽·오른쪽)
;;; 연접   : 일반형만. 3대 = 벽 쪽 2 + 차로 쪽 1 · 4대 = 2 + 2 · 5대 = 3 + 2 (차로 쪽 줄은 오른쪽에 맞춤), / 형식 (스토퍼 없음)
;;;          클릭하기 전까지 구획이 커서를 따라다님 (기준 = 벽 쪽 줄 첫 구획의 벽 쪽 모서리)
;;;          R = 90도 회전 · F = 차로 쪽 뒤집기 · S = 대화창 · 빈 Enter·오른쪽 클릭 = 끝 (그리기 전이면 대화창)
;;;          미리보기 중 클릭은 켜 둔 객체 스냅(OSMODE)을, 둘째 점은 직교(ORTHOMODE)도 적용함. 미리보기를 못 쓰는 CAD·스크립트에서는 점만 물음
;;;          미리보기 중 F8·Ctrl+L = 직교 켜기/끄기, F3 = 객체 스냅 켜기/끄기 (CAD 와 같은 키, 미리보기가 키를 받아 직접 바꿈)
;;; 규격   : 주차장법 시행규칙 제3조①2호 (평행주차형식 외) — 일반형 2.5×5.0 · 경형 2.0×3.6 · 장애인전용 3.3×5.0 (m), 전기차는 일반형과 같음
;;; 모양   : 칸마다 닫힌 폴리선. 스토퍼가 없으면 / 대각선(벽 쪽 오른쪽 모서리 → 차로 쪽 왼쪽 모서리), 있으면 스토퍼 두 개(750 × 100, 사이 600, 벽 쪽에서 1000)
;;;          장애인: 차 자리 2.3 + 보조 공간 1.0 (빗금·나누는 선, 오른쪽 또는 왼쪽) · 휠체어 기호 · 차로 쪽 선 위 보조 표시 500 × 580 — 대각선 없음
;;;          전기차: 충전 기호 — 대각선 없음. 차로선 = 구획 차로 쪽 끝에서 6m, 구획 줄 너비
;;; 번호   : P1 꼴, 높이 175 (대화창). 각 칸(장애인은 차 자리 — 보조 공간에는 쓰지 않음)의 / 가 닿지 않는 모서리 가운데 아래쪽 것에서 100·100
;;;          (예: 차로가 위면 벽 쪽 왼쪽 · 왼쪽 아래 맞춤, 차로가 아래면 차로 쪽 오른쪽 · 오른쪽 아래 맞춤). 장애인·전기차·스토퍼 형식도 같은 모서리
;;;          글자는 바로 읽히는 방향. 시작 번호는 대화창, 다음 실행은 이어서 (마지막 번호 기억)
;;; 레이어 : 구획·스토퍼·보조 표시·전기차 기호 SYM (없으면 6번색) · 빗금·휠체어 기호 HAT (8번색) · 번호 TEX (3번색, 문자 스타일 '돋움' 이 있으면 그것)
;;;          차로선 Defpoints (객체 선종류 HID · 151번색)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PKS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PKS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정
;;;   type 구획 종류 1~4 · cnt 배치 0 = 두 점 / 3·4·5 = 연접 대수 (일반형만) · stop 스토퍼 있음 1/0 · aid 장애인 보조 공간 R 오른쪽 / L 왼쪽
;;;   numon 번호 쓰기 1/0 · num 다음 번호 · th 번호 글자 높이 · vs 차로 쪽 (1 = 구획 줄 방향의 왼쪽 / -1 = 오른쪽) · ang 연접 배치 각도 (도, 현재 UCS)
(setq ed:PKS:*defaults* '(("type" . "1") ("cnt" . "0") ("stop" . "1") ("aid" . "R") ("numon" . "1") ("num" . "1") ("th" . "175")
                          ("vs" . "1") ("ang" . "0")))
;;; 구획 규격 (이름 너비 길이) — 주차장법 시행규칙 제3조①2호 평행주차형식 외 (2026-12-11 현행 확인), 전기차는 일반형과 같음
(setq ed:PKS:*kinds* '(("일반형" 2500.0 5000.0) ("경형" 2000.0 3600.0) ("장애인전용" 3300.0 5000.0) ("전기차" 2500.0 5000.0)))
(setq ed:PKS:*lane* 6000.0)       ; 차로선: 구획 차로 쪽 끝에서 차로 쪽으로 이 거리 (관리자 사양 6m)
(setq ed:PKS:*cnts* '(0 3 4 5))   ; 배치: 0 = 두 점, 3·4·5 = 연접 대수
(setq ed:PKS:*max-n* 200)         ; 두 점 사이에 그리는 최대 대수
;;; 장애인: 보조 공간 너비 · 보조 표시 (차 자리 쪽 끝에서 x0~x1, 차로 쪽 선에서 안팎으로 반 높이) — 예시 도면 값
(setq ed:PKS:*aid-w* 1000.0 ed:PKS:*sign* '(900.0 1400.0 290.0))
;;; 스토퍼: 길이 750 · 두께 100 · 사이 600 · 벽 쪽 끝에서 1000. 차 자리 안 가운데, 바깥 여유가 100 보다 작으면 여유 200 으로 길이를 줄임 (경형 500)
(setq ed:PKS:*stop-len* 750.0 ed:PKS:*stop-t* 100.0 ed:PKS:*stop-gap* 600.0 ed:PKS:*stop-y* 1000.0
      ed:PKS:*stop-min* 100.0 ed:PKS:*stop-in* 200.0)
(setq ed:PKS:*tin* 100.0)         ; 번호: 칸 모서리에서 안쪽으로
(setq ed:PKS:*style* "돋움")      ; 번호 문자 스타일 (도면에 없으면 현재 스타일)

;;; 레이어 (없을 때 만드는 색)
(setq ed:PKS:*lay-s* "SYM" ed:PKS:*col-s* 6)           ; 구획·스토퍼·보조 표시·전기차 기호
(setq ed:PKS:*lay-h* "HAT" ed:PKS:*col-h* 8)           ; 보조 공간 빗금·휠체어 기호
(setq ed:PKS:*lay-t* "TEX" ed:PKS:*col-t* 3)           ; 번호
(setq ed:PKS:*lay-l* "Defpoints" ed:PKS:*col-l* 151)   ; 차로선 (출력되지 않는 레이어) — 객체 색도 151
(setq ed:PKS:*lt-l* "HID" ed:PKS:*lt-alt* "HIDDEN")    ; 차로선 선종류 (객체에 지정) · HID 를 못 찾을 때
(setq ed:PKS:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "iso.lin" "default.lin" "acadiso.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))
(setq ed:PKS:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8)))   ; 도면·선종류 파일에 HID 가 없을 때 (ED_WDR·ED_DTD 와 같은 값)

;;; 미리보기 선 색 (구획 · 차로선)
(setq ed:PKS:*pv-col* 4 ed:PKS:*pv-lane* 8)
;;; 미리보기 중 클릭에 적용하는 객체 스냅 (OSMODE 비트 → osnap 이름)
(setq ed:PKS:*snaps* '((1 . "_end") (2 . "_mid") (4 . "_cen") (8 . "_nod") (16 . "_qua") (32 . "_int")
                       (64 . "_ins") (128 . "_per") (256 . "_tan") (512 . "_nea") (2048 . "_app")))

;;; ---------- 기호 (관리자 예시 도면 2026-12-11 에서 옮김, 크기 고정) ----------
;;; 휠체어 기호 (레이어 HAT) — 장애인 구획 기준점(벽 쪽, 차 자리 쪽 모서리)에서 선 (x1 y1 x2 y2), 보조 공간이 오른쪽일 때
(setq ed:PKS:*sym-hc* '(
  (1333.7024 2108.2494 1296.1411 2092.691) (1296.1411 2092.691 1261.0933 2065.7979) (1261.0933 2065.7979 1234.2002 2030.7501)
  (1234.2002 2030.7501 1217.2945 1989.9361) (1217.2945 1989.9361 1211.5283 1946.1373) (1211.5283 1946.1373 1217.2945 1902.3385)
  (1217.2945 1902.3385 1234.2002 1861.5245) (1234.2002 1861.5245 1261.0933 1826.4767) (1261.0933 1826.4767 1296.1411 1799.5836)
  (1296.1411 1799.5836 1336.9551 1782.6779) (1336.9551 1782.6779 1380.7539 1776.9117) (1380.7539 1776.9117 1424.5528 1782.6779)
  (1424.5528 1782.6779 1465.3668 1799.5836) (1465.3668 1799.5836 1500.4145 1826.4767) (1500.4145 1826.4767 1527.3076 1861.5245)
  (1527.3076 1861.5245 1544.2134 1902.3385) (1544.2134 1902.3385 1549.9796 1946.1373) (1549.9796 1946.1373 1544.2134 1989.9361)
  (1544.2134 1989.9361 1527.3076 2030.7501) (1527.3076 2030.7501 1500.4145 2065.7979) (1500.4145 2065.7979 1465.3668 2092.691)
  (1465.3668 2092.691 1453.9582 2097.4166) (1453.9582 2682.505 1453.9582 2097.4166) (1053.1257 2682.505 1453.9582 2682.505)
  (758.3604 3143.8767 1053.1257 2682.505) (530.7504 2998.4592 758.3604 3143.8767) (595.4948 2897.1201 530.7504 2998.4592)
  (721.7658 2977.7932 595.4948 2897.1201) (987.2522 2562.2492 721.7658 2977.7932) (1333.7024 2562.2492 987.2522 2562.2492)
  (1333.7024 2461.4468 1333.7024 2562.2492) (906.9884 2461.4468 1333.7024 2461.4468) (906.9884 2337.348 906.9884 2461.4468)
  (1333.7024 2337.348 906.9884 2337.348) (1333.7024 2108.2494 1333.7024 2337.348) (1124.3904 3047.0796 1070.4084 3006.5377)
  (1185.2919 3076.2125 1124.3904 3047.0796) (1250.7336 3092.7983 1185.2919 3076.2125) (1318.1592 3096.1891 1250.7336 3092.7983)
  (1384.9348 3086.2524 1318.1592 3096.1891) (1448.4517 3063.3765 1384.9348 3086.2524) (1506.2288 3028.4549 1448.4517 3063.3765)
  (1556.009 2982.8518 1506.2288 3028.4549) (1595.8478 2928.3487 1556.009 2982.8518) (1624.1887 2867.0748 1595.8478 2928.3487)
  (1639.9248 2801.4235 1624.1887 2867.0748) (1642.4413 2733.9596 1639.9248 2801.4235) (1631.6398 2667.3185 1642.4413 2733.9596)
  (1607.9424 2604.1034 1631.6398 2667.3185) (1572.2748 2546.7839 1607.9424 2604.1034) (1534.0608 2506.1401 1572.2748 2546.7839)
  (1534.0608 2348.166 1534.0608 2506.1401) (1534.0608 2348.166 1609.5388 2401.849) (1609.5388 2401.849 1672.9843 2469.3285)
  (1672.9843 2469.3285 1721.9187 2547.9684) (1721.9187 2547.9684 1754.4305 2634.6967) (1754.4305 2634.6967 1769.2496 2726.1254)
  (1769.2496 2726.1254 1765.7971 2818.6829) (1765.7971 2818.6829 1744.2079 2908.7535) (1744.2079 2908.7535 1705.3254 2992.8188)
  (1705.3254 2992.8188 1650.6684 3067.5946) (1650.6684 3067.5946 1582.3721 3130.16) (1582.3721 3130.16 1503.1045 3178.0709)
  (1503.1045 3178.0709 1415.9621 3209.4557) (1415.9621 3209.4557 1324.3489 3223.0883) (1324.3489 3223.0883 1231.844 3218.4363)
  (1231.844 3218.4363 1142.0608 3195.6813) (1142.0608 3195.6813 1058.5067 3155.7123) (1058.5067 3155.7123 984.4456 3100.0906)
  (984.4456 3100.0906 922.7708 3030.989) (922.7708 3030.989 993.4681 2920.3324) (1070.4084 3006.5377 993.4681 2920.3324)
  (1333.7024 2108.2494 1296.1411 2092.691) (1296.1411 2092.691 1261.0933 2065.7979) (1261.0933 2065.7979 1234.2002 2030.7501)
  (1234.2002 2030.7501 1217.2945 1989.9361) (1217.2945 1989.9361 1211.5283 1946.1373) (1211.5283 1946.1373 1217.2945 1902.3385)
  (1217.2945 1902.3385 1234.2002 1861.5245) (1234.2002 1861.5245 1261.0933 1826.4767) (1261.0933 1826.4767 1296.1411 1799.5836)
  (1296.1411 1799.5836 1336.9551 1782.6779) (1336.9551 1782.6779 1380.7539 1776.9117) (1380.7539 1776.9117 1424.5528 1782.6779)
  (1424.5528 1782.6779 1465.3668 1799.5836) (1465.3668 1799.5836 1500.4145 1826.4767) (1500.4145 1826.4767 1527.3076 1861.5245)
  (1527.3076 1861.5245 1544.2134 1902.3385) (1544.2134 1902.3385 1549.9796 1946.1373) (1549.9796 1946.1373 1544.2134 1989.9361)
  (1544.2134 1989.9361 1527.3076 2030.7501) (1527.3076 2030.7501 1500.4145 2065.7979) (1500.4145 2065.7979 1465.3668 2092.691)
  (1465.3668 2092.691 1453.9582 2097.4166) (1453.9582 2682.505 1453.9582 2097.4166) (1053.1257 2682.505 1453.9582 2682.505)
  (758.3604 3143.8767 1053.1257 2682.505) (530.7504 2998.4592 758.3604 3143.8767) (595.4948 2897.1201 530.7504 2998.4592)
  (721.7658 2977.7932 595.4948 2897.1201) (987.2522 2562.2492 721.7658 2977.7932) (1333.7024 2562.2492 987.2522 2562.2492)
  (1333.7024 2461.4468 1333.7024 2562.2492) (906.9884 2461.4468 1333.7024 2461.4468) (906.9884 2337.348 906.9884 2461.4468)
  (1333.7024 2337.348 906.9884 2337.348) (1333.7024 2108.2494 1333.7024 2337.348) (1124.3904 3047.0796 1070.4084 3006.5377)
  (1185.2919 3076.2125 1124.3904 3047.0796) (1250.7336 3092.7983 1185.2919 3076.2125) (1318.1592 3096.1891 1250.7336 3092.7983)
  (1384.9348 3086.2524 1318.1592 3096.1891) (1448.4517 3063.3765 1384.9348 3086.2524) (1506.2288 3028.4549 1448.4517 3063.3765)
  (1556.009 2982.8518 1506.2288 3028.4549) (1595.8478 2928.3487 1556.009 2982.8518) (1624.1887 2867.0748 1595.8478 2928.3487)
  (1639.9248 2801.4235 1624.1887 2867.0748) (1642.4413 2733.9596 1639.9248 2801.4235) (1631.6398 2667.3185 1642.4413 2733.9596)
  (1607.9424 2604.1034 1631.6398 2667.3185) (1572.2748 2546.7839 1607.9424 2604.1034) (1534.0608 2506.1401 1572.2748 2546.7839)
  (1534.0608 2348.166 1534.0608 2506.1401) (1534.0608 2348.166 1609.5388 2401.849) (1609.5388 2401.849 1672.9843 2469.3285)
  (1672.9843 2469.3285 1721.9187 2547.9684) (1721.9187 2547.9684 1754.4305 2634.6967) (1754.4305 2634.6967 1769.2496 2726.1254)
  (1769.2496 2726.1254 1765.7971 2818.6829) (1765.7971 2818.6829 1744.2079 2908.7535) (1744.2079 2908.7535 1705.3254 2992.8188)
  (1705.3254 2992.8188 1650.6684 3067.5946) (1650.6684 3067.5946 1582.3721 3130.16) (1582.3721 3130.16 1503.1045 3178.0709)
  (1503.1045 3178.0709 1415.9621 3209.4557) (1415.9621 3209.4557 1324.3489 3223.0883) (1324.3489 3223.0883 1231.844 3218.4363)
  (1231.844 3218.4363 1142.0608 3195.6813) (1142.0608 3195.6813 1058.5067 3155.7123) (1058.5067 3155.7123 984.4456 3100.0906)
  (984.4456 3100.0906 922.7708 3030.989) (922.7708 3030.989 993.4681 2920.3324) (1070.4084 3006.5377 993.4681 2920.3324)))
;;; 보조 공간 빗금 (레이어 HAT) — 같은 기준점에서 선 (x1 y1 x2 y2), 보조 공간 x 2300 ~ 3300
(setq ed:PKS:*hatch* '(
  (3107.9004 5000.0 3300.0 4807.9004) (2795.4004 5000.0 3300.0 4495.4004) (2300.0 4924.017 3300.0 3924.017) (2300.0 4611.517 3300.0 3611.517)
  (2300.0 4040.1335 3300.0 3040.1335) (2300.0 3727.6335 3300.0 2727.6335) (2300.0 3156.25 3300.0 2156.25) (2300.0 2843.75 3300.0 1843.75)
  (2300.0 2272.3665 3300.0 1272.3665) (2300.0 1959.8665 3300.0 959.8665) (2300.0 1388.483 3300.0 388.483) (2300.0 1075.983 3300.0 75.983)
  (2300.0 504.5996 2804.5996 0.0) (2300.0 192.0996 2492.0996 0.0)))
;;; 전기차 충전 기호 (구획 레이어) — 전기차 구획 기준점에서 ("L" x1 y1 x2 y2) 선 / ("A" cx cy r 시작각 끝각) 호(도, 반시계)
(setq ed:PKS:*sym-ev* '(
  ("A" 1263.7129 2427.0957 822.2451 296.202 207.8774) ("L" 1265.6259 1641.4721 1289.8498 1603.7905) ("L" 1289.8498 1603.7905 1251.4517 1571.8785)
  ("A" 1275.694 1554.3511 29.9149 144.1328 300.637) ("L" 1290.9385 1528.6119 1325.8326 1547.817) ("L" 1325.8326 1547.817 1348.7701 1512.1364)
  ("L" 1348.7701 1512.1364 1371.7075 1476.4558) ("L" 1371.7075 1476.4558 1339.749 1452.6843) ("A" 1356.8361 1428.1297 29.9149 124.8333 281.3374)
  ("L" 1362.7169 1398.7985 1407.6904 1420.4823) ("L" 1407.6904 1420.4823 1431.9142 1382.8006) ("L" 1431.9142 1382.8006 1586.2147 1481.9935)
  ("A" 1509.2231 1572.1548 118.5613 310.4951 25.9007) ("L" 1615.8751 1623.9439 1649.7338 1645.7101) ("A" 1630.6614 1668.3871 29.6311 310.0653 32.4157)
  ("L" 1655.6755 1684.2711 1632.7854 1719.8779) ("A" 1607.9501 1703.716 29.6311 33.0546 115.4049) ("L" 1595.238 1730.4818 1561.3793 1708.7155)
  ("A" 1469.9861 1633.1903 118.5613 39.5696 114.9752) ("L" 1419.9265 1740.665 1265.6259 1641.4721) ("A" 794.0003 2386.5555 155.5153 217.5753 262.1425)
  ("L" 772.7398 2232.5004 908.4434 1972.4558) ("A" 1034.2658 2092.2441 173.7254 223.5927 273.4974) ("L" 1044.8637 1918.8423 1263.7129 1918.8423)
  ("L" 1263.7129 1918.8423 1482.5621 1918.8423) ("A" 1493.16 2092.2441 173.7254 266.5026 316.4073) ("L" 1618.9824 1972.4558 1754.686 2232.5004)
  ("A" 1733.4255 2386.5555 155.5153 277.8575 322.4247) ("L" 1856.6795 2291.7218 1879.2805 2656.1983)
  ("A" 1848.6752 2659.8664 30.8243 353.1656 89.0778) ("L" 1849.1713 2690.6867 1731.7016 2690.6867) ("A" 1623.8641 2721.2606 112.0878 344.171 195.829)
  ("L" 1516.0267 2690.6867 1263.7129 2690.6867) ("L" 1263.7129 2690.6867 1011.3991 2690.6867) ("A" 903.5617 2721.2606 112.0878 344.171 195.829)
  ("L" 795.7242 2690.6867 678.2545 2690.6867) ("A" 678.7506 2659.8664 30.8243 90.9222 186.8344) ("L" 648.1454 2656.1983 670.7463 2291.7218)
  ("L" 1263.7129 2238.2967 1683.0518 2238.2967) ("L" 1683.0518 2238.2967 1571.4076 2022.8765) ("A" 1457.1998 2106.0129 141.2624 274.4844 323.9476)
  ("L" 1468.2449 1965.1829 1263.7129 1965.1829) ("L" 1263.7129 1965.1829 1059.1809 1965.1829) ("A" 1070.226 2106.0129 141.2624 216.0524 265.5156)
  ("L" 956.0182 2022.8765 844.3741 2238.2967) ("L" 844.3741 2238.2967 1263.7129 2238.2967) ("A" 894.4327 2407.4446 92.9314 180.0 360.0)
  ("A" 894.4327 2407.4446 92.9314 360.0 180.0) ("A" 1632.9931 2407.4446 92.9314 180.0 360.0) ("A" 1632.9931 2407.4446 92.9314 360.0 180.0)))

;;; ---------- 설정 값 ----------
(defun ed:PKS:pos (v / x) (if (and v (setq x (distof (vl-string-trim " " v) 2)) (> x 0.0)) x))
;;; 0 이상 정수 문자열 → 정수 / nil
(defun ed:PKS:int (s)
  (if s (setq s (vl-string-trim " " s)))
  (if (and s (/= s "") (< (strlen s) 9) (vl-every '(lambda (c) (<= 48 c 57)) (vl-string->list s))) (atoi s))
)
(defun ed:PKS:typ (cfg / v)
  (setq v (atoi (cond ((ed:c1:cfg-get cfg "type")) ("1"))))
  (if (<= 1 v 4) v 1)
)
;;; 배치 대수: 연접은 일반형만 (그 밖 종류는 두 점)
(defun ed:PKS:cnt (cfg / v)
  (setq v (atoi (cond ((ed:c1:cfg-get cfg "cnt")) ("0"))))
  (if (and (member v ed:PKS:*cnts*) (= (ed:PKS:typ cfg) 1)) v 0)
)
;;; 스토퍼: 연접은 그리지 않음
(defun ed:PKS:stop (cfg) (and (/= (ed:c1:cfg-get cfg "stop") "0") (= (ed:PKS:cnt cfg) 0)))
(defun ed:PKS:aid-l (cfg) (= (ed:c1:cfg-get cfg "aid") "L"))
(defun ed:PKS:kind (typ) (nth (1- typ) ed:PKS:*kinds*))
(defun ed:PKS:th (cfg) (cond ((ed:PKS:pos (ed:c1:cfg-get cfg "th"))) (175.0)))
(defun ed:PKS:num0 (cfg) (cond ((ed:PKS:int (ed:c1:cfg-get cfg "num"))) (1)))
(defun ed:PKS:numon (cfg) (/= (ed:c1:cfg-get cfg "numon") "0"))
(defun ed:PKS:vs (cfg) (if (= (ed:c1:cfg-get cfg "vs") "-1") -1.0 1.0))
(defun ed:PKS:ang (cfg / x)
  (if (setq x (distof (cond ((ed:c1:cfg-get cfg "ang")) ("0")) 2)) (* pi (/ x 180.0)) 0.0)
)
(defun ed:PKS:num (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
;;; 규격 글자 "2.5 × 5.0"
(defun ed:PKS:size-txt (typ / k)
  (setq k (ed:PKS:kind typ))
  (strcat (rtos (/ (cadr k) 1000.0) 2 1) " × " (rtos (/ (caddr k) 1000.0) 2 1))
)
;;; 두 점 사이 길이 d 에 들어가는 대수 → (대수 남는길이). 짧으면 1대 (남는 길이 음수)
(defun ed:PKS:fit (typ d / w n)
  (setq w (cadr (ed:PKS:kind typ)) n (fix (/ (+ d 1e-6) w)))
  (setq n (max 1 (min n ed:PKS:*max-n*)))
  (list n (- d (* n w)))
)

;;; ---------- 구획 모양 (지역 좌표, 순수 계산) ----------
;;; 지역 좌표: x = 구획 줄 방향, y = 벽 쪽 끝 0 → 차로 쪽
;;; 조각: ("L" 레이어키 색 선종류키 (x y) (x y)) 선 / ("P" 레이어키 닫힘 ((x y) …)) 폴리선 / ("A" 레이어키 (cx cy) r 시작각 끝각) 호(도, 반시계)
;;;       ("T" (x0 y0 너비 길이) 글자) 칸의 번호
;;;  레이어키 "S" = 구획(SYM), "Y" = 기호(SYM, 미리보기에서 뺌), "H" = 빗금·휠체어(HAT), "D" = 차로선(Defpoints). 선종류키 "LT" = 차로선 선종류
(defun ed:PKS:rect (k x0 y0 x1 y1) (list "P" k T (list (list x1 y1) (list x0 y1) (list x0 y0) (list x1 y0))))
;;; 스토퍼 두 개: 차 자리 x0 ~ x0 + cw, 칸 아래 y0
(defun ed:PKS:stoppers (x0 y0 cw / len in y)
  (setq len ed:PKS:*stop-len* in (/ (- cw (* 2.0 len) ed:PKS:*stop-gap*) 2.0) y (+ y0 ed:PKS:*stop-y*))
  (if (< in (- ed:PKS:*stop-min* 1e-9))
    (setq in ed:PKS:*stop-in* len (/ (- cw (* 2.0 in) ed:PKS:*stop-gap*) 2.0)))
  (list (ed:PKS:rect "S" (+ x0 in) y (+ x0 in len) (+ y ed:PKS:*stop-t*))
        (ed:PKS:rect "S" (- (+ x0 cw) in len) y (- (+ x0 cw) in) (+ y ed:PKS:*stop-t*)))
)
;;; 칸 하나 (x0 y0 = 벽 쪽 왼쪽 모서리) → 조각 목록. 번호 조각은 따로 (ed:PKS:num-rect)
(defun ed:PKS:stall (typ x0 y0 stop aidl / k w L out mx mp c)
  (setq k (ed:PKS:kind typ) w (cadr k) L (caddr k))
  (cond
    ((= typ 3)
      ;; 장애인: 보조 공간이 오른쪽일 때 좌표, 왼쪽이면 칸 안에서 좌우를 뒤집음
      (setq mx (lambda (x) (+ x0 (if aidl (- w x) x)))
            mp (lambda (p) (list (mx (car p)) (+ y0 (cadr p))))
            c (- w ed:PKS:*aid-w*))
      (setq out (list (list "P" "S" nil (mapcar 'mp (list (list (car ed:PKS:*sign*) L) (list 0.0 L) (list 0.0 0.0) (list w 0.0) (list w L) (list (cadr ed:PKS:*sign*) L))))
                      (list "L" "S" nil nil (mp (list c 0.0)) (mp (list c L)))
                      (list "P" "S" T (mapcar 'mp (list (list (cadr ed:PKS:*sign*) (+ L (caddr ed:PKS:*sign*))) (list (car ed:PKS:*sign*) (+ L (caddr ed:PKS:*sign*)))
                                                         (list (car ed:PKS:*sign*) (- L (caddr ed:PKS:*sign*))) (list (cadr ed:PKS:*sign*) (- L (caddr ed:PKS:*sign*))))))))
      (foreach q (append ed:PKS:*hatch* ed:PKS:*sym-hc*)
        (setq out (cons (list "L" "H" nil nil (mp (list (car q) (cadr q))) (mp (list (caddr q) (cadddr q)))) out)))
      (if stop (setq out (append out (ed:PKS:stoppers (if aidl (+ x0 ed:PKS:*aid-w*) x0) y0 c)))))
    (T
      (setq out (list (ed:PKS:rect "S" x0 y0 (+ x0 w) (+ y0 L))))
      (cond (stop (setq out (append out (ed:PKS:stoppers x0 y0 w))))
            ((/= typ 4) (setq out (append out (list (list "L" "S" nil nil (list (+ x0 w) y0) (list x0 (+ y0 L))))))))
      (if (= typ 4)
        (foreach q ed:PKS:*sym-ev*
          (setq out (cons (if (= (car q) "L")
                            (list "L" "Y" nil nil (list (+ x0 (nth 1 q)) (+ y0 (nth 2 q))) (list (+ x0 (nth 3 q)) (+ y0 (nth 4 q))))
                            (list "A" "Y" (list (+ x0 (nth 1 q)) (+ y0 (nth 2 q))) (nth 3 q) (nth 4 q) (nth 5 q)))
                          out))))))
  out
)
;;; 번호를 쓰는 칸 (x0 y0 너비 길이) — 장애인은 차 자리
(defun ed:PKS:num-rect (typ x0 y0 aidl / k)
  (setq k (ed:PKS:kind typ))
  (if (= typ 3)
    (list (if aidl (+ x0 ed:PKS:*aid-w*) x0) y0 (- (cadr k) ed:PKS:*aid-w*) (caddr k))
    (list x0 y0 (cadr k) (caddr k)))
)
;;; 칸 자리 → (((x0 y0) …) 차로선y 차로선길이). 연접: 벽 쪽 줄 (n+1)/2 대 + 차로 쪽 줄 나머지 (오른쪽에 맞춤)
(defun ed:PKS:slots (typ n tandem / k w L nb nf i out)
  (setq k (ed:PKS:kind typ) w (cadr k) L (caddr k) i 0)
  (if tandem
    (progn
      (setq nb (/ (1+ n) 2) nf (- n nb))
      (while (< i nb) (setq out (cons (list (* i w) 0.0) out) i (1+ i)))
      (setq i 0)
      (while (< i nf) (setq out (cons (list (* (+ (- nb nf) i) w) L) out) i (1+ i)))
      (list (reverse out) (+ (if (> nf 0) (* 2.0 L) L) ed:PKS:*lane*) (* nb w)))
    (progn
      (while (< i n) (setq out (cons (list (* i w) 0.0) out) i (1+ i)))
      (list (reverse out) (+ L ed:PKS:*lane*) (* n w))))
)
;;; 종류 typ n 대 → 조각 목록 (칸들 · 차로선 · 번호)
(defun ed:PKS:pieces (typ n tandem stop aidl numon start / sl out i s)
  (setq sl (ed:PKS:slots typ n tandem) i 0)
  (foreach s (car sl)
    (setq out (append out (ed:PKS:stall typ (car s) (cadr s) (and stop (not tandem)) aidl))))
  (setq out (append out (list (list "L" "D" ed:PKS:*col-l* "LT" (list 0.0 (cadr sl)) (list (caddr sl) (cadr sl))))))
  (if numon
    (foreach s (car sl)
      (setq out (append out (list (list "T" (ed:PKS:num-rect typ (car s) (cadr s) aidl) (strcat "P" (itoa (+ start i)))))) i (1+ i))))
  out
)

;;; ---------- 좌표 ----------
;;; 틀 fr = (기준점 각도 vs) 현재 UCS — 기준점 = 첫 구획의 벽 쪽 모서리, 각도 = 구획 줄 방향, vs = 차로 쪽 (1 왼쪽 / -1 오른쪽)
;;; 지역 (x y) → UCS 점
(defun ed:PKS:pt (fr x y / b a s)
  (setq b (car fr) a (cadr fr) s (caddr fr))
  (list (+ (car b) (* x (cos a)) (- (* y s (sin a))))
        (+ (cadr b) (* x (sin a)) (* y s (cos a)))
        (cond ((caddr b)) (0.0)))
)
;;; UCS 점 p 가 기준점 b·각도 a 의 줄에서 어느 쪽인가 → 1 (왼쪽) / -1 (오른쪽) / nil (줄 위)
(defun ed:PKS:side (b a p / c)
  (setq c (- (* (cos a) (- (cadr p) (cadr b))) (* (sin a) (- (car p) (car b)))))
  (cond ((> c 1e-6) 1.0) ((< c -1e-6) -1.0))
)
(defun ed:PKS:ucs-ang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
;;; 번호 회전 (WCS, 라디안): 구획 줄 방향을 바로 읽히게 (-90도 초과 ~ 90도) → 0 ~ 2π
(defun ed:PKS:rot (a / r)
  (setq r (+ a (ed:PKS:ucs-ang)))
  (setq r (rem (+ (rem r (* 2.0 pi)) (* 2.0 pi)) (* 2.0 pi)))
  (if (and (> r (+ (/ pi 2.0) 1e-9)) (<= r (+ (* 1.5 pi) 1e-9))) (setq r (- r pi)))
  (if (< r 0.0) (setq r (+ r (* 2.0 pi))))
  (if (> r (- (* 2.0 pi) 1e-9)) 0.0 r)
)

;;; ---------- 그리기 ----------
(defun ed:PKS:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 선종류 nm 이 도면에 있게 함 (선종류 파일에서 불러옴, 없으면 *ltdefs* 정의로 만듦) → nm / nil (ED_WDR 0.1.0 과 같은 방식)
(defun ed:PKS:ltype (nm / lts f d)
  (if (not (tblsearch "LTYPE" nm))
    (progn
      (setq lts (vla-get-Linetypes (ed:PKS:doc)))
      (foreach f ed:PKS:*lin-files*
        (if (and (not (tblsearch "LTYPE" nm)) (findfile f))
          (vl-catch-all-apply 'vla-Load (list lts nm f))))
      (if (and (not (tblsearch "LTYPE" nm)) (setq d (assoc nm ed:PKS:*ltdefs*)))
        (vl-catch-all-apply 'entmake
          (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                              (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                              (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                        (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d)))))))))
  (if (tblsearch "LTYPE" nm) nm)
)
;;; 레이어 (없으면 색 col 로 만듦, 있으면 그대로) → 이름 (만들지 못하면 현재 레이어)
(defun ed:PKS:layer (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:PKS:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) (cdr (assoc 2 (tblsearch "LAYER" nm))) (getvar "CLAYER"))
)
;;; 레이어·선종류 준비 → (("S" . 구획) ("Y" . 구획) ("H" . 빗금) ("T" . 번호) ("D" . 차로선) ("LT" . 선종류 / nil))
(defun ed:PKS:lays (/ s)
  (setq s (ed:PKS:layer ed:PKS:*lay-s* ed:PKS:*col-s*))
  (list (cons "S" s) (cons "Y" s)
        (cons "H" (ed:PKS:layer ed:PKS:*lay-h* ed:PKS:*col-h*))
        (cons "T" (ed:PKS:layer ed:PKS:*lay-t* ed:PKS:*col-t*))
        (cons "D" (ed:PKS:layer ed:PKS:*lay-l* ed:PKS:*col-l*))
        (cons "LT" (cond ((ed:PKS:ltype ed:PKS:*lt-l*)) ((ed:PKS:ltype ed:PKS:*lt-alt*)))))
)
(defun ed:PKS:w (fr p) (trans (ed:PKS:pt fr (car p) (cadr p)) 1 0))
;;; 조각 하나 그리기 → 객체 / nil.  tx = (회전 sv 왼쪽맞춤 높이 스타일) 번호 글자
;;;  번호 자리 = 대각선이 닿지 않는 두 모서리(벽 쪽 왼쪽 · 차로 쪽 오른쪽) 가운데 글자 아래쪽에 있는 것 (sv = 글자 위쪽이 지역 y 와 같은 쪽이면 1)
;;;  그 모서리가 글자 왼쪽이면 왼쪽 아래 맞춤, 오른쪽이면 오른쪽 아래 맞춤. 대각선이 없는 장애인(차 자리)·전기차·스토퍼 형식도 같은 모서리
(defun ed:PKS:emit (fr pc lays tx / lt c a1 a2 x p r)
  (cond
    ((= (car pc) "L")
      (setq lt (if (nth 3 pc) (cdr (assoc (nth 3 pc) lays))))
      (entmakex (append (list '(0 . "LINE") (cons 8 (cdr (assoc (cadr pc) lays))))
                        (if (caddr pc) (list (cons 62 (caddr pc))))
                        (if lt (list (cons 6 lt)))
                        (list (cons 10 (ed:PKS:w fr (nth 4 pc))) (cons 11 (ed:PKS:w fr (nth 5 pc)))))))
    ((= (car pc) "P")
      (setq p (mapcar '(lambda (q) (ed:PKS:w fr q)) (nth 3 pc)))
      (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (cdr (assoc (cadr pc) lays)))
                              '(100 . "AcDbPolyline") (cons 90 (length p)) (cons 70 (if (caddr pc) 1 0)) (cons 38 (caddr (car p))))
                        (mapcar '(lambda (q) (list 10 (car q) (cadr q))) p))))
    ((= (car pc) "A")
      (setq x (caddr pc) r (cadddr pc)
            c (ed:PKS:w fr x)
            a1 (angle (ed:PKS:p2 c) (ed:PKS:p2 (ed:PKS:w fr (list (+ (car x) (* r (cos (* pi (/ (nth 4 pc) 180.0))))) (+ (cadr x) (* r (sin (* pi (/ (nth 4 pc) 180.0)))))))))
            a2 (angle (ed:PKS:p2 c) (ed:PKS:p2 (ed:PKS:w fr (list (+ (car x) (* r (cos (* pi (/ (nth 5 pc) 180.0))))) (+ (cadr x) (* r (sin (* pi (/ (nth 5 pc) 180.0))))))))))
      ;; 차로 쪽이 오른쪽(vs -1)이면 지역 좌표가 뒤집혀 반시계 방향이 바뀌므로 시작·끝을 바꿈
      (if (< (caddr fr) 0) (setq x a1 a1 a2 a2 x))
      (entmakex (list '(0 . "ARC") (cons 8 (cdr (assoc (cadr pc) lays))) (cons 10 c) (cons 40 r) (cons 50 a1) (cons 51 a2))))
    ((= (car pc) "T")
      (setq x (cadr pc)
            p (ed:PKS:w fr (if (> (cadr tx) 0)
                             (list (+ (car x) ed:PKS:*tin*) (+ (cadr x) ed:PKS:*tin*))
                             (list (- (+ (car x) (caddr x)) ed:PKS:*tin*) (- (+ (cadr x) (cadddr x)) ed:PKS:*tin*)))))
      (entmakex (list '(0 . "TEXT") (cons 8 (cdr (assoc "T" lays))) (cons 7 (nth 4 tx)) (cons 10 p) (cons 11 p)
                      (cons 40 (nth 3 tx)) (cons 1 (caddr pc)) (cons 50 (car tx)) (cons 72 (if (caddr tx) 0 2)) '(73 . 1)))))
)
(defun ed:PKS:p2 (p) (list (car p) (cadr p)))
;;; 구획 그리기: 기준점 b (UCS), 각도 a (UCS 라디안), 차로 쪽 vs, 종류 typ, 대수 n, 연접 tandem, 설정 cfg (스토퍼·보조 공간·번호)
;;;  → (그린 객체 목록 다음번호)
(defun ed:PKS:make (b a vs typ n tandem cfg / fr lays numon start made e pc rot su tx)
  (setq fr (list b a vs) numon (ed:PKS:numon cfg) start (ed:PKS:num0 cfg)
        lays (ed:PKS:lays) rot (ed:PKS:rot a)
        su (if (> (cos (- rot (+ a (ed:PKS:ucs-ang)))) 0.0) 1 -1)
        tx (list rot (* su (fix vs)) (> vs 0) (ed:PKS:th cfg) (if (tblsearch "STYLE" ed:PKS:*style*) ed:PKS:*style* (getvar "TEXTSTYLE"))))
  (foreach pc (ed:PKS:pieces typ n tandem (ed:PKS:stop cfg) (ed:PKS:aid-l cfg) numon start)
    (if (setq e (ed:PKS:emit fr pc lays tx)) (setq made (cons e made))))
  (list (reverse made) (if numon (+ start n) start))
)

;;; ---------- 미리보기 ----------
;;; 미리보기를 쓰는가: 대화창 없이 진행하는 때(스크립트)가 아니고, grread·grvecs 가 있는 CAD
(defun ed:PKS:pv-ok () (and (not (ed:PKS:no-dlg-p)) (not ed:PKS:*nopv*) grread grvecs T))
;;; 미리보기 선 목록 (grvecs 꼴, UCS): 구획 선·스토퍼·대각선·차로선 (기호·빗금은 뺌)
(defun ed:PKS:vecs (b a vs typ n tandem cfg / fr out pc ps)
  (setq fr (list b a vs))
  (foreach pc (ed:PKS:pieces typ n tandem (ed:PKS:stop cfg) (ed:PKS:aid-l cfg) nil 1)
    (cond
      ((and (= (car pc) "L") (member (cadr pc) '("S" "D")))
        (setq out (append out (list (if (= (cadr pc) "D") ed:PKS:*pv-lane* ed:PKS:*pv-col*)
                                    (ed:PKS:pt fr (car (nth 4 pc)) (cadr (nth 4 pc)))
                                    (ed:PKS:pt fr (car (nth 5 pc)) (cadr (nth 5 pc)))))))
      ((and (= (car pc) "P") (= (cadr pc) "S"))
        (setq ps (mapcar '(lambda (q) (ed:PKS:pt fr (car q) (cadr q))) (nth 3 pc)))
        (if (caddr pc) (setq ps (append ps (list (car ps)))))
        (while (cdr ps)
          (setq out (append out (list ed:PKS:*pv-col* (car ps) (cadr ps))) ps (cdr ps))))))
  out
)
;;; 켜 둔 객체 스냅을 점 p (UCS) 에 적용 → 스냅 점 / p
(defun ed:PKS:snap (p / m s q)
  (setq m (getvar "OSMODE"))
  (if (and (> m 0) (= 0 (logand m 16384)))
    (progn
      (foreach x ed:PKS:*snaps* (if (= (car x) (logand m (car x))) (setq s (if s (strcat s "," (cdr x)) (cdr x)))))
      (if (and s (setq q (vl-catch-all-apply 'osnap (list p s))) (not (vl-catch-all-error-p q)) (listp q)) q p))
    p)
)
;;; 직교(ORTHOMODE 1)면 기준점 o 에서 가로·세로 가운데 가까운 쪽으로 (UCS)
(defun ed:PKS:ortho (o p)
  (cond ((or (null o) (/= (getvar "ORTHOMODE") 1)) p)
        ((>= (abs (- (car p) (car o))) (abs (- (cadr p) (cadr o)))) (list (car p) (cadr o) (cond ((caddr o)) (0.0))))
        (T (list (car o) (cadr p) (cond ((caddr o)) (0.0)))))
)
;;; 커서를 따라다니는 미리보기 (grread). vf = 점(UCS) → grvecs 목록 / nil, keys = 받는 글자 목록, o = 직교 기준점 (nil = 직교 안 봄)
;;;  → 클릭한 점 (UCS, 스냅·직교 적용) / 글자 / nil (Enter·Space·오른쪽 클릭)
;;;  F8 (grread 값 (2 15))·Ctrl+L ((11 -1)) = 직교, F3 ((2 6)) = 객체 스냅 켜기/끄기 — grread 중에는 CAD 가 이 키를 처리하지 않음
;;;  (LT 2027·BricsCAD·ZWCAD·GstarCAD 확인 2026-12-11. 오른쪽 클릭은 LT (11 0)·GstarCAD (25 …) 라 Ctrl+L 과 다름)
(defun ed:PKS:drag (msg vf keys o / go r g k p lp xo shown)
  (setq xo (ed:PKS:xor-p))
  (prompt msg)
  (setq go T)
  (while go
    (setq g (grread T 15 0))
    (cond
      ((member (car g) '(3 5))
        (setq lp (cadr g) p (ed:PKS:pick lp o))
        (if (= (car g) 3)
          (setq r p go nil)
          (setq shown (ed:PKS:show shown (apply vf (list p)) xo))))
      ((or (equal g '(2 15)) (equal g '(11 -1)))
        (setvar "ORTHOMODE" (if (= (getvar "ORTHOMODE") 1) 0 1))
        (prompt (strcat (if (= (getvar "ORTHOMODE") 1) "\n<직교 켜기>" "\n<직교 끄기>") msg))
        (if lp (setq shown (ed:PKS:show shown (apply vf (list (ed:PKS:pick lp o))) xo))))
      ((equal g '(2 6))
        (setvar "OSMODE" (boole 6 (getvar "OSMODE") 16384))
        (prompt (strcat (if (= 0 (logand (getvar "OSMODE") 16384)) "\n<객체 스냅 켜기>" "\n<객체 스냅 끄기>") msg))
        (if lp (setq shown (ed:PKS:show shown (apply vf (list (ed:PKS:pick lp o))) xo))))
      ((= (car g) 2)
        (setq k (cadr g))
        (cond ((member k '(13 32)) (setq go nil))
              ((and (< 32 k 127) (member (strcase (chr k)) keys)) (setq r (strcase (chr k)) go nil))))
      ((member (car g) '(11 25)) (setq go nil))))
  (ed:PKS:show shown nil xo)
  (redraw)
  r
)
;;; 커서 점 q (UCS) → 객체 스냅, 스냅이 안 잡히면 직교 (기준점 o)
(defun ed:PKS:pick (q o / p)
  (setq p (ed:PKS:snap q))
  (if (equal p q 1e-9) (ed:PKS:ortho o p) p)
)
;;; GstarCAD 는 redraw 로 grvecs 가 지워지지 않음 (커서를 따라 자국) → XOR 로 그리고 같은 것을 한 번 더 그려 지움 (2026-12-11 확인)
(defun ed:PKS:xor-p () (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
(setq ed:PKS:*shown* nil)
;;; 미리보기 바꾸기: old = 지금 보이는 것, nv = 새 grvecs 목록 / nil → 이제 보이는 것
(defun ed:PKS:show (old nv xo)
  (if xo
    (progn
      (if old (grvecs old))
      (if nv (grvecs (setq nv (ed:PKS:xor-vecs nv))))
      (setq ed:PKS:*shown* nv))
    (progn (redraw) (if nv (grvecs nv)) nv))
)
;;; 오류·Esc 로 끝날 때 GstarCAD XOR 미리보기 지우기
(defun ed:PKS:show-clear ()
  (if ed:PKS:*shown* (vl-catch-all-apply 'grvecs (list ed:PKS:*shown*)))
  (setq ed:PKS:*shown* nil)
)
;;; XOR 용 목록: 색 + 256 (XOR 잉크), 같은 선(방향 무관)은 한 번만 — 두 번 그리면 서로 지워짐 (이웃 칸이 함께 쓰는 변)
(defun ed:PKS:xor-vecs (v / out ks k a b sa sb)
  (while v
    (setq a (cadr v) b (caddr v)
          sa (strcat (rtos (car a) 2 3) "," (rtos (cadr a) 2 3))
          sb (strcat (rtos (car b) 2 3) "," (rtos (cadr b) 2 3))
          k (if (< sa sb) (strcat sa ";" sb) (strcat sb ";" sa)))
    (if (not (member k ks))
      (setq ks (cons k ks) out (cons b (cons a (cons (+ 256 (car v)) out)))))
    (setq v (cdddr v)))
  (reverse out)
)

;;; ---------- 대화창 ----------
(setq ed:PKS:*dcl*
  '("ed_pks : dialog {"
    "  label = \"주차 구획 (ED_PKS)\";"
    "  : boxed_radio_column {"
    "    key = \"type\"; label = \"구획 종류 (주차장법 시행규칙 제3조, m)\";"
    "    : radio_button { key = \"t1\"; label = \"일반형 2.5 × 5.0\"; }"
    "    : radio_button { key = \"t2\"; label = \"경형 2.0 × 3.6\"; }"
    "    : radio_button { key = \"t3\"; label = \"장애인전용 3.3 × 5.0 - 보조 공간 1.0 포함\"; }"
    "    : radio_button { key = \"t4\"; label = \"전기차 2.5 × 5.0 - 충전 기호\"; }"
    "  }"
    "  : boxed_radio_column {"
    "    key = \"cnt\"; label = \"배치\";"
    "    : radio_button { key = \"c0\"; label = \"두 점 - 벽 쪽 두 점 사이에 들어가는 만큼, 차로 쪽 선택\"; }"
    "    : radio_button { key = \"c3\"; label = \"연접 3대 (2 + 1) - 위치 한 번 클릭\"; }"
    "    : radio_button { key = \"c4\"; label = \"연접 4대 (2 + 2) - 위치 한 번 클릭\"; }"
    "    : radio_button { key = \"c5\"; label = \"연접 5대 (3 + 2) - 위치 한 번 클릭\"; }"
    "    : text { label = \"연접은 일반형만, 앞뒤로 세움 (/ 표시, 스토퍼 없음)\"; }"
    "  }"
    "  : boxed_column { label = \"표시\";"
    "    : toggle { key = \"stop\"; label = \"스토퍼 있음 (있으면 / 를 그리지 않음)\"; }"
    "    : radio_row { key = \"aid\";"
    "      : radio_button { key = \"ar\"; label = \"장애인 보조 공간 오른쪽\"; }"
    "      : radio_button { key = \"al\"; label = \"왼쪽\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"번호 (P1 꼴)\";"
    "    : toggle { key = \"numon\"; label = \"번호 쓰기\"; }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"num\"; label = \"시작 번호 P\"; edit_width = 6; fixed_width = true; }"
    "      : edit_box { key = \"th\"; label = \"글자 높이\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "  }"
    "  : text { label = \"레이어: 구획·기호 SYM · 빗금·휠체어 HAT · 번호 TEX · 차로선 Defpoints (HID, 151번색, 구획 끝에서 6m)\"; }"
    "  : text { key = \"msg\"; width = 72; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"그리기 시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:PKS:*nodlg* 를 켬
(defun ed:PKS:no-dlg-p () (or ed:PKS:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 종류에 따라 칸 켜고 끄기: 연접은 일반형만, 스토퍼는 두 점만, 보조 공간은 장애인만
(defun ed:PKS:dlg-sync (/ on gen)
  (setq on (= (get_tile "numon") "1") gen (= (get_tile "type") "t1"))
  (if (not gen) (set_tile "cnt" "c0"))
  (mode_tile "cnt" (if gen 0 1))
  (mode_tile "stop" (if (= (get_tile "cnt") "c0") 0 1))
  (mode_tile "aid" (if (= (get_tile "type") "t3") 0 1))
  (mode_tile "num" (if on 0 1))
  (mode_tile "th" (if on 0 1))
)
(defun ed:PKS:dlg-init (cfg)
  (set_tile "type" (strcat "t" (itoa (ed:PKS:typ cfg))))
  (set_tile "cnt" (strcat "c" (itoa (ed:PKS:cnt cfg))))
  (set_tile "stop" (if (= (ed:c1:cfg-get cfg "stop") "0") "0" "1"))
  (set_tile "aid" (if (ed:PKS:aid-l cfg) "al" "ar"))
  (set_tile "numon" (if (ed:PKS:numon cfg) "1" "0"))
  (set_tile "num" (itoa (ed:PKS:num0 cfg)))
  (set_tile "th" (ed:PKS:num (ed:PKS:th cfg)))
  (set_tile "msg" "")
  (foreach k '("type" "cnt" "numon") (action_tile k "(ed:PKS:dlg-sync)"))
  (ed:PKS:dlg-sync)
)
;;; 대화창 칸 → cfg (검사 없이)
(defun ed:PKS:dlg-grab (cfg)
  (setq cfg (ed:c1:cfg-set cfg "type" (substr (get_tile "type") 2))
        cfg (ed:c1:cfg-set cfg "cnt" (substr (get_tile "cnt") 2))
        cfg (ed:c1:cfg-set cfg "stop" (if (= (get_tile "stop") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "aid" (if (= (get_tile "aid") "al") "L" "R"))
        cfg (ed:c1:cfg-set cfg "numon" (if (= (get_tile "numon") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "num" (vl-string-trim " " (get_tile "num")))
        cfg (ed:c1:cfg-set cfg "th" (vl-string-trim " " (get_tile "th"))))
  cfg
)
;;; 값 검사 → 안내 글 / nil (문제 없음). 번호를 쓸 때만 번호·글자 높이를 봄
(defun ed:PKS:dlg-check (cfg)
  (cond
    ((not (ed:PKS:numon cfg)) nil)
    ((null (ed:PKS:int (ed:c1:cfg-get cfg "num"))) "시작 번호는 0 이상의 정수로 넣으세요.")
    ((null (ed:PKS:pos (ed:c1:cfg-get cfg "th"))) "글자 높이는 0보다 큰 숫자로 넣으세요.")
    (T nil))
)
;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:PKS:dlg (cfg / path id st er)
  (setq path (ed:c1:dcl-write ed:PKS:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_pks" id))
    (progn
      (ed:PKS:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:PKS:dlg-grab cfg) er (ed:PKS:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_PKS] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1) (progn (ed:c1:cfg-save "ED_PKS" cfg) cfg))
)

;;; ---------- 명령 ----------
;;; 종류별 대수 (일반 경형 장애인 전기차) 에 typ 을 n 대 더함
(defun ed:PKS:tot-add (tot typ n / i out)
  (setq i 1)
  (foreach x tot (setq out (cons (if (= i typ) (+ x n) x) out) i (1+ i)))
  (reverse out)
)
;;; 한 줄 안내: 종류 · 배치 · 스토퍼 · 번호
(defun ed:PKS:brief (cfg / typ cnt)
  (setq typ (ed:PKS:typ cfg) cnt (ed:PKS:cnt cfg))
  (strcat (car (ed:PKS:kind typ)) " " (ed:PKS:size-txt typ)
          " · " (if (= cnt 0) "두 점" (strcat "연접 " (itoa cnt) "대"))
          (cond ((ed:PKS:stop cfg) " · 스토퍼 있음") ((member typ '(1 2)) " · / 표시") (T ""))
          (if (= typ 3) (if (ed:PKS:aid-l cfg) " · 보조 공간 왼쪽" " · 보조 공간 오른쪽") "")
          " · " (if (ed:PKS:numon cfg) (strcat "번호 P" (itoa (ed:PKS:num0 cfg)) "부터") "번호 없음"))
)
(defun ed:PKS:side-txt (cfg) (if (< (ed:PKS:vs cfg) 0) "오른쪽" "왼쪽"))
;;; 스크립트 실행 중 S: 대화창 대신 번호로 (자동 시험)
(defun ed:PKS:ask-type (cfg / v)
  (initget 6)
  (setq v (getint (strcat "\n구획 종류 번호 [1 일반형 / 2 경형 / 3 장애인전용 / 4 전기차] <" (itoa (ed:PKS:typ cfg)) ">: ")))
  (if (and v (<= 1 v 4)) (setq cfg (ed:c1:cfg-set cfg "type" (itoa v))))
  (initget 4)
  (setq v (getint (strcat "\n배치 [0 두 점 / 3 · 4 · 5 연접 대수 (일반형만)] <" (itoa (ed:PKS:cnt cfg)) ">: ")))
  (if (and v (member v ed:PKS:*cnts*)) (setq cfg (ed:c1:cfg-set cfg "cnt" (itoa v))))
  cfg
)
;;; 둘째 점 물음 (두 점): 미리보기면 첫 점에서 커서까지 들어가는 만큼 지난번 차로 쪽으로 → 점 (UCS) / nil
(defun ed:PKS:ask-p2 (p1 typ cfg pv / msg)
  (setq msg "\n구획 줄 둘째 점 지정 (두 점 사이에 들어가는 만큼): ")
  (if pv
    (ed:PKS:drag msg '(lambda (p / d) (if (> (setq d (distance (ed:PKS:p2 p1) (ed:PKS:p2 p))) 1e-6)
                                       (ed:PKS:vecs p1 (angle p1 p) (ed:PKS:vs cfg) typ (car (ed:PKS:fit typ d)) nil cfg)))
                 nil p1)
    (getpoint p1 msg))
)
;;; 차로 쪽 물음 (두 점): 미리보기면 구획이 커서 쪽으로 → 1 / -1 / nil (빈 Enter = 지난번 쪽)
(defun ed:PKS:ask-side (p1 a typ n cfg pv / msg r)
  (setq msg (strcat "\n차로 쪽 지정 <같은 쪽 — 첫 점에서 둘째 점을 볼 때 " (ed:PKS:side-txt cfg) ">: "))
  (setq r (if pv
            (ed:PKS:drag msg '(lambda (p / s) (if (setq s (ed:PKS:side p1 a p)) (ed:PKS:vecs p1 a s typ n nil cfg))) nil nil)
            (getpoint p1 msg)))
  (if (listp r) (if r (ed:PKS:side p1 a r)))
)

(defun c:ED_PKS (/ *error* st cfg c2 run worked typ cnt pv p1 p2 a d vs fit n r tot msg)
  (defun *error* (msg)
    (ed:PKS:show-clear)
    (redraw)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PKS] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_PKS" ed:PKS:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil tot (list 0 0 0 0))
  ;; 대화창이 먼저 (취소 = 끝)
  (cond ((ed:PKS:no-dlg-p))
        ((setq c2 (ed:PKS:dlg cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq typ (ed:PKS:typ cfg) cnt (ed:PKS:cnt cfg) pv (ed:PKS:pv-ok) p1 nil a nil vs nil n nil fit nil)
    (ed:c1:say (strcat "[ED_PKS] " (ed:PKS:brief cfg) " (빈 Enter = " (if worked "끝" "대화창") ")"))
    (if (= cnt 0)
      ;; 두 점 → 차로 쪽
      (progn
        (initget "S")
        (setq p1 (getpoint (strcat "\n구획 줄 첫 점 지정 (벽·경계선 쪽 구획 끝) 또는 [대화창(S)] <" (if worked "끝" "대화창") ">: ")))
        (if (and p1 (listp p1))
          (if (setq p2 (ed:PKS:ask-p2 p1 typ cfg pv))
            (if (< (setq d (distance (ed:PKS:p2 p1) (ed:PKS:p2 p2))) 1e-6)
              (progn (ed:c1:say "  → 두 점이 같습니다") (setq p1 'skip))
              (setq a (angle p1 p2) fit (ed:PKS:fit typ d) n (car fit)
                    vs (cond ((ed:PKS:ask-side p1 a typ n cfg pv)) ((ed:PKS:vs cfg)))))
            (setq p1 'skip))))
      ;; 연접: 위치 한 번 클릭 (미리보기)
      (progn
        (setq a (ed:PKS:ang cfg) vs (ed:PKS:vs cfg) n cnt
              msg (strcat "\n배치할 위치 지정 (벽 쪽 줄 첫 구획의 벽 쪽 모서리) 또는 [회전(R)/뒤집기(F)/대화창(S)] <" (if worked "끝" "대화창") ">: "))
        (setq p1 (if pv
                   (ed:PKS:drag msg '(lambda (p) (ed:PKS:vecs p a vs typ n T cfg)) '("R" "F" "S") nil)
                   (progn (initget "R F S") (getpoint msg))))))
    (cond
      ((eq p1 'skip))
      ;; 그리기 전 빈 Enter = 대화창 다시 (취소 = 끝), 그린 뒤 = 끝
      ((null p1)
        (cond (worked (setq run nil))
              ((ed:PKS:no-dlg-p) (setq run nil))
              ((setq c2 (ed:PKS:dlg cfg)) (setq cfg c2))
              (T (setq run nil))))
      ((= p1 "S")
        (cond ((ed:PKS:no-dlg-p) (setq cfg (ed:PKS:ask-type cfg)) (ed:c1:cfg-save "ED_PKS" cfg))
              ((setq c2 (ed:PKS:dlg cfg)) (setq cfg c2))))
      ((= p1 "R")
        (setq cfg (ed:c1:cfg-set cfg "ang" (ed:PKS:num (rem (+ (* 180.0 (/ a pi)) 90.0) 360.0))))
        (ed:c1:cfg-save "ED_PKS" cfg))
      ((= p1 "F")
        (setq cfg (ed:c1:cfg-set cfg "vs" (if (< vs 0) "1" "-1")))
        (ed:c1:cfg-save "ED_PKS" cfg))
      ((listp p1)
        (setq r (ed:PKS:make p1 a vs typ n (> cnt 0) cfg)
              cfg (ed:c1:cfg-set cfg "vs" (if (< vs 0) "-1" "1"))
              cfg (ed:c1:cfg-set cfg "num" (itoa (cadr r)))
              worked T
              tot (ed:PKS:tot-add tot typ n))
        (ed:c1:cfg-save "ED_PKS" cfg)
        (ed:c1:say (strcat "  → " (car (ed:PKS:kind typ)) " " (itoa n) "대"
                           (if (ed:PKS:numon cfg) (strcat " · 번호 P" (itoa (- (cadr r) n)) (if (> n 1) (strcat "~P" (itoa (1- (cadr r)))) "")) "")
                           (cond ((null fit) "")
                                 ((< (cadr fit) -1e-6) " · 두 점 사이가 구획 너비보다 짧아 1대")
                                 ((> (cadr fit) 1e-6) (strcat " · 남는 길이 " (ed:PKS:num (cadr fit))))
                                 (T "")))))))
  (if worked
    (ed:c1:say (strcat "[ED_PKS] 그린 구획 일반형 " (itoa (nth 0 tot)) " · 경형 " (itoa (nth 1 tot))
                       " · 장애인전용 " (itoa (nth 2 tot)) " · 전기차 " (itoa (nth 3 tot)) " · 합계 " (itoa (apply '+ tot)) "대")))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 주차 구획 로드 완료 — 명령: ED_PKS")
(princ)
