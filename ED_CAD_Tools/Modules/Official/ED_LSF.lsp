;;;@ID        ED_LSF
;;;@이름      선종류 축척 지정
;;;@분류      Layer
;;;@명령      ED_LSF
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 @분류만 Modify → Layer 로 바꿈 — 메뉴·사용설명서의 자리와 맞춤 (동작 같음, 관리자 2026-12-05) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 머리말 사용법 설명을 한 줄로 (사용설명서에 이어 붙어 읽기 어려웠음, 동작 같음) / 0.1.1 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 화면 확인 '확인했고 올린다') / 0.1.0 최초 작성 — 선택한 선종류의 객체만 선종류 축척을 따로 지정 / 모두 1로(제외 선종류 빼고, 기본 BATTING). 도면 전체·모든 배치·블록 안까지, 잠긴 레이어도 바꿈(설정). 처음에 LS1(모두 1로)과 LSF(선택 선종류)로 나누려다 LSF 하나로 합침 (관리자 2026-11-18)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선종류 축척(객체마다의 선종류 축척)을 도면 전체에서 한꺼번에 바꿉니다.
;;; 사용법 : ED_LSF → 축척을 바꿀 선종류의 객체 선택(하나씩·W 로 여러 개·미리 선택도 됨) → Enter → 축척 입력. 또는 A = 제외 선종류(기본 BATTING)를 뺀 모든 객체를 1로
;;; 선종류 : 객체의 선종류가 ByLayer 면 레이어의 선종류로 봅니다. BYBLOCK 은 이름으로 지정할 수 없어 뺍니다
;;; 범위   : 모형·모든 배치의 객체와 블록 정의 안의 객체 (외부 참조·치수 블록은 건드리지 않음)
;;; 잠긴 레이어: 기본은 잠금을 잠깐 풀고 바꾼 뒤 다시 잠금 (설정에서 '건너뜀'으로 바꿀 수 있음)
;;; 모두 1로: 새로 그릴 객체의 선종류 축척(CELTSCALE)도 1로. 전체 축척 LTSCALE 은 바꾸지 않음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LSF: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LSF — 이 아래만 수정합니다
;;; ==========================================================================

;;; 두 가지 일
;;;  1. 선택한 선종류만: 선택한 선종류인 객체(도면 전체)의 선종류 축척 → 입력한 값
;;;  2. 모두 1로(A)    : 제외 선종류가 아닌 모든 객체의 선종류 축척 → 1, CELTSCALE → 1
;;; 엔진 ed:LSF:apply (선종류목록 포함여부 값 잠긴레이어) 하나로 둘 다 함
;;;  선종류 비교는 대문자 이름. 목록 항목에 * ? 가 있으면 wcmatch 로, 없으면 같은 이름만
;;;  축척은 vla-put-LinetypeScale 로 씀 (그룹 48 이 없는 객체도 그대로 됨)

;;; 기본 설정 (키 . 문자열 값)
;;;   ex : 모두 1로 할 때 제외할 선종류 (쉼표로 구분). BATTING = AW·AI·AF 단열선 (축척을 일부러 작게 씀)
;;;   lk : 잠긴 레이어  Y = 잠금을 잠깐 풀고 바꿈 (기본) / N = 건너뜀
;;;   sc : 선택한 선종류에 마지막으로 넣은 축척
(setq ed:LSF:*defaults* '(("ex" . "BATTING") ("lk" . "Y") ("sc" . "1")))
;;; 같은 축척으로 보는 차이
(setq ed:LSF:*tol* 1e-9)
;;; 손대지 않는 객체 종류 (딸린 객체·뷰포트)
(setq ed:LSF:*skip-types* '("VERTEX" "ATTRIB" "SEQEND" "ENDBLK" "VIEWPORT"))
;;; 선종류 이름 안내에 보여 줄 수
(setq ed:LSF:*hint-max* 12)
;;; 잠깐 푼 레이어 (오류·ESC 때 다시 잠그려고 기억)
(setq ed:LSF:*relock* nil)

(defun ed:LSF:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)
(defun ed:LSF:num (cfg key def / v)
  (setq v (distof (cond ((ed:c1:cfg-get cfg key)) ("")) 2))
  (if (and v (> v 0.0)) v def)
)

;;; 선종류 이름 목록 다루기 (대문자, 같은 이름 한 번만)
(defun ed:LSF:add1 (lst nm)
  (setq nm (strcase (vl-string-trim " \t" nm)))
  (if (or (= nm "") (member nm lst)) lst (append lst (list nm)))
)
(defun ed:LSF:split (s / out pos)
  (if (and s (/= s ""))
    (progn
      (while (setq pos (vl-string-search "," s))
        (setq out (ed:LSF:add1 out (substr s 1 pos)) s (substr s (+ pos 2))))
      (setq out (ed:LSF:add1 out s))))
  out
)
(defun ed:LSF:join (lst sep / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s sep x))))
  s
)
(defun ed:LSF:show (lst) (if lst (ed:LSF:join lst ", ") "없음"))

;;; 객체의 실제 선종류 (대문자) — ByLayer 면 레이어의 선종류
(defun ed:LSF:lt-eff (ed / v lay)
  (setq v (cdr (assoc 6 ed)))
  (if (or (null v) (= (strcase v) "BYLAYER"))
    (setq v (if (setq lay (tblsearch "LAYER" (cdr (assoc 8 ed)))) (cdr (assoc 6 lay)) "CONTINUOUS")))
  (strcase v)
)
(defun ed:LSF:match-p (nm pats / hit)
  (foreach p pats
    (if (if (or (vl-string-search "*" p) (vl-string-search "?" p)) (wcmatch nm p) (= nm p))
      (setq hit T)))
  hit
)
;;; 도면에 있는 선종류 이름 (대문자, CONTINUOUS·BYBLOCK·BYLAYER 빼고)
(defun ed:LSF:lt-names (/ r nm out)
  (setq r (tblnext "LTYPE" T))
  (while r
    (setq nm (strcase (cdr (assoc 2 r))))
    (if (not (member nm '("CONTINUOUS" "BYBLOCK" "BYLAYER"))) (setq out (cons nm out)))
    (setq r (tblnext "LTYPE")))
  (vl-sort out '<)
)
(defun ed:LSF:lt-hint (/ l n)
  (setq l (ed:LSF:lt-names) n (length l))
  (if (> n ed:LSF:*hint-max*)
    (setq l (reverse (cdr (member (nth ed:LSF:*hint-max* l) (reverse l))))))
  (if l
    (strcat " — 도면의 선종류: " (ed:LSF:join l ", ") (if (> n ed:LSF:*hint-max*) " …" ""))
    "")
)

;;; 잠긴 레이어 (대문자 이름, 외부 참조 레이어 빼고) / 잠그기·풀기
(defun ed:LSF:locked-layers (/ r f out)
  (setq r (tblnext "LAYER" T))
  (while r
    (setq f (cdr (assoc 70 r)))
    (if (and (= 4 (logand 4 f)) (= 0 (logand 16 f)))
      (setq out (cons (strcase (cdr (assoc 2 r))) out)))
    (setq r (tblnext "LAYER")))
  out
)
(defun ed:LSF:lock (names on / o d f)
  (foreach nm names
    (if (and (setq o (tblobjname "LAYER" nm)) (setq d (entget o)))
      (progn
        (setq f (cdr (assoc 70 d)))
        (entmod (subst (cons 70 (if on (logior f 4) (logand f (~ 4)))) (assoc 70 d) d)))))
  nil
)
(defun ed:LSF:relock ()
  (if ed:LSF:*relock* (ed:LSF:lock ed:LSF:*relock* T))
  (setq ed:LSF:*relock* nil)
)

;;; 손대지 않는 블록: 외부 참조(4)·외부 참조에 딸린 것(16)·치수 블록(*D…)·모형·배치
(defun ed:LSF:skip-blk-p (b / nm f)
  (setq nm (strcase (cdr (assoc 2 b))) f (cond ((cdr (assoc 70 b))) (0)))
  (or (/= 0 (logand f 20)) (wcmatch nm "`*MODEL_SPACE,`*PAPER_SPACE*,`*D#*"))
)

;;; 셈 목록 (도면 블록안 제외 이미같음 잠긴레이어 실패) 의 k 번째 하나 늘림
(defun ed:LSF:inc (r k / i)
  (setq i -1)
  (mapcar '(lambda (x) (setq i (1+ i)) (if (= i k) (1+ x) x)) r)
)
;;; 객체 하나 (where 0 = 도면, 1 = 블록 안)
(defun ed:LSF:one (e where pats incl val locked r / ed hit cur res)
  (setq ed (entget e))
  (if (and ed (not (member (cdr (assoc 0 ed)) ed:LSF:*skip-types*)))
    (progn
      (setq hit (ed:LSF:match-p (ed:LSF:lt-eff ed) pats)
            cur (cond ((cdr (assoc 48 ed))) (1.0)))
      (setq r (ed:LSF:inc r
                (cond ((if incl (not hit) hit) 2)
                      ((equal cur val ed:LSF:*tol*) 3)
                      ((member (strcase (cdr (assoc 8 ed))) locked) 4)
                      (T
                       (setq res (vl-catch-all-apply
                                   '(lambda () (vla-put-LinetypeScale (vlax-ename->vla-object e) val))))
                       (if (vl-catch-all-error-p res) 5 where)))))))
  r
)

;;; 엔진: pats 선종류 목록, incl T = 목록의 선종류만 바꿈 / nil = 목록의 선종류만 빼고 바꿈
;;;  val 축척, lk "Y" = 잠긴 레이어도 바꿈 (잠금은 다시 걸어 둠)
;;;  → (도면에서 바꾼 수  블록 안에서 바꾼 수  제외라 그대로  이미 그 축척  건너뜀(잠긴 레이어)  실패)
(defun ed:LSF:apply (pats incl val lk / locked r ss i b e)
  (setq r (list 0 0 0 0 0 0) locked (ed:LSF:locked-layers))
  (if (and locked (/= lk "N"))
    (progn
      (setq ed:LSF:*relock* locked)
      (ed:LSF:lock locked nil)
      (setq locked nil)))
  (setq ss (ssget "_X" '((-4 . "<NOT") (0 . "VIEWPORT") (-4 . "NOT>"))) i 0)
  (if ss
    (repeat (sslength ss)
      (setq r (ed:LSF:one (ssname ss i) 0 pats incl val locked r) i (1+ i))))
  (setq b (tblnext "BLOCK" T))
  (while b
    (if (not (ed:LSF:skip-blk-p b))
      (progn
        (setq e (cdr (assoc -2 b)))
        (while e
          (setq r (ed:LSF:one e 1 pats incl val locked r) e (entnext e)))))
    (setq b (tblnext "BLOCK")))
  (ed:LSF:relock)
  (if (> (+ (car r) (cadr r)) 0)
    (vl-catch-all-apply 'vla-Regen (list (vla-get-ActiveDocument (vlax-get-acad-object)) acAllViewports)))
  r
)

;;; 결과 한 줄
(defun ed:LSF:report (title r all)
  (ed:c1:say (strcat "  → " title ": 바꿈 " (itoa (+ (car r) (cadr r)))
                     " (도면 " (itoa (car r)) " · 블록 안 " (itoa (cadr r)) ")"
                     (if all (strcat " / 제외 선종류라 그대로 " (itoa (nth 2 r))) "")
                     " / 이미 그 축척 " (itoa (nth 3 r))
                     (if (> (nth 4 r) 0) (strcat " / 건너뜀(잠긴 레이어) " (itoa (nth 4 r))) "")
                     (if (> (nth 5 r) 0) (strcat " / 실패 " (itoa (nth 5 r))) "")))
  (if (and (not all) (= 0 (+ (car r) (cadr r) (nth 3 r) (nth 4 r) (nth 5 r))))
    (ed:c1:say "  → 도면에 그 선종류인 객체가 없습니다."))
)

;;; 선택한 선종류 목록에 객체 하나·선택 묶음을 더함 → (목록 . BYBLOCK 수)
(defun ed:LSF:add-ent (lts e / nm)
  (setq nm (ed:LSF:lt-eff (entget e)))
  (if (= nm "BYBLOCK") (cons lts 1) (cons (ed:LSF:add1 lts nm) 0))
)
(defun ed:LSF:add-ss (lts ss / i r nb)
  (setq i 0 nb 0)
  (repeat (sslength ss)
    (setq r (ed:LSF:add-ent lts (ssname ss i)) lts (car r) nb (+ nb (cdr r)) i (1+ i)))
  (if (> nb 0)
    (ed:c1:say (strcat "  → 선종류가 BYBLOCK 인 객체 " (itoa nb) "개는 뺍니다 (블록의 선종류를 따르므로 이름으로 지정할 수 없음)")))
  lts
)
;;; 이름으로 더함 (도면에 없는 이름은 안내하고 뺌, * ? 는 그대로)
(defun ed:LSF:add-names (lts s / have)
  (setq have (ed:LSF:lt-names))
  (foreach nm (ed:LSF:split s)
    (cond ((or (vl-string-search "*" nm) (vl-string-search "?" nm) (member nm have) (= nm "CONTINUOUS"))
           (setq lts (ed:LSF:add1 lts nm)))
          (T (ed:c1:say (strcat "  → 도면에 없는 선종류: " nm)))))
  lts
)

;;; 선택한 선종류에 축척 지정
(defun ed:LSF:do-sel (cfg lts / v r)
  (initget 6)
  (setq v (getreal (strcat "\n" (ed:LSF:show lts) " 의 선종류 축척 <" (ed:LSF:str (ed:LSF:num cfg "sc" 1.0)) ">: ")))
  (if (null v) (setq v (ed:LSF:num cfg "sc" 1.0)))
  (setq cfg (ed:c1:cfg-set cfg "sc" (ed:LSF:str v)))
  (ed:c1:cfg-save "ED_LSF" cfg)
  (setq r (ed:LSF:apply lts T v (ed:c1:cfg-get cfg "lk")))
  (ed:LSF:report (strcat (ed:LSF:show lts) " → 축척 " (ed:LSF:str v)) r nil)
  cfg
)
;;; 모두 1로 (제외 선종류 빼고)
(defun ed:LSF:do-all (cfg / ex r c)
  (setq ex (ed:LSF:split (ed:c1:cfg-get cfg "ex"))
        r (ed:LSF:apply ex nil 1.0 (ed:c1:cfg-get cfg "lk")))
  (ed:LSF:report (strcat "모두 1로 (제외 선종류: " (ed:LSF:show ex) ")") r T)
  (setq c (getvar "CELTSCALE"))
  (if (not (equal c 1.0 ed:LSF:*tol*))
    (progn
      (setvar "CELTSCALE" 1.0)
      (ed:c1:say (strcat "  → 새로 그릴 객체의 선종류 축척(CELTSCALE) " (ed:LSF:str c) " → 1"))))
  (ed:c1:say (strcat "  (전체 축척 LTSCALE " (ed:LSF:str (getvar "LTSCALE")) " 은 그대로)"))
  r
)

(defun ed:LSF:cfg-text (cfg)
  (strcat "모두 1로 할 때 제외할 선종류: " (ed:LSF:show (ed:LSF:split (ed:c1:cfg-get cfg "ex")))
          " / 잠긴 레이어: " (if (= (ed:c1:cfg-get cfg "lk") "N") "건너뜀" "바꿈 (잠금은 다시 걸어 둠)"))
)

;;; 설정 메뉴
(defun ed:LSF:settings (cfg / run kw ex s e nm dl)
  (setq run T)
  (while run
    (setq ex (ed:LSF:split (ed:c1:cfg-get cfg "ex")))
    (ed:c1:say (strcat "[ED_LSF 설정] " (ed:LSF:cfg-text cfg)))
    (initget "A O D L X")
    (setq kw (getkword "\n바꿀 항목 [제외 추가(A)/객체로 제외 추가(O)/제외 빼기(D)/잠긴 레이어(L)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "A")
       (setq s (getstring T (strcat "\n제외할 선종류 이름 (여러 개는 쉼표로, * ? 사용 가능" (ed:LSF:lt-hint) "): ")))
       (foreach nm (ed:LSF:split s) (setq ex (ed:LSF:add1 ex nm))))
      ((= kw "O")
       (if (setq e (entsel "\n제외할 선종류의 객체 선택: "))
         (if (= "BYBLOCK" (setq nm (ed:LSF:lt-eff (entget (car e)))))
           (ed:c1:say "  → BYBLOCK 은 이름으로 지정할 수 없습니다.")
           (setq ex (ed:LSF:add1 ex nm)))))
      ((= kw "D")
       (setq s (getstring T (strcat "\n뺄 선종류 이름 (여러 개는 쉼표로, * = 모두 빼기) — 지금: " (ed:LSF:show ex) ": ")))
       (setq dl (ed:LSF:split s))
       (setq ex (if (member "*" dl) nil (vl-remove-if '(lambda (x) (member x dl)) ex))))
      ((= kw "L")
       (setq cfg (ed:c1:cfg-set cfg "lk" (if (= (ed:c1:cfg-get cfg "lk") "N") "Y" "N"))))
      (T (setq run nil)))
    (if run
      (progn
        (setq cfg (ed:c1:cfg-set cfg "ex" (ed:LSF:join ex ",")))
        (ed:c1:cfg-save "ED_LSF" cfg))))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_LSF (/ *error* st cfg run lts ss sel r)
  (defun *error* (msg)
    (ed:LSF:relock)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LSF] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LSF" ed:LSF:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T)
  (ed:c1:say "[ED_LSF] 선종류 축척 지정 — 선택한 선종류만 따로 지정하거나 모두 1로 바꿉니다 (도면 전체·블록 안 포함)")
  (ed:c1:say (strcat "[ED_LSF] " (ed:LSF:cfg-text cfg)))
  ;; 미리 선택한 객체가 있으면 그 선종류로 시작
  (if (setq ss (ssget "_I"))
    (progn (setq lts (ed:LSF:add-ss nil ss)) (sssetfirst nil nil)))
  (while run
    (if lts (ed:c1:say (strcat "[ED_LSF] 선택한 선종류: " (ed:LSF:show lts))))
    (setvar "ERRNO" 0)
    (initget "W N A S X")
    (setq sel (entsel (strcat "\n"
                              (if lts "선종류를 더 추가할 객체 선택 (Enter = 축척 입력)" "축척을 바꿀 선종류의 객체 선택")
                              " 또는 [여러 개 선택(W)/이름 입력(N)/모두 1로(A)/설정(S)/종료(X)]: ")))
    (cond
      ((= sel "W") (if (setq ss (ssget)) (setq lts (ed:LSF:add-ss lts ss))))
      ((= sel "N")
       (setq lts (ed:LSF:add-names lts (getstring T (strcat "\n선종류 이름 (여러 개는 쉼표로, * ? 사용 가능" (ed:LSF:lt-hint) "): ")))))
      ((= sel "A") (ed:LSF:do-all cfg) (setq lts nil))
      ((= sel "S") (setq cfg (ed:LSF:settings cfg)))
      ((= sel "X") (setq run nil))
      ((= (type sel) 'LIST)
       (setq r (ed:LSF:add-ent lts (car sel)) lts (car r))
       (if (> (cdr r) 0) (ed:c1:say "  → 선종류가 BYBLOCK 인 객체는 이름으로 지정할 수 없어 뺍니다.")))
      ((= 7 (getvar "ERRNO")) (ed:c1:say "  → 선택한 객체가 없습니다."))
      (lts (setq cfg (ed:LSF:do-sel cfg lts) lts nil))
      (T (setq run nil))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 선종류 축척 지정 로드 완료 — 명령: ED_LSF")
(princ)
