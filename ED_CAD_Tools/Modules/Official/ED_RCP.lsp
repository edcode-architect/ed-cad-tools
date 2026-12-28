;;;@ID        ED_RCP
;;;@이름      복사 후 회전
;;;@분류      Modify
;;;@명령      ED_RCP
;;;@유형      A
;;;@버전      0.1.12
;;;@기준버전  0.1.11
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.12 이동으로 바꾸기(V) 더함 - 기준점 질문에서 V = 복사 대신 이동한 뒤 회전·대칭 (이번 실행에만, 한 번 하고 끝, 잠긴 레이어는 뺌) (관리자 요청 2026-12-24) / 0.1.11 @상태 CAD 실행 검증 - 관리자 화면 확인, 머리말만 (2026-12-24) / 0.1.10 회전 각도에서 Enter 가 안내('회전 안 함')와 달리 CAD ROTATE 의 기본값인 지난 회전 각도로 돌던 것을 고침 → 각도를 묻기 전에 0도로 한 번 돌려 기본값을 0 으로 맞춤 (ED_QR 과 같은 방식, 미리보기·숫자·참조(R) 그대로) · 명령 끝 기다림은 CMDACTIVE 1·2 만 봄 (스크립트에서도 끝나 자동 시험 가능) (관리자 요청 2026-12-24) / 0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 주석만 바꿈 - 다른 도구 이름 빼기 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 CAD COPY·ROTATE 자체 문구(배열(A) 등)를 숨기고 ED 안내만 표시
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체를 복사한 뒤 바로 회전하고, 필요하면 좌우·상하 대칭합니다. 여러 번 계속 복사할 수 있습니다.
;;; 사용법 : ED_RCP → 객체 선택 → 기준점 → 복사 위치(미리보기) → 회전 각도(미리보기, R 참조) → 대칭 Q/W 또는 Enter
;;;          ESC 또는 위치에서 Enter = 끝 (위치에서 Enter로 생긴 엉뚱한 사본은 지움)
;;; 이동   : 기준점 질문에서 V = 복사 대신 이동한 뒤 회전·대칭 (한 번 하고 끝, 이번 실행에만). 잠긴 레이어는 뺌
;;; 미리보기: CAD 기본 COPY·ROTATE 를 그대로 씀 (LT 2027 사전 시험 P10). TAB 회전은 지원하지 않음
;;; 기억   : 여러 번/한 번
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:RCP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_RCP — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   multi : 1 = 종료할 때까지 계속 복사 / 0 = 한 번 복사 후 끝 — 기억함
(setq ed:RCP:*defaults* '(("multi" . "1")))
(setq ed:RCP:*hl* nil)

(defun ed:RCP:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:RCP:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:RCP:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:RCP:ss (lst / s e)
  (setq s (ssadd))
  (foreach e lst (ssadd e s))
  s
)

;;; 좌우(Q) 또는 상하(W) 대칭: 점 p 를 지나는 세로선/가로선 기준. 새 객체를 만들고 원래 사본은 지움
;;;  → 새 사본 목록
(defun ed:RCP:mirror (lst p kw / out o r a b e)
  (setq a (vlax-3d-point p)
        b (vlax-3d-point (if (= kw "Q") (list (car p) (+ (cadr p) 1.0) 0.0) (list (+ (car p) 1.0) (cadr p) 0.0))))
  (foreach e lst
    (setq o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-Mirror (list o a b)))
    (if (vl-catch-all-error-p r)
      (setq out (cons e out))
      (progn (vla-Delete o) (setq out (cons (vlax-vla-object->ename r) out)))))
  (reverse out)
)

;;; ---------- 이동 (0.1.12) ----------
;;; 외곽 상자 왼쪽 아래 (옮겨졌는지 볼 때) / nil
(defun ed:RCP:corner (e / mn mx r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list (vlax-ename->vla-object e) 'mn 'mx)))
  (if (or (vl-catch-all-error-p r) (null mn)) nil (vlax-safearray->list mn))
)
;;; 이동 한 번: 옮길 위치를 찍음 → 놓은 점(사용자 좌표) / nil(찍지 않음 — 제자리로 되돌림)
;;;  위치에서 Enter 를 누르면 CAD 는 기준점 좌표를 이동량으로 써서 엉뚱한 곳으로 옮김 → 옮겨진 만큼 되돌림
(defun ed:RCP:move (lst base / c0 c1 dest)
  (setq c0 (ed:RCP:corner (car lst)))
  (command "_.MOVE" (ed:RCP:ss lst) "" "_non" base pause)
  (while (> (logand (getvar "CMDACTIVE") 3) 0) (command ""))
  (setq dest (getvar "LASTPOINT") c1 (ed:RCP:corner (car lst)))
  (if (and (equal dest base 1e-9) c0 c1 (not (equal c0 c1 1e-6)))
    (progn
      (foreach e lst
        (vl-catch-all-apply 'vla-Move (list (vlax-ename->vla-object e) (vlax-3d-point c1) (vlax-3d-point c0))))
      (ed:c1:say "  → 위치를 찍지 않아 옮기지 않았습니다.")
      nil)
    dest)
)
;;; 이동한 객체 대칭: 새로 만들지 않고 그 객체를 뒤집음 (CAD MIRROR 의 원본 지우기)
(defun ed:RCP:mirror-self (lst p kw / os)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (vl-catch-all-apply 'ed:c1:cmd-s
    (list (list "_.MIRROR" (ed:RCP:ss lst) "" p
                (if (= kw "Q") (list (car p) (+ (cadr p) 1000.0) 0.0) (list (+ (car p) 1000.0) (cadr p) 0.0)) "_Y")))
  (setvar "OSMODE" os)
)
;;; ---------- 명령 ----------
;;; 복사·회전은 CAD 기본 COPY·ROTATE 의 미리보기를 씀 (사전 시험 P10: 리습 안에서도 보임)
;;; TAB 키로 돌리는 방식은 grread 가 필요해 쓰지 않음 (지침 4.5 3항)
(defun c:ED_RCP (/ *error* st cfg run ss lst i e base e0 news dest kw n kw2 mv lk)
  (defun *error* (msg)
    (ed:RCP:hl ed:RCP:*hl* nil)
    (setq ed:RCP:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_RCP] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_RCP" ed:RCP:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq n 0 run T)
  ;; 1) 객체 (설정은 빈 Enter 에서)
  (while (and run (null lst))
    (ed:c1:say (strcat "[ED_RCP] 복사 후 회전 — " (if (ed:RCP:yes-p cfg "multi") "여러 번 복사" "한 번 복사")
                       " — 복사할 객체 선택 (빈 상태 Enter = 설정·종료 메뉴)"))
    (setq ss (ssget))
    (if ss
      (progn
        (setq i 0)
        (repeat (sslength ss) (setq lst (cons (ssname ss i) lst) i (1+ i))))
      (progn
        (initget "M X")
        (setq kw (getkword "\n[여러 번·한 번 바꾸기(M)/종료(X)] <종료>: "))
        (if (= kw "M")
          (progn (setq cfg (ed:c1:cfg-set cfg "multi" (if (ed:RCP:yes-p cfg "multi") "0" "1")))
                 (ed:c1:cfg-save "ED_RCP" cfg))
          (setq run nil)))))
  ;; 2) 기준점
  (if run
    (progn
      (setq base "V" mv T)
      (while (= base "V")
        (setq mv (not mv))
        (initget "V")
        (setq base (getpoint (if mv "\n이동 기준점 지정 또는 [복사로 바꾸기(V)]: " "\n복사 기준점 지정 또는 [이동으로 바꾸기(V)]: "))))
      (if (null base) (setq run nil))
      ;; 이동은 원래 객체를 바꾸므로 잠긴 레이어를 뺌
      (if (and run mv)
        (progn
          (setq lk (length lst) lst (vl-remove-if 'ed:c1:locked-p lst) lk (- lk (length lst)))
          (if (> lk 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa lk) "개는 뺐습니다.")))
          (if (null lst) (setq run nil))))))
  ;; 3) 복사 → 회전 → (대칭) 반복
  (while run
    (setq e0 (entlast))
    ;; CMDECHO 0: CAD COPY 의 자체 문구([배열(A)] 등)는 숨기고 ED 안내만 보임
    ;; (0.1.0 은 COPY 의 '배열(A)' 옵션이 그대로 보여 혼란 — 관리자 CAD 시험 2026-10-31)
    (ed:c1:say (if mv "  옮길 위치 지정 — 미리보기를 보며 찍으세요. (그만둘 때는 ESC 또는 Enter)"
                      "  복사 위치 지정 — 미리보기를 보며 찍으세요. (끝낼 때는 ESC 또는 Enter)"))
    (setvar "CMDECHO" 0)
    (if mv
      (setq dest (ed:RCP:move lst base) news (if dest lst))
      (progn
        (command "_.COPY" (ed:RCP:ss lst) "" "_non" base pause)
        (while (> (logand (getvar "CMDACTIVE") 3) 0) (command ""))
        (setq news (ed:RCP:after e0) dest (getvar "LASTPOINT"))))
    ;; 위치에서 Enter 를 누르면 CAD 는 기준점 좌표를 이동량으로 써서 엉뚱한 곳에 복사함
    ;; → 마지막 점이 기준점 그대로이면 그 사본을 지우고 끝냄
    (if (and news (not mv) (equal dest base 1e-9))
      (progn
        (foreach e news (vl-catch-all-apply 'vla-Delete (list (vlax-ename->vla-object e))))
        (setq news nil)
        (ed:c1:say "  → 위치를 찍지 않아 이번 사본은 지웠습니다.")))
    (if (null news)
      (setq run nil)
      (progn
        (setq n (1+ n))
        (ed:c1:say "  회전 각도 지정 — 마우스(미리보기) 또는 각도 숫자, R = 참조, Enter = 회전 안 함")
        ;; ROTATE 의 Enter 기본값은 지난 회전 각도이므로, 먼저 0도로 한 번 돌려 기본값을 0 으로 맞춤 (0.1.10, ED_QR 방식)
        (command "_.ROTATE" (ed:RCP:ss news) "" "_non" dest 0)
        (command "_.ROTATE" (ed:RCP:ss news) "" "_non" dest pause)
        ;; CMDACTIVE 1·2 = 명령 진행 중 (4 = 스크립트는 보지 않음 — 스크립트에서도 끝나게)
        (while (> (logand (getvar "CMDACTIVE") 3) 0) (command pause))
        (setvar "CMDECHO" 0)
        ;; 대칭
        (initget "Q W")
        (setq kw2 (getkword "\n대칭 [좌우(Q)/상하(W)] <대칭 안 함>: "))
        (cond ((null kw2)) (mv (ed:RCP:mirror-self news dest kw2)) (T (setq news (ed:RCP:mirror news (trans dest 1 0) kw2))))
        (if (or mv (not (ed:RCP:yes-p cfg "multi"))) (setq run nil)))))
  (setvar "CMDECHO" 0)
  (if (> n 0) (ed:c1:say (if mv (strcat "[ED_RCP] 이동 " (itoa (length lst)) "개") (strcat "[ED_RCP] 복사 " (itoa n) "번"))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 복사 후 회전 로드 완료 — 명령: ED_RCP")
(princ)
