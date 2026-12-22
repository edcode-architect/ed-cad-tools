;;;@ID        ED_KS
;;;@이름      블록 바꾸기
;;;@분류      Block
;;;@명령      ED_KS
;;;@유형      A
;;;@버전      0.1.13
;;;@기준버전  0.1.12
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-12-09 '구현 완료 부분은 실행한 것으로 한다' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.13 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.12 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.11 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.10 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.9 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.1.8 바꿀 범위 두 가지 - 하나만(선택한 블록 하나씩, 클릭할 때마다 바로 바꿈) / 전부(선택한 블록과 같은 이름 블록을 도면 전체 — 모형·모든 배치 — 에서 모두 바꿈, Enter = 이름 입력·와일드카드), 범위 기억 (관리자 2026-12-08) / 0.1.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.5 기능 이름만 바꿈 - '블록 바꿔 끼우기' → '블록 바꾸기' (명령·단축키·동작 같음, 관리자 2026-11-18) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 기능 이름만 바꿈 - '선택 블록으로 블록 교체' → '블록 바꿔 끼우기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 대상 블록을 선택한 블록으로 바꿉니다. 삽입점·축척·회전·미러는 대상 그대로입니다.
;;; 사용법 : ED_KS → 새로 쓸 블록 선택 → 바꿀 범위 [하나만(O)/전부(A)] → 바꿀 블록 선택 (계속 …)
;;; 범위   : 하나만(기본) = 선택한 블록 하나만, 하나씩 계속 선택 (Enter = 다음 교체 블록)
;;;          전부 = 선택한 블록과 같은 이름 블록을 도면 전체(모형·모든 배치)에서 모두
;;;                 (Enter = 이름 입력, 와일드카드). 다른 블록 안에 든 것은 바꾸지 않음
;;; 속성   : 같은 태그 값 유지(기본) / 새 블록 기본값
;;; 레이어 : 대상대로(기본) / 교체 블록대로
;;; 제외   : 잠긴 레이어, 외부참조. 동적 블록으로 교체하면 원래 정의로 (동적 상태는 옮겨지지 않음)
;;; 기억   : 바꿀 범위, 레이어, 속성 값
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [블록 공통 BK]은 ED_KM·KC·KR·KS·KL·QB가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [블록 공통 BK] ED_KM·KC·KR·KS·KL·QB 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md (LT 2027 사전 시험 K1~K12)
(defun ed:KS:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:KS:blocks () (vla-get-Blocks (ed:KS:doc)))
(defun ed:KS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:KS:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
;;; 지금 공간 (모형 / 배치) 객체 모음
(defun ed:KS:space (/ doc)
  (setq doc (ed:KS:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:KS:p3 (p) (vlax-3d-point (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0))))
(defun ed:KS:arr (objs)
  (vlax-make-variant
    (vlax-safearray-fill (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))) objs))
)
;;; 와일드카드 특수 문자 앞에 ` (ssget·wcmatch 에서 이름 그대로 비교)
(defun ed:KS:wc-escape (s / i ch out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)))
  out
)
;;; 블록 정의 정보
(defun ed:KS:xref-p (nm / b)
  (and (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 4 (cdr (assoc 70 b)))))
)
(defun ed:KS:anon-p (nm) (= (substr nm 1 1) "*"))
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:KS:eff (e / o r)
  (setq o (ed:KS:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)
;;; 새 블록 이름 검사 → nil 이면 통과, 문자열이면 안 되는 이유
(defun ed:KS:bad-name (nm)
  (cond ((or (null nm) (= (vl-string-trim " " nm) "")) "이름이 비었습니다.")
        ((ed:KS:anon-p nm) "* 로 시작할 수 없습니다.")
        ((not (snvalid nm)) "쓸 수 없는 글자가 있습니다 (< > / \\ \" : ; ? * | , = `).")
        ((tblsearch "BLOCK" nm) "이미 있는 블록 이름입니다.")
        (T nil))
)
;;; 머리말 + 번호 중 비어 있는 첫 이름 (예: BLK_001)
(defun ed:KS:next-name (pre / i nm)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq nm (strcat pre (substr (itoa (+ 1000 i)) 2)))) (setq i (1+ i)))
  nm
)
;;; 원래이름(n) 중 비어 있는 첫 이름
(defun ed:KS:copy-name (nm / i out)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq out (strcat nm "(" (itoa i) ")"))) (setq i (1+ i)))
  out
)
;;; 새 이름 묻기 (공백 허용). Enter = 기본 이름 dflt (dflt 가 nil 이면 Enter = 취소). 문자 선택(T): 도면 문자 내용
;;;  → 이름 / nil(취소)
(defun ed:KS:ask-name (msg dflt / s nm why e ed stop)
  (while (and (null nm) (null stop))
    (setq s (getstring T (strcat "\n" msg " [문자 선택은 T] <" (if dflt dflt "취소") ">: ")))
    (cond ((and (= s "") (null dflt)) (setq stop T s nil))
          ((= s "") (setq s dflt))
          ((= (strcase s) "T")
            (setq e (entsel "\n이름으로 쓸 문자 선택: "))
            (setq s (if (and e (wcmatch (cdr (assoc 0 (setq ed (entget (car e))))) "TEXT,MTEXT"))
                      (vl-string-trim " " (vla-get-TextString (ed:KS:obj (car e)))) ""))))
    (if (and s (setq why (ed:KS:bad-name s)))
      (ed:c1:say (strcat "  → " why " 다시 입력하세요."))
      (if s (setq nm s))))
  nm
)
;;; 정의 src 를 새 이름 nm 으로 복사 (속성 정의 포함, 기준점·균일 축척 같게) → 새 정의 / nil
(defun ed:KS:copy-def (src nm / sd nd items)
  (if (setq sd (ed:KS:try 'vla-Item (list (ed:KS:blocks) src)))
    (progn
      (vlax-for o sd (setq items (cons o items)))
      (setq nd (vla-Add (ed:KS:blocks) (vla-get-Origin sd) nm))
      (vl-catch-all-apply 'vla-put-BlockScaling (list nd (vla-get-BlockScaling sd)))
      (if items (vla-CopyObjects (ed:KS:doc) (ed:KS:arr (reverse items)) nd))
      nd))
)
;;; 바꿔 끼우기: 삽입들 이름을 nm 으로 → ATTSYNC 로 속성 맞춤 (같은 태그 값 유지, K4 확인)
;;;  ins-list: 도면 객체 이름 목록 → 바꾼 개수
(defun ed:KS:swap (ins-list nm / n o)
  (setq n 0)
  (foreach e ins-list
    (if (and (setq o (ed:KS:obj e)) (ed:KS:try 'vla-put-Name (list o nm))) (setq n (1+ n))))
  (if (and (> n 0) (tblsearch "BLOCK" nm)
           (/= 0 (logand 2 (cdr (assoc 70 (tblsearch "BLOCK" nm))))))
    (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ATTSYNC" "_N" nm))))
  n
)
;;; 블록 하나 고르기 (빈 곳 클릭 = 다시, Enter = nil). 외부참조는 거절
(defun ed:KS:pick-ins (msg / ss e run)
  (setq run T)
  (while run
    (ed:c1:say msg)
    (setq ss (ssget "_:S" '((0 . "INSERT"))))
    (cond ((null ss) (setq run nil e nil))
          ((ed:KS:xref-p (cdr (assoc 2 (entget (ssname ss 0)))))
            (ed:c1:say "  → 외부참조는 선택할 수 없습니다."))
          (T (setq e (ssname ss 0) run nil))))
  e
)
;;; ---------- [블록 공통 BK 끝] ----------

;;; 기본 설정 (키 . 문자열 값) — 기억함
;;;   lay  : target(대상 블록 레이어 그대로) / source(교체 블록 레이어로)
;;;   keep : 1 = 같은 태그 속성 값 유지 (0 = 새 블록 기본값으로)
;;;   scope: one(선택한 블록 하나만) / all(같은 이름 블록 도면 전체)
;;; 축척·회전·미러는 언제나 대상 그대로 (관리자 결정 Q-KS1)
(setq ed:KS:*defaults* '(("lay" . "target") ("keep" . "1") ("scope" . "one")))

(defun ed:KS:scope-name (cfg) (if (= (ed:c1:cfg-get cfg "scope") "all") "전부" "하나만"))

(defun ed:KS:show (cfg)
  (strcat "범위 " (ed:KS:scope-name cfg)
          " / 레이어 " (if (= (ed:c1:cfg-get cfg "lay") "target") "대상대로" "교체 블록대로")
          " / 속성 값 " (if (= (ed:c1:cfg-get cfg "keep") "1") "유지" "새 블록 기본값") " / 축척·회전·미러는 대상대로")
)

;;; 처리: 대상 삽입들(tgt)을 정의 nm 으로 바꿔 끼움
;;;   lay: nil = 대상 레이어 그대로, 문자열 = 그 레이어로 / keep: nil 이면 속성을 기본값으로
;;;   → 바꾼 개수
(defun ed:KS:replace (tgt nm lay keep / n o df a)
  (setq tgt (vl-remove-if '(lambda (e) (= (strcase (cdr (assoc 2 (entget e)))) (strcase nm))) tgt))
  (setq n (ed:KS:swap tgt nm))
  (foreach e tgt
    (setq o (ed:KS:obj e))
    (if lay (vl-catch-all-apply 'vla-put-Layer (list o lay)))
    (if (and (not keep) (= (vla-get-HasAttributes o) :vlax-true))
      (progn
        (setq df nil)
        (vlax-for d (vla-Item (ed:KS:blocks) nm)
          (if (= (vla-get-ObjectName d) "AcDbAttributeDefinition")
            (setq df (cons (cons (strcase (vla-get-TagString d)) (vla-get-TextString d)) df))))
        (foreach a (vlax-invoke o 'GetAttributes)
          (if (assoc (strcase (vla-get-TagString a)) df)
            (vla-put-TextString a (cdr (assoc (strcase (vla-get-TagString a)) df))))))))
  n
)

;;; 이름(와일드카드)으로 도면 전체(모형·모든 배치) 대상 고르기. 동적 블록은 원래 이름으로 비교
(defun ed:KS:by-name (pat / ss i e nm out)
  (if (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat pat ",`*U*")))))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (setq nm (ed:KS:eff e))
        (if (and (not (ed:KS:anon-p nm)) (wcmatch (strcase nm) (strcase pat))) (setq out (cons e out))))))
  out
)

;;; 블록 e 와 같은 이름 블록 전부 (도면 전체, 동적 블록은 원래 이름)
(defun ed:KS:same-all (e)
  (ed:KS:by-name (ed:KS:wc-escape (ed:KS:eff e)))
)

;;; 대상 걸러 바꾸기: 교체 블록 자신·외부참조 빼고, 잠긴 레이어는 건너뜀
;;;   → (바꾼 개수 . 건너뜀 개수)
(defun ed:KS:do (tgt src nm cfg / lst skip n)
  (setq skip 0 n 0)
  (foreach e tgt
    (cond ((eq e src))
          ((ed:KS:xref-p (cdr (assoc 2 (entget e)))))
          ((ed:c1:locked-p e) (setq skip (1+ skip)))
          (T (setq lst (cons e lst)))))
  (if lst
    (setq n (ed:KS:replace lst nm
                           (if (= (ed:c1:cfg-get cfg "lay") "source") (cdr (assoc 8 (entget src))))
                           (= (ed:c1:cfg-get cfg "keep") "1"))))
  (cond ((> n 0) (ed:c1:say (strcat "  → " (itoa n) "개를 " nm " 으로 바꿈")))
        ((> skip 0) (ed:c1:say "  → 잠긴 레이어라 건너뜀"))
        (T (ed:c1:say "  → 바꿀 대상이 없습니다.")))
  (cons n skip)
)

(defun ed:KS:settings (cfg / kw)
  (while (progn
           (ed:c1:say (strcat "[ED_KS] " (ed:KS:show cfg)))
           (initget "L K X")
           (setq kw (getkword "\n설정 [레이어(L)/속성 값(K)/끝(X)] <끝>: "))
           (and kw (/= kw "X")))
    (if (= kw "L")
      (setq cfg (ed:c1:cfg-set cfg "lay" (if (= (ed:c1:cfg-get cfg "lay") "target") "source" "target")))
      (setq cfg (ed:c1:cfg-set cfg "keep" (if (= (ed:c1:cfg-get cfg "keep") "1") "0" "1")))))
  (ed:c1:cfg-save "ED_KS" cfg)
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_KS (/ *error* st cfg run src nm e tgt r skip kw pat done worked go)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KS] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_KS" ed:KS:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T skip 0 done 0 worked nil)
  (while run
    (setq src (ed:KS:pick-ins (strcat "[ED_KS] 블록 바꾸기 — " (ed:KS:show cfg)
                                     "\n[ED_KS] 새로 쓸 블록(교체 블록) 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")")))
    (cond
      (src
        (setq nm (cdr (assoc 2 (entget src))))
        (if (ed:KS:anon-p nm)
          (progn
            (setq nm (ed:KS:eff src))
            (ed:c1:say (strcat "  → 동적 블록 — 원래 정의 " nm " 로 교체합니다 (지금 동적 상태는 옮겨지지 않음)."))))
        ;; 바꿀 범위: 하나만 / 전부 (기억)
        (initget "O A")
        (setq kw (getkword (strcat "\n바꿀 범위 [하나만(O)/전부(A)] <" (ed:KS:scope-name cfg) ">: ")))
        (if kw
          (progn
            (setq cfg (ed:c1:cfg-set cfg "scope" (if (= kw "A") "all" "one")))
            (ed:c1:cfg-save "ED_KS" cfg)))
        (if (= (ed:c1:cfg-get cfg "scope") "all")
          ;; 전부: 선택한 블록과 같은 이름 블록을 도면 전체에서
          (progn
            (setq e (ed:KS:pick-ins (strcat "[ED_KS] " nm " 으로 바꿀 블록 선택 — 같은 이름 블록을 도면 전체에서 모두 바꿈 (빈 상태 Enter = 이름 입력)")))
            (setq tgt nil)
            (if e
              (setq tgt (ed:KS:same-all e))
              (progn
                (setq pat (getstring T "\n바꿀 블록 이름 (와일드카드 * ? 가능, 도면 전체) <취소>: "))
                (if (/= pat "") (setq tgt (ed:KS:by-name pat)))))
            (setq r (ed:KS:do tgt src nm cfg))
            (setq done (+ done (car r)) skip (+ skip (cdr r)) worked T))
          ;; 하나만: 선택한 블록 하나씩, 선택할 때마다 바로 바꿈
          (progn
            (setq go T)
            (while go
              (setq e (ed:KS:pick-ins (strcat "[ED_KS] " nm " 으로 바꿀 블록 하나 선택 (빈 상태 Enter = 다음 교체 블록)")))
              (if e
                (progn
                  (setq r (ed:KS:do (list e) src nm cfg))
                  (setq done (+ done (car r)) skip (+ skip (cdr r)) worked T))
                (setq go nil))))))
      (worked (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:KS:settings cfg)) (setq run nil)))))
  (if worked (ed:c1:report "ED_KS" done skip 0))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 바꾸기 로드 완료 — 명령: ED_KS")
(princ)
