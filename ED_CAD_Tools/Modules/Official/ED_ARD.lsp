;;;@ID        ED_ARD
;;;@이름      실 경계 만들기
;;;@분류      Quantity
;;;@명령      ED_ARD
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-12-09 '구현 완료 부분은 실행한 것으로 한다' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.7 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.1.6 중심선과 같은 줄에 놓인 구조벽 선(중심선 위 칸막이)은 나누는 선으로 쓰지 않음 — 중심선이 칸막이 끝에서 끊겨 벽 두께 안 100 토막이 벽 없음으로 판단되어 샤워실이 세면실과 합쳐지던 것 고침 (관리자 2026-12-07)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 평면을 선택하면 각 실의 경계를 닫힌 폴리선으로 만듭니다.
;;; 사용법 : ED_ARD → 구조벽 선 찍기 (Enter = 기억한 레이어, N = 이름 입력) → 평면을 창으로 선택 → Enter.
;;;          창(또는 걸치기)으로 선택하면 창 둘레 1000 안에 걸친 중심선·구조벽·창호도 함께 읽고 (창 끝이 벽을 잘라도 됨),
;;;          실 경계는 가운데(범위 중심)가 선택한 창 안인 실만 만듦. 하나씩 찍거나 ALL 이면 선택한 것만 읽고 모두 만듦
;;;          실마다 ARE 레이어 닫힌 폴리선이 생김
;;; 구조벽 : 찍은 선의 레이어 (블록 안 선은 그 선의 레이어, 0 레이어면 블록의 레이어). 더 찍으면 레이어를 더하고 Enter = 끝.
;;;          N = 레이어 이름 입력 (쉼표로 여러 개, * 사용 가능). 중심선·창호 레이어 선은 고를 수 없음.
;;;          고른 레이어는 기억 (설정 파일 ED_ARD.txt, 처음 COL)
;;; 기준   : 경계는 중심선(CEN 으로 시작하는 레이어의 선·폴리선) 위에 놓임.
;;;          중심선을 서로 만나는 점에서 끊은 구간마다, 나란히 300 안에 있는 구조벽·창호(WID) 선과
;;;          창호 블록·호(문 열림)의 범위로 덮인 곳을 봄. 덮인 곳 사이 틈이 모두 1200 이하이고
;;;          구간 양 끝(중심선이 만나는 점)에서 덮인 곳까지 빈 곳이 600 이하면 경계 (문이 창호로 그려지지 않아도 문틈은 경계).
;;;          아니면 열린 곳 — 계단 가운데 벽 끝의 계단참, 통로, 벽 끝만 조금 걸친 자투리.
;;;          중심선 망의 가장 바깥 둘레는 가운데(양 끝 300 뺌)에 구조벽·창호가 조금이라도 있으면 틈과 관계없이 경계
;;;          (외벽 창이 어떤 레이어여도 둘레 실이 사라지지 않게), 가운데가 비면 바깥 (벽 없는 발코니·데크·포치는 실이 안 됨).
;;;          열린 곳으로 이어진 칸은 한 실이 되고, 바깥과 이어진 칸은 만들지 않음.
;;;          창호 블록 = WID 레이어 블록, 또는 블록 안에 WID·AA-DOOR 레이어 객체가 있는 블록.
;;;          창호 블록·호의 범위는 그 범위가 가로지르는 나란한 중심선 가운데 넣은 점(호는 중심)에서
;;;          가장 가까운 줄만 막음 (밖으로 여는 문의 열림 범위가 앞 중심선을 막지 않게)
;;; 나누기 : 벽·창호가 없는데 나누고 싶은 곳은 구조벽 레이어 선을 중심선 위(중심선과 중심선 사이)에 긋고 다시 실행.
;;;          (중심선과 같은 줄에 놓인 구조벽 선은 나누는 선이 아니라 벽으로 셈)
;;;          이미 있는 같은 경계(ARE 닫힌 폴리선)는 다시 만들지 않음 — 합쳐져 나온 옛 경계는 지우세요
;;; 결과   : ARE 레이어 (없으면 201번 색·플롯 안 함으로 만듦, 있는데 플롯되면 플롯 안 함으로 바꿈), 닫힌 폴리선, 반시계 방향,
;;;          만든 실 경계는 맨 뒤로. 0.1㎡ 보다 작은 칸은 만들지 않음
;;; 단위   : 도면 단위 mm (면적 ㎡ 표시)
;;; 1판에서 빼는 것: 곡선 중심선(호·폴리선의 굽은 구간, 쓰지 않고 개수만 알림), 실 이름·면적 글자,
;;;          실 안에 떨어져 있는 다른 중심선 묶음(섬)은 빼지 않음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ARD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ARD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 견본 도면 pl.dxf (12-06) 기준 — 경계는 중심선 위, 판단은 구조벽·창호
;;; 레이어 (wcmatch 무늬, 대소문자 무시): 중심선, 창호 (블록 안 객체 레이어도 봄)
(setq ed:ARD:*cen*  "CEN*")
(setq ed:ARD:*win*  "WID,AA-DOOR")
;;; 기억하는 설정: wall 구조벽 레이어 (wcmatch 무늬, 쉼표로 여러 개 — 명령에서 고름, 처음 COL)
(setq ed:ARD:*def* '(("wall" . "COL")))
;;; 결과 레이어와 없을 때 만들 색
(setq ed:ARD:*out*  "ARE")
(setq ed:ARD:*outc* 201)
;;; 중심선 ~ 벽·창호 선 거리 한도 (벽 두께 600 까지)
(setq ed:ARD:*tol*  300.0)
;;; 경계로 볼 가장 넓은 틈 (벽·창호 사이 빈 곳, 이하면 문틈 = 경계, 넘으면 열린 곳) (관리자 12-07 1200)
(setq ed:ARD:*open* 1200.0)
;;; 조각 끝(중심선이 만나는 점)에서 덮인 곳까지 빈 곳 한도 (만나는 벽 두께 절반·기둥, 넘으면 열린 곳)
(setq ed:ARD:*endg* 600.0)
;;; 중심선 끝이 다른 중심선에 못 미치거나 지나쳐도 만난 것으로 보는 거리, 같은 점으로 보는 거리
(setq ed:ARD:*gap*  5.0)
;;; 나란함 (두 방향 사이 sin 값 한도, 약 1.1°)
(setq ed:ARD:*par*  0.02)
;;; 창호 블록·호 범위 여유, 창호로 보지 않을 만큼 큰 블록 (가로·세로 모두 이보다 크면 뺌)
(setq ed:ARD:*bm*   50.0)
(setq ed:ARD:*bmax* 3000.0)
;;; 만들지 않을 작은 칸 (도면 단위², 0.1㎡)
(setq ed:ARD:*amin* 100000.0)
;;; 창으로 선택할 때 창 둘레 이만큼 밖까지 걸친 중심선·구조벽·창호도 읽음 (창 끝이 바깥 벽·중심선을 잘라도)
(setq ed:ARD:*grow* 1000.0)

;;; ---------- 기하 ----------
(defun ed:ARD:p2 (p) (list (float (car p)) (float (cadr p))))
(defun ed:ARD:lym (ly pat) (wcmatch (strcase ly) (strcase pat)))
;;; 점 p 의 직선 a-b 위 매개변수 (a = 0, b = 1)
(defun ed:ARD:proj (p a b / dx dy)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)))
  (/ (+ (* (- (car p) (car a)) dx) (* (- (cadr p) (cadr a)) dy)) (+ (* dx dx) (* dy dy)))
)
;;; 점 p 와 직선 a-b (끝 없음) 의 거리
(defun ed:ARD:lined (p a b / dx dy)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)))
  (/ (abs (- (* (- (car p) (car a)) dy) (* (- (cadr p) (cadr a)) dx))) (distance a b))
)
(defun ed:ARD:at (a b k) (list (+ (car a) (* k (- (car b) (car a)))) (+ (cadr a) (* k (- (cadr b) (cadr a))))))
;;; 점 p 와 구간 a-b 의 거리
(defun ed:ARD:segd (p a b) (distance p (ed:ARD:at a b (max 0.0 (min 1.0 (ed:ARD:proj p a b))))))
;;; 넓이 (반시계 +)
(defun ed:ARD:area (pl / s a)
  (setq s 0.0 a (last pl))
  (foreach b pl (setq s (+ s (- (* (car a) (cadr b)) (* (car b) (cadr a)))) a b))
  (/ s 2.0)
)

;;; ---------- 선택한 객체 읽기 ----------
;;; 평면(XY)과 나란한 객체인가 (돌출 방향 ±Z)
(defun ed:ARD:flat-p (d / n) (setq n (cdr (assoc 210 d))) (or (null n) (equal (abs (caddr n)) 1.0 1e-9)))
;;; 폴리선 → ((직선 구간들) . 굽은 구간 수). straight 가 nil 이면 굽은 구간도 현으로 넣음. 점은 WCS 로
(defun ed:ARD:lw-segs (e d straight / z pts bs cl n i out nc a b)
  (setq z (cond ((cdr (assoc 38 d))) (0.0)) nc 0)
  (foreach x d
    (cond ((= (car x) 10) (setq pts (cons (ed:ARD:p2 (trans (list (cadr x) (caddr x) z) e 0)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (setq pts (reverse pts) bs (reverse bs) n (length pts) i 0
        cl (= 1 (logand 1 (cdr (assoc 70 d)))))
  (while (< i (if cl n (1- n)))
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts))
    (cond ((< (distance a b) 1e-6))
          ((or (not straight) (equal (nth i bs) 0.0 1e-9)) (setq out (cons (list a b) out)))
          (T (setq nc (1+ nc))))
    (setq i (1+ i)))
  (cons out nc)
)
;;; 객체 범위 (x0 y0 x1 y1) / nil
(defun ed:ARD:bbox (e / mn mx r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list (vlax-ename->vla-object e) 'mn 'mx)))
  (if (not (vl-catch-all-error-p r))
    (progn (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
           (list (car mn) (cadr mn) (car mx) (cadr mx))))
)
;;; 창호로 볼 범위인가 (가로·세로 모두 아주 크면 창호 블록이 아님)
(defun ed:ARD:box-ok (bx) (and bx (not (and (> (- (caddr bx) (car bx)) ed:ARD:*bmax*) (> (- (cadddr bx) (cadr bx)) ed:ARD:*bmax*)))))
;;; 블록 안에 창호 레이어 객체가 있는가 (안쪽 블록까지 4단)
(defun ed:ARD:blk-win-p (nm dep / e d r)
  (if (and nm (< dep 5) (setq e (tblobjname "BLOCK" nm)))
    (progn
      (setq e (entnext e))
      (while (and e (not r) (setq d (entget e)) (/= (cdr (assoc 0 d)) "ENDBLK"))
        (cond ((ed:ARD:lym (cdr (assoc 8 d)) ed:ARD:*win*) (setq r T))
              ((= (cdr (assoc 0 d)) "INSERT") (setq r (ed:ARD:blk-win-p (cdr (assoc 2 d)) (1+ dep)))))
        (setq e (entnext e)))))
  r
)
;;; 선택·구조벽 레이어 무늬 → (중심선 구간들 구조벽 구간들 창호 구간들 창호 범위들 곡선 중심선 수)
(defun ed:ARD:collect (ss wall / i e d ty ly s r cen wal win box nc)
  (setq i 0 nc 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) d (entget e) ty (cdr (assoc 0 d)) ly (cdr (assoc 8 d)))
    (if (ed:ARD:flat-p d)
      (cond
        ((= ty "LINE")
         (setq s (list (ed:ARD:p2 (cdr (assoc 10 d))) (ed:ARD:p2 (cdr (assoc 11 d)))))
         (if (> (distance (car s) (cadr s)) 1e-6)
           (cond ((ed:ARD:lym ly ed:ARD:*cen*) (setq cen (cons s cen)))
                 ((ed:ARD:lym ly wall) (setq wal (cons s wal)))
                 ((ed:ARD:lym ly ed:ARD:*win*) (setq win (cons s win))))))
        ((= ty "LWPOLYLINE")
         (cond ((ed:ARD:lym ly ed:ARD:*cen*)
                (setq r (ed:ARD:lw-segs e d T) cen (append (car r) cen) nc (+ nc (cdr r))))
               ((ed:ARD:lym ly wall) (setq wal (append (car (ed:ARD:lw-segs e d nil)) wal)))
               ((ed:ARD:lym ly ed:ARD:*win*) (setq win (append (car (ed:ARD:lw-segs e d nil)) win)))))
        ((= ty "ARC")
         (cond ((ed:ARD:lym ly ed:ARD:*cen*) (setq nc (1+ nc)))
               ((and (ed:ARD:lym ly ed:ARD:*win*) (ed:ARD:box-ok (setq r (ed:ARD:bbox e))))
                (setq box (cons (append r (ed:ARD:p2 (cdr (assoc 10 d)))) box)))))
        ((= ty "INSERT")
         (if (and (or (ed:ARD:lym ly ed:ARD:*win*) (ed:ARD:blk-win-p (cdr (assoc 2 d)) 0))
                  (ed:ARD:box-ok (setq r (ed:ARD:bbox e))))
           (setq box (cons (append r (ed:ARD:p2 (cdr (assoc 10 d)))) box)))))))
  (list cen wal win box nc)
)
;;; 점 p 가 중심선 위(gap 안)에 있는가
(defun ed:ARD:on-cen-p (p cen) (vl-some '(lambda (s) (<= (ed:ARD:segd p (car s) (cadr s)) ed:ARD:*gap*)) cen))
;;; 나누는 선: 두 끝이 모두 중심선 위에 있는 구조벽 선. 다만 한 중심선과 같은 줄에 놓인 선(중심선 위 칸막이)은
;;;   새로 나누는 것이 없으므로 빼고 벽으로만 셈 — 넣으면 중심선이 그 끝에서 끊겨 벽 두께 안 짧은 토막이 생김
(defun ed:ARD:helpers (wal cen)
  (vl-remove-if-not
    '(lambda (s)
       (and (ed:ARD:on-cen-p (car s) cen) (ed:ARD:on-cen-p (cadr s) cen)
            (not (vl-some '(lambda (c) (and (<= (ed:ARD:lined (car s) (car c) (cadr c)) ed:ARD:*gap*)
                                            (<= (ed:ARD:lined (cadr s) (car c) (cadr c)) ed:ARD:*gap*)))
                          cen))))
    wal)
)

;;; ---------- 중심선 끊기 ----------
;;; 점 → 번호. ed:ARD:*nd = (개수 . 거꾸로 쌓은 점들) — ed:ARD:rooms 의 지역 변수
(defun ed:ARD:nid (p / l i r)
  (setq l (cdr ed:ARD:*nd) i (1- (car ed:ARD:*nd)))
  (while (and l (null r))
    (if (<= (distance p (car l)) ed:ARD:*gap*) (setq r i))
    (setq l (cdr l) i (1- i)))
  (if (null r)
    (setq ed:ARD:*nd (cons (1+ (car ed:ARD:*nd)) (cons p (cdr ed:ARD:*nd)))
          r (1- (car ed:ARD:*nd))))
  r
)
;;; 구간 a-b (길이 L, 끝 여유 e = gap/L) 위에서 구간 c-d 와 만나는 매개변수들
;;;   엇갈리면 만나는 점, 같은 줄 위에 겹치면 c·d 의 자리
(defun ed:ARD:cuts (a b L e c d / rx ry qx qy w den k u f out)
  (setq rx (- (car b) (car a)) ry (- (cadr b) (cadr a)) qx (- (car d) (car c)) qy (- (cadr d) (cadr c))
        w (distance c d) den (- (* rx qy) (* ry qx)))
  (if (> (abs den) (* 1e-6 L w))
    (progn
      (setq k (/ (- (* (- (car c) (car a)) qy) (* (- (cadr c) (cadr a)) qx)) den)
            u (/ (- (* (- (car c) (car a)) ry) (* (- (cadr c) (cadr a)) rx)) den)
            f (/ ed:ARD:*gap* w))
      (if (and (>= k (- e)) (<= k (+ 1.0 e)) (>= u (- f)) (<= u (+ 1.0 f))) (setq out (list k))))
    (foreach p (list c d)
      (if (<= (ed:ARD:lined p a b) ed:ARD:*gap*)
        (progn (setq k (ed:ARD:proj p a b))
               (if (and (>= k (- e)) (<= k (+ 1.0 e))) (setq out (cons k out)))))))
  out
)
;;; 구간들을 서로 만나는 점에서 끊음 → 조각 목록 ((i j) ...) 번호 i < j, 같은 조각 없음
(defun ed:ARD:split (segs / a b L e ts ns i j k out)
  (foreach s segs
    (setq a (car s) b (cadr s) L (distance a b) e (/ ed:ARD:*gap* L) ts (list 0.0 1.0))
    (foreach o segs
      (if (not (eq o s)) (setq ts (append (ed:ARD:cuts a b L e (car o) (cadr o)) ts))))
    (setq ns nil)
    (foreach k (vl-sort ts '<)
      (setq i (ed:ARD:nid (ed:ARD:at a b k)))
      (if (or (null ns) (/= i (car ns))) (setq ns (cons i ns))))
    (while (cdr ns)
      (setq i (car ns) j (cadr ns) ns (cdr ns) k (list (min i j) (max i j)))
      (if (and (/= i j) (not (member k out))) (setq out (cons k out)))))
  out
)

;;; ---------- 경계 판단 ----------
;;; 직선 p + s·(ux,uy), s ∈ [0, L] 가 범위 bx (여유 bm) 안에 드는 구간 (s1 . s2) / nil
(defun ed:ARD:clip (p ux uy L bx / lo hi m r k1 k2)
  (setq m ed:ARD:*bm* lo 0.0 hi L r T)
  (foreach ax (list (list (car p) ux (- (car bx) m) (+ (caddr bx) m))
                    (list (cadr p) uy (- (cadr bx) m) (+ (cadddr bx) m)))
    (if r
      (if (< (abs (cadr ax)) 1e-9)
        (if (or (< (car ax) (caddr ax)) (> (car ax) (cadddr ax))) (setq r nil))
        (progn
          (setq k1 (/ (- (caddr ax) (car ax)) (cadr ax)) k2 (/ (- (cadddr ax) (car ax)) (cadr ax)))
          (setq lo (max lo (min k1 k2)) hi (min hi (max k1 k2)))))))
  (if (and r (> hi lo)) (cons lo hi))
)
;;; 범위 bx (여유 bm) 가 조각 a-c 를 가로지르는가 (조각 줄 양쪽에 걸치고 길이 방향으로 겹침)
(defun ed:ARD:box-cross-p (bx a c / L ux uy m ds ss x y)
  (setq L (distance a c) ux (/ (- (car c) (car a)) L) uy (/ (- (cadr c) (cadr a)) L) m ed:ARD:*bm*)
  (foreach x (list (- (car bx) m) (+ (caddr bx) m))
    (foreach y (list (- (cadr bx) m) (+ (cadddr bx) m))
      (setq ds (cons (- (* (- x (car a)) uy) (* (- y (cadr a)) ux)) ds)
            ss (cons (+ (* (- x (car a)) ux) (* (- y (cadr a)) uy)) ss))))
  (and (<= (apply 'min ds) 0.0) (>= (apply 'max ds) 0.0) (>= (apply 'max ss) 0.0) (<= (apply 'min ss) L))
)
;;; 창호 범위 bx 를 조각 p-q (방향 ux,uy) 에 셀까: 범위가 가로지르는 나란한 중심선 가운데
;;;   넣은 점(호는 중심)에서 가장 가까운 줄일 때만 (바깥으로 여는 문의 열림 범위가 앞 중심선을 막지 않게)
(defun ed:ARD:own-p (p ux uy bx / r d)
  (or (null (nth 6 bx))
      (progn
        (setq r (list (nth 4 bx) (nth 5 bx))
              d (abs (- (* (- (car r) (car p)) uy) (* (- (cadr r) (cadr p)) ux))))
        (not (vl-some '(lambda (s / a c M vx vy)
                          (setq a (car s) c (cadr s) M (distance a c)
                                vx (/ (- (car c) (car a)) M) vy (/ (- (cadr c) (cadr a)) M))
                          (and (<= (abs (- (* ux vy) (* uy vx))) ed:ARD:*par*)
                               (>= (abs (- (* (- (car a) (car p)) uy) (* (- (cadr a) (cadr p)) ux))) 1.0)
                               (< (ed:ARD:lined r a c) (- d 1.0))))
                      (nth 6 bx)))))
)
;;; 조각 p-q 를 벽·창호가 덮는 비율 (0~1), 덮인 곳 사이 가장 넓은 틈, 앞 끝 빈 곳, 뒤 끝 빈 곳
;;;   → (비율 틈 앞끝 뒤끝) — 덮인 곳이 없으면 (0 0 L L)
;;;   obs = ((a b x0 y0 x1 y1) ...) 구간과 그 범위, box = ((x0 y0 x1 y1 rx ry 가로지르는조각들) ...)
(defun ed:ARD:cover (p q obs box / L ux uy tol x0 y0 x1 y1 a b lb vx vy s1 s2 k iv tot x mg e1)
  (setq L (distance p q) ux (/ (- (car q) (car p)) L) uy (/ (- (cadr q) (cadr p)) L) tol ed:ARD:*tol*
        x0 (- (min (car p) (car q)) tol) x1 (+ (max (car p) (car q)) tol)
        y0 (- (min (cadr p) (cadr q)) tol) y1 (+ (max (cadr p) (cadr q)) tol))
  (foreach o obs
    (if (and (<= (nth 2 o) x1) (>= (nth 4 o) x0) (<= (nth 3 o) y1) (>= (nth 5 o) y0))
      (progn
        (setq a (car o) b (cadr o) lb (distance a b)
              vx (/ (- (car b) (car a)) lb) vy (/ (- (cadr b) (cadr a)) lb))
        (if (and (<= (abs (- (* ux vy) (* uy vx))) ed:ARD:*par*)
                 (<= (abs (- (* (- (car a) (car p)) uy) (* (- (cadr a) (cadr p)) ux))) tol))
          (progn
            (setq s1 (+ (* (- (car a) (car p)) ux) (* (- (cadr a) (cadr p)) uy))
                  s2 (+ (* (- (car b) (car p)) ux) (* (- (cadr b) (cadr p)) uy)))
            (setq k (min s1 s2) s2 (min L (max s1 s2)) s1 (max 0.0 k))
            (if (> s2 s1) (setq iv (cons (cons s1 s2) iv))))))))
  (foreach bx box
    (if (and (setq s1 (ed:ARD:clip p ux uy L bx)) (ed:ARD:own-p p ux uy bx)) (setq iv (cons s1 iv))))
  ;; 덮인 구간들의 합친 길이, 덮인 곳 사이 가장 넓은 틈, 양 끝 빈 곳
  (setq tot 0.0 mg 0.0 e1 L)
  (foreach m (vl-sort iv '(lambda (m n) (< (car m) (car n))))
    (cond ((null x) (setq e1 (car m) tot (- (cdr m) (car m)) x (cdr m)))
          (T (if (> (car m) x) (setq mg (max mg (- (car m) x))))
             (if (> (cdr m) x) (setq tot (+ tot (- (cdr m) (max x (car m)))) x (cdr m))))))
  (list (/ tot L) mg e1 (if x (- L x) L))
)
;;; 조각 p-q 가 경계인가: 벽·창호가 덮은 곳이 있고, 사이 틈이 *open* 이하, 양 끝 빈 곳이 *endg* 이하
(defun ed:ARD:wall-p (p q obs box / c)
  (setq c (ed:ARD:cover p q obs box))
  (and (> (car c) 0.0) (<= (cadr c) ed:ARD:*open*) (<= (caddr c) ed:ARD:*endg*) (<= (cadddr c) ed:ARD:*endg*))
)
;;; 조각 p-q 의 가운데(양 끝 *tol* 뺌, 짧으면 전체)에 벽·창호가 조금이라도 있는가 — 바깥 둘레 판단
(defun ed:ARD:mid-p (p q obs box / L u m)
  (setq L (distance p q) m ed:ARD:*tol*)
  (if (> L (* 2.0 m))
    (setq u (list (/ (- (car q) (car p)) L) (/ (- (cadr q) (cadr p)) L))
          p (list (+ (car p) (* m (car u))) (+ (cadr p) (* m (cadr u))))
          q (list (- (car q) (* m (car u))) (- (cadr q) (* m (cadr u))))))
  (> (car (ed:ARD:cover p q obs box)) 0.0)
)
;;; 한쪽 끝이 떨어진 조각을 더 없을 때까지 지움
(defun ed:ARD:prune (es / go dg r)
  (setq go T)
  (while go
    (setq dg nil)
    (foreach e es
      (foreach i e
        (setq dg (if (assoc i dg) (subst (cons i (1+ (cdr (assoc i dg)))) (assoc i dg) dg) (cons (cons i 1) dg)))))
    (setq r (vl-remove-if '(lambda (e) (or (< (cdr (assoc (car e) dg)) 2) (< (cdr (assoc (cadr e) dg)) 2))) es)
          go (< (length r) (length es)) es r))
  es
)

;;; ---------- 실 찾기 ----------
;;; 중심선 망의 가장 바깥 둘레 조각들 (번호 짝 i < j) — 바깥 둘레 = 시계 방향(넓이 < 0) 면
;;;   가운데에 벽·창호가 있는 바깥 둘레 조각은 틈과 관계없이 경계 (ed:ARD:rooms)
(defun ed:ARD:outer (pcs pts / out n i a b)
  (foreach f (ed:ARD:faces (ed:ARD:prune pcs) pts)
    (if (< (ed:ARD:area (mapcar '(lambda (k) (nth k pts)) f)) 0.0)
      (progn
        (setq n (length f) i 0)
        (repeat n
          (setq a (nth i f) b (nth (rem (1+ i) n) f) i (1+ i))
          (if (/= a b) (setq out (cons (list (min a b) (max a b)) out)))))))
  out
)
;;; 조각(번호 짝)들 → 면 목록 (번호 목록, 진행 방향 왼쪽이 안쪽 — 실은 반시계, 바깥 둘레는 시계)
(defun ed:ARD:faces (es pts / adj x o used out f a b c nb i)
  (foreach e es
    (foreach h (list e (reverse e))
      (if (setq x (assoc (car h) adj))
        (setq adj (subst (cons (car h) (cons (cadr h) (cdr x))) x adj))
        (setq adj (cons (list (car h) (cadr h)) adj)))))
  ;; 이웃을 각도 순으로
  (setq adj (mapcar '(lambda (x / o)
                       (setq o (nth (car x) pts))
                       (cons (car x) (vl-sort (cdr x) '(lambda (m n) (< (angle o (nth m pts)) (angle o (nth n pts)))))))
                    adj))
  (foreach e es
    (foreach h (list e (reverse e))
      (if (not (member h used))
        (progn
          (setq f nil a (car h) b (cadr h))
          (while (not (member (list a b) used))
            (setq used (cons (list a b) used) f (cons a f)
                  nb (cdr (assoc b adj)) i (vl-position a nb)
                  c (nth (if (= i 0) (1- (length nb)) (1- i)) nb)
                  a b b c))
          (setq out (cons (reverse f) out))))))
  out
)
;;; 겹친 점·일직선 위 점·되돌아가는 뾰족 점을 뺌
(defun ed:ARD:clean (pl / go n i k a b c r)
  (setq go T)
  (while (and go (> (length pl) 2))
    (setq go nil n (length pl) i 0)
    (while (and (not go) (< i n))
      (setq a (nth (rem (+ i n -1) n) pl) b (nth i pl) c (nth (rem (1+ i) n) pl))
      (if (or (< (distance a b) 1e-6) (< (distance a c) 1e-6) (<= (ed:ARD:lined b a c) 0.01))
        (setq go T)
        (setq i (1+ i))))
    (if go
      (progn
        (setq r nil k 0)
        (foreach p pl (if (/= k i) (setq r (cons p r))) (setq k (1+ k)))
        (setq pl (reverse r)))))
  pl
)
;;; 위에서 아래, 왼쪽에서 오른쪽 차례
(defun ed:ARD:sort (rooms)
  (vl-sort rooms '(lambda (f g / yf yg)
                    (setq yf (apply 'max (mapcar 'cadr f)) yg (apply 'max (mapcar 'cadr g)))
                    (if (equal yf yg 1.0) (< (apply 'min (mapcar 'car f)) (apply 'min (mapcar 'car g))) (> yf yg))))
)
;;; 선택 → (실 목록 정보). 실 = 점 목록 (반시계, WCS)
;;;   정보 = (중심선 구간 수 나누는 선 수 조각 수 막힌 조각 수 곡선 중심선 수 구조벽 구간 수)
(defun ed:ARD:rooms (ss wall / c cen wal win box nc hel obs ed:ARD:*nd pcs pts blk f ar rooms ext sg)
  (setq c (ed:ARD:collect ss wall) cen (car c) wal (cadr c) win (caddr c) box (cadddr c) nc (nth 4 c))
  (if cen
    (progn
      ;; 나누는 선: 두 끝이 모두 중심선 위에 있는 구조벽 선 (중심선을 따라 놓인 선은 빼고)
      (setq hel (ed:ARD:helpers wal cen))
      (setq obs (mapcar '(lambda (s) (list (car s) (cadr s)
                                           (min (car (car s)) (car (cadr s))) (min (cadr (car s)) (cadr (cadr s)))
                                           (max (car (car s)) (car (cadr s))) (max (cadr (car s)) (cadr (cadr s)))))
                        (append wal win)))
      (setq ed:ARD:*nd (list 0) pcs (ed:ARD:split (append cen hel)) pts (reverse (cdr ed:ARD:*nd)))
      ;; 창호 범위마다 가로지르는 중심선 조각을 붙여 둠 (가장 가까운 줄에만 세려고)
      (setq sg (mapcar '(lambda (e) (list (nth (car e) pts) (nth (cadr e) pts))) pcs)
            box (mapcar '(lambda (bx) (append bx (list (vl-remove-if-not '(lambda (s) (ed:ARD:box-cross-p bx (car s) (cadr s))) sg))))
                        box))
      ;; 바깥 둘레는 가운데에 벽·창호가 있으면 경계, 나머지는 틈으로 판단
      (setq ext (ed:ARD:outer pcs pts))
      (setq blk (vl-remove-if-not '(lambda (e / p q) (setq p (nth (car e) pts) q (nth (cadr e) pts))
                                     (or (and (member e ext) (ed:ARD:mid-p p q obs box)) (ed:ARD:wall-p p q obs box)))
                                  pcs))
      (foreach fc (ed:ARD:faces (ed:ARD:prune blk) pts)
        (setq f (ed:ARD:clean (mapcar '(lambda (i) (nth i pts)) fc)))
        (if (and (> (length f) 2) (>= (setq ar (ed:ARD:area f)) ed:ARD:*amin*)) (setq rooms (cons f rooms))))))
  (list (ed:ARD:sort rooms) (list (length cen) (length hel) (length pcs) (length blk) nc (length wal)))
)

;;; ---------- 만들기 ----------
;;; 결과 레이어 (없으면 201번 색·플롯 안 함으로 만듦) → 이름 / nil(잠김)
;;;   이미 있고 플롯이 켜져 있으면 플롯 안 함으로 바꾸고 알림 (관리자 12-07)
(defun ed:ARD:lay (/ nm lys ly r pl)
  (setq nm ed:ARD:*out* lys (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list lys nm)))
      (if (not (vl-catch-all-error-p ly))
        (progn (vl-catch-all-apply 'vla-put-Color (list ly ed:ARD:*outc*))
               (vl-catch-all-apply 'vla-put-Plottable (list ly :vlax-false))))))
  (setq r (tblsearch "LAYER" nm))
  (cond ((null r) (getvar "CLAYER"))
        ((= 4 (logand 4 (cdr (assoc 70 r)))) nil)
        (T
         (setq ly (vl-catch-all-apply 'vla-Item (list lys nm)))
         (if (not (vl-catch-all-error-p ly))
           (progn
             (setq pl (vl-catch-all-apply 'vla-get-Plottable (list ly)))
             (if (and (not (vl-catch-all-error-p pl)) (= pl :vlax-true)
                      (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Plottable (list ly :vlax-false)))))
               (ed:c1:say (strcat "[ED_ARD] " nm " 레이어를 플롯 안 함으로 바꿨습니다.")))))
         nm))
)
;;; 객체들을 맨 뒤로 (DRAWORDER 뒤로) → T / nil
(defun ed:ARD:back (es / ss r)
  (setq ss (ssadd))
  (foreach e es (ssadd e ss))
  (setq r (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.DRAWORDER" ss "" "_B"))))
  (not (vl-catch-all-error-p r))
)
;;; 지금 공간의 결과 레이어 닫힌 폴리선들 (점 목록)
(defun ed:ARD:existing (/ ss i e d out)
  (if (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 ed:ARD:*out*) (cons 410 (getvar "CTAB")))))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i) d (entget e))
        (if (= 1 (logand 1 (cdr (assoc 70 d))))
          (setq out (cons (ed:ARD:clean (mapcar '(lambda (x) (ed:ARD:p2 (trans (list (cadr x) (caddr x) 0.0) e 0)))
                                                (vl-remove-if-not '(lambda (x) (= (car x) 10)) d)))
                          out))))))
  out
)
;;; 같은 경계인가 (점 개수 같고 모든 점이 gap 안에서 맞음)
(defun ed:ARD:same-p (f g)
  (and (= (length f) (length g))
       (vl-every '(lambda (p) (vl-some '(lambda (q) (<= (distance p q) ed:ARD:*gap*)) g)) f))
)
(defun ed:ARD:mkpl (f lay)
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                          (cons 90 (length f)) '(70 . 1) '(43 . 0.0))
                    (mapcar '(lambda (p) (list 10 (car p) (cadr p))) f)))
)
(defun ed:ARD:m2 (a) (rtos (/ a 1e6) 2 2))

;;; 선택·구조벽 레이어 무늬(nil = 기본 COL)·선택 창들(nil = 모두) → 실 경계 만들기, 안내 출력
;;;   → (만든 객체들 건너뜀 수 안내 기호)
;;;   안내 기호: nocen (중심선 없음) / locked (결과 레이어 잠김) / none (실 없음) / ok
;;;   wins 가 있으면 가운데가 그 안인 실만 만듦
(defun ed:ARD:run (ss wall wins / r rooms inf lay old made skip tot e nall)
  (if (or (null wall) (= wall "")) (setq wall (ed:c1:cfg-get ed:ARD:*def* "wall")))
  (setq r (ed:ARD:rooms ss wall) rooms (car r) inf (cadr r) skip 0 tot 0.0 nall (length rooms))
  (if wins (setq rooms (vl-remove-if-not '(lambda (f) (ed:ARD:in-wins-p (ed:ARD:mid f) wins)) rooms)))
  (if (and (> (car inf) 0) (= (nth 5 inf) 0))
    (ed:c1:say (strcat "[ED_ARD] 선택한 객체에 구조벽(레이어 " wall ") 선이 없습니다 — 구조벽 레이어를 확인하세요.")))
  (if (> (nth 4 inf) 0)
    (ed:c1:say (strcat "[ED_ARD] 곡선 중심선 " (itoa (nth 4 inf)) "개는 쓰지 않았습니다 (직선만).")))
  (cond
    ((= (car inf) 0)
     (ed:c1:say "[ED_ARD] 선택한 객체에 중심선(CEN 레이어 선)이 없어 만들지 않았습니다. 중심선이 있는 평면을 선택하세요.")
     (list nil 0 'nocen))
    ((and (null rooms) (> nall 0))
     (ed:c1:say "[ED_ARD] 가운데가 선택한 창 안에 있는 실이 없어 만들지 않았습니다. 평면 전체를 창으로 선택하세요.")
     (list nil 0 'none))
    ((null rooms)
     (ed:c1:say (strcat "[ED_ARD] 닫힌 실을 찾지 못했습니다 — 중심선이 서로 이어져 있는지, 구조벽(레이어 " wall ")·창호(WID)가 중심선을 따라 있는지 확인하세요."))
     (list nil 0 'none))
    ((null (setq lay (ed:ARD:lay)))
     (ed:c1:say (strcat "[ED_ARD] 레이어 " ed:ARD:*out* " 이(가) 잠겨 있어 만들지 않습니다."))
     (list nil 0 'locked))
    (T
     (setq old (ed:ARD:existing))
     (foreach f rooms
       (cond ((vl-some '(lambda (g) (ed:ARD:same-p f g)) old) (setq skip (1+ skip)))
             ((setq e (ed:ARD:mkpl f lay)) (setq made (cons e made) tot (+ tot (ed:ARD:area f))))))
     ;; 만든 실 경계는 맨 뒤로 (도면 객체를 가리지 않게)
     (if (and made (not (ed:ARD:back made)))
       (ed:c1:say "[ED_ARD] 실 경계를 맨 뒤로 보내지 못했습니다."))
     (ed:c1:say (strcat "[ED_ARD] 실 경계 " (itoa (length made)) "개를 만들었습니다 (레이어 " lay
                        (if made (strcat ", 합계 " (ed:ARD:m2 tot) "㎡") "") ")"
                        (if (> skip 0) (strcat " — 같은 경계가 이미 있어 건너뜀 " (itoa skip) "개") "") "."))
     (ed:c1:say (strcat "[ED_ARD] 나뉘지 않은 곳은 중심선 위에 구조벽 레이어(" wall ") 선을 그어 나눈 뒤 다시 실행하세요 (이미 있는 경계는 다시 만들지 않음)."))
     (list (reverse made) skip 'ok)))
)

;;; ---------- 구조벽 레이어 고르기 ----------
;;; wcmatch 특수 글자 앞에 ` (레이어 이름을 그대로 맞추게)
(defun ed:ARD:esc (s / i c out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]`,") "`" "") c)))
  out
)
;;; nentsel 결과 → 그 선이 보이는 레이어 (블록 안 0 레이어 선은 바깥 블록 레이어로)
(defun ed:ARD:pick-layer (r / ly own)
  (setq ly (cdr (assoc 8 (entget (car r)))) own (cadddr r))
  (while (and (= ly "0") own)
    (setq ly (cdr (assoc 8 (entget (car own)))) own (cdr own)))
  ly
)
;;; 중심선·창호 레이어인가 (구조벽으로 쓸 수 없음)
(defun ed:ARD:bad-wall-p (ly) (or (ed:ARD:lym ly ed:ARD:*cen*) (ed:ARD:lym ly ed:ARD:*win*)))
;;; 구조벽 선을 찍어 레이어를 고름 → 새 설정 (고르면 기억)
;;;   첫 물음 Enter = 기억한 레이어 그대로, 찍으면 그 레이어 (더 찍으면 더함, Enter = 끝), N = 이름 입력
(defun ed:ARD:ask-wall (cfg / cur lst go r ly s)
  (setq cur (ed:c1:cfg-get cfg "wall") go T)
  (while go
    (initget "N")
    (setvar "ERRNO" 0)
    (setq r (nentsel (if lst
                       (strcat "\n[ED_ARD] 구조벽 선 더 선택 (지금 " (ed:ARD:join lst) ") [레이어 이름(N)] <끝>: ")
                       (strcat "\n[ED_ARD] 구조벽 선 선택 [레이어 이름(N)] <" cur ">: "))))
    (cond
      ((= r "N")
       (setq s (vl-string-trim " " (getstring T (strcat "\n[ED_ARD] 구조벽 레이어 이름 (쉼표로 여러 개, * 사용 가능) <" cur ">: "))))
       (if (/= s "") (setq cfg (ed:c1:cfg-set cfg "wall" s) lst nil))
       (setq go nil))
      ((and (null r) (= (getvar "ERRNO") 7))
       (ed:c1:say "[ED_ARD] 선택한 객체가 없습니다. 구조벽 선을 다시 찍으세요."))
      ((null r) (setq go nil))
      ((ed:ARD:bad-wall-p (setq ly (ed:ARD:pick-layer r)))
       (ed:c1:say (strcat "[ED_ARD] " ly " 은(는) 중심선·창호 레이어라 구조벽으로 쓸 수 없습니다.")))
      ((not (member ly lst)) (setq lst (append lst (list ly))))))
  (if lst (setq cfg (ed:c1:cfg-set cfg "wall" (ed:ARD:join (mapcar 'ed:ARD:esc lst)))))
  (ed:c1:cfg-save "ED_ARD" cfg)
  (ed:c1:say (strcat "[ED_ARD] 구조벽 레이어: " (ed:c1:cfg-get cfg "wall")))
  cfg
)
(defun ed:ARD:join (l / s) (setq s "") (foreach x l (setq s (if (= s "") x (strcat s "," x)))) s)

;;; ---------- 선택 넓히기 ----------
;;; 선택 집합을 만든 창·걸치기 다각형들 (WCS 2D 점 목록들) / nil (찍기·ALL 등)
(defun ed:ARD:sel-wins (ss / r out pl)
  (setq r (vl-catch-all-apply 'ssnamex (list ss)))
  (if (and r (listp r))
    (foreach x r
      (if (and (numberp (car x)) (< (car x) 0))
        (progn
          (setq pl (mapcar '(lambda (d) (ed:ARD:p2 (cadr d))) (vl-remove-if-not '(lambda (d) (and (listp d) (listp (cadr d)))) (cdr x))))
          (if (and (> (length pl) 2) (not (member pl out))) (setq out (cons pl out)))))))
  (reverse out)
)
;;; 범위 a 와 b 가 겹치는가 (x0 y0 x1 y1)
(defun ed:ARD:box-hit-p (a b) (and a b (<= (car a) (caddr b)) (>= (caddr a) (car b)) (<= (cadr a) (cadddr b)) (>= (cadddr a) (cadr b))))
;;; 점들의 범위 (x0 y0 x1 y1)
(defun ed:ARD:pts-box (pts / xs ys)
  (setq xs (mapcar 'car pts) ys (mapcar 'cadr pts))
  (list (apply 'min xs) (apply 'min ys) (apply 'max xs) (apply 'max ys))
)
;;; 선택 창들 둘레 *grow* 안에 걸친 중심선·구조벽·창호 객체도 선택에 더함 → 선택 집합
;;;   창 끝이 바깥 중심선·바깥 벽을 자르거나 조금 안쪽이어도 읽게 (실은 가운데가 창 안인 것만 만듦)
(defun ed:ARD:widen (ss wins wall / bx bi sp all i e d ty pts eb)
  (if (and wins (> (sslength ss) 0))
    (progn
      (setq bx (ed:ARD:pts-box (apply 'append wins))
            bx (list (- (car bx) ed:ARD:*grow*) (- (cadr bx) ed:ARD:*grow*) (+ (caddr bx) ed:ARD:*grow*) (+ (cadddr bx) ed:ARD:*grow*))
            bi (list (- (car bx) ed:ARD:*bmax*) (- (cadr bx) ed:ARD:*bmax*) (+ (caddr bx) ed:ARD:*bmax*) (+ (cadddr bx) ed:ARD:*bmax*))
            sp (cdr (assoc 410 (entget (ssname ss 0)))))
      (setq all (ssget "_X" (list '(-4 . "<OR")
                                  '(-4 . "<AND") '(0 . "LINE,LWPOLYLINE,ARC")
                                  (cons 8 (strcat ed:ARD:*cen* "," wall "," ed:ARD:*win*)) '(-4 . "AND>")
                                  '(0 . "INSERT")
                                  '(-4 . "OR>")
                                  (cons 410 sp))))
      (setq i 0)
      (if all
        (repeat (sslength all)
          (setq e (ssname all i) i (1+ i) d (entget e) ty (cdr (assoc 0 d)))
          (if (not (ssmemb e ss))
            (progn
              (setq eb (cond ((= ty "LINE")
                              (ed:ARD:pts-box (list (ed:ARD:p2 (cdr (assoc 10 d))) (ed:ARD:p2 (cdr (assoc 11 d))))))
                             ((= ty "LWPOLYLINE")
                              (if (setq pts (apply 'append (car (ed:ARD:lw-segs e d nil)))) (ed:ARD:pts-box pts)))
                             ((= ty "ARC") (ed:ARD:bbox e))
                             ;; 블록: 넣은 점이 넉넉한 범위 안일 때만 실제 범위를 셈
                             ((ed:ARD:box-hit-p (ed:ARD:pts-box (list (ed:ARD:p2 (cdr (assoc 10 d))))) bi) (ed:ARD:bbox e))))
              (if (ed:ARD:box-hit-p eb bx) (ssadd e ss))))))))
  ss
)
;;; 실 범위의 가운데
(defun ed:ARD:mid (f / xs ys)
  (setq xs (mapcar 'car f) ys (mapcar 'cadr f))
  (list (/ (+ (apply 'min xs) (apply 'max xs)) 2.0) (/ (+ (apply 'min ys) (apply 'max ys)) 2.0))
)
;;; 점이 다각형 안인가 (반직선 세기)
(defun ed:ARD:in-poly-p (p pl / n i a b in)
  (setq n (length pl) i 0)
  (repeat n
    (setq a (nth i pl) b (nth (rem (1+ i) n) pl) i (1+ i))
    (if (and (/= (> (cadr a) (cadr p)) (> (cadr b) (cadr p)))
             (< (car p) (+ (car a) (/ (* (- (car b) (car a)) (- (cadr p) (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in))))
  in
)
(defun ed:ARD:in-wins-p (p wins) (vl-some '(lambda (w) (ed:ARD:in-poly-p p w)) wins))

;;; ---------- ED_ARD 명령 ----------
(defun c:ED_ARD (/ *error* st ss cfg wins)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ARD] 오류: " msg)))
    (princ))
  (setq cfg (ed:ARD:ask-wall (ed:c1:cfg-load "ED_ARD" ed:ARD:*def*)))
  (ed:c1:say (strcat "[ED_ARD] 실 경계를 만들 평면을 창으로 선택하세요 (중심선 CEN · 구조벽 " (ed:c1:cfg-get cfg "wall") " · 창호 WID 기준, 창에 걸친 선도 읽음)."))
  (if (setq ss (ssget '((0 . "LINE,LWPOLYLINE,ARC,INSERT"))))
    (progn
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq wins (ed:ARD:sel-wins ss) ss (ed:ARD:widen ss wins (ed:c1:cfg-get cfg "wall")))
      (ed:ARD:run ss (ed:c1:cfg-get cfg "wall") wins)
      (setq st (ed:c1:end st)))
    (ed:c1:say "[ED_ARD] 선택한 객체가 없습니다."))
  (princ)
)

(prompt "\n[ED] 실 경계 만들기 로드 완료 — 명령: ED_ARD")
(princ)
