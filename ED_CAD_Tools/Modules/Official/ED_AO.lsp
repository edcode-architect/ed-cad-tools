;;;@ID        ED_AO
;;;@이름      개구부 기호
;;;@분류      Architecture
;;;@명령      ED_AO
;;;@유형      A
;;;@버전      0.1.13
;;;@기준버전  0.1.12
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.13 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.12 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.11 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.1.10 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.9 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.8 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.7 설명만 바꿈 - 'X 또는 꺾쇠(^ < V >) 기호', 모양 안내 문장 다듬음 (동작 같음, 관리자 2026-11-24) / 0.1.6 모양(S) 옵션 — X·꺾쇠(<) 중 선택, 기억함. 꺾쇠는 첫 모서리 점 위치로 방향: 왼쪽 아래 ^ · 오른쪽 아래 < · 오른쪽 위 V · 왼쪽 위 > (객체(O)는 폴리선 첫 꼭짓점을 첫 모서리로) (관리자 2026-11-24) / 0.1.5 기능 이름만 바꿈 - '개구부 X 기호' → '개구부 기호' (명령·동작 같음, 관리자 2026-11-24) / 0.1.4 문자 높이(H) 직접 입력, 기본 300 — 문자 출력 크기(mm)·도면 축척(K)·안내 뺌. 기억한 값: 옛 기본 1.5 는 300, 바꾼 값은 크기 × 축척으로 옮김 (관리자 2026-11-18) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 기능 이름만 바꿈 - 'OPEN 기호' → '개구부 X 기호' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문자 둘레 배경 가리기 없앰, 문자 출력 크기 기본 3 → 1.5 (그룹 6 결정 28)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 뚫린 곳(OPEN)에 X 또는 꺾쇠(^ < V >) 기호를 그립니다.
;;; 사용법 : ED_AO → 두 모서리 점 (O = 닫힌 사각 폴리선 고르기, 회전돼도 됨) → 반복 → Enter = 끝
;;; 모양   : 모양(S, 기본 X) — X 또는 꺾쇠(<). 꺾쇠 방향은 첫 모서리 점 위치로 정해짐:
;;;          왼쪽 아래 ^ · 오른쪽 아래 < · 오른쪽 위 V · 왼쪽 위 > (객체(O)는 폴리선 첫 꼭짓점이 첫 모서리)
;;; 레이어 : 대각선 SYM, 문자 TXT (없으면 7번색으로 만들고, 있으면 색을 바꾸지 않음). 객체는 ByLayer
;;; 문자   : 문자 넣기(T, 기본 끔) — 내용(W, 기본 OPEN)·높이(H, 기본 300) 직접 입력, 대각선 교점, 긴 변 방향 (배경 가리기 없음)
;;; 기억   : 모양, 문자 넣기, 문자 내용, 문자 높이
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:AO: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_AO — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:AO:*scl-def* '(("scl" . "100")))

(defun ed:AO:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:AO:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:AO:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:AO:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:AO:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:AO:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:AO:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:AO:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:AO:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:AO:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:AO:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:AO:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:AO:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:AO:scl () (ed:AO:num (ed:c1:cfg-load "ED_QE" ed:AO:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:AO:scl-set (v / f h ln pos al ls)
  (setq f (ed:c1:cfg-file "ED_QE"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (setq pos (vl-string-search "=" ln))
          (setq al (cons (cons (substr ln 1 pos) (substr ln (+ pos 2))) al))))))
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:AO:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:AO:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:AO:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AO:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:AO:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:AO:3 p)) (cons 11 (ed:AO:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:AO:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- ED_AO 개구부 기호 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-6 (결정 11·16·19·28)
;;;  · 두 모서리(현재 UCS 기준 사각) 또는 닫힌 사각 폴리선(꼭짓점 4개, 회전돼도 됨) → 선 2개(LINE)
;;;    모양 X = 대각선 2개. 꺾쇠(<) = 첫 모서리 c0 와 반시계 방향 이웃 꼭짓점이 밑변, 맞은편 변 가운데가 꼭짓점
;;;    (두 모서리는 첫 점이 c0 → 왼쪽 아래 ^ · 오른쪽 아래 < · 오른쪽 위 V · 왼쪽 위 >, 관리자 2026-11-24)
;;;  · 레이어 SYM (없으면 7번색으로 만듦, 있으면 색 그대로), 객체는 ByLayer 연속선
;;;  · OPEN 문자(설정, 기억함): TXT 레이어, 높이 = 설정 문자 높이(기본 300), 대각선 교점에 가운데 맞춤
;;;    긴 변 방향으로 읽히게 놓음. 문자 둘레 배경 가리기는 쓰지 않음 (결정 28)
;;;  설정 (모두 기억함): shp 모양(X / <), txt 문자 넣기, word 문자 내용, tht 문자 높이 (도면에 그려지는 높이, 기본 300, 관리자 2026-11-18)
;;;   th 옛 기억값(출력 mm) — tht 가 비어 있을 때 한 번 옮김: 옛 기본 1.5 그대로면 300, 바꾼 값이면 th × 도면 축척(ED_QE)
(setq ed:AO:*defaults* '(("shp" . "X") ("txt" . "0") ("word" . "OPEN") ("th" . "1.5") ("tht" . "")))
(setq ed:AO:*tht* 300.0)   ; 문자 높이 기본값
(setq ed:AO:*rules* '(("shp" "X" "<") ("txt" "0" "1")))
(setq ed:AO:*sym* "SYM")
(setq ed:AO:*txt* "TXT")

(defun ed:AO:chev-p (cfg) (= (ed:c1:cfg-get cfg "shp") "<"))
(defun ed:AO:show (cfg)
  (strcat "모양 " (if (ed:AO:chev-p cfg) "<" "X") " "
          (if (ed:AO:yes-p cfg "txt")
            (strcat "문자 " (ed:c1:cfg-get cfg "word") " 높이 " (ed:AO:str (ed:AO:num cfg "tht" ed:AO:*tht*)))
            "문자 없음"))
)
(defun ed:AO:set (cfg kw / v)
  (cond
    ((= kw "S") (setq cfg (ed:c1:cfg-set cfg "shp" (if (ed:AO:chev-p cfg) "X" "<")))
                (ed:c1:say (if (ed:AO:chev-p cfg) "  → 모양 꺾쇠(<) — 첫 모서리 점 위치로 방향이 정해집니다." "  → 모양 X")))
    ((= kw "T") (setq cfg (ed:AO:flip cfg "txt")))
    ((= kw "W")
      (setq v (getstring T (strcat "\n문자 내용 <" (ed:c1:cfg-get cfg "word") ">: ")))
      (if (/= (vl-string-trim " " v) "") (setq cfg (ed:c1:cfg-set cfg "word" (vl-string-trim " " v)))))
    ((= kw "H")
      (initget 6)
      (setq v (getreal (strcat "\n문자 높이 <" (ed:AO:str (ed:AO:num cfg "tht" ed:AO:*tht*)) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "tht" (ed:AO:str v))))))
  (ed:c1:cfg-save "ED_AO" cfg)
  cfg
)

;;; 설정 불러오기 — 문자 높이(tht)가 비어 있으면 옛 기억값을 한 번 옮김
;;;   옛 기본 1.5 그대로면 새 기본 300, 바꾼 값이면 출력 크기 × 도면 축척 (관리자 2026-11-18 Q2·Q7)
(defun ed:AO:load (/ cfg v)
  (setq cfg (ed:AO:fix (ed:c1:cfg-load "ED_AO" ed:AO:*defaults*) ed:AO:*rules*))
  (if (not (distof (ed:c1:cfg-get cfg "tht") 2))
    (setq v (ed:AO:num cfg "th" 1.5)
          cfg (ed:c1:cfg-set cfg "tht" (ed:AO:str (if (equal v 1.5 1e-9) ed:AO:*tht* (* v (ed:AO:scl)))))))
  cfg
)

;;; ---------- 계산 ----------
;;; 닫힌 사각 폴리선 → 꼭짓점 4개 (월드, 둘레 순서) / nil
(defun ed:AO:quad (e / ed pts bs n)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "LWPOLYLINE")
    (progn
      (setq pts (mapcar '(lambda (x) (trans (list (cadr x) (caddr x) (cond ((cdr (assoc 38 ed))) (0.0))) e 0))
                        (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed))
            bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed))
            n (length pts))
      ;; 닫힘 표시가 없어도 끝점이 시작점과 같으면 닫힌 것으로 (마지막 점 뺌)
      (if (and (= n 5) (equal (car pts) (last pts) 1e-6))
        (setq pts (reverse (cdr (reverse pts))) bs (reverse (cdr (reverse bs))) n 4))
      (if (and (= n 4)
               (or (= 1 (logand 1 (cdr (assoc 70 ed)))) (= (length (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed)) 5))
               (vl-every '(lambda (b) (< (abs b) 1e-9)) bs))
        pts)))
)
;;; 두 모서리(UCS) → 사각 꼭짓점 4개 (월드) / nil(넓이 0)
(defun ed:AO:rect (p q)
  (if (and (> (abs (- (car q) (car p))) 1e-6) (> (abs (- (cadr q) (cadr p))) 1e-6))
    (mapcar 'ed:AO:wcs (list p (list (car q) (cadr p) (caddr p)) q (list (car p) (cadr q) (caddr p)))))
)
;;; 대각선 교점 (평행사변형이 아니어도), 못 구하면 c0·c2 가운데
(defun ed:AO:center (c)
  (cond ((inters (car c) (caddr c) (cadr c) (cadddr c) T))
        (T (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (car c) (caddr c))))
)
;;; 문자 각도: 긴 변 방향, 읽히는 방향
(defun ed:AO:tang (c / a b)
  (setq a (distance (car c) (cadr c)) b (distance (cadr c) (caddr c)))
  (ed:AO:read-ang (if (>= a b) (angle (car c) (cadr c)) (angle (cadr c) (caddr c))))
)

;;; 사각 c(월드 4점)가 현재 UCS 에서 반시계 방향인가
(defun ed:AO:ccw-p (c / u a)
  (setq u (mapcar '(lambda (p) (trans p 0 1)) c) a 0.0)
  (mapcar '(lambda (p q) (setq a (+ a (- (* (car p) (cadr q)) (* (car q) (cadr p))))))
          u (append (cdr u) (list (car u))))
  (> a 0.0)
)
;;; 선 2개의 끝점 → ((a b) (c d))
;;;  X : 대각선 c0-c2, c1-c3
;;;  < : 밑변 = c0 와 반시계 방향 이웃 꼭짓점 nb, 꼭짓점 = 맞은편 변(c2 와 나머지 이웃) 가운데 → c0-꼭짓점, nb-꼭짓점
(defun ed:AO:segs (c chev / nb ot ap)
  (if chev
    (progn
      (if (ed:AO:ccw-p c) (setq nb (cadr c) ot (cadddr c)) (setq nb (cadddr c) ot (cadr c)))
      (setq ap (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (caddr c) ot))
      (list (list (car c) ap) (list nb ap)))
    (list (list (car c) (caddr c)) (list (cadr c) (cadddr c))))
)

;;; 사각 c(월드 4점, c0 = 첫 모서리)에 기호 그리기 → (선1 선2 문자-또는-nil)
(defun ed:AO:draw (c cfg / lay sg l1 l2 m h ang)
  (setq lay (ed:AO:layer ed:AO:*sym*)
        sg (ed:AO:segs c (ed:AO:chev-p cfg))
        l1 (ed:AO:line (car (car sg)) (cadr (car sg)) lay)
        l2 (ed:AO:line (car (cadr sg)) (cadr (cadr sg)) lay))
  (if (ed:AO:yes-p cfg "txt")
    (setq h (ed:AO:num cfg "tht" ed:AO:*tht*) ang (ed:AO:tang c)
          m (entmakex (list '(0 . "MTEXT") '(100 . "AcDbEntity") (cons 8 (ed:AO:layer ed:AO:*txt*)) '(100 . "AcDbMText")
                            (cons 10 (ed:AO:3 (ed:AO:center c))) (cons 40 h) '(41 . 0.0) '(71 . 5) '(72 . 5)
                            (cons 1 (ed:c1:cfg-get cfg "word")) (cons 7 (getvar "TEXTSTYLE"))
                            (cons 11 (list (cos ang) (sin ang) 0.0))))))
  (list l1 l2 m)
)

;;; ---------- 명령 ----------
(defun c:ED_AO (/ *error* st cfg run p q c ss n skip r)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_AO] 오류: " msg)))
    (princ))
  (setq cfg (ed:AO:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq n 0 skip 0 run T)
  (while run
    (initget "O S T W H")
    (setq p (getpoint (strcat "\n[ED_AO " (ed:AO:show cfg) "] 첫 모서리 점 또는 [객체(O)/모양(S)/문자 넣기(T)/문자 내용(W)/문자 높이(H)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "O")
        (ed:c1:say "닫힌 사각 폴리선(꼭짓점 4개)을 선택하세요.")
        (foreach e (ed:AO:ss-list (ssget '((0 . "LWPOLYLINE"))))
          (if (setq c (ed:AO:quad e))
            (progn (ed:AO:draw c cfg) (setq n (1+ n)))
            (setq skip (1+ skip))))
        (if (> skip 0) (ed:c1:say (strcat "  → 꼭짓점 4개 닫힌 직선 폴리선이 아니라 건너뜀 " (itoa skip) "개")))
        (setq skip 0))
      ((= (type p) 'STR) (setq cfg (ed:AO:set cfg p)))
      (T
        (setq q (getcorner p "\n반대쪽 모서리 점: "))
        (cond
          ((null q) nil)
          ((setq c (ed:AO:rect p q)) (ed:AO:draw c cfg) (setq n (1+ n)))
          (T (ed:c1:say "  → 가로나 세로 길이가 0 입니다."))))))
  (ed:c1:say (strcat "[ED_AO] 개구부 기호 " (itoa n) "개 (레이어 " ed:AO:*sym* ")"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 개구부 기호 로드 완료 — 명령: ED_AO")
(princ)
