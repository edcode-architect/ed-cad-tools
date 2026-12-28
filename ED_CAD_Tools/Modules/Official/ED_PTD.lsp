;;;@ID        ED_PTD
;;;@이름      사각 패턴 그리기
;;;@분류      Architecture
;;;@명령      ED_PTD
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 PTD, 대안 CAD 는 관리자 실행 확인)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.4 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.3 선 놓는 기준에 '선택한 변에서 시작' 더함 (벽 타일 입면용, 관리자 요청 2026-12-10) - 영역을 정한 뒤 변의 가운데를 선택하면 그 변과 직각 방향은 변에서 온 칸으로 시작하고 자른 칸은 반대쪽, 변을 따라가는 방향은 가운데 기준 그대로. 가운데 기준이 기본 / 0.1.2 @상태 CAD 실행 검증 (관리자가 LT·대안 CAD 3종에서 실행 확인, 동작 같음) / 0.1.1 머리말 그룹 줄 문구만 바꿈 (사용설명서에 실리게, 동작 같음) / 0.1.0 처음 만듦 - 닫힌 영역(점 지정·닫힌 객체 선택·두 구석 박스) 안에 가로 × 세로 크기의 사각 패턴 선을 그림. 영역 가운데를 기준으로 가운데에 선을 두거나 가운데에서 반 칸 옮겨, 상하좌우 끝 칸이 한 칸의 절반 이상 남게 놓음. 각도·레이어(기본 HAT, 없으면 색 8번으로 만듦) 대화창, 영역마다 그린 선을 이름 없는 그룹으로 묶음(대화창에서 끔), 계속 그리기 (타일·천장 텍스용, 관리자 요청 2026-12-10)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 타일·천장 텍스처럼 같은 크기의 사각 칸을 영역 안에 그립니다.
;;; 사용법 : ED_PTD → 대화창에서 영역 지정 방식·크기·각도·레이어 → [그리기 시작] → 지금 방식으로 계속 그림 …
;;;          그리기 전 빈 Enter = 대화창 다시, 그린 뒤 빈 Enter = 끝 (스크립트 실행 중에는 대화창 없이)
;;; 영역   : 점 지정(해치처럼 닫힌 영역 안을 누름, 안쪽 섬은 비움) · 객체 선택(닫힌 폴리선·원 등, 여러 개면 영역마다,
;;;          다른 객체 안에 든 객체는 섬) · 두 구석(박스)
;;; 놓는 법: (가운데 기준) 가로·세로 따로, 영역(바깥 경계의 외곽 사각) 가운데에 선을 두는 것과 가운데에서 반 칸 옮겨 두는 것 가운데
;;;          양 끝에 남는 칸이 더 큰 쪽 → 끝 칸은 언제나 한 칸의 절반 이상 (300 칸이면 끝에서 150 이상)
;;;          벽 선과 거의 겹치는 선(한 칸의 1% 안)은 그리지 않음. 영역이 한 칸보다 좁은 쪽은 선 없음
;;; 기준   : 가운데 기준(기본) 또는 선택한 변에서 시작(벽 타일 입면). 변에서 시작은 영역을 정한 뒤 변의 가운데를 선택 →
;;;          밑변이면 가로줄이 밑변에서 한 칸씩 올라가고(자른 칸은 위), 좌우는 가운데 기준 그대로. 옆 변이면 반대로.
;;;          빈 Enter = 이번 영역은 가운데 기준. 영역이 여럿이면 모두 같은 자리에서 (줄눈이 이어짐)
;;; 각도   : 가로 = 각도 방향. 대화창에서 숫자 또는 '선에서 각도...'
;;; 레이어 : 기본 HAT. 도면에 없으면 색 8번으로 새로 만듦 (이미 있으면 그 설정 그대로). 칸을 비우면 현재 레이어
;;;          그린 선의 색·선종류는 ByLayer
;;; 그룹   : 영역마다 그린 선을 이름 없는 그룹 하나로 (기본 켬). 선을 하나씩 선택하려면 Ctrl+Shift+A 로 그룹 선택 끔
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PTD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PTD — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   mode : P = 점 지정 (기본) / E = 객체 선택 / W = 두 구석(박스)
;;;   sx   : 한 칸 가로 (각도 방향) · sy : 한 칸 세로 — 도면 단위
;;;   ang  : 패턴 각도(도). 0 = 가로선이 X축과 나란함
;;;   lay  : 선 레이어. "" = 현재 레이어
;;;   grp  : 1 = 영역마다 그린 선을 이름 없는 그룹 하나로 묶음 (기본) / 0 = 선만
;;;   base : C = 가운데 기준 (기본, 끝 칸 ≥ 반 칸) / S = 선택한 변에서 시작 (벽 타일 입면 — 그 변과 직각 방향만, 다른 방향은 가운데 기준)
(setq ed:PTD:*defaults* '(("mode" . "P") ("sx" . "300") ("sy" . "300") ("ang" . "0") ("lay" . "HAT") ("grp" . "1") ("base" . "C")))
(setq ed:PTD:*modes* '("P" "E" "W"))
(setq ed:PTD:*size-def* 300.0)     ; 크기 칸이 잘못되었을 때 쓰는 값
(setq ed:PTD:*lay-color* 8)        ; 새로 만드는 레이어 색 (이미 있는 레이어는 그대로)
;;; 대화창 '자주 쓰는 크기' (가로 세로)
(setq ed:PTD:*sizes* '((300 300) (600 600) (600 1200) (1200 600) (450 450) (400 400) (200 200) (300 600) (600 300) (100 100)))
;;; 벽 선과 거의 겹치는 선은 그리지 않음: 영역 끝에서 한 칸 × 이 비율 안 (1% — 300 칸이면 3)
(setq ed:PTD:*edge-ratio* 0.01)
;;; 같은 점·경계 위로 보는 거리 (도면 단위)
(setq ed:PTD:*tol* 1e-3)
;;; 안·밖 판정용 다각형: 폴리선 호 구간을 나누는 수, 원·타원·스플라인을 나누는 수
(setq ed:PTD:*arc-div* 32)
(setq ed:PTD:*curve-div* 360)
;;; 영역 하나의 선 수 한도 (너무 작은 크기로 CAD 가 오래 멈추지 않게)
(setq ed:PTD:*max-lines* 4000)
;;; 변에서 시작: 선택한 점이 변 위로 보는 거리 (화면 점 수 — 중간점 스냅이면 0), 각도 방향과 나란한 변으로 보는 어긋남(도)
(setq ed:PTD:*side-px* 10)
(setq ed:PTD:*side-deg* 1.0)
(setq ed:PTD:*closed-filter* '((0 . "CIRCLE,ELLIPSE,LWPOLYLINE,POLYLINE,SPLINE")))
;;; 이번 실행에서 만든 임시 객체 (경계·자르기용 선) — 오류로 끝나도 지움
(setq ed:PTD:*temp* nil)

;;; ---------- 보조 ----------
(defun ed:PTD:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:PTD:p2 (p) (list (car p) (cadr p)))
(defun ed:PTD:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

;;; 숫자 → 글자 (끝의 0 없앰)
(defun ed:PTD:str (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (member s '("" "-0")) "0" s)
)

;;; 설정 글자 → 0보다 큰 숫자 / def
(defun ed:PTD:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)
;;; 각도(도) / 0
(defun ed:PTD:deg (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "ang") 2))
  (if v v 0.0)
)

(defun ed:PTD:mode-name (m)
  (cond ((= m "E") "객체 선택") ((= m "W") "두 구석") (T "점 지정"))
)

;;; 명령창에 보일 지금 설정
(defun ed:PTD:props (cfg / l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (strcat (ed:PTD:mode-name (ed:c1:cfg-get cfg "mode"))
          " · " (ed:PTD:str (ed:PTD:num cfg "sx" ed:PTD:*size-def*)) " × " (ed:PTD:str (ed:PTD:num cfg "sy" ed:PTD:*size-def*))
          " · 각도 " (ed:PTD:str (ed:PTD:deg cfg))
          (if (= (ed:c1:cfg-get cfg "base") "S") " · 선택한 변에서 시작" "")
          " · 레이어 " (if (= l "") "(현재 레이어)" l))
)

;;; CAD 명령 실행 → T / nil. 명령 동안만 객체 스냅을 끔 (넘기는 점이 스냅에 끌려가지 않게)
(defun ed:PTD:cmd (args / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:PTD:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; ---------- 레이어 ----------
;;; 레이어 이름 검사 (쓸 수 없는 글자)
(defun ed:PTD:name-ok (s / ok c)
  (setq ok (/= (vl-string-trim " " s) ""))
  (foreach c '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "," "=" "`")
    (if (and ok (vl-string-search c s)) (setq ok nil)))
  ok
)

;;; 레이어를 쓸 수 없는 까닭 → 안내 글 / nil (쓸 수 있음, 없는 이름도 nil — 새로 만듦)
;;;  "" 는 현재 레이어 — 잠겼으면 안 됨
(defun ed:PTD:lay-bad (l / tb)
  (if (= l "") (setq l (getvar "CLAYER")))
  (cond ((not (ed:PTD:name-ok l)) "레이어 이름에 쓸 수 없는 글자가 있습니다.")
        ((and (setq tb (tblsearch "LAYER" l)) (/= 0 (logand 5 (cdr (assoc 70 tb)))))
          (strcat "레이어 \"" l "\" 가 잠겼거나 동결되어 패턴을 그릴 수 없습니다.")))
)

;;; 패턴 레이어 준비 → 쓸 레이어 이름 / nil
;;;  "" = 현재 레이어. 도면에 없으면 색 8번으로 새로 만듦 (이미 있는 레이어는 설정을 바꾸지 않음)
(defun ed:PTD:lay-ready (cfg / l tb er)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((setq er (ed:PTD:lay-bad l)) (ed:c1:say (strcat "  → " er)) nil)
    ((= l "") (getvar "CLAYER"))
    (T
      (if (and (not (tblsearch "LAYER" l))
               (entmake (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLayerTableRecord")
                              (cons 2 l) '(70 . 0) (cons 62 ed:PTD:*lay-color*) '(6 . "Continuous"))))
        (ed:c1:say (strcat "  → 패턴 레이어 \"" l "\" 를 새로 만들었습니다 (색 " (itoa ed:PTD:*lay-color*) "번).")))
      (setq tb (tblsearch "LAYER" l))
      (cond ((null tb) (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 만들 수 없습니다.")) nil)
            (T (if (< (cdr (assoc 62 tb)) 0)
                 (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 꺼져 있어 그린 선이 보이지 않습니다.")))
               (cdr (assoc 2 tb))))))
)

;;; ---------- 선 자리 계산 (가운데 기준) ----------
;;; 올림 (정수)
(defun ed:PTD:ceil (x / f)
  (setq f (fix x))
  (if (> x f) (1+ f) f)
)

;;; base 에서 s 간격 자리 가운데 lo·hi 사이 것 (끝에서 s × *edge-ratio* 안은 뺌 — 벽 선과 겹침)
(defun ed:PTD:ticks1 (lo hi s base / t0 k p out)
  (setq t0 (* s ed:PTD:*edge-ratio*)
        k (ed:PTD:ceil (/ (- (+ lo t0) base) s)))
  (while (< (setq p (+ base (* k s))) (- hi t0))
    (setq out (cons p out) k (1+ k)))
  (reverse out)
)

;;; 양 끝에 남는 칸 폭 (선이 없으면 영역 폭 전체)
(defun ed:PTD:edge (lo hi ps)
  (if ps (min (- (car ps) lo) (- hi (last ps))) (- hi lo))
)

;;; 한 방향 선 자리 → (자리목록 끝칸폭 방식)
;;;  방식 'line = 가운데에 선 / 'tile = 가운데에 칸 (가운데에서 s/2 옮긴 자리부터)
;;;  두 방식 가운데 양 끝에 남는 칸이 큰 쪽 → 끝 칸은 언제나 s/2 이상 (영역이 s 보다 좁으면 선 없음)
;;;  예) s 300: 폭 3000 → 가운데 선·끝 300 / 3100 → 가운데 칸·끝 200 / 3400 → 가운데 선·끝 200
(defun ed:PTD:ticks (lo hi s / c a b ea eb)
  (setq c (/ (+ lo hi) 2.0)
        a (ed:PTD:ticks1 lo hi s c)
        b (ed:PTD:ticks1 lo hi s (+ c (/ s 2.0)))
        ea (ed:PTD:edge lo hi a)
        eb (ed:PTD:edge lo hi b))
  (if (>= ea (- eb ed:PTD:*tol*)) (list a ea 'line) (list b eb 'tile))
)

;;; 선택한 변에서 시작: base(변의 자리)에서 s 간격 → (자리목록 (아래·왼쪽 끝 칸 위·오른쪽 끝 칸) 'side)
;;;  예) s 300, 높이 2650, 밑변에서 → 300 … 2400 · 위 끝 칸 250 (온 칸이 변 쪽, 자른 칸은 반대쪽)
;;;  변이 영역 안쪽(창 밑 등)이면 그 자리에서 양쪽으로
(defun ed:PTD:ticks-side (lo hi s base / ps)
  (setq ps (ed:PTD:ticks1 lo hi s base))
  (list ps (if ps (list (- (car ps) lo) (- hi (last ps))) (list (- hi lo) 0.0)) 'side)
)

;;; ---------- 경계 ----------
;;; 경계로 쓸 수 있는가: 닫힌 평면 곡선 (기울어진 좌표계·3D 폴리선·메시 제외)
(defun ed:PTD:bnd-ok (e / ed tp z r)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) z (cdr (assoc 210 ed)))
  (setq r (vl-catch-all-apply 'vlax-curve-isClosed (list e)))
  (and (wcmatch tp "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE")
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (/= tp "POLYLINE") (= 0 (logand 88 (cdr (assoc 70 ed)))))
       (not (vl-catch-all-error-p r)) r)
)

(defun ed:PTD:mid2 (a b) (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)))

;;; 경계 → 점 목록 (월드 2D). 폴리선은 곧은 구간은 꼭짓점만, 호 구간은 잘게 나눔
(defun ed:PTD:bnd-pts (e / tp en i k out len a b m)
  (setq tp (cdr (assoc 0 (entget e))))
  (if (wcmatch tp "LWPOLYLINE,POLYLINE")
    (progn
      (setq en (fix (+ 0.5 (vlax-curve-getEndParam e))) i 0)
      (while (< i en)
        (setq a (vlax-curve-getPointAtParam e i)
              b (vlax-curve-getPointAtParam e (+ i 1.0))
              m (vlax-curve-getPointAtParam e (+ i 0.5)))
        (if (and a b m (> (distance (ed:PTD:p2 m) (ed:PTD:mid2 a b)) ed:PTD:*tol*))
          (progn
            (setq k 0)
            (repeat ed:PTD:*arc-div*
              (setq out (cons (ed:PTD:p2 (vlax-curve-getPointAtParam e (+ i (/ (float k) ed:PTD:*arc-div*)))) out)
                    k (1+ k))))
          (if a (setq out (cons (ed:PTD:p2 a) out))))
        (setq i (1+ i))))
    (progn
      (setq len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)) k 0)
      (repeat ed:PTD:*curve-div*
        (setq out (cons (ed:PTD:p2 (vlax-curve-getPointAtDist e (* len (/ (float k) ed:PTD:*curve-div*)))) out)
              k (1+ k)))))
  (reverse out)
)

;;; 점 목록의 외곽 사각 (minx miny maxx maxy)
(defun ed:PTD:pbox (pts / p x0 y0 x1 y1)
  (setq x0 (car (car pts)) y0 (cadr (car pts)) x1 x0 y1 y0)
  (foreach p pts
    (setq x0 (min x0 (car p)) y0 (min y0 (cadr p)) x1 (max x1 (car p)) y1 (max y1 (cadr p))))
  (list x0 y0 x1 y1)
)

;;; 다각형 넓이 (부호 있음, 첫 점 기준으로 계산 — 큰 좌표에서도 정확하게)
(defun ed:PTD:area (pts / o a p q)
  (setq o (car pts) a 0.0 p (last pts))
  (foreach q pts
    (setq a (+ a (- (* (- (car p) (car o)) (- (cadr q) (cadr o))) (* (- (car q) (car o)) (- (cadr p) (cadr o)))))
          p q))
  (/ a 2.0)
)

;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:PTD:in-poly (p pts / x y a b in)
  (setq x (car p) y (cadr p) a (last pts) in nil)
  (foreach b pts
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq a b))
  in
)

;;; 고리 = (객체 점목록 넓이 높이 외곽사각) / nil (경계로 못 씀)
(defun ed:PTD:loop (e / pts)
  (if (and (ed:PTD:bnd-ok e) (>= (length (setq pts (ed:PTD:bnd-pts e))) 3))
    (list e pts (abs (ed:PTD:area pts)) (caddr (vlax-curve-getStartPoint e)) (ed:PTD:pbox pts)))
)

;;; 점 p(월드 2D) 가 고리 경계 가까이(같은 점으로 보는 거리) 인가
(defun ed:PTD:near (p lp / q)
  (setq q (vl-catch-all-apply 'vlax-curve-getClosestPointTo (list (car lp) (list (car p) (cadr p) (nth 3 lp)))))
  (and (not (vl-catch-all-error-p q)) (< (distance (ed:PTD:p2 q) p) ed:PTD:*tol*))
)

;;; 고리 a 가 고리 b 안에 드는가
;;;  b 가 더 넓고, 외곽 사각이 b 안이고, a 의 점(16개쯤 골라)이 하나도 b 밖에 있지 않고 하나 이상 b 안
;;;  (b 경계 위의 점은 따지지 않음 — 벽을 함께 쓰는 옆 방은 섬이 아님, 벽에 붙은 기둥은 섬)
(defun ed:PTD:in-loop (a b / ax bx pts n k i p in out)
  (setq ax (nth 4 a) bx (nth 4 b))
  (if (and (not (eq a b)) (> (caddr b) (caddr a))
           (>= (car ax) (- (car bx) ed:PTD:*tol*)) (>= (cadr ax) (- (cadr bx) ed:PTD:*tol*))
           (<= (caddr ax) (+ (caddr bx) ed:PTD:*tol*)) (<= (cadddr ax) (+ (cadddr bx) ed:PTD:*tol*)))
    (progn
      (setq pts (cadr a) n (length pts) k (max 1 (/ n 16)) i 0)
      (while (and (not out) (< i n))
        (setq p (nth i pts) i (+ i k))
        (cond ((ed:PTD:near p b))
              ((ed:PTD:in-poly p (cadr b)) (setq in T))
              (T (setq out T))))
      (and in (not out))))
)

;;; 고리 목록 → 영역 목록 ((바깥고리 섬고리 …) …)
;;;  품는 고리 수(깊이)가 짝수면 바깥 고리, 깊이가 하나 더 크고 그 안에 든 고리는 섬 (방 안 기둥 등)
(defun ed:PTD:regions (loops / ds a b d i j hs out)
  (setq ds (mapcar '(lambda (a / n) (setq n 0) (foreach b loops (if (ed:PTD:in-loop a b) (setq n (1+ n)))) n) loops)
        i 0)
  (foreach a loops
    (setq d (nth i ds) i (1+ i))
    (if (= 0 (rem d 2))
      (progn
        (setq j 0 hs nil)
        (foreach b loops
          (if (and (= (nth j ds) (1+ d)) (ed:PTD:in-loop b a)) (setq hs (cons b hs)))
          (setq j (1+ j)))
        (setq out (cons (cons a (reverse hs)) out)))))
  (reverse out)
)

;;; 점 p(월드 2D) 가 영역 안인가 — 홀수 개 고리 안이면 안
(defun ed:PTD:in-region (p rg / c lp)
  (setq c 0)
  (foreach lp rg (if (ed:PTD:in-poly p (cadr lp)) (setq c (1+ c))))
  (= 1 (rem c 2))
)

;;; 점 p(월드 2D) 가 영역 경계 위인가
(defun ed:PTD:on-bnd (p rg)
  (vl-some '(lambda (lp) (ed:PTD:near p lp)) rg)
)

;;; ---------- 패턴 좌표 ----------
;;; 월드 ↔ 패턴 좌표 (u = 각도 방향, v = 그 직각). c·s = 각도의 cos·sin
(defun ed:PTD:to-uv (p c s) (list (+ (* (car p) c) (* (cadr p) s)) (- (* (cadr p) c) (* (car p) s))))
(defun ed:PTD:to-xy (q c s) (list (- (* (car q) c) (* (cadr q) s)) (+ (* (car q) s) (* (cadr q) c))))

;;; 고리의 패턴 좌표 범위 (u0 v0 u1 v1)
;;;  각도 0 이면 객체의 외곽 사각, 아니면 -각도로 돌린 사본의 외곽 사각 (호·원도 정확히). 스플라인·잠긴 레이어는 점 목록으로
(defun ed:PTD:uv-box (lp a / e o cp r mn mx c s)
  (setq e (car lp) o (ed:PTD:obj e))
  (if (and o (/= (cdr (assoc 0 (entget e))) "SPLINE") (not (ed:c1:locked-p e)))
    (setq r (vl-catch-all-apply
              '(lambda (/ x)
                 (setq x o)
                 (if (not (equal a 0.0 1e-12))
                   (progn (setq x (vla-Copy o) cp x)
                          (vla-Rotate x (vlax-3d-point 0.0 0.0 0.0) (- a))))
                 (vla-GetBoundingBox x 'mn 'mx)
                 (list (vlax-safearray->list mn) (vlax-safearray->list mx)))
              nil)))
  (if cp (vl-catch-all-apply 'vla-Delete (list cp)))
  (if (and r (not (vl-catch-all-error-p r)))
    (list (car (car r)) (cadr (car r)) (car (cadr r)) (cadr (cadr r)))
    (progn
      (setq c (cos a) s (sin a))
      (ed:PTD:pbox (mapcar '(lambda (p) (ed:PTD:to-uv p c s)) (cadr lp)))))
)

;;; ---------- 시작할 변 ----------
;;; 점 p(월드 2D) 에서 가장 가까운 경계 객체의 변 → (축 자리) / 안내 글
;;;  축 'v = 각도 방향과 나란한 변(가로 변) → 세로 방향 선을 이 자리에서 / 'u = 직각인 변(세로 변) → 가로 방향
;;;  lim = 변 위로 보는 거리, a = 패턴 각도(라디안)
(defun ed:PTD:side (p ents a lim / c s be bd bq e q d dv du ln r)
  (setq c (cos a) s (sin a))
  (foreach e ents
    (setq q (vl-catch-all-apply 'vlax-curve-getClosestPointTo
              (list e (list (car p) (cadr p) (caddr (vlax-curve-getStartPoint e))))))
    (if (not (vl-catch-all-error-p q))
      (progn
        (setq d (distance (ed:PTD:p2 q) p))
        (if (or (null bd) (< d bd)) (setq bd d bq q be e)))))
  (cond
    ((or (null bd) (> bd lim)) "변 위의 점이 아닙니다 — 시작할 변의 가운데(중간점 스냅)를 선택하세요.")
    ((vl-catch-all-error-p
       (setq r (vl-catch-all-apply 'vlax-curve-getFirstDeriv (list be (vlax-curve-getParamAtPoint be bq)))))
      "변의 방향을 알 수 없습니다 — 곧은 변의 가운데를 선택하세요.")
    (T
      (setq du (+ (* (car r) c) (* (cadr r) s)) dv (- (* (cadr r) c) (* (car r) s))
            ln (sqrt (+ (* du du) (* dv dv))) r (sin (* pi (/ ed:PTD:*side-deg* 180.0))))
      (cond ((<= ln 0.0) "변의 방향을 알 수 없습니다 — 곧은 변의 가운데를 선택하세요.")
            ((<= (abs dv) (* ln r)) (list 'v (cadr (ed:PTD:to-uv bq c s))))
            ((<= (abs du) (* ln r)) (list 'u (car (ed:PTD:to-uv bq c s))))
            (T "패턴 각도와 나란하지 않은 변입니다 — 가로 변이나 세로 변의 가운데를 선택하세요."))))
)

;;; 시작할 변 묻기 → (축 자리) / nil (빈 Enter = 이번 영역은 가운데 기준)
(defun ed:PTD:ask-side (ents cfg / p sd lim)
  (setq lim (max ed:PTD:*tol* (* ed:PTD:*side-px* (/ (getvar "VIEWSIZE") (cadr (getvar "SCREENSIZE"))))))
  (while (and (setq p (getpoint "\n시작할 변의 가운데 지정 (빈 Enter = 가운데 기준): "))
              (= 'STR (type (setq sd (ed:PTD:side (ed:PTD:p2 (trans p 1 0)) ents (* pi (/ (ed:PTD:deg cfg) 180.0)) lim)))))
    (ed:c1:say (strcat "  → " sd)))
  (if (null p) (progn (ed:c1:say "  → 가운데 기준으로 그립니다.") nil) sd)
)

;;; ---------- 자르기·그리기 ----------
(defun ed:PTD:at (a dx dy d) (list (+ (car a) (* dx d)) (+ (cadr a) (* dy d))))

;;; 선 a-b (월드 2D) 가운데 영역 안 조각 → ((시작 끝) …) 매개변수(a 에서 거리)
;;;  경계와 만나는 점(IntersectWith) + 선 위에 놓인 경계 점(겹치는 경계 구간의 끝)으로 나누고,
;;;  구간 가운데 점이 영역 안이고 경계 위가 아닌 구간만 남김. 이어진 조각은 하나로
(defun ed:PTD:clip (a b rg to / dx dy len ts lp r q ta tb m out pc mg)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)) len (sqrt (+ (* dx dx) (* dy dy)))
        dx (/ dx len) dy (/ dy len))
  (foreach lp rg
    (vla-put-StartPoint to (vlax-3d-point (car a) (cadr a) (nth 3 lp)))
    (vla-put-EndPoint to (vlax-3d-point (car b) (cadr b) (nth 3 lp)))
    (setq r (vl-catch-all-apply 'vlax-invoke (list to 'IntersectWith (ed:PTD:obj (car lp)) 0)))
    (if (and r (not (vl-catch-all-error-p r)))
      (while r
        (setq ts (cons (+ (* (- (car r) (car a)) dx) (* (- (cadr r) (cadr a)) dy)) ts) r (cdddr r))))
    (foreach q (cadr lp)
      (if (< (abs (- (* (- (car q) (car a)) dy) (* (- (cadr q) (cadr a)) dx))) ed:PTD:*tol*)
        (setq ts (cons (+ (* (- (car q) (car a)) dx) (* (- (cadr q) (cadr a)) dy)) ts)))))
  (setq ts (vl-sort (vl-remove-if '(lambda (x) (or (< x 0.0) (> x len))) ts) '<))
  (foreach tb ts
    (if (and ta (> (- tb ta) ed:PTD:*tol*))
      (progn
        (setq m (ed:PTD:at a dx dy (/ (+ ta tb) 2.0)))
        (if (and (ed:PTD:in-region m rg) (not (ed:PTD:on-bnd m rg)))
          (setq out (cons (list ta tb) out)))))
    (setq ta tb))
  ;; 이어진 조각 합치기 (out 은 뒤에서부터)
  (foreach pc out
    (if (and mg (< (abs (- (cadr pc) (car (car mg)))) ed:PTD:*tol*))
      (setq mg (cons (list (car pc) (cadr (car mg))) (cdr mg)))
      (setq mg (cons pc mg))))
  mg
)

;;; 선 a-b 를 잘라 영역 안 조각을 선으로 → 만든 선 목록
(defun ed:PTD:put-line (a b rg to z lay / dx dy len pc out)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)) len (sqrt (+ (* dx dx) (* dy dy)))
        dx (/ dx len) dy (/ dy len))
  (foreach pc (ed:PTD:clip a b rg to)
    (setq out (cons (entmakex (list '(0 . "LINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbLine")
                                    (cons 10 (append (ed:PTD:at a dx dy (car pc)) (list z)))
                                    (cons 11 (append (ed:PTD:at a dx dy (cadr pc)) (list z)))))
                    out)))
  (vl-remove 'nil out)
)

;;; 한 방향 설명 "가로 3100 → 가운데 칸 · 끝 칸 200"
(defun ed:PTD:desc1 (name w tk)
  (strcat name " " (ed:PTD:str w) " → "
          (cond ((eq (caddr tk) 'side)
                  (if (car tk)
                    (strcat "선택한 변에서 · 끝 칸 " (if (= name "가로") "왼쪽 " "아래 ") (ed:PTD:str (car (cadr tk)))
                            " · " (if (= name "가로") "오른쪽 " "위 ") (ed:PTD:str (cadr (cadr tk))))
                    "선택한 변에서 · 한 칸보다 좁아 선 없음"))
                ((null (car tk)) "한 칸보다 좁아 선 없음")
                ((eq (caddr tk) 'line) (strcat "가운데 선 · 끝 칸 " (ed:PTD:str (cadr tk))))
                (T (strcat "가운데 칸 · 끝 칸 " (ed:PTD:str (cadr tk))))))
)

;;; 영역 하나에 패턴 → (만든 선 목록 안내 글)
;;;  sd = 시작할 변 (축 자리) — 그 축만 변에서 시작, 다른 축은 가운데 기준 / nil = 두 축 모두 가운데 기준
(defun ed:PTD:fill (rg cfg lay sd / a c s sx sy bx tu tv m z tmp to u v out)
  (setq a (* pi (/ (ed:PTD:deg cfg) 180.0)) c (cos a) s (sin a)
        sx (ed:PTD:num cfg "sx" ed:PTD:*size-def*) sy (ed:PTD:num cfg "sy" ed:PTD:*size-def*)
        bx (ed:PTD:uv-box (car rg) a) z (nth 3 (car rg)) m (max sx sy))
  (if (> (+ (/ (- (caddr bx) (car bx)) sx) (/ (- (cadddr bx) (cadr bx)) sy)) ed:PTD:*max-lines*)
    (list nil (strcat "선이 " (itoa ed:PTD:*max-lines*) "개를 넘어 그리지 않았습니다 (크기를 확인하세요)."))
    (progn
      (setq tu (if (eq (car sd) 'u) (ed:PTD:ticks-side (car bx) (caddr bx) sx (cadr sd)) (ed:PTD:ticks (car bx) (caddr bx) sx))
            tv (if (eq (car sd) 'v) (ed:PTD:ticks-side (cadr bx) (cadddr bx) sy (cadr sd)) (ed:PTD:ticks (cadr bx) (cadddr bx) sy)))
      ;; 만나는 점을 구할 임시 선 (자리마다 옮겨 씀)
      (setq tmp (entmakex (list '(0 . "LINE") (cons 8 lay) '(10 0.0 0.0 0.0) '(11 1.0 0.0 0.0))))
      (setq ed:PTD:*temp* (cons tmp ed:PTD:*temp*) to (ed:PTD:obj tmp))
      ;; 가로를 나누는 선 (u 고정) · 세로를 나누는 선 (v 고정)
      (foreach u (car tu)
        (setq out (append out (ed:PTD:put-line (ed:PTD:to-xy (list u (- (cadr bx) m)) c s)
                                               (ed:PTD:to-xy (list u (+ (cadddr bx) m)) c s) rg to z lay))))
      (foreach v (car tv)
        (setq out (append out (ed:PTD:put-line (ed:PTD:to-xy (list (- (car bx) m) v) c s)
                                               (ed:PTD:to-xy (list (+ (caddr bx) m) v) c s) rg to z lay))))
      (ed:PTD:kill (list tmp))
      (setq ed:PTD:*temp* (vl-remove tmp ed:PTD:*temp*))
      (list out (strcat (ed:PTD:desc1 "가로" (- (caddr bx) (car bx)) tu) " / "
                        (ed:PTD:desc1 "세로" (- (cadddr bx) (cadr bx)) tv)
                        " · 선 " (itoa (length out))
                        ;; 영역마다 그룹 하나 (선이 둘 이상일 때)
                        (cond ((not (and (= (ed:c1:cfg-get cfg "grp") "1") (cdr out))) "")
                              ((ed:PTD:group out) " · 그룹으로 묶음")
                              (T " · 그룹으로 묶지 못함 (선은 그대로)"))))))
)

;;; 선 목록 → 이름 없는 그룹 하나 → 그룹 VLA / nil
;;;  선 하나를 누르면 그룹 전체가 선택됨 (CAD 설정 PICKSTYLE). Ctrl+Shift+A 로 그룹 선택을 끄면 선 하나씩
(defun ed:PTD:group (lst / g r)
  (setq r (vl-catch-all-apply
            '(lambda (/ arr)
               (setq g (vla-Add (vla-get-Groups (vla-get-ActiveDocument (vlax-get-acad-object))) "*")
                     arr (vlax-make-safearray vlax-vbObject (cons 0 (1- (length lst)))))
               (vlax-safearray-fill arr (mapcar 'vlax-ename->vla-object lst))
               (vla-AppendItems g arr)
               g)
            nil))
  ;; "*" 로 만든 그룹은 이름이 *A1 꼴이지만 이름 없음 표시(70)가 0 으로 남음 (LT 2027 확인)
  ;;  → CAD GROUP 명령의 이름 없는 그룹처럼 1 로 (안 되어도 그룹은 그대로)
  (if (not (vl-catch-all-error-p r))
    (vl-catch-all-apply
      '(lambda (/ e d)
         (setq e (vlax-vla-object->ename r) d (entget e))
         (if (and (assoc 70 d) (/= 1 (logand 1 (cdr (assoc 70 d)))))
           (entmod (subst (cons 70 (logior 1 (cdr (assoc 70 d)))) (assoc 70 d) d))))
      nil))
  (if (vl-catch-all-error-p r)
    (progn (if g (vl-catch-all-apply 'vla-Delete (list g))) nil)
    r)
)

;;; 경계 객체 목록 → 영역마다 패턴 → (만든 선 목록 영역 수 안내목록)
(defun ed:PTD:run (ents cfg lay) (ed:PTD:run-side ents cfg lay nil))
;;;  sd = 시작할 변 (축 자리, ed:PTD:side) — 영역이 여럿이면 모두 같은 자리에서 (나란한 벽의 줄눈이 이어짐)
(defun ed:PTD:run-side (ents cfg lay sd / loops rgs rg r out msgs)
  (setq loops (vl-remove 'nil (mapcar 'ed:PTD:loop ents))
        rgs (ed:PTD:regions loops))
  (foreach rg rgs
    (setq r (ed:PTD:fill rg cfg lay sd)
          out (append out (car r))
          msgs (append msgs (list (cadr r)))))
  (list out (length rgs) msgs)
)

;;; ---------- 영역 받기 ----------
;;; 내부 점 p(UCS)로 닫힌 경계 만들기 → 새로 생긴 객체 목록 (바깥 경계 + 안쪽 섬, 임시)
(defun ed:PTD:boundary (p / e0)
  (setq e0 (entlast))
  (ed:PTD:cmd (list "_.-BOUNDARY" p ""))
  (ed:PTD:after e0)
)

;;; 두 구석(UCS) → 임시 닫힌 사각 폴리선 / nil (넓이 없음)
(defun ed:PTD:box (p1 p2 lay / pts z)
  (setq pts (mapcar '(lambda (p) (ed:PTD:p2 (trans p 1 0)))
                    (list p1 (list (car p2) (cadr p1) (caddr p1)) p2 (list (car p1) (cadr p2) (caddr p1))))
        z (caddr (trans p1 1 0)))
  (if (> (abs (ed:PTD:area pts)) ed:PTD:*tol*)
    (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                            '(90 . 4) '(70 . 1) (cons 38 z))
                      (mapcar '(lambda (p) (cons 10 p)) pts))))
)

;;; 선택 → 경계로 쓸 객체 목록 · 못 쓰는 객체 수
(defun ed:PTD:sel-ents (ss / i e ok bad)
  (setq i 0 bad 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (if (ed:PTD:bnd-ok e) (setq ok (cons e ok)) (setq bad (1+ bad))))
  (list (reverse ok) bad)
)

;;; ---------- 대화창 ----------
;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:PTD:*nodlg* 를 켬
(defun ed:PTD:no-dlg-p () (or ed:PTD:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(setq ed:PTD:*dcl*
  '("ed_ptd : dialog {"
    "  label = \"사각 패턴 그리기 (ED_PTD)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"영역 지정\";"
    "    : radio_button { key = \"mp\"; label = \"점 지정 - 닫힌 영역 안을 누름 (해치처럼, 안쪽 섬은 비움)\"; }"
    "    : radio_button { key = \"me\"; label = \"객체 선택 - 닫힌 폴리선·원 등 (여러 개면 영역마다)\"; }"
    "    : radio_button { key = \"mw\"; label = \"두 구석 - 박스 영역\"; }"
    "  }"
    "  : boxed_column { label = \"패턴\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"sx\"; label = \"가로\"; edit_width = 7; fixed_width = true; }"
    "      : edit_box { key = \"sy\"; label = \"× 세로\"; edit_width = 7; fixed_width = true; }"
    "      : popup_list { key = \"szl\"; width = 20; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"ang\"; label = \"각도(도)\"; edit_width = 7; fixed_width = true; }"
    "      : button { key = \"angp\"; label = \"선에서 각도...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"가로 = 각도 방향.\"; }"
    "  }"
    "  : boxed_column { label = \"선 놓는 기준\";"
    "   : radio_column { key = \"base\";"
    "    : radio_button { key = \"bc\"; label = \"가운데 기준 - 상하좌우 끝 칸이 한 칸의 절반 이상 (바닥·천장)\"; }"
    "    : radio_button { key = \"bs\"; label = \"선택한 변에서 시작 - 영역을 정한 뒤 변의 가운데 선택 (벽 타일 입면)\"; }"
    "   }"
    "    : text { label = \"변에서 시작: 그 변 쪽은 온 칸, 자른 칸은 반대쪽. 변을 따라가는 방향은 가운데 기준.\"; }"
    "  }"
    "  : boxed_column { label = \"레이어\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "      : button { key = \"layo\"; label = \"객체에서...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"칸이 비면 현재 레이어. 도면에 없는 이름이면 색 8번으로 새로 만듭니다.\"; }"
    "  }"
    "  : toggle { key = \"grp\"; label = \"영역마다 그룹으로 묶기 (선 하나씩 고칠 때는 Ctrl+Shift+A 로 그룹 선택 끔)\"; }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"그리기 시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:PTD:lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

(defun ed:PTD:fill-list (key lst) (start_list key) (mapcar 'add_list lst) (end_list))

;;; 레이어 목록에서 고르면 칸에 넣고 목록은 첫 줄로
(defun ed:PTD:on-lay (v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:PTD:*laylist*))))
  (set_tile "layl" "0")
)

;;; 자주 쓰는 크기에서 고르면 가로·세로 칸에
(defun ed:PTD:on-size (v / i z)
  (setq i (atoi v))
  (if (and (> i 0) (setq z (nth (1- i) ed:PTD:*sizes*)))
    (progn (set_tile "sx" (itoa (car z))) (set_tile "sy" (itoa (cadr z)))))
  (set_tile "szl" "0")
)

(defun ed:PTD:dlg-init (cfg)
  (setq ed:PTD:*laylist* (ed:PTD:lays))
  (ed:PTD:fill-list "layl" (append '("도면 레이어에서..." "(현재 레이어)") ed:PTD:*laylist*))
  (ed:PTD:fill-list "szl" (cons "자주 쓰는 크기..."
                                (mapcar '(lambda (z) (strcat (itoa (car z)) " × " (itoa (cadr z)))) ed:PTD:*sizes*)))
  (set_tile "layl" "0")
  (set_tile "szl" "0")
  (set_tile "mode" (strcat "m" (strcase (ed:c1:cfg-get cfg "mode") T)))
  (foreach k '("sx" "sy" "ang" "lay") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "grp" (if (= (ed:c1:cfg-get cfg "grp") "0") "0" "1"))
  (set_tile "base" (if (= (ed:c1:cfg-get cfg "base") "S") "bs" "bc"))
  (set_tile "msg" "")
  (action_tile "layl" "(ed:PTD:on-lay $value)")
  (action_tile "szl" "(ed:PTD:on-size $value)")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:PTD:dlg-grab (cfg / m k)
  (setq m (get_tile "mode"))
  (if (member m '("mp" "me" "mw")) (setq cfg (ed:c1:cfg-set cfg "mode" (strcase (substr m 2)))))
  (foreach k '("sx" "sy" "ang" "lay")
    (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "base" (if (= (get_tile "base") "bs") "S" "C")))
  (ed:c1:cfg-set cfg "grp" (if (= (get_tile "grp") "1") "1" "0"))
)

;;; 값 검사 → 안내 글 / nil (문제 없음)
(defun ed:PTD:check (cfg / v)
  (cond
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "sx") 2)) (> v 0.0))) "가로 크기는 0보다 큰 숫자로 넣으세요.")
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "sy") 2)) (> v 0.0))) "세로 크기는 0보다 큰 숫자로 넣으세요.")
    ((null (distof (ed:c1:cfg-get cfg "ang") 2)) "각도는 숫자(도)로 넣으세요.")
    ((ed:PTD:lay-bad (ed:c1:cfg-get cfg "lay"))))
)

;;; 선·폴리선 구간·호를 선택해 그 방향을 각도로 (0 이상 180 미만) → cfg
(defun ed:PTD:pick-ang (cfg / es r)
  (if (setq es (entsel "\n각도를 맞출 선 선택 (선·폴리선 구간): "))
    (progn
      (setq r (vl-catch-all-apply
                '(lambda (/ e p d g)
                   (setq e (car es)
                         p (vlax-curve-getClosestPointTo e (trans (cadr es) 1 0))
                         d (vlax-curve-getFirstDeriv e (vlax-curve-getParamAtPoint e p))
                         g (* 180.0 (/ (atan (cadr d) (car d)) pi)))
                   (while (< g 0.0) (setq g (+ g 180.0)))
                   (while (>= g 180.0) (setq g (- g 180.0)))
                   (if (equal g 180.0 1e-6) 0.0 g))
                nil))
      (if (or (vl-catch-all-error-p r) (null r))
        (ed:c1:say "  → 선·폴리선·호처럼 방향이 있는 객체를 선택하세요.")
        (setq cfg (ed:c1:cfg-set cfg "ang" (ed:PTD:str (if (= (ed:PTD:str r) "180") 0.0 r)))))))
  cfg
)

;;; 대화창 → (번호 . cfg). 1 = 그리기 시작 / 0 = 취소 / -1 = 열지 못함
;;;  3 = 객체에서 레이어 · 4 = 선에서 각도 (도면에서 고른 뒤 다시 엶)
(defun ed:PTD:dialog (cfg / path id st er e)
  (setq st 3)
  (while (member st '(3 4))
    (setq path (ed:c1:dcl-write ed:PTD:*dcl*) st -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_ptd" id))
      (progn
        (ed:PTD:dlg-init cfg)
        (action_tile "accept" "(setq cfg (ed:PTD:dlg-grab cfg) er (ed:PTD:check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "layo" "(setq cfg (ed:PTD:dlg-grab cfg)) (done_dialog 3)")
        (action_tile "angp" "(setq cfg (ed:PTD:dlg-grab cfg)) (done_dialog 4)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog)))
      (ed:c1:say "[ED_PTD] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (cond
      ((and (= st 3) (setq e (car (entsel "\n쓸 레이어가 있는 객체 선택: "))))
        (setq cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 (entget e))))))
      ((= st 4) (setq cfg (ed:PTD:pick-ang cfg)))))
  (cons st cfg)
)

;;; 대화창을 띄우고 고친 설정을 기억 → cfg / nil (취소)
(defun ed:PTD:ask (cfg / r)
  (setq r (ed:PTD:dialog cfg))
  (if (= (car r) 1)
    (progn
      (setq cfg (cdr r)
            cfg (ed:c1:cfg-set cfg "sx" (ed:PTD:str (ed:PTD:num cfg "sx" ed:PTD:*size-def*)))
            cfg (ed:c1:cfg-set cfg "sy" (ed:PTD:str (ed:PTD:num cfg "sy" ed:PTD:*size-def*)))
            cfg (ed:c1:cfg-set cfg "ang" (ed:PTD:str (ed:PTD:deg cfg))))
      (ed:c1:cfg-save "ED_PTD" cfg)
      cfg))
)

;;; ---------- 명령 ----------
;;; 지금 방식으로 영역 하나 받기 → (경계객체목록 임시객체목록) / 'none (빈 Enter) / nil (영역 없음, 안내함)
(defun ed:PTD:take (mode lay / p1 p2 ss r tmp)
  (cond
    ((= mode "E")
      (if (setq ss (ssget ed:PTD:*closed-filter*))
        (progn
          (setq r (ed:PTD:sel-ents ss))
          (if (> (cadr r) 0) (ed:c1:say (strcat "  → 닫히지 않은 객체 " (itoa (cadr r)) "개는 건너뜁니다.")))
          (if (car r) (list (car r) nil) (progn (ed:c1:say "  → 닫힌 객체가 없습니다.") nil)))
        'none))
    ((= mode "W")
      (if (setq p1 (getpoint "\n박스 첫 구석 지정: "))
        (if (setq p2 (getcorner p1 "\n반대 구석 지정: "))
          (if (setq tmp (ed:PTD:box p1 p2 lay))
            (progn (setq ed:PTD:*temp* (cons tmp ed:PTD:*temp*)) (list (list tmp) (list tmp)))
            (progn (ed:c1:say "  → 두 구석이 한 줄 위에 있어 박스가 되지 않습니다.") nil)))
        'none))
    (T
      (if (setq p1 (getpoint "\n패턴을 넣을 닫힌 영역 안의 점 지정: "))
        (progn
          (setq tmp (ed:PTD:boundary p1) ed:PTD:*temp* (append tmp ed:PTD:*temp*))
          (if (setq r (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LWPOLYLINE,POLYLINE")) tmp))
            (list r tmp)
            (progn (ed:PTD:kill tmp)
                   (ed:c1:say "  → 닫힌 경계를 찾지 못했습니다 (영역이 닫혀 있고 화면에 보여야 합니다).") nil)))
        'none)))
)

(defun c:ED_PTD (/ *error* st cfg c2 run worked mode lay r res nl nr x)
  (defun *error* (msg)
    (ed:PTD:kill ed:PTD:*temp*)
    (setq ed:PTD:*temp* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PTD] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_PTD" ed:PTD:*defaults*) ed:PTD:*temp* nil)
  (if (not (member (ed:c1:cfg-get cfg "mode") ed:PTD:*modes*)) (setq cfg (ed:c1:cfg-set cfg "mode" "P")))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE" "CLAYER" "HPBOUND")))
  (setvar "CMDECHO" 0)
  (vl-catch-all-apply 'setvar (list "HPBOUND" 1))   ; -BOUNDARY 가 폴리선을 만들게
  (setq run T worked nil nl 0 nr 0)
  (ed:c1:say "[ED_PTD] 사각 패턴 그리기 — 점 지정·객체 선택·두 구석")
  ;; 대화창이 먼저 (취소 = 끝)
  (cond ((ed:PTD:no-dlg-p))
        ((setq c2 (ed:PTD:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq mode (ed:c1:cfg-get cfg "mode"))
    (cond
      ;; 레이어를 쓸 수 없으면 대화창으로 (스크립트면 끝)
      ((not (setq lay (ed:PTD:lay-ready cfg)))
        (cond ((ed:PTD:no-dlg-p) (setq run nil))
              ((setq c2 (ed:PTD:ask cfg)) (setq cfg c2))
              (T (setq run nil))))
      (T
        ;; 임시 경계도 패턴 레이어에 (잠기지 않은 레이어라 지울 수 있음)
        (setvar "CLAYER" lay)
        (ed:c1:say (strcat "[ED_PTD] " (ed:PTD:props cfg)
                           " (빈 Enter = " (if worked "끝" "대화창 — 방식·크기 바꾸기") ")"))
        (setq r (ed:PTD:take mode lay))
        (cond
          ;; 그리기 전 빈 Enter = 대화창 다시 (취소 = 끝), 그린 뒤 = 끝
          ((eq r 'none)
            (cond (worked (setq run nil))
                  ((ed:PTD:no-dlg-p) (setq run nil))
                  ((setq c2 (ed:PTD:ask cfg)) (setq cfg c2))
                  (T (setq run nil))))
          ((null r) nil)
          (T
            (setq res (ed:PTD:run-side (car r) cfg lay (if (= (ed:c1:cfg-get cfg "base") "S") (ed:PTD:ask-side (car r) cfg)))
                  worked T)
            (ed:PTD:kill (cadr r))
            (setq ed:PTD:*temp* nil)
            (foreach x (caddr res) (ed:c1:say (strcat "  → " x)))
            (if (= 0 (cadr res)) (ed:c1:say "  → 패턴을 넣을 영역이 없습니다."))
            (setq nl (+ nl (length (car res))) nr (+ nr (cadr res))))))))
  (if worked (ed:c1:say (strcat "[ED_PTD] 영역 " (itoa nr) " · 선 " (itoa nl))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 사각 패턴 그리기 로드 완료 — 명령: ED_PTD")
(princ)
