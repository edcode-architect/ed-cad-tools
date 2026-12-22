;;;@ID        ED_PLD
;;;@이름      평면 레벨 표시
;;;@분류      Architecture
;;;@명령      ED_PLD
;;;@유형      B
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-11)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 PLD)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.2 머리말만 - @시험CAD 에 BricsCAD·ZWCAD·GstarCAD (대안 CAD 자동 시험 2026-12-11), 동작은 0.1.1 그대로. [0.1.1] 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-11), 동작은 0.1.0 그대로. [0.1.0] 처음 만듦 (관리자 2026-12-11) - 대화창에서 위·아래 글자의 기호(F.L·S.L·G.L·E.L)와 ±0 또는 레벨 입력(+100, -21.50 등)을 정하고, 찍는 곳마다 원 기호(사분면 두 곳 칠함)·십자선·수평선·글자 두 줄을 넣음. 찍은 점은 원 중심. 점 물음에서 Enter 면 대화창을 다시 띄워 글자를 바꿔 이어서 넣고, 대화창 [종료] 로 끝냄. 모양은 관리자 예시(D:\Temp\PLD.dxf) 그대로 — A3 1/100 에서 문자 높이 150, 기호·선 크기는 문자 높이에 비례, 수평선은 글자가 길면 늘어남, 기호 SYM·글자 TEX
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 평면도에 레벨 표시(바닥 높이)를 넣습니다. (단면도·입면도 레벨 표시는 ED_ELD)
;;; 사용법 : ED_PLD → 대화창 (위 글자 기호·±0/레벨 입력 · 아래 글자 넣기·기호·±0/레벨 입력 · 문자 높이·글자 쪽)
;;;          → [레벨 표시] → 표시할 점(원 중심) 지정 반복 → Enter = 대화창 다시 (글자·설정 바꾸고 이어서) → 대화창 [종료] = 끝
;;;          스크립트 실행 중에는 대화창 없이 명령창으로 같은 것을 물음 (Enter = 지난번 값, 레벨 0 = ±0,
;;;          점 물음 Enter 뒤 '대화창 다시 [예/종료]' — Enter = 종료)
;;; 글자   : 기호 + 레벨. ±0 은 F.L±0 처럼 (%%p 로 써서 어느 글꼴에서도 보임), 레벨 입력은 넣은 그대로 (+100, -21.50 — 부호가 없으면 +)
;;;          예: 위 F.L+50 · 아래 S.L±0 / 위 G.L±0 · 아래 E.L+21.15. 아래 글자는 끌 수 있음 (한 줄)
;;; 모양   : 관리자 예시 (A3 1/100 에서 문자 높이 150): 원 반지름 75 (오른쪽 아래·왼쪽 위 사분면을 SOLID 해치),
;;;          세로선 원 중심 위·아래 150, 수평선 원 중심 150 뒤에서 글자 쪽으로 1200 (글자가 길면 원과 글자 사이가 150 이상이 되도록 50 단위로 늘림),
;;;          글자는 선 끝에서 100 안쪽에 맞춤, 선 위·아래로 105 (글자 가운데), 폭 비율 0.8
;;;          글자 쪽 오른쪽(기본) ↔ 왼쪽 (선과 글자만 반대쪽으로, 원 기호는 같음)
;;; 문자 높이: 기본 150 (A3 1/100), 1/50 이면 75 — 기호·선·간격이 모두 따라감
;;; 기억   : 대화창 값 모두 (설정 파일)
;;; 레이어 : 기호·선 SYM (없으면 6번색), 글자 TEX (없으면 3번색 — 관리자 예시). 있으면 그 설정 그대로. 객체 ByLayer, 글자는 현재 문자 스타일
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;; UCS    : 회전한 UCS 는 됨 (글자·기호가 UCS 를 따라 돎). Z 축이 기울어진 UCS 에서는 실행하지 않음
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PLD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PLD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정 (설정 파일, 대화창 처음 값)
;;;   tp·bp 위·아래 기호 (F = F.L · S = S.L · G = G.L · E = E.L)
;;;   tz·bz 위·아래 ±0 (Y = ±0 / N = 레벨 입력) · tv·bv 입력한 레벨 글자 (예 +100, -21.50 — 넣은 그대로, 부호 없으면 +)
;;;   bon 아래 글자 넣기 (Y/N) · tht 문자 높이 (도면에 그려지는 높이) · side 글자 쪽 (R 오른쪽 / L 왼쪽)
(setq ed:PLD:*defaults* '(("tp" . "F") ("tz" . "Y") ("tv" . "")
                          ("bon" . "Y") ("bp" . "S") ("bz" . "Y") ("bv" . "")
                          ("tht" . "150") ("side" . "R")))
(setq ed:PLD:*keys* '(("F" . "F.L") ("S" . "S.L") ("G" . "G.L") ("E" . "E.L")))
;;; 모양 — 관리자 예시 D:\Temp\PLD.dxf (A3 1/100, 문자 높이 150) 에서 잰 값을 문자 높이 배수로
;;;  원 반지름 75 · 세로선 원 중심 위·아래 150 · 칠한 사분면 = 오른쪽 아래·왼쪽 위 (외곽 폴리선 + SOLID 해치, 글자 쪽과 상관없이 같음)
;;;  수평선 = 원 중심 150 뒤에서 시작, 길이 1200 (글자가 길면 원과 글자 사이 150 이상이 되도록 50 단위로 늘림 — 예시 1300)
;;;  글자 맞춤점 = 선 끝에서 100 안쪽 · 글자 가운데 = 선에서 위·아래 약 105 · 폭 비율 0.8 · ▼·선 SYM, 글자 TEX
(setq ed:PLD:*tht* 150.0)          ; 문자 높이 기본값 (A3 1/100)
(setq ed:PLD:*r* 0.5)              ; 원 반지름 = 문자 높이 × 이 값
(setq ed:PLD:*cross* 1.0)          ; 세로선 = 원 중심에서 위·아래로 문자 높이 × 이 값
(setq ed:PLD:*back* 1.0)           ; 수평선 시작 = 원 중심에서 글자 반대쪽으로 문자 높이 × 이 값
(setq ed:PLD:*len* 8.0)            ; 수평선 최소 길이 = 문자 높이 × 이 값
(setq ed:PLD:*gap* 1.0)            ; 원과 글자 사이 최소 = 문자 높이 × 이 값
(setq ed:PLD:*tin* (/ 2.0 3.0))    ; 글자 맞춤점 = 선 끝에서 문자 높이 × 이 값 안쪽 (150 → 100)
(setq ed:PLD:*step* (/ 1.0 3.0))   ; 선을 늘릴 때 단위 = 문자 높이 × 이 값 (150 → 50)
(setq ed:PLD:*tdy* 0.7)            ; 글자 가운데 = 선에서 문자 높이 × 이 값 위·아래
(setq ed:PLD:*wf* 0.8)             ; 글자 폭 비율
(setq ed:PLD:*lay-s* "SYM" ed:PLD:*col-s* 6)   ; 기호·선 레이어, 없을 때 만드는 색 (사무소 규칙 SYM 6)
(setq ed:PLD:*lay-t* "TEX" ed:PLD:*col-t* 3)   ; 글자 레이어 (관리자 예시 TEX 3번색)

;;; ---------- 작은 보조 ----------
(defun ed:PLD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:PLD:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
;;; 문자열 → 0 보다 큰 수 / nil
(defun ed:PLD:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)
;;; 숫자 → 설정·안내용 문자열 (끝 0 없앰)
(defun ed:PLD:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
;;; 올림 (정수)
(defun ed:PLD:ceil (x / n)
  (setq n (fix x))
  (if (> x (+ n 1e-9)) (1+ n) n)
)

;;; ---------- 설정 ----------
(defun ed:PLD:load () (ed:PLD:load-fix (ed:c1:cfg-load "ED_PLD" ed:PLD:*defaults*)))
;;; 값이 잘못된 칸은 처음 값으로 (레벨 입력인데 글자가 숫자가 아니면 ±0)
(defun ed:PLD:load-fix (cfg)
  (foreach k '(("tp" "F" "S" "G" "E") ("bp" "S" "F" "G" "E") ("tz" "Y" "N") ("bz" "Y" "N") ("bon" "Y" "N") ("side" "R" "L"))
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  (if (not (ed:PLD:pos (ed:c1:cfg-get cfg "tht"))) (setq cfg (ed:c1:cfg-set cfg "tht" "150")))
  (foreach k '(("tz" "tv") ("bz" "bv"))
    (if (null (ed:c1:cfg-get cfg (cadr k))) (setq cfg (ed:c1:cfg-set cfg (cadr k) "")))
    (if (and (= (ed:c1:cfg-get cfg (car k)) "N") (not (ed:PLD:vparse (ed:c1:cfg-get cfg (cadr k)))))
      (setq cfg (ed:c1:cfg-set cfg (car k) "Y"))))
  cfg
)
(defun ed:PLD:tht (cfg) (cond ((ed:PLD:pos (ed:c1:cfg-get cfg "tht"))) (ed:PLD:*tht*)))
(defun ed:PLD:bon-p (cfg) (/= (ed:c1:cfg-get cfg "bon") "N"))
(defun ed:PLD:left-p (cfg) (= (ed:c1:cfg-get cfg "side") "L"))
(defun ed:PLD:pre (k) (cond ((cdr (assoc k ed:PLD:*keys*))) ("F.L")))

;;; ---------- 글자 ----------
;;; 레벨 글자 읽기 → (부호 숫자) / nil (숫자가 아님)
;;;  "+100" → ("+" "100") · "-21.50" → ("-" "21.50") · "100" → ("+" "100") · "0", "-0", "0.00" → ("%%p" "0") ("%%p" "0.00")
;;;  숫자 부분은 넣은 그대로 (소수 자리·쉼표 그대로). 숫자·쉼표·점만 됨
(defun ed:PLD:vparse (s / sg n)
  (setq s (vl-string-trim " " (cond (s) (""))))
  (if (and (> (strlen s) 0) (member (substr s 1 1) '("+" "-")))
    (setq sg (substr s 1 1) s (vl-string-trim " " (substr s 2))))
  (if (and (> (strlen s) 0)
           (vl-every '(lambda (c) (or (<= 48 c 57) (= c 44) (= c 46))) (vl-string->list s))
           (setq n (distof (vl-list->string (vl-remove 44 (vl-string->list s))) 2)))
    (list (cond ((equal n 0.0 1e-12) "%%p") ((= sg "-") "-") (T "+")) s))
)
;;; ±0 이면 %%p0, 아니면 입력한 레벨 → 글자 / nil
(defun ed:PLD:val (z v / p)
  (if z "%%p0" (if (setq p (ed:PLD:vparse v)) (strcat (car p) (cadr p))))
)
;;; 한 줄 글자 (기호 + 레벨) — kp 기호 · kz ±0 · kv 레벨 칸 이름
(defun ed:PLD:row (cfg kp kz kv / v)
  (if (setq v (ed:PLD:val (= (ed:c1:cfg-get cfg kz) "Y") (ed:c1:cfg-get cfg kv)))
    (strcat (ed:PLD:pre (ed:c1:cfg-get cfg kp)) v))
)
;;; 표시 글자 (위 아래). 아래 글자를 넣지 않으면 아래 nil
(defun ed:PLD:labels (cfg)
  (list (ed:PLD:row cfg "tp" "tz" "tv") (if (ed:PLD:bon-p cfg) (ed:PLD:row cfg "bp" "bz" "bv")))
)
;;; 명령창 안내용 (%%p → ±)
(defun ed:PLD:show (s / p)
  (setq s (cond (s) ("")))
  (while (setq p (vl-string-search "%%p" s)) (setq s (strcat (substr s 1 p) "±" (substr s (+ p 4)))))
  s
)
;;; 지금 설정 한 줄
(defun ed:PLD:head (cfg / lb)
  (setq lb (ed:PLD:labels cfg))
  (strcat (ed:PLD:show (car lb)) (if (cadr lb) (strcat " / " (ed:PLD:show (cadr lb))) " (아래 글자 없음)")
          " · 문자 높이 " (ed:PLD:str (ed:PLD:tht cfg))
          " · 글자 " (if (ed:PLD:left-p cfg) "왼쪽" "오른쪽"))
)

;;; ---------- 모양 (UCS 점, 순수 계산) ----------
;;; 글자 폭 (현재 문자 스타일, 높이 h, 폭 비율 0.8). textbox 가 안 되면 글자 수로 어림
(defun ed:PLD:tw (s h / tb)
  (cond
    ((null s) 0.0)
    ((setq tb (textbox (list (cons 1 s) (cons 40 (float h)) (cons 41 ed:PLD:*wf*) (cons 7 (getvar "TEXTSTYLE")))))
      (- (car (cadr tb)) (car (car tb))))
    (T (* 0.7 h (strlen s))))
)
;;; 수평선 길이 — 최소 문자 높이 × 8, 글자(폭 tw)가 원에서 문자 높이만큼 떨어지도록 문자 높이/3 단위로 늘림
(defun ed:PLD:llen (h tw)
  (max (* ed:PLD:*len* h)
       (* (ed:PLD:ceil (/ (+ (* h (+ ed:PLD:*back* ed:PLD:*r* ed:PLD:*gap* ed:PLD:*tin*)) tw) (* h ed:PLD:*step*)))
          h ed:PLD:*step*))
)
;;; c 원 중심(찍은 점) · h 문자 높이 · left 글자 왼쪽 · len 수평선 길이
;;; 수평선 두 점 — 원 중심에서 글자 반대쪽으로 문자 높이만큼 뒤에서 시작해 글자 쪽으로 len
(defun ed:PLD:lead (c h left len / s x0)
  (setq s (if left -1.0 1.0) x0 (- (car c) (* s ed:PLD:*back* h)))
  (list (list x0 (cadr c) (caddr c)) (list (+ x0 (* s len)) (cadr c) (caddr c)))
)
;;; 세로선 두 점 (원 중심 위·아래)
(defun ed:PLD:vline (c h)
  (list (list (car c) (+ (cadr c) (* ed:PLD:*cross* h)) (caddr c)) (list (car c) (- (cadr c) (* ed:PLD:*cross* h)) (caddr c)))
)
;;; 글자 맞춤점 (up = 선 위 / nil = 선 아래). 오른쪽 = 오른쪽 가운데 맞춤, 왼쪽 = 왼쪽 가운데 맞춤
(defun ed:PLD:tpos (c h left len up / s)
  (setq s (if left -1.0 1.0))
  (list (+ (car c) (* s (- len (* ed:PLD:*back* h) (* ed:PLD:*tin* h))))
        (+ (cadr c) (* (if up 1.0 -1.0) ed:PLD:*tdy* h)) (caddr c))
)
;;; 칠한 사분면 두 개 — 꼭짓점마다 (점 볼록). 오른쪽 아래 · 왼쪽 위 (관리자 예시 그대로, 글자 쪽과 상관없음)
;;;  볼록 tan(22.5°) = 시계 반대 방향 90도 호
(defun ed:PLD:quads (c h / r x y z b)
  (setq r (* ed:PLD:*r* h) x (car c) y (cadr c) z (caddr c) b (- (sqrt 2.0) 1.0))
  (list
    (list (list (list (+ x r) y z) 0.0) (list (list x y z) 0.0) (list (list x (- y r) z) b))
    (list (list (list x (+ y r) z) b) (list (list (- x r) y z) 0.0) (list (list x y z) 0.0)))
)

;;; ---------- 그리기 ----------
;;; 현재 UCS 의 Z 가 WCS Z 와 같은가 (회전만 한 UCS 는 됨)
(defun ed:PLD:flat-p () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
;;; UCS X 축의 WCS 각도 (글자 회전)
(defun ed:PLD:uang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
(defun ed:PLD:w (p) (trans (ed:PLD:3 p) 1 0))
;;; 레이어 (없으면 col 색으로 만듦, 있으면 그대로). 만들지 못하면 현재 레이어
(defun ed:PLD:layer (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:PLD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 닫힌 폴리선 — vs 는 (UCS점 볼록) 목록
(defun ed:PLD:pline (vs lay / ws)
  (setq ws (mapcar '(lambda (v) (cons (ed:PLD:w (car v)) (cadr v))) vs))
  (entmakex (append
              (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                    (cons 90 (length ws)) '(70 . 1) '(43 . 0.0) (cons 38 (caddr (car (car ws)))))
              (apply 'append (mapcar '(lambda (v) (list (list 10 (car (car v)) (cadr (car v))) (cons 42 (cdr v)))) ws))
              (list '(210 0.0 0.0 1.0))))
)
;;; 폴리선들 안을 SOLID 해치 하나로 칠함 → 해치 / nil. 레이어 lay, 색 ByLayer
;;;  [호환 구역] CAD -HATCH 속성(P) SOLID → 객체 선택(S) (ED_ELD·HW·HS 와 같은 순서)
(defun ed:PLD:hatch (pls lay / e0 ss h)
  (setq e0 (entlast) ss (ssadd))
  (foreach e pls (ssadd e ss))
  (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-HATCH" "_P" "SOLID" "_S" ss "" "")))
  (setq h (entlast))
  (if (and h (not (eq h e0)) (= (cdr (assoc 0 (entget h))) "HATCH"))
    (progn
      (vl-catch-all-apply '(lambda (/ o) (setq o (vlax-ename->vla-object h)) (vla-put-Layer o lay) (vla-put-Color o 256)))
      h))
)
(defun ed:PLD:line (ab lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:PLD:w (car ab))) (cons 11 (ed:PLD:w (cadr ab)))))
)
(defun ed:PLD:circle (c r lay)
  (entmakex (list '(0 . "CIRCLE") (cons 8 lay) (cons 10 (ed:PLD:w c)) (cons 40 (float r))))
)
;;; 글자 (점은 UCS). 오른쪽 = 오른쪽 가운데 맞춤, 왼쪽 = 왼쪽 가운데 맞춤
(defun ed:PLD:text (p h s left lay / pw)
  (setq pw (ed:PLD:w p))
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 10 pw) (cons 11 pw) (cons 40 (float h)) (cons 1 s)
                  (cons 50 (ed:PLD:uang)) (cons 41 ed:PLD:*wf*) (cons 7 (getvar "TEXTSTYLE"))
                  (cons 72 (if left 0 2)) '(73 . 2)))
)
;;; 레벨 표시 하나: c 찍은 점 = 원 중심 (UCS) → 글자 (위 아래) / nil (만들지 못함). 해치를 만들지 못해도 나머지는 그림
(defun ed:PLD:mark (c cfg / h left lb len ls lt qs q1 q2 e1 e2 e3 e4 e5)
  (setq h (ed:PLD:tht cfg) left (ed:PLD:left-p cfg) c (ed:PLD:3 c) lb (ed:PLD:labels cfg))
  (if (car lb)
    (progn
      (setq len (ed:PLD:llen h (max (ed:PLD:tw (car lb) h) (ed:PLD:tw (cadr lb) h)))
            ls (ed:PLD:layer ed:PLD:*lay-s* ed:PLD:*col-s*)
            lt (ed:PLD:layer ed:PLD:*lay-t* ed:PLD:*col-t*)
            qs (ed:PLD:quads c h)
            q1 (ed:PLD:pline (car qs) ls)
            q2 (ed:PLD:pline (cadr qs) ls))
      (if (and q1 q2) (ed:PLD:hatch (list q1 q2) ls))
      (setq e1 (ed:PLD:circle c (* ed:PLD:*r* h) ls)
            e2 (ed:PLD:line (ed:PLD:lead c h left len) ls)
            e3 (ed:PLD:line (ed:PLD:vline c h) ls)
            e4 (ed:PLD:text (ed:PLD:tpos c h left len T) h (car lb) left lt)
            e5 (if (cadr lb) (ed:PLD:text (ed:PLD:tpos c h left len nil) h (cadr lb) left lt) T))
      (if (and q1 q2 e1 e2 e3 e4 e5) lb)))
)

;;; ---------- 설정 묻기 (스크립트 실행 중 — 자동 시험, Enter = 지난번 값) ----------
(defun ed:PLD:kw (cfg key kws msg / v)
  (initget kws)
  (if (setq v (getkword msg)) (ed:c1:cfg-set cfg key v) cfg)
)
(defun ed:PLD:ask-pre (cfg key what)
  (ed:PLD:kw cfg key "F S G E" (strcat "\n" what " 기호 [F.L(F)/S.L(S)/G.L(G)/E.L(E)] <" (ed:PLD:pre (ed:c1:cfg-get cfg key)) ">: "))
)
;;; 레벨 묻기: 0 = ±0, 그 밖 숫자 = 그 레벨 (Enter·잘못된 값 = 그대로)
(defun ed:PLD:ask-val (cfg kz kv what / s p)
  (setq s (getstring (strcat "\n" what " 레벨 (0 = ±0, 예 +100, -21.50) <"
                             (ed:PLD:show (ed:PLD:val (= (ed:c1:cfg-get cfg kz) "Y") (ed:c1:cfg-get cfg kv))) ">: ")))
  (cond
    ((= (vl-string-trim " " s) "") cfg)
    ((null (setq p (ed:PLD:vparse s))) (ed:c1:say "  → 숫자를 읽지 못했습니다 (예 +100, -21.50). 그대로 둡니다.") cfg)
    ((= (car p) "%%p") (ed:c1:cfg-set cfg kz "Y"))
    (T (ed:c1:cfg-set (ed:c1:cfg-set cfg kz "N") kv (vl-string-trim " " s))))
)
(defun ed:PLD:ask-h (cfg / v)
  (initget 6)
  (setq v (getdist (strcat "\n문자 높이 (A3 1/100 = 150, 기호 크기도 따라감) <" (ed:PLD:str (ed:PLD:tht cfg)) ">: ")))
  (if v (ed:c1:cfg-set cfg "tht" (ed:PLD:str v)) cfg)
)
(defun ed:PLD:ask-all (cfg)
  (setq cfg (ed:PLD:ask-pre cfg "tp" "위 글자")
        cfg (ed:PLD:ask-val cfg "tz" "tv" "위 글자")
        cfg (ed:PLD:kw cfg "bon" "Y N" (strcat "\n아래 글자 넣기 [예(Y)/아니오(N)] <" (if (ed:PLD:bon-p cfg) "예" "아니오") ">: ")))
  (if (ed:PLD:bon-p cfg)
    (setq cfg (ed:PLD:ask-pre cfg "bp" "아래 글자")
          cfg (ed:PLD:ask-val cfg "bz" "bv" "아래 글자")))
  (setq cfg (ed:PLD:ask-h cfg)
        cfg (ed:PLD:kw cfg "side" "R L" (strcat "\n글자 쪽 [오른쪽(R)/왼쪽(L)] <" (if (ed:PLD:left-p cfg) "왼쪽" "오른쪽") ">: "))
        cfg (ed:PLD:load-fix cfg))
  (ed:c1:cfg-save "ED_PLD" cfg)
  cfg
)

;;; ---------- 대화창 ----------
(setq ed:PLD:*dcl*
  '("ed_pld : dialog {"
    "  label = \"평면 레벨 표시 (ED_PLD)\";"
    "  : boxed_column { label = \"위 글자 (수평선 위)\";"
    "    : radio_row { key = \"tp\";"
    "      : radio_button { key = \"tpf\"; label = \"F.L\"; }"
    "      : radio_button { key = \"tps\"; label = \"S.L\"; }"
    "      : radio_button { key = \"tpg\"; label = \"G.L\"; }"
    "      : radio_button { key = \"tpe\"; label = \"E.L\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : radio_row { key = \"tz\";"
    "        : radio_button { key = \"tzy\"; label = \"±0\"; }"
    "        : radio_button { key = \"tzn\"; label = \"레벨 입력\"; }"
    "      }"
    "      : edit_box { key = \"tv\"; edit_width = 10; fixed_width = true; }"
    "      : text { label = \"예 +100, -21.50\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"아래 글자 (수평선 아래)\";"
    "    : toggle { key = \"bon\"; label = \"아래 글자 넣기\"; }"
    "    : radio_row { key = \"bp\";"
    "      : radio_button { key = \"bpf\"; label = \"F.L\"; }"
    "      : radio_button { key = \"bps\"; label = \"S.L\"; }"
    "      : radio_button { key = \"bpg\"; label = \"G.L\"; }"
    "      : radio_button { key = \"bpe\"; label = \"E.L\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : radio_row { key = \"bz\";"
    "        : radio_button { key = \"bzy\"; label = \"±0\"; }"
    "        : radio_button { key = \"bzn\"; label = \"레벨 입력\"; }"
    "      }"
    "      : edit_box { key = \"bv\"; edit_width = 10; fixed_width = true; }"
    "      : text { label = \"예 +100, -21.50\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"모양\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 6; fixed_width = true; }"
    "      : text { label = \"A3 1/100 = 150, 1/50 = 75 (기호·선도 따라감)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : text { label = \"글자 쪽\"; }"
    "      : radio_row { key = \"side\";"
    "        : radio_button { key = \"sr\"; label = \"오른쪽\"; }"
    "        : radio_button { key = \"sl\"; label = \"왼쪽\"; }"
    "      }"
    "    }"
    "  }"
    "  : text { key = \"ex\"; width = 60; }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"레벨 표시\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:PLD:*nodlg* 를 켬
(defun ed:PLD:no-dlg-p () (or ed:PLD:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:PLD:dlg-grab (cfg)
  (foreach k '("tp" "bp") (setq cfg (ed:c1:cfg-set cfg k (strcase (substr (get_tile k) 3 1)))))
  (foreach k '("tz" "bz") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) (strcat k "n")) "N" "Y"))))
  (setq cfg (ed:c1:cfg-set cfg "bon" (if (= (get_tile "bon") "0") "N" "Y"))
        cfg (ed:c1:cfg-set cfg "side" (if (= (get_tile "side") "sl") "L" "R")))
  (foreach k '("tv" "bv" "tht") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  cfg
)
;;; 값 검사 → 안내 글 / nil (문제 없음)
(defun ed:PLD:dlg-check (cfg)
  (cond
    ((and (= (ed:c1:cfg-get cfg "tz") "N") (not (ed:PLD:vparse (ed:c1:cfg-get cfg "tv"))))
      "위 글자 레벨은 +100, -21.50 처럼 숫자로 넣으세요.")
    ((and (ed:PLD:bon-p cfg) (= (ed:c1:cfg-get cfg "bz") "N") (not (ed:PLD:vparse (ed:c1:cfg-get cfg "bv"))))
      "아래 글자 레벨은 +100, -21.50 처럼 숫자로 넣으세요.")
    ((not (ed:PLD:pos (ed:c1:cfg-get cfg "tht"))) "문자 높이는 0보다 큰 숫자로 넣으세요.")
    (T nil))
)
;;; 칸 켜고 끄기 · 예 글자
(defun ed:PLD:dlg-sync (/ c on lb)
  (setq on (/= (get_tile "bon") "0"))
  (mode_tile "tv" (if (= (get_tile "tz") "tzn") 0 1))
  (mode_tile "bp" (if on 0 1))
  (mode_tile "bz" (if on 0 1))
  (mode_tile "bv" (if (and on (= (get_tile "bz") "bzn")) 0 1))
  (setq c (ed:PLD:dlg-grab ed:PLD:*defaults*))
  (set_tile "ex"
    (if (ed:PLD:dlg-check c)
      ""
      (progn
        (setq lb (ed:PLD:labels c))
        (strcat "예: " (ed:PLD:show (car lb)) (if (cadr lb) (strcat " / " (ed:PLD:show (cadr lb))) "")))))
)
;;; cfg → 대화창 칸
(defun ed:PLD:dlg-init (cfg)
  (foreach k '("tp" "bp") (set_tile k (strcat k (strcase (ed:c1:cfg-get cfg k) T))))
  (foreach k '("tz" "bz") (set_tile k (strcat k (if (= (ed:c1:cfg-get cfg k) "N") "n" "y"))))
  (set_tile "tv" (ed:c1:cfg-get cfg "tv"))
  (set_tile "bv" (ed:c1:cfg-get cfg "bv"))
  (set_tile "bon" (if (ed:PLD:bon-p cfg) "1" "0"))
  (set_tile "tht" (ed:PLD:str (ed:PLD:tht cfg)))
  (set_tile "side" (if (ed:PLD:left-p cfg) "sl" "sr"))
  (set_tile "msg" "")
  (foreach k '("tp" "tz" "tv" "bon" "bp" "bz" "bv" "tht" "side") (action_tile k "(ed:PLD:dlg-sync)"))
  (ed:PLD:dlg-sync)
)
;;; 대화창 → cfg (기억함) / nil (종료·열지 못함)
(defun ed:PLD:dlg (cfg / path id st g er)
  (setq path (ed:c1:dcl-write ed:PLD:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_pld" id))
    (progn
      (ed:PLD:dlg-init cfg)
      (action_tile "accept" "(setq g (ed:PLD:dlg-grab cfg) er (ed:PLD:dlg-check g)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_PLD] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (setq cfg (ed:PLD:load-fix g))
      (ed:c1:cfg-save "ED_PLD" cfg)
      cfg))
)
;;; 설정 정하기 → cfg / nil (종료). 스크립트 실행 중에는 대화창 대신 명령창 물음
;;;  again = 점 물음에서 Enter 로 다시 — 스크립트 실행 중에는 먼저 '대화창 다시 [예/종료]' (Enter = 종료)
(defun ed:PLD:setup (cfg again / k)
  (if (ed:PLD:no-dlg-p)
    (progn
      (if again (progn (initget "Y X") (setq k (getkword "\n대화창 다시 [예(Y)/종료(X)] <종료>: "))))
      (if (or (not again) (= k "Y")) (ed:PLD:ask-all cfg)))
    (ed:PLD:dlg cfg))
)

;;; ---------- 명령 ----------
(defun c:ED_PLD (/ *error* st cfg v run n fail p lb)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PLD] 오류: " msg)))
    (princ))
  (setq cfg (ed:PLD:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq n 0 fail 0 run T)
  (cond
    ((not (ed:PLD:flat-p))
      (ed:c1:say "[ED_PLD] 현재 UCS 의 Z 축이 기울어져 있습니다. 평면 UCS(예: UCS → 표준)에서 다시 실행하세요.")
      (setq run nil))
    ;; 대화창이 먼저 (종료 = 끝)
    ((setq v (ed:PLD:setup cfg nil))
      (setq cfg v)
      (ed:c1:say (strcat "[ED_PLD] " (ed:PLD:head cfg))))
    (T (setq run nil)))
  (while run
    (setq p (getpoint "\n레벨 표시할 점 지정 (원 중심) <대화창>: "))
    (cond
      ;; Enter = 대화창 다시 (글자·설정 바꾸고 이어서). 대화창 종료 = 끝
      ((null p)
        (if (setq v (ed:PLD:setup cfg T))
          (progn (setq cfg v) (ed:c1:say (strcat "[ED_PLD] " (ed:PLD:head cfg))))
          (setq run nil)))
      ((setq lb (ed:PLD:mark p cfg))
        (setq n (1+ n))
        (ed:c1:say (strcat "  → " (ed:PLD:show (car lb)) (if (cadr lb) (strcat " / " (ed:PLD:show (cadr lb))) ""))))
      (T (setq fail (1+ fail)) (ed:c1:say "  → 만들지 못했습니다."))))
  (if (> (+ n fail) 0) (ed:c1:report "ED_PLD" n 0 fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 평면 레벨 표시 로드 완료 — 명령: ED_PLD")
(princ)
