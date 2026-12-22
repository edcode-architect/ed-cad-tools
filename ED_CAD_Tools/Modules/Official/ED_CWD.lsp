;;;@ID        ED_CWD
;;;@이름      커튼월 그리기
;;;@분류      Architecture
;;;@명령      ED_CWD
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-12-09 '구현 완료 부분은 실행한 것으로 한다' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.4 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.2 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.1 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.1.0 최초 작성 — 견본 CW.dxf 기준: 두 점(시작점 왼쪽 아래 → 끝점 오른쪽 아래)으로 커튼월 평면을 그림, 종류 노출형·숨김형(명령창 T), 바 폭 60 × 바 크기(기본 150, 명령창 S — 유리 쪽 치수는 그대로 두고 찍은 선 쪽 바 몸통이 늘어남), 나눌 개수마다 가운데 바(Enter = 나누지 않고 양 끝 바만), 그리는 방향의 왼쪽이 유리 쪽, 레이어 WID — 가로선(입면선)·노출형 코킹선(바 면과 유리가 물리는 짧은 선)은 색 8번 강제, 나머지 ByLayer (관리자 2026-12-06)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 두 점을 찍어 커튼월 평면(바·유리·가로선)을 그립니다.
;;; 사용법 : ED_CWD → 시작점(왼쪽 아래) → 끝점(오른쪽 아래) → 나눌 개수 (Enter = 나누지 않음) → 반복, Enter = 끝.
;;;          명령창에서 T = 종류(노출형·숨김형), S = 바 크기, U = 방금 그린 커튼월 지우기
;;; 방향   : 시작점에서 끝점 쪽을 볼 때 왼쪽이 유리 쪽(위). 왼쪽 → 오른쪽으로 그리면 견본 그대로, 오른쪽 → 왼쪽이면 위아래가 뒤집힘
;;; 나누기 : 전체 길이를 나눌 개수로 똑같이 나누고 나눈 점마다 가운데 바(나눈 점 = 바 가운데). 양 끝 바는 찍은 점 안쪽에 붙음.
;;;          Enter(또는 1) = 나누지 않고 양 끝 바만. 바 사이가 비지 않을 만큼 좁으면 그리지 않음 (안내)
;;; 바     : 폭 60 (고정), 크기 = 찍은 선 ~ 바깥면 (기본 150, 60 이상).
;;;          크기를 바꾸면 유리 쪽 치수는 그대로이고 찍은 선 쪽 바 몸통이 늘거나 줄어듦
;;; 노출형 : 바깥면에서 누름판 14, 유리 홈 14~50 (깊이 20), 유리 24~40 (두께 16, 홈 안으로 12 들어감).
;;;          가로선 2줄 (찍은 선·바깥면, 양 끝 바 사이). 가로선·코킹선(바 면의 홈 위아래 짧은 선)은 색 8번
;;; 숨김형 : 바 몸통 위로 유리 영역 30, 유리 0~24 (두께 24, 바깥면에서), 양 끝 위 30 × 30 마감, 가운데 바 위 줄눈선.
;;;          가로선 1줄 (찍은 선, 양 끝 바 사이). 가로선은 색 8번
;;; 레이어 : WID (없으면 7번 색으로 만듦). 가로선(입면선)·코킹선은 색 8번 강제, 그 밖은 ByLayer. 바는 닫힌 폴리선, 유리·가로선·줄눈은 선
;;; 기억   : 종류·바 크기 (설정 파일 ED_CWD.txt). 나눌 개수는 기억하지 않음 (Enter = 나누지 않음)
;;; 조건   : UCS 가 평면(XY)과 나란할 때
;;; 되돌리기: U 한 번으로 이번 실행 전체 (명령 중 U 는 방금 그린 커튼월 하나)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CWD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CWD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 견본 도면 CW.dxf (12-06) 기준 — 길이 2000 을 2칸으로, 바 폭 60 × 크기 150, 레이어 WID
;;;   kind 종류 (E 노출형, H 숨김형), size 바 크기 (찍은 선 ~ 바깥면), ly 레이어 (빈 값 = 현재 레이어)
(setq ed:CWD:*def* '(("kind" . "E") ("size" . "150") ("ly" . "WID")))
(setq ed:CWD:*kinds* '(("kind" "E" "H")))
;;; 바 폭 (찍은 선 방향), 바 크기 최솟값
(setq ed:CWD:*bw* 60.0)
(setq ed:CWD:*min* 60.0)
;;; 노출형 유리 쪽 치수 (바깥면에서 잰 거리) — 크기를 바꿔도 그대로
;;;   cap 누름판 14, pk 유리 홈 아래 끝 50, pd 홈 깊이(바 면에서) 20, g1·g2 유리 40·24 (두께 16), gin 유리가 홈에 들어가는 길이 12
(setq ed:CWD:*e* '((cap . 14.0) (pk . 50.0) (pd . 20.0) (g1 . 40.0) (g2 . 24.0) (gin . 12.0)))
;;; 숨김형 유리 쪽 치수 — gz 유리 영역 30 (바 몸통 끝 ~ 바깥면), gt 유리 두께 24 (바깥면에서), ec 양 끝 마감 30 × 30
(setq ed:CWD:*h* '((gz . 30.0) (gt . 24.0) (ec . 30.0)))
;;; 사무소 레이어 색 (없을 때 만듦)
(setq ed:CWD:*std* '(("WID" . 7)))
;;; 가로선(입면선)·코킹선 색 (강제, 견본 CW.dxf 12-06 다시 저장본)
(setq ed:CWD:*c8* 8)

;;; ---------- 숫자·설정 ----------
(defun ed:CWD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:CWD:k (al k) (cdr (assoc k al)))
(defun ed:CWD:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:CWD:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:CWD:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 숫자 → 글자 (정수면 소수점 없이, 아니면 소수 넷째 자리까지 뒤 0 뺌)
(defun ed:CWD:num (v / s)
  (if (equal v (fix v) 1e-9)
    (itoa (fix v))
    (progn (setq s (vl-string-right-trim "0" (rtos v 2 4))) (vl-string-right-trim "." s)))
)
(defun ed:CWD:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:CWD:hidden-p (cfg) (= (ed:c1:cfg-get cfg "kind") "H"))
(defun ed:CWD:kname (cfg) (if (ed:CWD:hidden-p cfg) "숨김형" "노출형"))
(defun ed:CWD:d2 (p q) (distance (list (car p) (cadr p)) (list (car q) (cadr q))))

;;; 설정 검사 → nil(맞음) / 안내 문자열
(defun ed:CWD:chk (cfg / v)
  (setq v (ed:CWD:val cfg "size"))
  (cond
    ((null v) (strcat "바 크기가 숫자가 아닙니다 (" (ed:CWD:cs cfg "size") ")"))
    ((< v (- ed:CWD:*min* 1e-9)) (strcat "바 크기는 " (ed:CWD:num ed:CWD:*min*) " 이상이어야 합니다 (" (ed:CWD:cs cfg "size") ")")))
)
;;; 길이·나눌 개수 검사 → nil(맞음) / 안내 문자열
;;;   바 사이 빈 곳이 가장 좁은 칸: 나누지 않으면 길이 − 양 끝 바, 나누면 끝 칸 (한 칸 − 끝 바 − 가운데 바 반)
(defun ed:CWD:chk-len (len n / bw sp)
  (setq bw ed:CWD:*bw*)
  (setq sp (if (= n 1) (- len (* 2.0 bw)) (- (/ len n) (* 1.5 bw))))
  (if (<= sp 1e-6)
    (if (= n 1)
      (strcat "길이 " (ed:CWD:num (atof (rtos len 2 1))) " 은(는) 양 끝 바 폭 합(" (ed:CWD:num (* 2.0 bw)) ")보다 길어야 합니다")
      (strcat "칸이 너무 좁습니다 (한 칸 " (ed:CWD:num (atof (rtos (/ len n) 2 1))) " — 바 사이에 유리가 들어갈 자리가 없음)")))
)
;;; 한 줄 안내
(defun ed:CWD:brief (cfg)
  (strcat (ed:CWD:kname cfg) " · 바 크기 " (ed:CWD:cs cfg "size") " (폭 " (ed:CWD:num ed:CWD:*bw*) ") · 레이어 " (ed:CWD:lname cfg))
)

;;; ---------- 레이어 ----------
;;; 설정이 쓰는 레이어 이름 (도면에 없어도 이름 그대로, 빈 값 = 현재 레이어)
(defun ed:CWD:lname (cfg / v) (setq v (ed:c1:cfg-get cfg "ly")) (if (and v (/= v "")) v (getvar "CLAYER")))
;;; 레이어 (빈 값 = 현재 레이어). 없으면 만듦 — WID 는 7번, 그 밖도 7번. 있으면 그대로
(defun ed:CWD:lay (nm / d ly)
  (if (or (null nm) (= nm ""))
    (getvar "CLAYER")
    (progn
      (if (not (tblsearch "LAYER" nm))
        (progn
          (setq d (assoc (strcase nm) ed:CWD:*std*)
                ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:CWD:doc)) nm)))
          (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly (if d (cdr d) 7))))))
      (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))))
)
;;; 설정 레이어가 잠겼는가
(defun ed:CWD:ly-lock-p (cfg / r)
  (setq r (tblsearch "LAYER" (ed:CWD:lname cfg)))
  (and r (= 4 (logand 4 (cdr (assoc 70 r)))))
)

;;; ---------- 모양 (지역 좌표) ----------
;;; 지역 좌표: 원점 = 시작점, x = 시작점 → 끝점, y = 그 왼쪽 (유리 쪽). 바 크기 s, 길이 len
;;; 결과 = 조각 목록: ("P" 점들) 닫힌 폴리선 / ("L" 점 점 [색]) 선 (색 없으면 ByLayer)
;;; 가운데 바 자리 (나눈 점) 목록
(defun ed:CWD:centers (len n / i out)
  (setq i 1)
  (while (< i n) (setq out (cons (* len (/ (float i) n)) out) i (1+ i)))
  (reverse out)
)
;;; 오른쪽 끝용: x 를 len − x 로
(defun ed:CWD:mirror (pts len) (mapcar '(lambda (p) (list (- len (car p)) (cadr p))) pts))
;;; 점들을 x 로 dx 만큼
(defun ed:CWD:mv (pts dx) (mapcar '(lambda (p) (list (+ (car p) dx) (cadr p))) pts))
(defun ed:CWD:L (x1 y1 x2 y2) (list "L" (list x1 y1) (list x2 y2)))
;;; 색 8번 강제 선 (가로선·코킹선)
(defun ed:CWD:L8 (x1 y1 x2 y2) (list "L" (list x1 y1) (list x2 y2) ed:CWD:*c8*))

;;; 노출형: 바 (양 끝 8점, 가운데 12점 — 유리 홈), 바 면의 홈 위아래 짧은 선, 칸마다 유리(두 줄 + 양 끝 닫는 선), 가로선 2줄
(defun ed:CWD:shape-e (s len cs / e bw hb pd gi a b y1 y2 end mid faces spans out l r)
  (setq e ed:CWD:*e* bw ed:CWD:*bw* hb (/ bw 2.0) pd (ed:CWD:k e 'pd) gi (ed:CWD:k e 'gin)
        a (- s (ed:CWD:k e 'pk)) b (- s (ed:CWD:k e 'cap))
        y1 (- s (ed:CWD:k e 'g1)) y2 (- s (ed:CWD:k e 'g2)))
  (setq end (list (list 0.0 0.0) (list 0.0 s) (list bw s) (list bw b) (list (- bw pd) b) (list (- bw pd) a) (list bw a) (list bw 0.0))
        mid (list (list (- hb) a) (list (- hb) 0.0) (list hb 0.0) (list hb a) (list (- hb pd) a) (list (- hb pd) b)
                  (list hb b) (list hb s) (list (- hb) s) (list (- hb) b) (list (- pd hb) b) (list (- pd hb) a)))
  (setq out (list (list "P" end) (list "P" (ed:CWD:mirror end len))))
  (foreach c cs (setq out (cons (list "P" (ed:CWD:mv mid c)) out)))
  ;; 바 면 (칸 왼쪽 면, 칸 오른쪽 면) 짝
  (setq faces (list bw))
  (foreach c cs (setq faces (cons (+ c hb) (cons (- c hb) faces))))
  (setq faces (reverse (cons (- len bw) faces)))
  (while faces
    (setq l (car faces) r (cadr faces) faces (cddr faces) spans (cons (list l r) spans)))
  (foreach sp (reverse spans)
    (setq l (car sp) r (cadr sp))
    (foreach x (list l r)
      (setq out (cons (ed:CWD:L8 x a x y1) out) out (cons (ed:CWD:L8 x y2 x b) out)))
    (setq l (- l gi) r (+ r gi))
    (setq out (cons (ed:CWD:L l y1 r y1) out) out (cons (ed:CWD:L l y2 r y2) out)
          out (cons (ed:CWD:L l y1 l y2) out) out (cons (ed:CWD:L r y1 r y2) out)))
  (setq out (cons (ed:CWD:L8 bw 0.0 (- len bw) 0.0) out) out (cons (ed:CWD:L8 bw s (- len bw) s) out))
  (reverse out)
)
;;; 숨김형: 바 (사각형), 양 끝 위 마감 30 × 30, 가운데 바 위 줄눈선, 유리 두 줄, 가로선 1줄
(defun ed:CWD:shape-h (s len cs / h bw hb a g ec end cap out)
  (setq h ed:CWD:*h* bw ed:CWD:*bw* hb (/ bw 2.0) ec (ed:CWD:k h 'ec)
        a (- s (ed:CWD:k h 'gz)) g (- s (ed:CWD:k h 'gt)))
  (setq end (list (list 0.0 0.0) (list bw 0.0) (list bw a) (list 0.0 a))
        cap (list (list 0.0 a) (list ec a) (list ec s) (list 0.0 s)))
  (setq out (list (list "P" end) (list "P" (ed:CWD:mirror end len))
                  (list "P" cap) (list "P" (ed:CWD:mirror cap len))))
  (foreach c cs
    (setq out (cons (list "P" (list (list (- c hb) 0.0) (list (+ c hb) 0.0) (list (+ c hb) a) (list (- c hb) a))) out)
          out (cons (ed:CWD:L c a c s) out)))
  (setq out (cons (ed:CWD:L ec g (- len ec) g) out) out (cons (ed:CWD:L ec s (- len ec) s) out)
        out (cons (ed:CWD:L8 bw 0.0 (- len bw) 0.0) out))
  (reverse out)
)
;;; 설정·길이·나눌 개수 → 조각 목록
(defun ed:CWD:shape (cfg len n / s cs)
  (setq s (ed:CWD:val cfg "size") cs (ed:CWD:centers len n))
  (if (ed:CWD:hidden-p cfg) (ed:CWD:shape-h s len cs) (ed:CWD:shape-e s len cs))
)

;;; ---------- 그리기 ----------
;;; 시작점 p1·끝점 p2 (UCS) → 틀 (원점 x방향 y방향) WCS. y방향 = x방향의 왼쪽
(defun ed:CWD:frame (p1 p2 / d ux uy)
  (setq d (ed:CWD:d2 p1 p2)
        ux (/ (- (car p2) (car p1)) d) uy (/ (- (cadr p2) (cadr p1)) d))
  (list (trans (list (car p1) (cadr p1) (if (caddr p1) (caddr p1) 0.0)) 1 0)
        (trans (list ux uy 0.0) 1 0 T)
        (trans (list (- uy) ux 0.0) 1 0 T))
)
;;; 지역 (x, y) → 도면 좌표
(defun ed:CWD:lp (fr q / o ux vy x y)
  (setq o (car fr) ux (cadr fr) vy (caddr fr) x (car q) y (cadr q))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
(defun ed:CWD:pl (fr pts lay)
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                          (cons 90 (length pts)) '(70 . 1) '(43 . 0.0) (cons 38 (float (caddr (car fr)))))
                    (mapcar '(lambda (q / w) (setq w (ed:CWD:lp fr q)) (list 10 (car w) (cadr w))) pts)))
)
(defun ed:CWD:ln (fr p q lay col)
  (entmakex (append (list '(0 . "LINE") (cons 8 lay)) (if col (list (cons 62 col)))
                    (list (cons 10 (ed:CWD:lp fr p)) (cons 11 (ed:CWD:lp fr q)))))
)
;;; 시작점 p1·끝점 p2 (UCS)·나눌 개수 n 으로 커튼월 그림 → 객체 목록 / 안내 문자열 / nil(만들지 못함)
(defun ed:CWD:make (cfg p1 p2 n / len msg fr lay e out bad)
  (setq len (ed:CWD:d2 p1 p2))
  (cond
    ((setq msg (ed:CWD:chk cfg)) msg)
    ((setq msg (ed:CWD:chk-len len n)) msg)
    (T
     (setq fr (ed:CWD:frame p1 p2) lay (ed:CWD:lay (ed:c1:cfg-get cfg "ly")))
     (foreach it (ed:CWD:shape cfg len n)
       (setq e (if (= (car it) "P") (ed:CWD:pl fr (cadr it) lay) (ed:CWD:ln fr (cadr it) (caddr it) lay (cadddr it))))
       (if e (setq out (cons e out)) (setq bad T)))
     (if bad
       (progn (foreach x out (if (entget x) (entdel x))) nil)
       (reverse out))))
)

;;; ---------- 명령창 묻기 ----------
;;; 종류 → 새 설정 (Enter = 그대로, 바꾸면 기억)
(defun ed:CWD:ask-kind (cfg / r)
  (initget "E H")
  (setq r (getkword (strcat "\n[ED_CWD] 종류 [노출형(E)/숨김형(H)] <" (ed:CWD:kname cfg) ">: ")))
  (if r (progn (setq cfg (ed:c1:cfg-set cfg "kind" r)) (ed:c1:cfg-save "ED_CWD" cfg)))
  cfg
)
;;; 바 크기 → 새 설정 (Enter = 그대로, 바꾸면 기억)
(defun ed:CWD:ask-size (cfg / v)
  (initget 6)
  (setq v (getdist (strcat "\n[ED_CWD] 바 크기 (찍은 선 ~ 바깥면, " (ed:CWD:num ed:CWD:*min*) " 이상) <" (ed:CWD:cs cfg "size") ">: ")))
  (cond
    ((null v) cfg)
    ((< v (- ed:CWD:*min* 1e-9))
     (ed:c1:say (strcat "[ED_CWD] 바 크기는 " (ed:CWD:num ed:CWD:*min*) " 이상이어야 합니다. 그대로 둡니다."))
     cfg)
    (T (setq cfg (ed:c1:cfg-set cfg "size" (ed:CWD:num v)))
       (ed:c1:cfg-save "ED_CWD" cfg)
       cfg))
)

;;; ---------- ED_CWD 명령 ----------
;;; 시작점·끝점·나눌 개수를 받아 커튼월 그리기를 반복 (T = 종류, S = 바 크기, U = 방금 그린 커튼월 지우기, Enter = 끝)
;;;   → (그린 수 건너뜀(잠긴 레이어) 실패)
(defun ed:CWD:loop (cfg / run sh p1 p2 n res cnt k f done)
  (setq run T sh T cnt 0 k 0 f 0)
  (while run
    (if sh (ed:c1:say (strcat "[ED_CWD] " (ed:CWD:brief cfg))))
    (setq sh nil)
    (initget (strcat "T S" (if done " U" "")))
    (setq p1 (getpoint (strcat "\n[ED_CWD] 시작점 (왼쪽 아래) [종류(T)/크기(S)" (if done "/되돌리기(U)" "") "] <끝>: ")))
    (cond
      ((null p1) (setq run nil))
      ((= p1 "T") (setq cfg (ed:CWD:ask-kind cfg) sh T))
      ((= p1 "S") (setq cfg (ed:CWD:ask-size cfg) sh T))
      ((= p1 "U")
       (foreach x (car done) (if (entget x) (entdel x)))
       (setq done (cdr done) cnt (1- cnt))
       (ed:c1:say (strcat "[ED_CWD] 방금 그린 커튼월을 지웠습니다 (남은 커튼월 " (itoa cnt) "개).")))
      ((setq res (ed:CWD:chk cfg))
       (ed:c1:say (strcat "[ED_CWD] 그리지 않았습니다: " res " — S 로 고치세요")))
      ((ed:CWD:ly-lock-p cfg)
       (setq k (1+ k))
       (ed:c1:say (strcat "[ED_CWD] 레이어 " (ed:CWD:lname cfg) " 이(가) 잠겨 있어 그리지 않습니다.")))
      ((null (setq p2 (getpoint p1 "\n[ED_CWD] 끝점 (오른쪽 아래) <취소>: ")))
       (ed:c1:say "[ED_CWD] 끝점을 받지 못해 그리지 않았습니다."))
      ((< (ed:CWD:d2 p1 p2) 1e-6)
       (ed:c1:say "[ED_CWD] 시작점과 끝점이 같아 그리지 않았습니다."))
      (T
       (initget 6)
       (setq n (getint "\n[ED_CWD] 나눌 개수 <나누지 않음 = 양 끝 바만>: "))
       (if (null n) (setq n 1))
       (setq res (ed:CWD:make cfg p1 p2 n))
       (cond
         ((= (type res) 'LIST)
          (setq cnt (1+ cnt) done (cons res done))
          (ed:c1:say (strcat "[ED_CWD] 커튼월 " (itoa cnt) "개째 그림 — 길이 " (ed:CWD:num (atof (rtos (ed:CWD:d2 p1 p2) 2 1)))
                             (if (= n 1) ", 나누지 않음" (strcat ", " (itoa n) "칸 (가운데 바 " (itoa (1- n)) "개)")))))
         ((= (type res) 'STR) (ed:c1:say (strcat "[ED_CWD] 그리지 않았습니다: " res)))
         (T (setq f (1+ f)) (ed:c1:say "[ED_CWD] 커튼월을 만들지 못했습니다."))))))
  (list cnt k f)
)

(defun c:ED_CWD (/ *error* st cfg r)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CWD] 오류: " msg)))
    (princ))
  (if (not (ed:CWD:ucs-ok))
    (ed:c1:say "[ED_CWD] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq cfg (ed:CWD:fix (ed:c1:cfg-load "ED_CWD" ed:CWD:*def*) ed:CWD:*kinds*))
      (setq r (ed:CWD:loop cfg))
      (setq st (ed:c1:end st))
      (ed:c1:report "ED_CWD" (car r) (cadr r) (caddr r))))
  (princ)
)

(prompt "\n[ED] 커튼월 그리기 로드 완료 — 명령: ED_CWD")
(princ)
