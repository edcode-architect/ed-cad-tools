;;;@ID        ED_GRD
;;;@이름      주열 번호 그리기
;;;@분류      Architecture
;;;@명령      ED_GRD
;;;@유형      A
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-22)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 GRD)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.2 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-22), 동작은 0.1.1 그대로. [0.1.1] 이름을 '주열 번호 그리기' 로 (관리자 2026-12-22, 옛 이름 '통심선 버블'), 시작 줄·로드 안내 글자도 같게, 동작은 0.1.0 그대로. [0.1.0] 처음 만듦 - 구조 중심선을 선택하고 거리를 넣으면 중심선 끝 바깥에 2단 치수(바깥 전체 치수, 그 안쪽 건물 쪽에 이웃한 중심선 사이 치수)와 전체 치수 바깥에 버블(직선·원·번호)을 만듦. 세로 중심선 X1·X2…(왼쪽 → 오른쪽), 가로 중심선 Y1·Y2…(아래 → 위), 선택한 중심선에만. 버블 면은 X 위·Y 왼쪽이 기본, X 위·아래·양쪽, Y 왼쪽·오른쪽·양쪽 (거리 물음의 F 또는 설정 S), 치수 축척도 거리 물음의 S 로 바꿈 (관리자 화면 확인 12-22). 크기는 출력 mm × 치수 축척 (치수선 간격 4 · 버블 떨어짐 4 · 직선 1.5 · 원 반지름 2.5 · 글자 1.75, 관리자 예시 도면 값). 치수는 지금 치수 스타일 + 치수 축척, 레이어 치수 DIM · 버블 SYM · 글자 TEX(돋움)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 구조 중심선(주열선)에 번호 버블과 치수를 붙입니다.
;;; 사용법 : ED_GRD → 구조 중심선 선택 → 중심선 끝에서 전체 치수선까지 거리 (Enter = 지난 거리) → 다음 선택 …
;;;          거리 물음에서 F = 버블 면, S = 치수 축척 (바꾸고 다시 거리 물음)
;;;          작업 전 빈 Enter = [설정 변경(S)/종료(X)], 작업 뒤 빈 Enter = 끝
;;; 번호   : 세로 중심선(가로로 늘어선 선)은 X1·X2… 왼쪽부터, 가로 중심선은 Y1·Y2… 아래부터.
;;;          선택한 중심선에만 붙이고 번호도 선택한 선끼리 매김. 한 줄로 나뉜 선분은 한 중심선으로 봄
;;;          빗선은 빼고 개수를 알림. 좌표는 지금 UCS 기준
;;; 놓는 법: (버블 면이 위일 때, 거리 d · 치수 축척 100 이면)
;;;          가장 위 중심선 끝에서 d 위 = 전체 치수선 (첫 중심선 → 마지막 중심선)
;;;          그 아래 400 (건물 쪽) = 이웃한 중심선 사이 치수 한 줄 (중심선 3개 이상일 때, 2개면 전체 치수만)
;;;          전체 치수선에서 400 위부터 버블 직선 150 → 원 반지름 250 → 번호 글자 175 (원 가운데)
;;;          거리는 800 이상 (중심선 2개면 400 — 안쪽 치수가 중심선 끝에 닿지 않게)
;;; 버블 면: 세로 중심선(X) 위 (기본) / 아래 / 위·아래, 가로 중심선(Y) 왼쪽 (기본) / 오른쪽 / 왼쪽·오른쪽
;;; 치수   : 지금 치수 스타일로 만들고 축척만 치수 축척으로 (다르면 객체별 재지정). 연관 없음
;;; 레이어 : 치수 DIM (없으면 6번색), 버블 직선·원 SYM (6번색), 번호 글자 TEX (3번색, 스타일 돋움 — 도면에 없으면 현재 문자 스타일)
;;; 기억   : 버블 면 · 거리 · 치수 축척 (기본 X 위 · Y 왼쪽 · 2000 · 100)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:GRD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_GRD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정
;;;   xside 세로 중심선(X) 버블 면 T = 위 / B = 아래 / A = 위·아래
;;;   yside 가로 중심선(Y) 버블 면 L = 왼쪽 / R = 오른쪽 / A = 왼쪽·오른쪽
;;;   dist  중심선 끝 → 전체 치수선 거리 (도면 단위)
;;;   dsc   치수 축척 (버블 크기·치수선 간격 = 출력 mm × 치수 축척, 새 치수의 축척)
(setq ed:GRD:*defaults* '(("xside" . "T") ("yside" . "L") ("dist" . "2000") ("dsc" . "100")))

;;; 출력 크기 (종이 mm, × 치수 축척) — 관리자 예시 도면(A3 1:100)에서 잰 값 400·400·150·250·175
(setq ed:GRD:*gap*  4.0     ; 치수선 사이 간격
      ed:GRD:*boff* 4.0     ; 전체 치수선 → 버블 직선 시작
      ed:GRD:*blen* 1.5     ; 버블 직선 길이
      ed:GRD:*brad* 2.5     ; 버블 원 반지름
      ed:GRD:*bth*  1.75)   ; 버블 번호 글자 높이

;;; 레이어 (없으면 이 색으로 만듦, 있으면 그 설정 그대로)
(setq ed:GRD:*lay-d* "DIM" ed:GRD:*col-d* 6)   ; 치수
(setq ed:GRD:*lay-s* "SYM" ed:GRD:*col-s* 6)   ; 버블 직선·원
(setq ed:GRD:*lay-t* "TEX" ed:GRD:*col-t* 3)   ; 버블 번호 글자 (ED 문자 TXT 규칙의 예외 — 관리자 2026-12-10)
(setq ed:GRD:*style* "돋움")                    ; 번호 글자 스타일 (도면에 없으면 현재 문자 스타일)
(setq ed:GRD:*pfx-x* "X" ed:GRD:*pfx-y* "Y")    ; 번호 머리 글자 (세로 중심선 X, 가로 중심선 Y)

(setq ed:GRD:*par* 1e-3)    ; 가로·세로로 보는 기울기 (선 길이에 대한 비율, 이보다 기울면 빗선 — 뺌)
(setq ed:GRD:*same* 0.5)    ; 이 거리 안에서 한 줄에 놓인 선분은 한 중심선으로 봄

;;; 실행 중 상태 (*error* 가 알아야 하는 것)
(setq ed:GRD:*hl* nil)      ; 점선으로 보이는 선택한 선

;;; ---------- 값 ----------
;;; 문자열 → 0 보다 큰 수 / nil
(defun ed:GRD:pos (v / x) (if (and v (setq x (distof (vl-string-trim " " v) 2)) (> x 0.0)) x))
;;; 숫자 → 필요한 소수 자리만
(defun ed:GRD:num (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:GRD:dsc (cfg) (cond ((ed:GRD:pos (ed:c1:cfg-get cfg "dsc"))) (100.0)))
(defun ed:GRD:dist (cfg) (cond ((ed:GRD:pos (ed:c1:cfg-get cfg "dist"))) (2000.0)))
;;; 면 표: 묶음 → ((설정값 끝목록 글) …) — 끝 -1 = 아래·왼쪽 끝, 1 = 위·오른쪽 끝. 첫 줄이 기본 (위·왼쪽, 관리자 12-22)
(setq ed:GRD:*faces*
  '(("X" ("T" (1) "위") ("B" (-1) "아래") ("A" (-1 1) "위·아래"))
    ("Y" ("L" (-1) "왼쪽") ("R" (1) "오른쪽") ("A" (-1 1) "왼쪽·오른쪽"))))
(defun ed:GRD:side-key (axis) (if (= axis "X") "xside" "yside"))
;;; 묶음 axis 의 면 레코드 (설정값 끝목록 글) — 잘못된 값이면 기본
(defun ed:GRD:face-rec (cfg axis / tb)
  (setq tb (cdr (assoc axis ed:GRD:*faces*)))
  (cond ((assoc (ed:c1:cfg-get cfg (ed:GRD:side-key axis)) tb)) ((car tb)))
)
(defun ed:GRD:faces (cfg axis) (cadr (ed:GRD:face-rec cfg axis)))
(defun ed:GRD:side-txt (cfg)
  (strcat "X " (caddr (ed:GRD:face-rec cfg "X")) " · Y " (caddr (ed:GRD:face-rec cfg "Y")))
)
;;; 값 바로잡기 (읽을 때) — 잘못된 값은 기본값
(defun ed:GRD:load (/ cfg k)
  (setq cfg (ed:c1:cfg-load "ED_GRD" ed:GRD:*defaults*))
  (foreach k '("X" "Y") (setq cfg (ed:c1:cfg-set cfg (ed:GRD:side-key k) (car (ed:GRD:face-rec cfg k)))))
  (foreach k '("dist" "dsc")
    (if (null (ed:GRD:pos (ed:c1:cfg-get cfg k)))
      (setq cfg (ed:c1:cfg-set cfg k (cdr (assoc k ed:GRD:*defaults*))))))
  cfg
)
;;; 시작 줄: 면 · 치수 축척(실제 크기) · 치수 스타일 · 레이어
(defun ed:GRD:label (cfg / k)
  (setq k (ed:GRD:dsc cfg))
  (strcat "버블 면 " (ed:GRD:side-txt cfg) " · 치수 축척 " (ed:GRD:num k)
          " (치수선 간격 " (ed:GRD:num (* k ed:GRD:*gap*)) " · 버블 원 반지름 " (ed:GRD:num (* k ed:GRD:*brad*)) ")"
          " · 치수 스타일 " (getvar "DIMSTYLE")
          " · 레이어 치수 " ed:GRD:*lay-d* " · 버블 " ed:GRD:*lay-s* " · 번호 " ed:GRD:*lay-t*)
)

;;; ---------- 중심선 모으기 (현재 UCS 좌표) ----------
;;; 선 → (방향 a e1 e2) / nil (빗선·길이 0)
;;;  방향 "X" = 세로 중심선 (a = x, 선은 y 로 e1 ~ e2), "Y" = 가로 중심선 (a = y, 선은 x 로 e1 ~ e2)
(defun ed:GRD:line-rec (e / d p q dx dy l)
  (setq d (entget e)
        p (trans (cdr (assoc 10 d)) 0 1) q (trans (cdr (assoc 11 d)) 0 1)
        dx (- (car q) (car p)) dy (- (cadr q) (cadr p))
        l (sqrt (+ (* dx dx) (* dy dy))))
  (cond
    ((< l 1e-6) nil)
    ((< (/ (abs dx) l) ed:GRD:*par*)
      (list "X" (/ (+ (car p) (car q)) 2.0) (min (cadr p) (cadr q)) (max (cadr p) (cadr q))))
    ((< (/ (abs dy) l) ed:GRD:*par*)
      (list "Y" (/ (+ (cadr p) (cadr q)) 2.0) (min (car p) (car q)) (max (car p) (car q)))))
)
;;; 중심선 r = (a e1 e2) 를 목록에 넣음 — 같은 줄(a 차이 *same* 안)이 있으면 양 끝을 넓혀 하나로
(defun ed:GRD:merge (r lst / hit out x)
  (foreach x lst
    (if (and (not hit) (< (abs (- (car x) (car r))) ed:GRD:*same*))
      (setq hit T out (cons (list (car x) (min (cadr x) (cadr r)) (max (caddr x) (caddr r))) out))
      (setq out (cons x out))))
  (if hit (reverse out) (cons r lst))
)
;;; 선 목록 → (세로 중심선들 가로 중심선들 뺀 선 수). 중심선 = (a e1 e2), a 가 작은 것부터 (X1·Y1 이 처음)
(defun ed:GRD:collect (ents / r gx gy nb e)
  (setq nb 0)
  (foreach e ents
    (setq r (ed:GRD:line-rec e))
    (cond ((null r) (setq nb (1+ nb)))
          ((= (car r) "X") (setq gx (ed:GRD:merge (cdr r) gx)))
          (T (setq gy (ed:GRD:merge (cdr r) gy)))))
  (list (vl-sort gx '(lambda (a b) (< (car a) (car b))))
        (vl-sort gy '(lambda (a b) (< (car a) (car b))))
        nb)
)
;;; 치수 단 수: 중심선 1개 0 · 2개 1 (전체만, 사이 치수가 전체와 같음) · 3개 이상 2 (전체 + 사이)
(defun ed:GRD:tiers (n) (min 2 (max 0 (1- n))))
;;; 거리의 최소 = 치수선 간격 × 단 수 (안쪽 단의 치수선이 중심선 끝에서 한 간격 떨어짐)
(defun ed:GRD:need (gx gy k)
  (* k ed:GRD:*gap* (ed:GRD:tiers (max (length gx) (length gy))))
)

;;; ---------- 놓을 자리 (순수 계산) ----------
;;; 중심선들 g · 면 f(-1 / 1) · 거리 d · 치수 축척 k · 번호 머리 pfx → 조각 목록, 지역 좌표 (a e)
;;;  ("D" 보조선원점1 보조선원점2 치수선위치) 치수
;;;  ("L" 점 점) 버블 직선 / ("C" 중심 반지름) 버블 원 / ("T" 중심 높이 글자) 번호
;;;  치수는 2단 (관리자 12-22): 바깥 단 = 첫 중심선 → 마지막 중심선 전체 치수 (치수선 eT),
;;;  안쪽 단 = 이웃한 중심선 사이 치수 (eT 에서 간격만큼 건물 쪽, 중심선 3개 이상일 때)
(defun ed:GRD:plan (g f d k pfx / n ends ref eT e1 i x eb out)
  (setq n (length g)
        ends (mapcar '(lambda (x) (if (< f 0) (cadr x) (caddr x))) g)
        ref (apply (if (< f 0) 'min 'max) ends)
        eT (+ ref (* f d))
        e1 (- eT (* f k ed:GRD:*gap*)))
  ;; 전체 치수
  (if (> n 1)
    (setq out (list (list "D" (list (car (car g)) (car ends)) (list (car (last g)) (last ends))
                          (list (/ (+ (car (car g)) (car (last g))) 2.0) eT)))))
  ;; 사이 치수 (한 줄)
  (if (> n 2)
    (progn
      (setq i 0)
      (while (< i (1- n))
        (setq out (cons (list "D" (list (car (nth i g)) (nth i ends)) (list (car (nth (1+ i) g)) (nth (1+ i) ends))
                              (list (/ (+ (car (nth i g)) (car (nth (1+ i) g))) 2.0) e1))
                        out)
              i (1+ i)))))
  ;; 버블 — 전체 치수선 바깥으로 떨어짐 → 직선 → 원 (번호는 원 가운데)
  (setq eb (+ eT (* f k (+ ed:GRD:*boff* ed:GRD:*blen* ed:GRD:*brad*))) i 1)
  (foreach x g
    (setq out (cons (list "T" (list (car x) eb) (* k ed:GRD:*bth*) (strcat pfx (itoa i)))
                (cons (list "C" (list (car x) eb) (* k ed:GRD:*brad*))
                  (cons (list "L" (list (car x) (+ eT (* f k ed:GRD:*boff*)))
                                  (list (car x) (+ eT (* f k (+ ed:GRD:*boff* ed:GRD:*blen*)))))
                        out)))
          i (1+ i)))
  (reverse out)
)

;;; ---------- 그리기 ----------
(defun ed:GRD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 지금 공간 (배치의 종이 공간이면 PaperSpace)
(defun ed:GRD:space ()
  (if (and (= 0 (getvar "TILEMODE")) (= 1 (getvar "CVPORT")))
    (vla-get-PaperSpace (ed:GRD:doc))
    (vla-get-ModelSpace (ed:GRD:doc)))
)
;;; 레이어 (없으면 색 col 로 만듦, 있으면 그대로) → 이름 (만들지 못하면 현재 레이어)
(defun ed:GRD:layer (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:GRD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 번호 글자 스타일 (도면에 없으면 현재 문자 스타일)
(defun ed:GRD:style-name ()
  (if (tblsearch "STYLE" ed:GRD:*style*) ed:GRD:*style* (getvar "TEXTSTYLE"))
)
;;; 지금 UCS 의 X 방향 각도 (월드, 라디안)
(defun ed:GRD:ucs-ang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
;;; 지역 좌표 (a e) → 월드 점. 세로 중심선 묶음은 (x y) = (a e), 가로 중심선 묶음은 (e a)
(defun ed:GRD:wpt (axis p)
  (vlax-3d-point (trans (if (= axis "X") (list (car p) (cadr p) 0.0) (list (cadr p) (car p) 0.0)) 1 0))
)
;;; 조각 하나 만들기 (오류는 부르는 쪽이 잡음) → 객체 이름
;;;  ctx = (공간 치수레이어 버블레이어 글자레이어 글자스타일 UCS각도 치수축척)
(defun ed:GRD:emit1 (axis pc ctx / sp tp o rot)
  (setq sp (nth 0 ctx) rot (nth 5 ctx) tp (car pc))
  (cond
    ((= tp "D")
      (setq o (vla-AddDimRotated sp (ed:GRD:wpt axis (nth 1 pc)) (ed:GRD:wpt axis (nth 2 pc)) (ed:GRD:wpt axis (nth 3 pc))
                                 (if (= axis "X") rot (+ rot (/ pi 2.0)))))
      (vla-put-Layer o (nth 1 ctx))
      (if (not (equal (vla-get-ScaleFactor o) (nth 6 ctx) 1e-9)) (vla-put-ScaleFactor o (nth 6 ctx))))
    ((= tp "L")
      (setq o (vla-AddLine sp (ed:GRD:wpt axis (nth 1 pc)) (ed:GRD:wpt axis (nth 2 pc))))
      (vla-put-Layer o (nth 2 ctx)))
    ((= tp "C")
      (setq o (vla-AddCircle sp (ed:GRD:wpt axis (nth 1 pc)) (nth 2 pc)))
      (vla-put-Layer o (nth 2 ctx)))
    ((= tp "T")
      (setq o (vla-AddText sp (nth 3 pc) (ed:GRD:wpt axis (nth 1 pc)) (nth 2 pc)))
      (vla-put-Layer o (nth 3 ctx))
      (vla-put-StyleName o (nth 4 ctx))
      (vla-put-Height o (nth 2 pc))
      (vla-put-Rotation o rot)
      (vla-put-Alignment o 10)                                   ; 10 = 중간 가운데
      (vla-put-TextAlignmentPoint o (ed:GRD:wpt axis (nth 1 pc)))))
  (vlax-vla-object->ename o)
)
;;; 조각 하나 → 객체 이름 / nil (만들지 못함)
(defun ed:GRD:emit (axis pc ctx / r)
  (setq r (vl-catch-all-apply 'ed:GRD:emit1 (list axis pc ctx)))
  (if (vl-catch-all-error-p r) nil r)
)

;;; ---------- 한 번 붙이기 ----------
;;; 선택한 선 목록 ents · 거리 d · cfg → (버블수 치수수 실패수 만든객체목록 뺀선수 세로수 가로수) / 안내 문자열 (아무것도 안 만듦)
(defun ed:GRD:run (ents d cfg / c gx gy k need ctx nb nd nf made f pc e grp)
  (setq c (ed:GRD:collect ents) gx (car c) gy (cadr c) k (ed:GRD:dsc cfg)
        need (ed:GRD:need gx gy k))
  (cond
    ((and (null gx) (null gy)) "세로·가로 중심선이 없습니다 (선만 받고 빗선은 뺌)")
    ((or (null d) (<= d 0.0)) "거리는 0 보다 커야 합니다")
    ((< d (- need 1e-9))
      (strcat "거리가 짧습니다 — 중심선 " (itoa (max (length gx) (length gy))) " 개면 " (ed:GRD:num need) " 이상"))
    (T
      (setq ctx (list (ed:GRD:space)
                      (ed:GRD:layer ed:GRD:*lay-d* ed:GRD:*col-d*)
                      (ed:GRD:layer ed:GRD:*lay-s* ed:GRD:*col-s*)
                      (ed:GRD:layer ed:GRD:*lay-t* ed:GRD:*col-t*)
                      (ed:GRD:style-name) (ed:GRD:ucs-ang) k)
            nb 0 nd 0 nf 0)
      (foreach grp (list (list "X" gx ed:GRD:*pfx-x*) (list "Y" gy ed:GRD:*pfx-y*))
        (if (cadr grp)
          (foreach f (ed:GRD:faces cfg (car grp))
            (foreach pc (ed:GRD:plan (cadr grp) f d k (caddr grp))
              (if (setq e (ed:GRD:emit (car grp) pc ctx))
                (progn
                  (setq made (cons e made))
                  (cond ((= (car pc) "D") (setq nd (1+ nd)))
                        ((= (car pc) "C") (setq nb (1+ nb)))))
                (setq nf (1+ nf)))))))
      (list nb nd nf (reverse made) (caddr c) (length gx) (length gy))))
)

;;; ---------- 명령 ----------
;;; 선택한 선 점선 표시 켜기·끄기
(defun ed:GRD:hl (ents on / e)
  (foreach e ents (if (entget e) (redraw e (if on 3 4))))
)
;;; 선택 세트 → 객체 이름 목록
(defun ed:GRD:ss-list (ss / i out)
  (setq i 0)
  (while (< i (sslength ss)) (setq out (cons (ssname ss i) out) i (1+ i)))
  (reverse out)
)
;;; 번호 범위 글: "X1~X4" / "X1" / "없음"
(defun ed:GRD:range (pfx n)
  (cond ((= n 0) "없음") ((= n 1) (strcat pfx "1")) (T (strcat pfx "1~" pfx (itoa n))))
)
;;; 버블 면 묻기 (세로 중심선 X → 가로 중심선 Y) — Enter = 지금 값 그대로, 기억함
(defun ed:GRD:ask-faces (cfg / v)
  (initget "T B A")
  (setq v (getkword (strcat "\n세로 중심선(X) 버블 면 [위(T)/아래(B)/위·아래(A)] <" (caddr (ed:GRD:face-rec cfg "X")) ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "xside" v)))
  (initget "L R A")
  (setq v (getkword (strcat "\n가로 중심선(Y) 버블 면 [왼쪽(L)/오른쪽(R)/왼쪽·오른쪽(A)] <" (caddr (ed:GRD:face-rec cfg "Y")) ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "yside" v)))
  (ed:c1:cfg-save "ED_GRD" cfg)
  (ed:c1:say (strcat "  " (ed:GRD:label cfg)))
  cfg
)
;;; 치수 축척 묻기 — Enter = 지금 값 그대로, 기억함
(defun ed:GRD:ask-scale (cfg / v)
  (initget 6)
  (setq v (getreal (strcat "\n치수 축척 (버블·치수선 간격 = 출력 mm × 축척, 새 치수의 축척, 지금 도면 DIMSCALE "
                           (ed:GRD:num (getvar "DIMSCALE")) ") <" (ed:GRD:num (ed:GRD:dsc cfg)) ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "dsc" (ed:GRD:num v))))
  (ed:c1:cfg-save "ED_GRD" cfg)
  (ed:c1:say (strcat "  " (ed:GRD:label cfg)))
  cfg
)
;;; 거리 묻기 — Enter = 지난 거리, 짧으면 다시. 면(F)·치수 축척(S) 은 바꾸고 다시 물음 → (거리 . cfg)
(defun ed:GRD:ask-dist (cfg c / need d go)
  (setq go T)
  (while go
    (setq need (ed:GRD:need (car c) (cadr c) (ed:GRD:dsc cfg)))
    (initget 6 "F S")
    (setq d (getdist (strcat "\n중심선 끝에서 전체 치수선까지 거리"
                             (if (> need 0.0) (strcat " (" (ed:GRD:num need) " 이상)") "")
                             " 또는 [버블 면(F)/치수 축척(S)] <" (ed:GRD:num (ed:GRD:dist cfg)) ">: ")))
    (cond
      ((equal d "F") (setq cfg (ed:GRD:ask-faces cfg)))
      ((equal d "S") (setq cfg (ed:GRD:ask-scale cfg)))
      (T
        (if (null d) (setq d (ed:GRD:dist cfg)))
        (if (< d (- need 1e-9))
          (ed:c1:say (strcat "  → 중심선 " (itoa (max (length (car c)) (length (cadr c)))) " 개면 " (ed:GRD:num need) " 이상으로 넣으세요."))
          (setq go nil)))))
  (cons d cfg)
)
;;; 설정 변경 (버블 면 · 치수 축척)
(defun ed:GRD:settings (cfg)
  (ed:GRD:ask-scale (ed:GRD:ask-faces cfg))
)

(defun c:ED_GRD (/ *error* st cfg run ss ents c d r kw tb td tf nset)
  (defun *error* (msg)
    (ed:GRD:hl ed:GRD:*hl* nil)
    (setq ed:GRD:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_GRD] 오류: " msg)))
    (princ))
  (setq cfg (ed:GRD:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T tb 0 td 0 tf 0 nset 0)
  (ed:c1:say (strcat "[ED_GRD] 주열 번호 그리기 — " (ed:GRD:label cfg)))
  (while run
    (ed:c1:say (strcat "[ED_GRD] 구조 중심선 선택 (버블 면 " (ed:GRD:side-txt cfg) " · 치수 축척 " (ed:GRD:num (ed:GRD:dsc cfg))
                       ", 빈 Enter = " (if (> nset 0) "끝내기" "설정·종료 메뉴") " — 면·축척은 거리 물음에서도 바꿈)"))
    (setq ss (ssget '((0 . "LINE"))))
    (cond
      (ss
        (setq ents (ed:GRD:ss-list ss) c (ed:GRD:collect ents))
        (ed:c1:say (strcat "  세로 중심선 " (itoa (length (car c))) " (" (ed:GRD:range ed:GRD:*pfx-x* (length (car c))) ")"
                           " · 가로 중심선 " (itoa (length (cadr c))) " (" (ed:GRD:range ed:GRD:*pfx-y* (length (cadr c))) ")"
                           (if (> (caddr c) 0) (strcat " · 빗선 " (itoa (caddr c)) " 뺌") "")))
        (if (and (null (car c)) (null (cadr c)))
          (ed:c1:say "  → 세로·가로 중심선이 없습니다. 다시 선택하세요.")
          (progn
            (ed:GRD:hl ents T)
            (setq ed:GRD:*hl* ents)
            (setq d (ed:GRD:ask-dist cfg c) cfg (cdr d) d (car d))
            (ed:GRD:hl ents nil)
            (setq ed:GRD:*hl* nil)
            (setq r (ed:GRD:run ents d cfg))
            (if (= (type r) 'STR)
              (ed:c1:say (strcat "  → " r))
              (progn
                (setq cfg (ed:c1:cfg-set cfg "dist" (ed:GRD:num d)))
                (ed:c1:cfg-save "ED_GRD" cfg)
                (setq nset (1+ nset) tb (+ tb (nth 0 r)) td (+ td (nth 1 r)) tf (+ tf (nth 2 r)))
                (ed:c1:say (strcat "  → 버블 " (itoa (nth 0 r)) " · 치수 " (itoa (nth 1 r))
                                   " (버블 면 " (ed:GRD:side-txt cfg) ", 거리 " (ed:GRD:num d) ", 치수 축척 " (ed:GRD:num (ed:GRD:dsc cfg)) ")"
                                   (if (> (nth 2 r) 0) (strcat " · 만들지 못함 " (itoa (nth 2 r))) ""))))))))
      ((> nset 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:GRD:settings cfg)) (setq run nil)))))
  (if (> nset 0) (ed:c1:say (strcat "[ED_GRD] 버블 " (itoa tb) " · 치수 " (itoa td))))
  (ed:c1:report "ED_GRD" tb 0 tf)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 주열 번호 그리기 로드 완료 — 명령: ED_GRD")
(princ)
