;;;@ID        ED_KM
;;;@이름      블록 바로 만들기
;;;@분류      Block
;;;@명령      ED_KM
;;;@유형      A
;;;@버전      0.2.7
;;;@기준버전  0.2.6
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   (미시험)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.7 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 대화창 - 명령을 치면 대화창(기준점 10가지 목록·이름 방식·머리말·삽입 레이어 목록·균일 축척)이 먼저 뜨고, 만들기 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (관리자 2026-11-11) / 0.1.4 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.3 기능 이름만 바꿈 - '빠른 블록 만들기' → '블록 바로 만들기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 안내 문구만 바꿈 - 레이어 객체 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 객체로 블록을 바로 만들고 그 자리에 삽입합니다 (원본은 블록으로 바뀜).
;;; 사용법 : ED_KM → 대화창(기준점·이름 방식·머리말·삽입 레이어·균일 축척) → [객체 선택] → 기준점 (K = 원본 유지,
;;;          복사본을 찍은 자리에) → 이름. 만들기 전 빈 Enter = 대화창 다시 (스크립트 실행 중에는 대화창 없이)
;;; 기준점 : 지정(기본) 또는 외곽 사각의 9점 중 하나 자동
;;; 이름   : 자동(머리말+번호, 예 BLK_001) / 직접 입력(공백 가능) / 도면 문자 선택
;;; 순서   : 그리기 순서(앞·뒤)를 블록 안에서도 유지
;;; 제외   : 잠긴 레이어 객체
;;; 기억   : 기준점 방식, 이름 방식·머리말, 삽입 레이어(현재/지정), 균일 축척
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [블록 공통 BK]은 ED_KM·KC·KR·KS·KL·QB가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KM — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [블록 공통 BK] ED_KM·KC·KR·KS·KL·QB 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md (LT 2027 사전 시험 K1~K12)
(defun ed:KM:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:KM:blocks () (vla-get-Blocks (ed:KM:doc)))
(defun ed:KM:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:KM:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
;;; 지금 공간 (모형 / 배치) 객체 모음
(defun ed:KM:space (/ doc)
  (setq doc (ed:KM:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:KM:p3 (p) (vlax-3d-point (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0))))
(defun ed:KM:arr (objs)
  (vlax-make-variant
    (vlax-safearray-fill (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))) objs))
)
;;; 와일드카드 특수 문자 앞에 ` (ssget·wcmatch 에서 이름 그대로 비교)
(defun ed:KM:wc-escape (s / i ch out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)))
  out
)
;;; 블록 정의 정보
(defun ed:KM:xref-p (nm / b)
  (and (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 4 (cdr (assoc 70 b)))))
)
(defun ed:KM:anon-p (nm) (= (substr nm 1 1) "*"))
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:KM:eff (e / o r)
  (setq o (ed:KM:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)
;;; 새 블록 이름 검사 → nil 이면 통과, 문자열이면 안 되는 이유
(defun ed:KM:bad-name (nm)
  (cond ((or (null nm) (= (vl-string-trim " " nm) "")) "이름이 비었습니다.")
        ((ed:KM:anon-p nm) "* 로 시작할 수 없습니다.")
        ((not (snvalid nm)) "쓸 수 없는 글자가 있습니다 (< > / \\ \" : ; ? * | , = `).")
        ((tblsearch "BLOCK" nm) "이미 있는 블록 이름입니다.")
        (T nil))
)
;;; 머리말 + 번호 중 비어 있는 첫 이름 (예: BLK_001)
(defun ed:KM:next-name (pre / i nm)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq nm (strcat pre (substr (itoa (+ 1000 i)) 2)))) (setq i (1+ i)))
  nm
)
;;; 원래이름(n) 중 비어 있는 첫 이름
(defun ed:KM:copy-name (nm / i out)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq out (strcat nm "(" (itoa i) ")"))) (setq i (1+ i)))
  out
)
;;; 새 이름 묻기 (공백 허용). Enter = 기본 이름 dflt (dflt 가 nil 이면 Enter = 취소). 문자 선택(T): 도면 문자 내용
;;;  → 이름 / nil(취소)
(defun ed:KM:ask-name (msg dflt / s nm why e ed stop)
  (while (and (null nm) (null stop))
    (setq s (getstring T (strcat "\n" msg " [문자 선택은 T] <" (if dflt dflt "취소") ">: ")))
    (cond ((and (= s "") (null dflt)) (setq stop T s nil))
          ((= s "") (setq s dflt))
          ((= (strcase s) "T")
            (setq e (entsel "\n이름으로 쓸 문자 선택: "))
            (setq s (if (and e (wcmatch (cdr (assoc 0 (setq ed (entget (car e))))) "TEXT,MTEXT"))
                      (vl-string-trim " " (vla-get-TextString (ed:KM:obj (car e)))) ""))))
    (if (and s (setq why (ed:KM:bad-name s)))
      (ed:c1:say (strcat "  → " why " 다시 입력하세요."))
      (if s (setq nm s))))
  nm
)
;;; 정의 src 를 새 이름 nm 으로 복사 (속성 정의 포함, 기준점·균일 축척 같게) → 새 정의 / nil
(defun ed:KM:copy-def (src nm / sd nd items)
  (if (setq sd (ed:KM:try 'vla-Item (list (ed:KM:blocks) src)))
    (progn
      (vlax-for o sd (setq items (cons o items)))
      (setq nd (vla-Add (ed:KM:blocks) (vla-get-Origin sd) nm))
      (vl-catch-all-apply 'vla-put-BlockScaling (list nd (vla-get-BlockScaling sd)))
      (if items (vla-CopyObjects (ed:KM:doc) (ed:KM:arr (reverse items)) nd))
      nd))
)
;;; 바꿔 끼우기: 삽입들 이름을 nm 으로 → ATTSYNC 로 속성 맞춤 (같은 태그 값 유지, K4 확인)
;;;  ins-list: 도면 객체 이름 목록 → 바꾼 개수
(defun ed:KM:swap (ins-list nm / n o)
  (setq n 0)
  (foreach e ins-list
    (if (and (setq o (ed:KM:obj e)) (ed:KM:try 'vla-put-Name (list o nm))) (setq n (1+ n))))
  (if (and (> n 0) (tblsearch "BLOCK" nm)
           (/= 0 (logand 2 (cdr (assoc 70 (tblsearch "BLOCK" nm))))))
    (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ATTSYNC" "_N" nm))))
  n
)
;;; 블록 하나 고르기 (빈 곳 클릭 = 다시, Enter = nil). 외부참조는 거절
(defun ed:KM:pick-ins (msg / ss e run)
  (setq run T)
  (while run
    (ed:c1:say msg)
    (setq ss (ssget "_:S" '((0 . "INSERT"))))
    (cond ((null ss) (setq run nil e nil))
          ((ed:KM:xref-p (cdr (assoc 2 (entget (ssname ss 0)))))
            (ed:c1:say "  → 외부참조는 선택할 수 없습니다."))
          (T (setq e (ssname ss 0) run nil))))
  e
)
;;; ---------- [블록 공통 BK 끝] ----------

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   base  : 기준점 pick(지정) / 자동 9점 LL LC LR ML MC MR UL UC UR (외곽 사각)
;;;   name  : auto(머리말+번호) / input(직접 입력) / text(도면 문자 선택)
;;;   pre   : 자동 이름 머리말
;;;   lay   : cur(현재 레이어) / set(지정 레이어 laynm)
;;;   unif  : 1 = 균일 축척 블록
(setq ed:KM:*defaults* '(("base" . "pick") ("name" . "auto") ("pre" . "BLK_") ("lay" . "cur") ("laynm" . "0") ("unif" . "1")))
(setq ed:KM:*hl* nil)

(defun ed:KM:hl (lst on) (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4)))))

;;; 그리기 순서 열쇠: 공간의 순서표(ACAD_SORTENTS)에 있으면 그 핸들, 없으면 자기 핸들 (16진수 비교)
;;;  K1-e: 순서표는 블록 정의로 옮겨지지 않으므로, 정의에 넣기 전에 그리기 순서대로 줄 세움
(defun ed:KM:sort-table (e / own xd st out k)
  (setq own (cdr (assoc 330 (entget e))))
  (if (and own (setq xd (cdr (assoc 360 (entget own)))) (setq st (dictsearch xd "ACAD_SORTENTS")))
    (progn
      (while (setq st (member (assoc 331 st) st))
        (setq k (car st) st (cdr st))
        (if (assoc 5 st) (setq out (cons (cons (cdr k) (cdr (assoc 5 st))) out)))
        (setq st (cdr (member (assoc 5 st) st))))))
  out
)
(defun ed:KM:hex< (a b)
  (if (= (strlen a) (strlen b)) (< a b) (< (strlen a) (strlen b)))
)
(defun ed:KM:draw-order (lst / tbl key)
  (setq tbl (if lst (ed:KM:sort-table (car lst))))
  (setq key (mapcar '(lambda (e) (cons (cond ((cdr (assoc e tbl))) ((cdr (assoc 5 (entget e))))) e)) lst))
  (mapcar 'cdr (vl-sort key '(lambda (a b) (ed:KM:hex< (car a) (car b)))))
)

;;; 객체들의 외곽 사각 → (최소 최대) / nil
(defun ed:KM:bbox (lst / lo hi o mn mx a b)
  (foreach e lst
    (if (and (setq o (ed:KM:obj e)) (ed:KM:try 'vla-GetBoundingBox (list o 'mn 'mx)))
      (setq a (vlax-safearray->list mn) b (vlax-safearray->list mx)
            lo (if lo (mapcar 'min lo a) a) hi (if hi (mapcar 'max hi b) b))))
  (if lo (list lo hi))
)
;;; 자동 기준점 (월드 좌표)
(defun ed:KM:auto-base (lst code / bb lo hi x y)
  (if (setq bb (ed:KM:bbox lst))
    (progn
      (setq lo (car bb) hi (cadr bb))
      (setq x (cond ((wcmatch code "?L") (car lo)) ((wcmatch code "?R") (car hi)) (T (/ (+ (car lo) (car hi)) 2.0)))
            y (cond ((wcmatch code "L?") (cadr lo)) ((wcmatch code "U?") (cadr hi)) (T (/ (+ (cadr lo) (cadr hi)) 2.0))))
      (list x y (caddr lo))))
)

;;; 처리: 객체 lst 로 정의 nm 을 만들고 기준점 base(월드)에 삽입, 확인 뒤 원본 지움
;;;   lay: 삽입 레이어 / unif: 균일 축척 / keep: 원본 남기고 at(월드)에 삽입
;;;   → 삽입 객체 이름 / 문자열(실패 이유)
(defun ed:KM:make (lst nm base lay unif keep at / bd ins n o)
  (setq lst (ed:KM:draw-order lst))
  (setq bd (vla-Add (ed:KM:blocks) (ed:KM:p3 base) nm))
  (if unif (vl-catch-all-apply 'vla-put-BlockScaling (list bd 1)))
  (if (not (ed:KM:try 'vla-CopyObjects (list (ed:KM:doc) (ed:KM:arr (mapcar 'ed:KM:obj lst)) bd)))
    (progn (vl-catch-all-apply 'vla-Delete (list bd)) "블록 정의에 객체를 넣지 못했습니다.")
    (progn
      (setq n (vla-get-Count bd)
            ins (vl-catch-all-apply 'vla-InsertBlock
                  (list (ed:KM:space) (ed:KM:p3 (if keep at base)) nm 1.0 1.0 1.0 0.0)))
      (cond
        ((vl-catch-all-error-p ins) "삽입하지 못했습니다 (원본은 그대로).")
        ((/= n (length lst)) (vla-Delete ins) "정의에 들어간 객체 수가 다릅니다 (원본은 그대로).")
        (T
          (if (and lay (tblsearch "LAYER" lay)) (vl-catch-all-apply 'vla-put-Layer (list ins lay)))
          (if (not keep) (foreach e lst (entdel e)))
          (vlax-vla-object->ename ins)))))
)

(defun ed:KM:show (cfg)
  (strcat "기준점 " (if (= (ed:c1:cfg-get cfg "base") "pick") "지정" (strcat "자동 " (ed:c1:cfg-get cfg "base")))
          " / 이름 " (cdr (assoc (ed:c1:cfg-get cfg "name") '(("auto" . "자동") ("input" . "입력") ("text" . "문자"))))
          (if (= (ed:c1:cfg-get cfg "name") "auto") (strcat "(" (ed:c1:cfg-get cfg "pre") "번호)") "")
          " / 레이어 " (if (= (ed:c1:cfg-get cfg "lay") "cur") "현재" (ed:c1:cfg-get cfg "laynm"))
          " / 균일 축척 " (if (= (ed:c1:cfg-get cfg "unif") "1") "켬" "끔"))
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [객체 선택] → 명령창에서 선택 반복, 만들기 전 빈 Enter = 대화창 다시
;;; 기준점 목록 (코드 이름)
(setq ed:KM:*bases*
  '(("pick" "지정 - 명령창에서 점을 찍음 (K = 원본 유지)") ("LL" "자동 - 왼쪽 아래") ("LC" "자동 - 가운데 아래")
    ("LR" "자동 - 오른쪽 아래") ("ML" "자동 - 왼쪽 가운데") ("MC" "자동 - 한가운데") ("MR" "자동 - 오른쪽 가운데")
    ("UL" "자동 - 왼쪽 위") ("UC" "자동 - 가운데 위") ("UR" "자동 - 오른쪽 위")))
(setq ed:KM:*dcl*
  '("ed_km : dialog {"
    "  label = \"블록 바로 만들기 (ED_KM)\";"
    "  : boxed_column { label = \"기준점\";"
    "    : popup_list { key = \"base\"; width = 44; fixed_width = true; }"
    "    : text { label = \"자동은 선택한 객체를 둘러싼 사각형의 점입니다.\"; }"
    "  }"
    "  : boxed_radio_column {"
    "    key = \"name\"; label = \"블록 이름\";"
    "    : radio_button { key = \"auto\"; label = \"자동 - 머리말 + 번호 (예: BLK_001)\"; }"
    "    : radio_button { key = \"input\"; label = \"직접 입력 - 명령창에서 (Enter = 자동 이름)\"; }"
    "    : radio_button { key = \"text\"; label = \"도면 문자 선택 - 명령창에서 T\"; }"
    "  }"
    "  : row { fixed_width = true; alignment = left;"
    "    : edit_box { key = \"pre\"; label = \"자동 이름 머리말\"; edit_width = 12; fixed_width = true; }"
    "  }"
    "  : boxed_column { label = \"삽입 레이어\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 16; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "    }"
    "    : text { label = \"칸이 비면 현재 레이어입니다.\"; }"
    "  }"
    "  : toggle { key = \"unif\"; label = \"균일 축척 블록 (X·Y·Z 축척이 늘 같음)\"; }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"객체 선택\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:KM:*nodlg* 를 켬
(defun ed:KM:no-dlg-p () (or ed:KM:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:KM:lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

(defun ed:KM:dlg-list (v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:KM:*laylist*))))
  (set_tile "layl" "0")
)

(defun ed:KM:dlg-init (cfg / i b x)
  (setq ed:KM:*laylist* (ed:KM:lays))
  (start_list "base") (mapcar 'add_list (mapcar 'cadr ed:KM:*bases*)) (end_list)
  (start_list "layl") (mapcar 'add_list (append '("도면 레이어에서..." "(현재 레이어)") ed:KM:*laylist*)) (end_list)
  (setq i 0 b 0)
  (foreach x ed:KM:*bases* (if (= (car x) (ed:c1:cfg-get cfg "base")) (setq b i)) (setq i (1+ i)))
  (set_tile "base" (itoa b))
  (set_tile "layl" "0")
  (set_tile "name" (if (member (ed:c1:cfg-get cfg "name") '("auto" "input" "text")) (ed:c1:cfg-get cfg "name") "auto"))
  (set_tile "pre" (ed:c1:cfg-get cfg "pre"))
  (set_tile "lay" (if (= (ed:c1:cfg-get cfg "lay") "set") (ed:c1:cfg-get cfg "laynm") ""))
  (set_tile "unif" (if (= (ed:c1:cfg-get cfg "unif") "1") "1" "0"))
  (set_tile "msg" "")
  (action_tile "layl" "(ed:KM:dlg-list $value)")
)

;;; 대화창 칸 → cfg (검사 없이). 레이어 칸이 비면 현재(cur), 아니면 지정(set)
(defun ed:KM:dlg-grab (cfg / v l)
  (setq v (nth (atoi (get_tile "base")) ed:KM:*bases*))
  (if v (setq cfg (ed:c1:cfg-set cfg "base" (car v))))
  (if (member (setq v (get_tile "name")) '("auto" "input" "text")) (setq cfg (ed:c1:cfg-set cfg "name" v)))
  (setq cfg (ed:c1:cfg-set cfg "pre" (vl-string-trim " " (get_tile "pre")))
        l (vl-string-trim " " (get_tile "lay")))
  (setq cfg (if (= l "") (ed:c1:cfg-set cfg "lay" "cur") (ed:c1:cfg-set (ed:c1:cfg-set cfg "lay" "set") "laynm" l)))
  (ed:c1:cfg-set cfg "unif" (if (= (get_tile "unif") "1") "1" "0"))
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:KM:dlg-check (cfg / p)
  (setq p (ed:c1:cfg-get cfg "pre"))
  (cond
    ((or (= p "") (not (snvalid p)) (ed:KM:anon-p p)) "자동 이름 머리말이 비었거나 쓸 수 없는 글자가 있습니다.")
    ((and (= (ed:c1:cfg-get cfg "lay") "set") (not (tblsearch "LAYER" (ed:c1:cfg-get cfg "laynm"))))
      (strcat "레이어 \"" (ed:c1:cfg-get cfg "laynm") "\" 가 도면에 없습니다. 목록에서 고르세요."))
    (T nil))
)

;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:KM:ask (cfg / path id st er)
  (setq path (ed:c1:dcl-write ed:KM:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_km" id))
    (progn
      (ed:KM:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:KM:dlg-grab cfg) er (ed:KM:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_KM] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1) (progn (ed:c1:cfg-save "ED_KM" cfg) cfg))
)

;;; ---------- 명령 ----------
(defun c:ED_KM (/ *error* st cfg c2 run ss lst i e skip base nm keep at r worked done)
  (defun *error* (msg)
    (ed:KM:hl ed:KM:*hl* nil)
    (setq ed:KM:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KM] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_KM" ed:KM:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T skip 0 done 0 worked nil)
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (cond ((ed:KM:no-dlg-p))
        ((setq c2 (ed:KM:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (ed:c1:say (strcat "[ED_KM] 블록 바로 만들기 — " (ed:KM:show cfg)))
    (ed:c1:say (strcat "[ED_KM] 블록으로 만들 객체 선택 (빈 상태 Enter = " (if worked "끝" "대화창") ")"))
    (setq ss (ssget))
    (cond
      (ss
        (setq lst nil i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (if (ed:c1:locked-p e) (setq skip (1+ skip)) (setq lst (cons e lst))))
        (if (null lst)
          (ed:c1:say "  → 잠긴 레이어 객체뿐이라 만들 것이 없습니다.")
          (progn
            (ed:KM:hl lst T)
            (setq ed:KM:*hl* lst keep nil base nil)
            ;; 기준점
            (if (= (ed:c1:cfg-get cfg "base") "pick")
              (progn
                (initget "Keep")
                (setq base (getpoint "\n기준점 지정 [원본 유지(K)]: "))
                (if (= base "Keep")
                  (progn (setq keep T) (setq base (getpoint "\n기준점 지정 (원본 유지): "))))
                (if base (setq base (trans base 1 0))))
              (setq base (ed:KM:auto-base lst (ed:c1:cfg-get cfg "base"))))
            ;; 이름
            (if base
              (setq nm (cond ((= (ed:c1:cfg-get cfg "name") "auto") (ed:KM:next-name (ed:c1:cfg-get cfg "pre")))
                             ((= (ed:c1:cfg-get cfg "name") "text")
                               (ed:KM:ask-name "블록 이름 (T = 문자 선택)" (ed:KM:next-name (ed:c1:cfg-get cfg "pre"))))
                             (T (ed:KM:ask-name "블록 이름" (ed:KM:next-name (ed:c1:cfg-get cfg "pre")))))))
            ;; 원본 유지면 놓을 자리
            (if (and base nm keep)
              (setq at (getpoint (trans base 0 1) "\n복사본 놓을 위치: ") at (if at (trans at 1 0))))
            (ed:KM:hl lst nil)
            (setq ed:KM:*hl* nil)
            (if (and base nm (or (not keep) at))
              (progn
                (setq r (ed:KM:make lst nm base
                                    (if (= (ed:c1:cfg-get cfg "lay") "set") (ed:c1:cfg-get cfg "laynm"))
                                    (= (ed:c1:cfg-get cfg "unif") "1") keep at))
                (if (= (type r) 'STR)
                  (ed:c1:say (strcat "  → " r))
                  (progn
                    (setq done (1+ done) worked T)
                    (ed:c1:say (strcat "  → 블록 " nm " (객체 " (itoa (length lst)) ")"
                                       (if keep " — 원본 유지" ""))))))))))
      ;; 만들기 전 빈 Enter = 대화창 다시 (취소 = 끝), 만든 뒤 = 끝
      (worked (setq run nil))
      ((ed:KM:no-dlg-p) (setq run nil))
      ((setq c2 (ed:KM:ask cfg)) (setq cfg c2))
      (T (setq run nil))))
  (if worked (ed:c1:report "ED_KM" done skip 0))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 바로 만들기 로드 완료 — 명령: ED_KM")
(princ)
