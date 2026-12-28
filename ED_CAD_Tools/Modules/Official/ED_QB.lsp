;;;@ID        ED_QB
;;;@이름      블록 수량 집계
;;;@분류      Block
;;;@명령      ED_QB
;;;@유형      A
;;;@버전      0.2.9
;;;@기준버전  0.2.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.4 @분류만 Quantity → Block 로 바꿈 — 메뉴·사용설명서의 자리와 맞춤 (동작 같음, 관리자 2026-12-05) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 표 문자 높이 한 칸(기본 300) 직접 입력 — 문자 크기(mm)·도면 축척 칸·안내 뺌, 기억한 값은 크기 × 축척으로 옮김 / 표 제목 직접 입력(기본 블록 수량) (관리자 2026-11-18) / 0.2.0 대화창 - 명령을 치면 대화창(집계 범위·블록 안의 블록·외부참조·경계 걸침·표 문자 크기·축척·CSV 저장 위치)이 먼저 뜸. 명령창 범위·설정 메뉴는 없앰, 범위도 기억 (관리자 2026-11-11) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 표 FOM 레이어(7번색)·모든 칸 가운데 맞춤, CSV 저장 위치 설정(도면 폴더/저장 창) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 블록 이름별 개수를 세어 도면 표와 CSV 파일로 냅니다.
;;; 사용법 : ED_QB → 대화창에서 범위(지금 공간 전체·선택·경계 안)·설정 → [집계] → 표 놓을 위치 (Enter = 표 없이)
;;;          스크립트 실행 중에는 대화창 없이 지난 범위로
;;; 셈     : 동적 블록은 원래 이름으로 하나로, 블록 안의 블록은 바깥 개수 × 안쪽 개수(설정), 외부참조 뺌(설정)
;;; CSV    : 도면 폴더에 도면이름_블록수량.csv (엑셀에서 한글이 깨지지 않게 UTF-8 BOM)
;;; 표     : 표(TABLE) 객체, 제목(직접 입력, 기본 블록 수량)·문자 높이(기본 300, 직접 입력)
;;; 기억   : 범위, 블록 안의 블록, 외부참조, 경계 걸침, 표 제목, 문자 높이, CSV 저장 위치
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [블록 공통 BK]은 ED_KM·KC·KR·KS·KL·QB가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QB — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [블록 공통 BK] ED_KM·KC·KR·KS·KL·QB 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md (LT 2027 사전 시험 K1~K12)
(defun ed:QB:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QB:blocks () (vla-get-Blocks (ed:QB:doc)))
(defun ed:QB:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QB:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
;;; 지금 공간 (모형 / 배치) 객체 모음
(defun ed:QB:space (/ doc)
  (setq doc (ed:QB:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:QB:p3 (p) (vlax-3d-point (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0))))
(defun ed:QB:arr (objs)
  (vlax-make-variant
    (vlax-safearray-fill (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))) objs))
)
;;; 와일드카드 특수 문자 앞에 ` (ssget·wcmatch 에서 이름 그대로 비교)
(defun ed:QB:wc-escape (s / i ch out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)))
  out
)
;;; 블록 정의 정보
(defun ed:QB:xref-p (nm / b)
  (and (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 4 (cdr (assoc 70 b)))))
)
(defun ed:QB:anon-p (nm) (= (substr nm 1 1) "*"))
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:QB:eff (e / o r)
  (setq o (ed:QB:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)
;;; 새 블록 이름 검사 → nil 이면 통과, 문자열이면 안 되는 이유
(defun ed:QB:bad-name (nm)
  (cond ((or (null nm) (= (vl-string-trim " " nm) "")) "이름이 비었습니다.")
        ((ed:QB:anon-p nm) "* 로 시작할 수 없습니다.")
        ((not (snvalid nm)) "쓸 수 없는 글자가 있습니다 (< > / \\ \" : ; ? * | , = `).")
        ((tblsearch "BLOCK" nm) "이미 있는 블록 이름입니다.")
        (T nil))
)
;;; 머리말 + 번호 중 비어 있는 첫 이름 (예: BLK_001)
(defun ed:QB:next-name (pre / i nm)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq nm (strcat pre (substr (itoa (+ 1000 i)) 2)))) (setq i (1+ i)))
  nm
)
;;; 원래이름(n) 중 비어 있는 첫 이름
(defun ed:QB:copy-name (nm / i out)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq out (strcat nm "(" (itoa i) ")"))) (setq i (1+ i)))
  out
)
;;; 새 이름 묻기 (공백 허용). Enter = 기본 이름 dflt (dflt 가 nil 이면 Enter = 취소). 문자 선택(T): 도면 문자 내용
;;;  → 이름 / nil(취소)
(defun ed:QB:ask-name (msg dflt / s nm why e ed stop)
  (while (and (null nm) (null stop))
    (setq s (getstring T (strcat "\n" msg " [문자 선택은 T] <" (if dflt dflt "취소") ">: ")))
    (cond ((and (= s "") (null dflt)) (setq stop T s nil))
          ((= s "") (setq s dflt))
          ((= (strcase s) "T")
            (setq e (entsel "\n이름으로 쓸 문자 선택: "))
            (setq s (if (and e (wcmatch (cdr (assoc 0 (setq ed (entget (car e))))) "TEXT,MTEXT"))
                      (vl-string-trim " " (vla-get-TextString (ed:QB:obj (car e)))) ""))))
    (if (and s (setq why (ed:QB:bad-name s)))
      (ed:c1:say (strcat "  → " why " 다시 입력하세요."))
      (if s (setq nm s))))
  nm
)
;;; 정의 src 를 새 이름 nm 으로 복사 (속성 정의 포함, 기준점·균일 축척 같게) → 새 정의 / nil
(defun ed:QB:copy-def (src nm / sd nd items)
  (if (setq sd (ed:QB:try 'vla-Item (list (ed:QB:blocks) src)))
    (progn
      (vlax-for o sd (setq items (cons o items)))
      (setq nd (vla-Add (ed:QB:blocks) (vla-get-Origin sd) nm))
      (vl-catch-all-apply 'vla-put-BlockScaling (list nd (vla-get-BlockScaling sd)))
      (if items (vla-CopyObjects (ed:QB:doc) (ed:QB:arr (reverse items)) nd))
      nd))
)
;;; 바꿔 끼우기: 삽입들 이름을 nm 으로 → ATTSYNC 로 속성 맞춤 (같은 태그 값 유지, K4 확인)
;;;  ins-list: 도면 객체 이름 목록 → 바꾼 개수
(defun ed:QB:swap (ins-list nm / n o)
  (setq n 0)
  (foreach e ins-list
    (if (and (setq o (ed:QB:obj e)) (ed:QB:try 'vla-put-Name (list o nm))) (setq n (1+ n))))
  (if (and (> n 0) (tblsearch "BLOCK" nm)
           (/= 0 (logand 2 (cdr (assoc 70 (tblsearch "BLOCK" nm))))))
    (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ATTSYNC" "_N" nm))))
  n
)
;;; 블록 하나 고르기 (빈 곳 클릭 = 다시, Enter = nil). 외부참조는 거절
(defun ed:QB:pick-ins (msg / ss e run)
  (setq run T)
  (while run
    (ed:c1:say msg)
    (setq ss (ssget "_:S" '((0 . "INSERT"))))
    (cond ((null ss) (setq run nil e nil))
          ((ed:QB:xref-p (cdr (assoc 2 (entget (ssname ss 0)))))
            (ed:c1:say "  → 외부참조는 선택할 수 없습니다."))
          (T (setq e (ssname ss 0) run nil))))
  e
)
;;; ---------- [블록 공통 BK 끝] ----------

;;; 기본 설정 (키 . 문자열 값) — 기억함
;;;   nest  : 1 = 블록 안의 블록도 셈 (바깥 개수 × 안쪽 개수)
;;;   xref  : 1 = 외부참조 빼고 셈
;;;   cross : 1 = 경계에 걸친 블록은 뺌 (경계로 고를 때)
;;;   tht   : 표 문자 높이 (도면에 그려지는 높이, 기본 300, 관리자 2026-11-18)
;;;   th·scl: 옛 기억값 — tht 가 비어 있을 때 한 번 th × scl 로 옮김
;;;   ttl   : 표 제목 (비우면 블록 수량)
;;;   scope : 집계 범위 A = 지금 공간 전체 / P = 선택 / B = 그려진 경계 안 (0.2.0 대화창)
;;;   dir   : CSV 저장 위치 dwg = 도면 폴더 / ask = 저장 창으로 매번 지정 (last = 지난 폴더)
;;; 표는 FOM 레이어(없으면 7번색으로 만듦), 모든 칸 가운데 맞춤 (관리자 결정 2026-11-02)
(setq ed:QB:*defaults* '(("scope" . "A") ("nest" . "1") ("xref" . "1") ("cross" . "1") ("th" . "3") ("scl" . "100") ("tht" . "") ("ttl" . "블록 수량") ("dir" . "dwg") ("last" . "")))
(setq ed:QB:*tbl-layer* "FOM")
(setq ed:QB:*max-depth* 30)

(defun ed:QB:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 집계표에 (이름 . 수) 더하기
(defun ed:QB:add (tbl nm k / c)
  (if (setq c (assoc nm tbl)) (subst (cons nm (+ (cdr c) k)) c tbl) (cons (cons nm k) tbl))
)
;;; 셀 수 있는 삽입인가 (외부참조 설정, 이름 없는 익명 블록은 뺌)
(defun ed:QB:countable (e xref / nm)
  (setq nm (cdr (assoc 2 (entget e))))
  (and (not (and xref (ed:QB:xref-p nm)))
       (not (ed:QB:anon-p (ed:QB:eff e))))
)
;;; 블록 정의 nm 안의 블록 수 (중첩 끝까지, 한 개 삽입당) → ((이름 . 수) …)
(defun ed:QB:inner (nm xref memo path depth / m b x ed tbl r sub)
  (cond
    ((setq m (assoc nm memo)) (list (cdr m) memo))
    ((or (member nm path) (> depth ed:QB:*max-depth*) (null (setq b (tblobjname "BLOCK" nm)))) (list nil memo))
    (T
      (setq x (entnext b))
      (while (and x (/= (cdr (assoc 0 (setq ed (entget x)))) "ENDBLK"))
        (if (and (= (cdr (assoc 0 ed)) "INSERT") (ed:QB:countable x xref))
          (progn
            (setq tbl (ed:QB:add tbl (ed:QB:eff x) 1))
            (setq r (ed:QB:inner (cdr (assoc 2 ed)) xref memo (cons nm path) (1+ depth)) memo (cadr r))
            (foreach sub (car r) (setq tbl (ed:QB:add tbl (car sub) (cdr sub))))))
        (setq x (entnext x)))
      (list tbl (cons (cons nm tbl) memo))))
)
;;; 처리: 삽입 목록 → 이름순 ((이름 . 수) …)
(defun ed:QB:count (lst nest xref / tbl memo r sub)
  (foreach e lst
    (if (ed:QB:countable e xref)
      (progn
        (setq tbl (ed:QB:add tbl (ed:QB:eff e) 1))
        (if nest
          (progn
            (setq r (ed:QB:inner (cdr (assoc 2 (entget e))) xref memo nil 0) memo (cadr r))
            (foreach sub (car r) (setq tbl (ed:QB:add tbl (car sub) (cdr sub)))))))))
  (vl-sort tbl '(lambda (a b) (< (strcase (car a)) (strcase (car b)))))
)
;;; CSV 한 칸 (쉼표·따옴표가 있으면 따옴표로 감쌈)
(defun ed:QB:cell (s / i out ch)
  (if (or (vl-string-search "," s) (vl-string-search "\"" s))
    (progn
      (setq out "\"" i 1)
      (while (<= i (strlen s))
        (setq ch (substr s i 1) i (1+ i) out (strcat out (if (= ch "\"") "\"\"" ch))))
      (strcat out "\""))
    s)
)
;;; 처리: CSV 쓰기 (엑셀 한글용 UTF-8 BOM, K10) → 경로 / nil
(defun ed:QB:csv (path rows / h n)
  (if (setq h (ed:c1:open path "w" "utf8-bom"))
    (progn
      (setq n 0)
      (write-line "블록 이름,수량" h)
      (foreach r rows (write-line (strcat (ed:QB:cell (car r)) "," (itoa (cdr r))) h) (setq n (+ n (cdr r))))
      (write-line (strcat "합계," (itoa n)) h)
      (close h)
      path))
)
;;; 표 레이어 (없으면 7번색으로 만듦)
(defun ed:QB:layer (nm / ly)
  (if (and (not (tblsearch "LAYER" nm)) (setq ly (ed:QB:try 'vla-Add (list (vla-get-Layers (ed:QB:doc)) nm))) (/= ly T))
    (vl-catch-all-apply 'vla-put-Color (list ly 7)))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 저장 경로 → (경로 또는 nil  고친 cfg). dir = ask 면 저장 창 (지난 폴더에서 시작)
(defun ed:QB:csv-dest (cfg / nm p)
  (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) "_블록수량.csv"))
  (if (= (ed:c1:cfg-get cfg "dir") "ask")
    (progn
      (setq p (getfiled "CSV 저장" (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX")) nm) "csv" 1))
      (if p (setq cfg (ed:c1:cfg-set cfg "last" (vl-filename-directory p)))))
    (setq p (strcat (getvar "DWGPREFIX") nm)))
  (list p cfg)
)
(defun ed:QB:csv-path (/ base)
  (setq base (vl-filename-base (getvar "DWGNAME")))
  (strcat (getvar "DWGPREFIX") base "_블록수량.csv")
)
;;; 처리: 표(TABLE) 만들기 at(월드), 문자 높이 h → 표 객체 (K11: 채우는 동안 갱신 멈춤)
(defun ed:QB:table (rows at h ttl / tb i n)
  (setq tb (vla-AddTable (ed:QB:space) (ed:QB:p3 at) (+ 3 (length rows)) 2 (* 2.0 h) (* 12.0 h)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-true))
  (vl-catch-all-apply 'vla-put-Layer (list tb (ed:QB:layer ed:QB:*tbl-layer*)))
  (vla-SetColumnWidth tb 0 (* 20.0 h))
  (vla-SetColumnWidth tb 1 (* 8.0 h))
  (vla-SetText tb 0 0 ttl)
  (vla-SetText tb 1 0 "블록 이름")
  (vla-SetText tb 1 1 "수량")
  (setq i 2 n 0)
  (foreach r rows
    (vla-SetText tb i 0 (car r))
    (vla-SetText tb i 1 (itoa (cdr r)))
    (setq i (1+ i) n (+ n (cdr r))))
  (vla-SetText tb i 0 "합계")
  (vla-SetText tb i 1 (itoa n))
  (setq i 0)
  (while (< i (+ 3 (length rows)))
    (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i 0 h))
    (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i 1 h))
    (vl-catch-all-apply 'vla-SetCellAlignment (list tb i 0 5))
    (vl-catch-all-apply 'vla-SetCellAlignment (list tb i 1 5))
    (setq i (1+ i)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-false))
  tb
)
;;; 경계(닫힌 경량 폴리선) 꼭짓점 (월드 → UCS, ssget 다각형용)
(defun ed:QB:poly-pts (e / out)
  (foreach p (entget e) (if (= (car p) 10) (setq out (cons (trans (list (cadr p) (caddr p)) e 1) out))))
  (reverse out)
)

(defun ed:QB:show (cfg)
  (strcat "블록 안의 블록 " (if (= (ed:c1:cfg-get cfg "nest") "1") "셈" "안 셈")
          " / 외부참조 " (if (= (ed:c1:cfg-get cfg "xref") "1") "뺌" "셈")
          " / 경계 걸침 " (if (= (ed:c1:cfg-get cfg "cross") "1") "뺌" "셈")
          " / 표 제목 " (ed:QB:title cfg) " / 문자 높이 " (ed:c1:cfg-get cfg "tht")
          " / CSV " (if (= (ed:c1:cfg-get cfg "dir") "ask") "저장 창으로 폴더 지정" "도면 폴더"))
)
;;; ---------- 대화창 (0.2.0 — 명령창 범위·설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [집계] → 범위에 따라 선택·경계 → CSV → 표 놓을 위치
(setq ed:QB:*dcl*
  '("ed_qb : dialog {"
    "  label = \"블록 수량 집계 (ED_QB)\";"
    "  : boxed_radio_column {"
    "    key = \"scope\"; label = \"집계 범위\";"
    "    : radio_button { key = \"sa\"; label = \"지금 공간 전체\"; }"
    "    : radio_button { key = \"sp\"; label = \"선택한 블록 - 집계 뒤 도면에서 선택\"; }"
    "    : radio_button { key = \"sb\"; label = \"그려진 경계 안 - 닫힌 폴리선 경계를 선택\"; }"
    "  }"
    "  : boxed_column { label = \"셈\";"
    "    : toggle { key = \"nest\"; label = \"블록 안의 블록도 셈 (바깥 개수 × 안쪽 개수)\"; }"
    "    : toggle { key = \"xref\"; label = \"외부참조는 뺌\"; }"
    "    : toggle { key = \"cross\"; label = \"경계에 걸친 블록은 뺌 (경계 안 범위일 때)\"; }"
    "  }"
    "  : boxed_column { label = \"표 (집계 뒤 놓을 위치 지정, Enter = 표 없이)\";"
    "    : edit_box { key = \"ttl\"; label = \"표 제목\"; edit_width = 24; fixed_width = true; }"
    "    : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
    "  }"
    "  : boxed_radio_row {"
    "    key = \"dir\"; label = \"CSV 저장 위치\";"
    "    : radio_button { key = \"dwg\"; label = \"도면 폴더 (도면이름_블록수량.csv)\"; }"
    "    : radio_button { key = \"ask\"; label = \"저장 창으로 지정\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"집계\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:QB:*nodlg* 를 켬
(defun ed:QB:no-dlg-p () (or ed:QB:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 숫자 → 설정용 문자열 (소수 끝 0 제거)
(defun ed:QB:str (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

(defun ed:QB:dlg-sync () (mode_tile "cross" (if (= (get_tile "scope") "sb") 0 1)))

(defun ed:QB:dlg-init (cfg / k)
  (set_tile "scope" (strcat "s" (strcase (ed:c1:cfg-get cfg "scope") T)))
  (foreach k '("nest" "xref" "cross") (set_tile k (if (= (ed:c1:cfg-get cfg k) "1") "1" "0")))
  (foreach k '("tht" "ttl") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "dir" (if (= (ed:c1:cfg-get cfg "dir") "ask") "ask" "dwg"))
  (set_tile "msg" "")
  (ed:QB:dlg-sync)
  (action_tile "scope" "(ed:QB:dlg-sync)")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:QB:dlg-grab (cfg / v k)
  (if (member (setq v (get_tile "scope")) '("sa" "sp" "sb")) (setq cfg (ed:c1:cfg-set cfg "scope" (strcase (substr v 2)))))
  (foreach k '("nest" "xref" "cross") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  (foreach k '("tht" "ttl") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (if (member (setq v (get_tile "dir")) '("dwg" "ask")) (setq cfg (ed:c1:cfg-set cfg "dir" v)))
  cfg
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:QB:dlg-check (cfg / v)
  (cond
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "tht") 2)) (> v 0.0))) "문자 높이는 0보다 큰 숫자로 넣으세요.")
    (T nil))
)

;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:QB:ask (cfg / path id st er)
  (setq path (ed:c1:dcl-write ed:QB:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_qb" id))
    (progn
      (ed:QB:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:QB:dlg-grab cfg) er (ed:QB:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_QB] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (setq cfg (ed:c1:cfg-set cfg "tht" (ed:QB:str (ed:QB:num cfg "tht" 300.0))))
      (ed:c1:cfg-save "ED_QB" cfg)
      cfg))
)

;;; 설정 불러오기 — 문자 높이(tht)가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
(defun ed:QB:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_QB" ed:QB:*defaults*))
  (if (not (distof (ed:c1:cfg-get cfg "tht") 2))
    (setq cfg (ed:c1:cfg-set cfg "tht" (ed:QB:str (* (ed:QB:num cfg "th" 3.0) (ed:QB:num cfg "scl" 100.0))))))
  cfg
)
;;; 표 제목 (비우면 블록 수량)
(defun ed:QB:title (cfg / s)
  (setq s (vl-string-trim " " (cond ((ed:c1:cfg-get cfg "ttl")) (""))))
  (if (= s "") "블록 수량" s)
)

;;; ---------- 명령 ----------
(defun c:ED_QB (/ *error* st cfg c2 run kw ss bd pts lst i rows at path r cp)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QB] 오류: " msg)))
    (princ))
  (setq cfg (ed:QB:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (setq run T)
  (cond ((ed:QB:no-dlg-p))
        ((setq c2 (ed:QB:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (if run (ed:c1:say (strcat "[ED_QB] 블록 수량 집계 — " (ed:QB:show cfg))))
  (setq kw (ed:c1:cfg-get cfg "scope"))
  (cond
    ((not run) nil)
    ((= kw "P") (ed:c1:say "집계할 블록 선택") (setq ss (ssget '((0 . "INSERT")))))
    ((= kw "B")
      (setq bd (entsel "\n닫힌 폴리선 경계 선택: "))
      (if (and bd (= (cdr (assoc 0 (entget (car bd)))) "LWPOLYLINE"))
        (setq pts (ed:QB:poly-pts (car bd))
              ss (ssget (if (= (ed:c1:cfg-get cfg "cross") "1") "_WP" "_CP") pts '((0 . "INSERT"))))
        (ed:c1:say "  → 경량 폴리선 경계만 쓸 수 있습니다.")))
    (T (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 410 (getvar "CTAB")))))))
  (if ss
    (progn
      (setq i 0)
      (repeat (sslength ss) (setq lst (cons (ssname ss i) lst) i (1+ i)))
      (setq rows (ed:QB:count lst (= (ed:c1:cfg-get cfg "nest") "1") (= (ed:c1:cfg-get cfg "xref") "1")))
      (if (null rows)
        (ed:c1:say "  → 셀 블록이 없습니다.")
        (progn
          (foreach r rows (ed:c1:say (strcat "  " (car r) " : " (itoa (cdr r)))))
          (setq cp (ed:QB:csv-dest cfg))
          (if (/= (cadr cp) cfg) (ed:c1:cfg-save "ED_QB" (setq cfg (cadr cp))))
          (setq path (if (car cp) (ed:QB:csv (car cp) rows)))
          (ed:c1:say (cond (path (strcat "[ED_QB] CSV 저장: " path))
                           ((null (car cp)) "[ED_QB] CSV 저장 안 함 (저장 창 취소)")
                           (T "[ED_QB] CSV를 저장하지 못했습니다 (폴더 쓰기 권한·엑셀에서 열려 있는지 확인).")))
          (setq at (getpoint "\n표 놓을 위치 (Enter = 표 없이 끝): "))
          (if at
            (ed:QB:table rows (trans at 1 0) (ed:QB:num cfg "tht" 300.0) (ed:QB:title cfg)))
          (ed:c1:say (strcat "[ED_QB] 블록 " (itoa (length rows)) "종류, 합계 " (itoa (apply '+ (mapcar 'cdr rows))) "개")))))
    (if run (ed:c1:say "  → 선택한 블록이 없습니다.")))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 수량 집계 로드 완료 — 명령: ED_QB")
(princ)
