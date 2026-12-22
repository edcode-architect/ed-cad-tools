;;;@ID        ED_MXY
;;;@이름      지정 이동·복사
;;;@분류      Modify
;;;@명령      ED_MXY
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 화면 확인 '확인했고 올리며') / 0.1.2 이름 '모서리 기준 이동·복사' → '지정 이동·복사' + 두 점 중간(T) 옵션 — 기준 모서리 묻기에서 T → 두 점을 찍으면 객체 기준점이 그 중간에 오도록 바로 이동·복사 (X·Y 묻지 않음, 기억한 X·Y 그대로, 복사 이어 하기에서도, 관리자 2026-11-18) / 0.1.1주석만 바꿈 - ED_MF → ED_MAR (기능 ID 변경, 동작 같음, 관리자 2026-11-17) / 0.1.0 최초 작성 — 선택한 객체의 기준점을, 찍은 모서리에서 X·Y 로 입력한 거리만큼 떨어진 점으로 이동 또는 복사. 이동(M)/복사(C) 는 기준점 묻기에서 바꾸고 기억, 복사는 다음 모서리로 이어서(U 되돌리기), X·Y 는 현재 UCS 방향·음수 가능·지난 값 기억 (관리자 2026-11-17)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체를 '모서리에서 X, Y 만큼 떨어진 점'으로 이동하거나 복사합니다.
;;; 사용법 : ED_MXY → 객체 선택 → 객체 기준점 (M = 이동 / C = 복사로 바꾸기)
;;;          → 옮길 곳의 기준 모서리 → X 거리 <지난 값> → Y 거리 <지난 값> → 바로 이동·복사
;;;          복사이면: 다음 기준 모서리 → X → Y … (U = 마지막 복사 되돌리기), 빈 Enter = 끝
;;; 두 점 중간: 기준 모서리 묻기에서 T → 첫 점 → 둘째 점 → 객체 기준점이 두 점의 중간으로 (X·Y 묻지 않음)
;;; 방향   : X 는 오른쪽 +, 왼쪽 -  /  Y 는 위 +, 아래 -  (현재 UCS 기준)
;;; 기억   : 이동/복사 · X 거리 · Y 거리 (두 점 중간은 쓸 때마다 T)
;;; 잠긴 레이어 객체는 옮기지 않습니다. 끝난 뒤 U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:MXY: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_MXY — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_MXY 지정 이동·복사 ----------
;;; 근거: 관리자 2026-11-17 '모서리에서 X, Y 방향으로 입력한 거리의 점에 객체를 이동 또는 복사.
;;;       이동·복사할 객체를 선택하고 객체의 기준점을 선택하면, 이동할 곳의 기준점이 되는 곳을 선택하고
;;;       X, Y 값을 입력. 메뉴 위치는 수정·선'
;;;  · 놓을 점 = 기준 모서리 + (X, Y). 객체 기준점이 그 점에 오도록 옮김 (회전·크기 바꾸지 않음)
;;;  · X·Y 는 현재 UCS 의 X·Y 방향. 음수 = 왼쪽·아래. 0 이면 모서리에 그대로. 지난 값 기억
;;;  · 이동(M)/복사(C) 는 객체 기준점 묻기에서 바꿈 (명령창 글자 옵션 — 단일 동작이라 대화창 없음). 기억
;;;  · 복사는 '다음 기준 모서리' 로 이어서 여러 곳에 (X·Y 는 바로 앞 값이 기본). U = 마지막 복사 되돌리기
;;;    이동은 한 번 옮기고 끝 (같은 객체를 다시 옮기면 기준점이 함께 움직여 헷갈림)
;;;  · 놓을 점이 객체 기준점과 같으면 옮기지·복사하지 않음 (제자리 겹친 복사본 방지)
;;;  · 잠긴 레이어 객체는 옮기지 않고 개수 안내 · 이동 vla-Move, 복사 vla-Copy + vla-Move (ED_MAR·MC 와 같은 방식)
;;;  · 0.1.2 두 점 중간(T): 관리자 2026-11-18 '객체를 선택하고 기준점을 잡은 다음 두 점을 선택하면 그 두 점의 중간으로
;;;    이동하거나 복사' → 'MXY 옵션에 두 점의 중간 추가'. 기준 모서리(복사 이어 하기의 다음 모서리 포함) 묻기에서 T →
;;;    첫 점(객체 기준점에서 고무줄) → 둘째 점(첫 점에서 고무줄) → 놓을 점 = 중간점(UCS 좌표 평균, Z 포함), X·Y 는 묻지도 바꾸지도 않음.
;;;    점 하나라도 Enter 로 비우면 그 놓기는 하지 않음 (첫 놓기면 끝, 복사 이어 하기면 다음 모서리 묻기로)
;;;  설정 (ED_MXY.txt): m = 0 이동 / 1 복사, x = X 거리, y = Y 거리
(setq ed:MXY:*defaults* '(("m" . "0") ("x" . "0") ("y" . "0")))
(setq ed:MXY:*tol* 1e-6)

(defun ed:MXY:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없음)
(defun ed:MXY:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
;;; 설정의 숫자 (없거나 잘못된 값이면 0)
(defun ed:MXY:num (cfg key / v)
  (setq v (distof (cond ((ed:c1:cfg-get cfg key)) ("")) 2))
  (if v v 0.0)
)
(defun ed:MXY:copy-p (cfg) (= (ed:c1:cfg-get cfg "m") "1"))
(defun ed:MXY:mode (copy) (if copy "복사" "이동"))

;;; ---------- 계산 ----------
;;; 선택 세트 → (옮길 vla 객체 목록 . 잠긴 레이어라 뺀 개수)
(defun ed:MXY:objs (ss / i e o out skip)
  (setq skip 0 i 0)
  (if ss
    (while (< i (sslength ss))
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
            ((setq o (ed:MXY:obj e)) (setq out (cons o out))))))
  (cons (reverse out) skip)
)
;;; 기준 모서리 c (UCS 점) 에서 UCS 방향으로 x, y 떨어진 점 → WCS
(defun ed:MXY:target (c x y)
  (trans (list (+ (car c) x) (+ (cadr c) y) (if (caddr c) (caddr c) 0.0)) 1 0)
)
;;; 옮기기: 객체마다 mv(WCS 벡터) 만큼 vla-Move → (옮긴 수 . 실패 수)
(defun ed:MXY:move (objs mv / r n f)
  (setq n 0 f 0)
  (foreach o objs
    (setq r (vl-catch-all-apply 'vla-Move (list o (vlax-3d-point '(0.0 0.0 0.0)) (vlax-3d-point mv))))
    (if (vl-catch-all-error-p r) (setq f (1+ f)) (setq n (1+ n))))
  (cons n f)
)
;;; 복사: 객체마다 vla-Copy 뒤 mv 만큼 vla-Move → 만든 복사본 목록
;;;  옮기기에 실패한 복사본은 지움 (제자리 겹친 사본을 남기지 않음)
(defun ed:MXY:copy (objs mv / c r out)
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
;;; 복사본 묶음 하나 지우기 (U)
(defun ed:MXY:drop (lst)
  (foreach c lst (vl-catch-all-apply 'vla-Delete (list c)))
  nil
)
;;; 한 번 놓기 (base = 객체 기준점 WCS, c = 기준 모서리 UCS)
;;;  → 복사: 만든 복사본 목록 / 이동: (옮긴 수 . 실패 수) / 놓을 점이 기준점과 같으면 nil
(defun ed:MXY:place (objs base c x y copy / mv)
  (setq mv (mapcar '- (ed:MXY:target c x y) base))
  (cond
    ((< (distance '(0.0 0.0 0.0) mv) ed:MXY:*tol*) nil)
    (copy (ed:MXY:copy objs mv))
    (T (ed:MXY:move objs mv)))
)

;;; ---------- 묻기 ----------
;;; X·Y 거리 묻기 <지난 값> (음수·0 가능, 빈 Enter = 지난 값)
(defun ed:MXY:ask (lbl dir dv / v)
  (setq v (getdist (strcat "\n[ED_MXY] " lbl " 거리 (" dir ") <" (ed:MXY:str dv) ">: ")))
  (if v v dv)
)
;;; 두 점 a, b (UCS) 의 중간점 (Z 없으면 0)
(defun ed:MXY:mid (a b)
  (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)
        (/ (+ (if (caddr a) (caddr a) 0.0) (if (caddr b) (caddr b) 0.0)) 2.0))
)
;;; 두 점 묻기 → 중간점 (UCS) / 비우면 nil.  from = 첫 점 고무줄 시작 (없으면 nil)
(defun ed:MXY:ask-mid (from / a b)
  (setq a (if from
            (getpoint from "\n[ED_MXY] 두 점 중간 - 첫 점: ")
            (getpoint "\n[ED_MXY] 두 점 중간 - 첫 점: ")))
  (if (and a (setq b (getpoint a "\n[ED_MXY] 두 점 중간 - 둘째 점: ")))
    (ed:MXY:mid a b))
)
;;; 놓고 한 줄 안내 → 복사본 목록(복사) / nil
;;;  mid = T 이면 c 는 두 점의 중간점, X·Y 를 쓰지 않음 (0, 0)
(defun ed:MXY:do (objs bw c x y copy mid / res wh)
  (if mid (setq x 0.0 y 0.0))
  (setq res (ed:MXY:place objs bw c x y copy)
        wh (if mid "두 점 중간으로" (strcat "모서리에서 X " (ed:MXY:str x) ", Y " (ed:MXY:str y))))
  (cond
    ((null res) (ed:c1:say "  → 놓을 점이 객체 기준점과 같아 옮기지 않았습니다.") nil)
    (copy
      (ed:c1:say (strcat "[ED_MXY] 복사함 - " wh " (객체 " (itoa (length res)) "개)"))
      res)
    (T
      (ed:c1:say (strcat "[ED_MXY] 이동함 - " wh " (객체 " (itoa (car res)) "개"
                         (if (> (cdr res) 0) (strcat ", 옮기지 못함 " (itoa (cdr res)) "개") "") ")"))
      nil))
)
;;; 복사 끝 보고 (명령 끝과 *error* 에서 같이 씀). groups = 복사본 묶음 목록 (최근 것이 앞)
(defun ed:MXY:report (groups)
  (if groups
    (ed:c1:say (strcat "[ED_MXY] 복사 " (itoa (length groups)) "곳 - 만든 복사본은 남겼습니다"))
    (ed:c1:say "[ED_MXY] 복사한 것이 없습니다."))
)

;;; ---------- 명령 ----------
(defun c:ED_MXY (/ *error* ust cfg ss r objs skip copy b bw c x y run res groups started mid)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_MXY] 오류: " msg)))
    (if (and started copy) (ed:MXY:report groups))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_MXY" ed:MXY:*defaults*) copy (ed:MXY:copy-p cfg)
        x (ed:MXY:num cfg "x") y (ed:MXY:num cfg "y"))
  ;; ① 객체 선택 (미리 선택한 객체가 있으면 그것)
  (setq ss (ssget "_I"))
  (if ss
    (sssetfirst nil nil)
    (progn
      (ed:c1:say "[ED_MXY 지정 이동·복사] 이동·복사할 객체를 선택하세요 (오른쪽 클릭 또는 Space = 선택 끝)")
      (setq ss (ssget))))
  (setq r (ed:MXY:objs ss) objs (car r) skip (cdr r))
  (if (> skip 0) (ed:c1:say (strcat "  → 잠긴 레이어 객체 " (itoa skip) "개는 옮기지 않습니다.")))
  (cond
    ((null objs) (ed:c1:say "[ED_MXY] 이동·복사할 객체가 없습니다."))
    (T
      ;; ② 객체 기준점 (M·C = 이동/복사 바꾸기, 기억)
      (setq run T)
      (while run
        (initget "M C")
        (setq b (getpoint (strcat "\n[ED_MXY] [" (ed:MXY:mode copy) "] 객체 기준점 또는 [이동(M)/복사(C)]: ")))
        (cond
          ((member b '("M" "C"))
            (setq copy (= b "C") cfg (ed:c1:cfg-set cfg "m" (if copy "1" "0")))
            (ed:c1:cfg-save "ED_MXY" cfg))
          (T (setq run nil))))
      ;; ③ 옮길 곳의 기준 모서리 (객체 기준점에서 고무줄) 또는 두 점 중간(T)
      (if b
        (progn
          (initget "T")
          (setq c (getpoint b (strcat "\n[ED_MXY] " (ed:MXY:mode copy) "할 곳의 기준 모서리 또는 [두 점 중간(T)]: ")))
          (if (= c "T") (setq c (ed:MXY:ask-mid b) mid T))))
      (if c
        (progn
          (setq bw (trans b 1 0))
          ;; ④ X · Y 거리 (두 점 중간이면 묻지 않음)
          (if (not mid)
            (progn
              (setq x (ed:MXY:ask "X" "오른쪽 +, 왼쪽 -" x)
                    y (ed:MXY:ask "Y" "위 +, 아래 -" y)
                    cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "x" (ed:MXY:str x)) "y" (ed:MXY:str y)))
              (ed:c1:cfg-save "ED_MXY" cfg)))
          (setq ust (ed:c1:begin '("CMDECHO")) started T)
          (setvar "CMDECHO" 0)
          (if (setq res (ed:MXY:do objs bw c x y copy mid)) (setq groups (cons res groups)))
          ;; ⑤ 복사이면 다음 모서리로 이어서 (빈 Enter = 끝)
          (setq run copy)
          (while run
            (initget "T U")
            (setq c (getpoint "\n[ED_MXY] 다음 기준 모서리 또는 [두 점 중간(T)/되돌리기(U)] <끝>: "))
            (cond
              ((null c) (setq run nil))
              ((= c "U")
                (if groups
                  (progn (ed:MXY:drop (car groups)) (setq groups (cdr groups))
                         (ed:c1:say "  → 마지막 복사를 되돌렸습니다."))
                  (ed:c1:say "  → 되돌릴 복사가 없습니다.")))
              ((= c "T")
                (if (setq c (ed:MXY:ask-mid nil))
                  (if (setq res (ed:MXY:do objs bw c x y copy T)) (setq groups (cons res groups)))))
              (T
                (setq x (ed:MXY:ask "X" "오른쪽 +, 왼쪽 -" x)
                      y (ed:MXY:ask "Y" "위 +, 아래 -" y)
                      cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "x" (ed:MXY:str x)) "y" (ed:MXY:str y)))
                (ed:c1:cfg-save "ED_MXY" cfg)
                (if (setq res (ed:MXY:do objs bw c x y copy nil)) (setq groups (cons res groups))))))
          (setq ust (ed:c1:end ust))
          (if copy (ed:MXY:report groups))))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 지정 이동·복사 로드 완료 - 명령: ED_MXY")
(princ)
