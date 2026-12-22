;;;@ID        ED_KN
;;;@이름      블록 안 객체 꺼내 복사
;;;@분류      Block
;;;@명령      ED_KN
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 기능 이름만 바꿈 - '블록·외부참조 내부 객체 복사' → '블록 안 객체 꺼내 복사' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 블록이나 외부참조 안의 객체를 지금 공간에 복사합니다 (블록은 그대로).
;;; 사용법 : ED_KN → 블록 안 객체 찍기 (연속, Enter = 끝). S = 설정, M = 복사 뒤 이동(이번만)
;;; 안쪽 블록 : 객체 하나(기본) / 바깥 블록 바로 안의 블록 자체. 치수 안을 찍으면 치수 자체, 속성은 일반 문자로
;;; 레이어 : 현재(기본) / 원래 — 외부참조 레이어는 "도면|" 을 뗀 이름으로 만듦
;;; 비균일 축척 블록 : 선·곧은 폴리선·점만 복사, 곡선·문자는 안내
;;; 기억   : 연속, 안쪽 블록, 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [블록 공통 BK]은 ED_KM·KC·KR·KS·KL·QB·KB·KA·KX·KN, [블록 변환 공통 BX]는 ED_KB·KA·KX·KN이
;;; 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KN — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [블록 공통 BK] ED_KM·KC·KR·KS·KL·QB 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md (LT 2027 사전 시험 K1~K12)
(defun ed:KN:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:KN:blocks () (vla-get-Blocks (ed:KN:doc)))
(defun ed:KN:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:KN:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
;;; 지금 공간 (모형 / 배치) 객체 모음
(defun ed:KN:space (/ doc)
  (setq doc (ed:KN:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:KN:p3 (p) (vlax-3d-point (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0))))
(defun ed:KN:arr (objs)
  (vlax-make-variant
    (vlax-safearray-fill (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))) objs))
)
;;; 와일드카드 특수 문자 앞에 ` (ssget·wcmatch 에서 이름 그대로 비교)
(defun ed:KN:wc-escape (s / i ch out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)))
  out
)
;;; 블록 정의 정보
(defun ed:KN:xref-p (nm / b)
  (and (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 4 (cdr (assoc 70 b)))))
)
(defun ed:KN:anon-p (nm) (= (substr nm 1 1) "*"))
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:KN:eff (e / o r)
  (setq o (ed:KN:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)
;;; 새 블록 이름 검사 → nil 이면 통과, 문자열이면 안 되는 이유
(defun ed:KN:bad-name (nm)
  (cond ((or (null nm) (= (vl-string-trim " " nm) "")) "이름이 비었습니다.")
        ((ed:KN:anon-p nm) "* 로 시작할 수 없습니다.")
        ((not (snvalid nm)) "쓸 수 없는 글자가 있습니다 (< > / \\ \" : ; ? * | , = `).")
        ((tblsearch "BLOCK" nm) "이미 있는 블록 이름입니다.")
        (T nil))
)
;;; 머리말 + 번호 중 비어 있는 첫 이름 (예: BLK_001)
(defun ed:KN:next-name (pre / i nm)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq nm (strcat pre (substr (itoa (+ 1000 i)) 2)))) (setq i (1+ i)))
  nm
)
;;; 원래이름(n) 중 비어 있는 첫 이름
(defun ed:KN:copy-name (nm / i out)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq out (strcat nm "(" (itoa i) ")"))) (setq i (1+ i)))
  out
)
;;; 새 이름 묻기 (공백 허용). Enter = 기본 이름 dflt (dflt 가 nil 이면 Enter = 취소). 문자 선택(T): 도면 문자 내용
;;;  → 이름 / nil(취소)
(defun ed:KN:ask-name (msg dflt / s nm why e ed stop)
  (while (and (null nm) (null stop))
    (setq s (getstring T (strcat "\n" msg " [문자 선택은 T] <" (if dflt dflt "취소") ">: ")))
    (cond ((and (= s "") (null dflt)) (setq stop T s nil))
          ((= s "") (setq s dflt))
          ((= (strcase s) "T")
            (setq e (entsel "\n이름으로 쓸 문자 선택: "))
            (setq s (if (and e (wcmatch (cdr (assoc 0 (setq ed (entget (car e))))) "TEXT,MTEXT"))
                      (vl-string-trim " " (vla-get-TextString (ed:KN:obj (car e)))) ""))))
    (if (and s (setq why (ed:KN:bad-name s)))
      (ed:c1:say (strcat "  → " why " 다시 입력하세요."))
      (if s (setq nm s))))
  nm
)
;;; 정의 src 를 새 이름 nm 으로 복사 (속성 정의 포함, 기준점·균일 축척 같게) → 새 정의 / nil
(defun ed:KN:copy-def (src nm / sd nd items)
  (if (setq sd (ed:KN:try 'vla-Item (list (ed:KN:blocks) src)))
    (progn
      (vlax-for o sd (setq items (cons o items)))
      (setq nd (vla-Add (ed:KN:blocks) (vla-get-Origin sd) nm))
      (vl-catch-all-apply 'vla-put-BlockScaling (list nd (vla-get-BlockScaling sd)))
      (if items (vla-CopyObjects (ed:KN:doc) (ed:KN:arr (reverse items)) nd))
      nd))
)
;;; 바꿔 끼우기: 삽입들 이름을 nm 으로 → ATTSYNC 로 속성 맞춤 (같은 태그 값 유지, K4 확인)
;;;  ins-list: 도면 객체 이름 목록 → 바꾼 개수
(defun ed:KN:swap (ins-list nm / n o)
  (setq n 0)
  (foreach e ins-list
    (if (and (setq o (ed:KN:obj e)) (ed:KN:try 'vla-put-Name (list o nm))) (setq n (1+ n))))
  (if (and (> n 0) (tblsearch "BLOCK" nm)
           (/= 0 (logand 2 (cdr (assoc 70 (tblsearch "BLOCK" nm))))))
    (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ATTSYNC" "_N" nm))))
  n
)
;;; 블록 하나 고르기 (빈 곳 클릭 = 다시, Enter = nil). 외부참조는 거절
(defun ed:KN:pick-ins (msg / ss e run)
  (setq run T)
  (while run
    (ed:c1:say msg)
    (setq ss (ssget "_:S" '((0 . "INSERT"))))
    (cond ((null ss) (setq run nil e nil))
          ((ed:KN:xref-p (cdr (assoc 2 (entget (ssname ss 0)))))
            (ed:c1:say "  → 외부참조는 선택할 수 없습니다."))
          (T (setq e (ssname ss 0) run nil))))
  e
)
;;; ---------- [블록 공통 BK 끝] ----------

;;; ---------- [블록 변환 공통 BX] ED_KB·KA·KX·KN 같은 코드 (고칠 때 함께) ----------
;;; 행렬 = 4×4 목록(행 단위, 이동은 4번째 열) — nentselp 가 주는 것과 같은 꼴, vlax-tmatrix 에 그대로 (사전 시험 K6)
(defun ed:KN:m-pt (m p / x y z)
  (setq x (float (car p)) y (float (cadr p)) z (if (caddr p) (float (caddr p)) 0.0))
  (mapcar '(lambda (r) (+ (* (car r) x) (* (cadr r) y) (* (caddr r) z) (cadddr r))) (list (car m) (cadr m) (caddr m)))
)
;;; 방향(이동 없이)
(defun ed:KN:m-vec (m v / x y z)
  (setq x (float (car v)) y (float (cadr v)) z (if (caddr v) (float (caddr v)) 0.0))
  (mapcar '(lambda (r) (+ (* (car r) x) (* (cadr r) y) (* (caddr r) z))) (list (car m) (cadr m) (caddr m)))
)
;;; a × b (b 를 먼저 적용)
(defun ed:KN:m-mul (a b)
  (mapcar '(lambda (row)
             (apply 'mapcar (cons '(lambda (c1 c2 c3 c4)
                                     (+ (* (car row) c1) (* (cadr row) c2) (* (caddr row) c3) (* (cadddr row) c4)))
                                  b)))
          a)
)
;;; 역행렬 (아핀 변환) → 행렬 / nil(뒤집을 수 없음)
(defun ed:KN:m-inv (m / a b c d e f g h i det r1 r2 r3 tv)
  (setq a (car (car m)) b (cadr (car m)) c (caddr (car m))
        d (car (cadr m)) e (cadr (cadr m)) f (caddr (cadr m))
        g (car (caddr m)) h (cadr (caddr m)) i (caddr (caddr m)))
  (setq det (+ (* a (- (* e i) (* f h))) (- (* b (- (* d i) (* f g)))) (* c (- (* d h) (* e g)))))
  (if (> (abs det) 1e-15)
    (progn
      (setq r1 (mapcar '(lambda (x) (/ x det)) (list (- (* e i) (* f h)) (- (* c h) (* b i)) (- (* b f) (* c e))))
            r2 (mapcar '(lambda (x) (/ x det)) (list (- (* f g) (* d i)) (- (* a i) (* c g)) (- (* c d) (* a f))))
            r3 (mapcar '(lambda (x) (/ x det)) (list (- (* d h) (* e g)) (- (* b g) (* a h)) (- (* a e) (* b d)))))
      (setq tv (list (cadddr (car m)) (cadddr (cadr m)) (cadddr (caddr m))))
      (list (append r1 (list (- (apply '+ (mapcar '* r1 tv)))))
            (append r2 (list (- (apply '+ (mapcar '* r2 tv)))))
            (append r3 (list (- (apply '+ (mapcar '* r3 tv)))))
            '(0.0 0.0 0.0 1.0))))
)
;;; 삽입(도면 객체 이름)의 행렬: 블록 좌표 → 삽입이 놓인 공간(또는 바깥 정의) 좌표
;;;  돌출 방향이 Z 가 아니면 nil (3D 로 기울어 놓인 삽입은 다루지 않음)
(defun ed:KN:ins-mtx (e / ed n bh bp ip r sx sy sz c s)
  (setq ed (entget e) n (cdr (assoc 210 ed)))
  (if (or (null n) (equal n '(0.0 0.0 1.0) 1e-9))
    (progn
      (setq bh (tblobjname "BLOCK" (cdr (assoc 2 ed)))
            bp (if bh (cdr (assoc 10 (entget bh))) '(0.0 0.0 0.0))
            ip (cdr (assoc 10 ed)) r (cond ((cdr (assoc 50 ed))) (0.0))
            sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0)) sz (cond ((cdr (assoc 43 ed))) (1.0))
            c (cos r) s (sin r))
      (list (list (* sx c) (- (* sy s)) 0.0 (- (car ip) (- (* sx c (car bp)) (* sy s (cadr bp)))))
            (list (* sx s) (* sy c) 0.0 (- (cadr ip) (+ (* sx s (car bp)) (* sy c (cadr bp)))))
            (list 0.0 0.0 sz (- (caddr ip) (* sz (caddr bp))))
            '(0.0 0.0 0.0 1.0))))
)
;;; 평면(XY)에서 닮은꼴(균일 축척·회전·미러)인가 — 아니면 TransformBy 가 거부함 (K6)
(defun ed:KN:m-sim-p (m / a b c d k1 k2)
  (setq a (car (car m)) b (cadr (car m)) c (car (cadr m)) d (cadr (cadr m))
        k1 (sqrt (+ (* a a) (* c c))) k2 (sqrt (+ (* b b) (* d d))))
  (and (> k1 1e-12) (equal k1 k2 (* k1 1e-9)) (equal (+ (* a b) (* c d)) 0.0 (* k1 k1 1e-9))
       (equal (caddr (car m)) 0.0 1e-12) (equal (caddr (cadr m)) 0.0 1e-12)
       (equal (car (caddr m)) 0.0 1e-12) (equal (cadr (caddr m)) 0.0 1e-12))
)
;;; TransformBy 에 넘길 행렬: Z 축척을 XY 축척과 같게 (평면 객체는 Z 축척과 상관없음)
(defun ed:KN:m-tb (m / k)
  (setq k (sqrt (+ (expt (car (car m)) 2) (expt (car (cadr m)) 2))))
  (list (car m) (cadr m) (list 0.0 0.0 k (cadddr (caddr m))) (cadddr m))
)
;;; 다른 곳에 entmake 하려고 소유·핸들·공간 정보를 뺌. lay 가 있으면 레이어를 바꿈
(defun ed:KN:strip (ed lay / out)
  (setq out (vl-remove-if '(lambda (x) (member (car x) '(-1 330 5 102 360 67 410))) ed))
  (if lay (setq out (subst (cons 8 lay) (assoc 8 out) out)))
  (if (= (getvar "CVPORT") 1) (setq out (append out (list '(67 . 1) (cons 410 (getvar "CTAB"))))))
  out
)
;;; 외부참조 레이어 이름 "도면|레이어" → "레이어"
(defun ed:KN:xlay (nm / i)
  (if (setq i (vl-string-search "|" nm)) (substr nm (+ i 2)) nm)
)
(defun ed:KN:straight-p (ed) (not (vl-some '(lambda (x) (and (= (car x) 42) (/= (cdr x) 0.0))) ed)))
;;; 좌표를 직접 바꿈 (선·점·곧은 폴리선) → e / nil
(defun ed:KN:map-pts (e m / ed tp z q)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (if (= tp "LWPOLYLINE")
    (progn
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)) q (ed:KN:m-pt m (list 0.0 0.0 z)))
      (setq ed (mapcar '(lambda (x) (if (= (car x) 10)
                                      (list 10 (car (ed:KN:m-pt m (list (cadr x) (caddr x) z))) (cadr (ed:KN:m-pt m (list (cadr x) (caddr x) z))))
                                      x))
                       ed))
      (if (assoc 38 ed) (setq ed (subst (cons 38 (caddr q)) (assoc 38 ed) ed))))
    (setq ed (mapcar '(lambda (x) (if (member (car x) '(10 11)) (cons (car x) (ed:KN:m-pt m (cdr x))) x)) ed)))
  (if (entmod ed) e (progn (entdel e) nil))
)
;;; 객체 src 를 owner(블록 정의·공간 VLA)에 복사하고 행렬 m 적용 → 새 객체 이름 / nil(못 함)
;;;  xr  : src 가 외부참조 안 객체면 T — CopyObjects 가 안 되므로 지금 공간에 entmakex (K7)
;;;  lay : 새 객체 레이어 (nil = 그대로)
;;;  닮은꼴이 아니면(비균일 축척) 선·점·곧은 폴리선만 좌표로 만들고 나머지는 nil (K6)
(defun ed:KN:xcopy (src owner m xr lay / ed tp sim ne r)
  (setq ed (entget src) tp (cdr (assoc 0 ed)) sim (ed:KN:m-sim-p m))
  (if (or sim (member tp '("LINE" "POINT")) (and (= tp "LWPOLYLINE") (ed:KN:straight-p ed)))
    (progn
      (if xr
        (progn
          (setq ne (vl-catch-all-apply 'entmakex (list (ed:KN:strip ed lay))))
          (if (vl-catch-all-error-p ne) (setq ne nil)))
        (progn
          (setq r (vl-catch-all-apply 'vla-CopyObjects (list (ed:KN:doc) (ed:KN:arr (list (ed:KN:obj src))) owner)))
          (setq ne (if (vl-catch-all-error-p r) nil
                     (vlax-vla-object->ename (car (vlax-safearray->list (vlax-variant-value r))))))
          (if (and ne lay) (vl-catch-all-apply 'vla-put-Layer (list (ed:KN:obj ne) lay)))))
      (cond ((null ne) nil)
            ((not sim) (ed:KN:map-pts ne m))
            ((ed:KN:try 'vla-TransformBy (list (ed:KN:obj ne) (vlax-tmatrix (ed:KN:m-tb m)))) ne)
            (T (entdel ne) nil))))
)
;;; 객체가 들어 있는 정의(또는 공간)의 이름
(defun ed:KN:owner-name (e / br)
  (if (setq br (cdr (assoc 330 (entget e)))) (cdr (assoc 2 (entget br))))
)
;;; nentselp 결과 해석 → (객체 행렬 바깥삽입 외부참조?) / 문자열(안 되는 이유)
;;;  inner : "obj" = 집은 객체 하나 / "block" = 바깥 블록 바로 안의 블록 자체 (외부참조에서는 obj)
;;;  치수 안 객체를 집으면 치수 자체. 속성(ATTRIB)은 (속성 행렬 nil nil)
(defun ed:KN:resolve (ns inner / e m par outer xr dim k)
  (setq e (car ns) m (if (= (length (caddr ns)) 4) (caddr ns)) par (cadddr ns) outer (last par))
  (if (null m) (setq m '((1.0 0.0 0.0 0.0) (0.0 1.0 0.0 0.0) (0.0 0.0 1.0 0.0) (0.0 0.0 0.0 1.0))))
  (cond
    ((= (cdr (assoc 0 (entget e))) "ATTRIB") (list e m nil nil))
    ((or (null outer) (/= (cdr (assoc 0 (entget outer))) "INSERT")) "블록·외부참조 안의 객체가 아닙니다.")
    (T
      (foreach p par
        (if (and (= (cdr (assoc 0 (entget p))) "INSERT") (ed:KN:xref-p (cdr (assoc 2 (entget p))))) (setq xr T))
        (if (and (null dim) (= (cdr (assoc 0 (entget p))) "DIMENSION")) (setq dim p)))
      (if dim (setq e dim))
      (if (and (= inner "block") (not xr) (>= (length par) 2))
        (progn
          (setq k (nth (- (length par) 2) par))
          (if (setq m (ed:KN:ins-mtx outer)) (setq e k))))
      (if m (list e m outer xr) "3D 로 기울어 놓인 블록은 다루지 않습니다.")))
)
;;; 블록 이름(대문자) → ((놓인 정의·공간 VLA . 삽입 이름) ...) 색인. 외부참조 정의 안은 뺌
(defun ed:KN:ins-index (/ idx k)
  (vlax-for b (ed:KN:blocks)
    (if (= (vla-get-IsXRef b) :vlax-false)
      (vlax-for o b
        (if (= (vla-get-ObjectName o) "AcDbBlockReference")
          (progn
            (setq k (strcase (vla-get-Name o)))
            (setq idx (if (assoc k idx)
                        (subst (cons k (cons (cons b (vlax-vla-object->ename o)) (cdr (assoc k idx)))) (assoc k idx) idx)
                        (cons (list k (cons b (vlax-vla-object->ename o))) idx))))))))
  idx
)
;;; 블록 nm 이 놓인 모든 자리를 공간(배치)까지 거슬러 올라가 행렬을 곱함 → ((공간 VLA . 행렬) ...)
(defun ed:KN:paths (idx nm depth / out m)
  (if (< depth 16)
    (foreach x (cdr (assoc (strcase nm) idx))
      (if (setq m (ed:KN:ins-mtx (cdr x)))
        (if (= (vla-get-IsLayout (car x)) :vlax-true)
          (setq out (cons (cons (car x) m) out))
          (foreach p (ed:KN:paths idx (vla-get-Name (car x)) (1+ depth))
            (setq out (cons (cons (car p) (ed:KN:m-mul (cdr p) m)) out)))))))
  out
)
;;; 정의 a 안에 (중첩 끝까지) 블록 b 가 들어 있거나 a = b 인가 — 자기 자신을 품는 블록 방지
(defun ed:KN:uses-p (a b depth / hit)
  (cond ((= (strcase a) (strcase b)) T)
        ((or (>= depth 16) (null (tblsearch "BLOCK" a))) nil)
        (T
          (vlax-for o (vla-Item (ed:KN:blocks) a)
            (if (and (null hit) (= (vla-get-ObjectName o) "AcDbBlockReference"))
              (setq hit (ed:KN:uses-p (vla-get-Name o) b (1+ depth)))))
          hit))
)
;;; 동적 블록인가
(defun ed:KN:dyn-p (e / r)
  (setq r (vl-catch-all-apply 'vla-get-IsDynamicBlock (list (ed:KN:obj e))))
  (or (ed:KN:anon-p (cdr (assoc 2 (entget e)))) (and (not (vl-catch-all-error-p r)) (= r :vlax-true)))
)
;;; ---------- [블록 변환 공통 BX 끝] ----------

;;; 기본 설정 (키 . 문자열 값) — 기억함
;;;   repeat : on(연속 복사, Enter·ESC로 끝) / off(하나만)
;;;   inner  : obj(안쪽 블록 안 객체 하나) / block(바깥 블록 바로 안의 블록 자체)
;;;   layer  : cur(현재 레이어) / orig(원래 레이어 — 외부참조 레이어는 '도면|' 을 뗀 이름으로 만듦)
(setq ed:KN:*defaults* '(("repeat" . "on") ("inner" . "obj") ("layer" . "cur")))

(defun ed:KN:show (cfg mv)
  (strcat "연속 " (if (= (ed:c1:cfg-get cfg "repeat") "on") "켬" "끔")
          " / 안쪽 블록 " (if (= (ed:c1:cfg-get cfg "inner") "block") "블록 자체" "객체 하나")
          " / 레이어 " (if (= (ed:c1:cfg-get cfg "layer") "orig") "원래" "현재")
          " / 복사 뒤 이동 " (if mv "켬(이번만)" "끔"))
)

;;; 속성 → 일반 문자 (지금 공간, 행렬 m 적용) → 새 객체 이름 / nil
(defun ed:KN:att->text (ed m lay / keep ne)
  (setq keep (vl-remove-if-not '(lambda (x) (member (car x) '(1 6 7 8 10 11 39 40 41 50 51 62 71 72 370 420))) ed))
  (if (assoc 74 ed) (setq keep (append keep (list (cons 73 (cdr (assoc 74 ed)))))))
  (setq keep (cons '(0 . "TEXT") (ed:KN:strip keep lay)))
  (setq ne (entmakex keep))
  (if (and ne (not (equal m '((1.0 0.0 0.0 0.0) (0.0 1.0 0.0 0.0) (0.0 0.0 1.0 0.0) (0.0 0.0 0.0 1.0)) 1e-12)))
    (if (not (and (ed:KN:m-sim-p m) (ed:KN:try 'vla-TransformBy (list (ed:KN:obj ne) (vlax-tmatrix (ed:KN:m-tb m))))))
      (progn (entdel ne) (setq ne nil))))
  ne
)
;;; 처리: nentselp 결과 ns 의 객체를 지금 공간에 복사 → 새 객체 이름 / 문자열(안 되는 이유)
;;;  inner: "obj" / "block",  lay-mode: "cur" / "orig"
(defun ed:KN:copy (ns inner lay-mode / r e ed xr lay ne)
  (setq r (ed:KN:resolve ns inner))
  (if (= (type r) 'STR)
    r
    (progn
      (setq e (car r) ed (entget e) xr (cadddr r)
            lay (cond ((= lay-mode "cur") (getvar "CLAYER"))
                      (xr (ed:KN:xlay (cdr (assoc 8 ed))))
                      (T nil)))
      (setq ne (if (= (cdr (assoc 0 ed)) "ATTRIB")
                 (ed:KN:att->text ed (cadr r) lay)
                 (ed:KN:xcopy e (ed:KN:space) (cadr r) xr lay)))
      (cond (ne ne)
            ((ed:KN:m-sim-p (cadr r)) "이 객체는 복사하지 못했습니다.")
            (T "비균일 축척 블록에서는 선·곧은 폴리선·점만 복사됩니다."))))
)

(defun ed:KN:settings (cfg / kw)
  (while (progn
           (ed:c1:say (strcat "[ED_KN] " (ed:KN:show cfg nil)))
           (initget "R I L X")
           (setq kw (getkword "\n설정 [연속(R)/안쪽 블록(I)/레이어(L)/끝(X)] <끝>: "))
           (and kw (/= kw "X")))
    (cond ((= kw "R") (setq cfg (ed:c1:cfg-set cfg "repeat" (if (= (ed:c1:cfg-get cfg "repeat") "on") "off" "on"))))
          ((= kw "I") (setq cfg (ed:c1:cfg-set cfg "inner" (if (= (ed:c1:cfg-get cfg "inner") "block") "obj" "block"))))
          (T (setq cfg (ed:c1:cfg-set cfg "layer" (if (= (ed:c1:cfg-get cfg "layer") "orig") "cur" "orig"))))))
  (ed:c1:cfg-save "ED_KN" cfg)
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_KN (/ *error* st cfg run ns r mv done fail b2)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_KN" ed:KN:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO")))
  (setvar "CMDECHO" 0)
  (ed:c1:say (strcat "[ED_KN] 블록 안 객체 꺼내 복사 — " (ed:KN:show cfg nil)))
  (setq run T done 0 fail 0)
  (while run
    (setvar "ERRNO" 0)
    (initget "S M")
    (setq ns (nentselp (strcat "\n[ED_KN] 복사할 객체 선택 (블록·외부참조 안) [설정(S)/복사 뒤 이동(M)] <" (if (> done 0) "끝" "종료") ">: ")))
    (cond
      ((= ns "S") (setq cfg (ed:KN:settings cfg)))
      ((= ns "M") (setq mv (not mv)) (ed:c1:say (strcat "  → 복사 뒤 이동 " (if mv "켬 (이번 실행만)" "끔"))))
      ((and (null ns) (= (getvar "ERRNO") 7)) (ed:c1:say "  → 아무것도 없습니다. 다시 선택하세요."))
      ((null ns) (setq run nil))
      ((= (type (setq r (ed:KN:copy ns (ed:c1:cfg-get cfg "inner") (ed:c1:cfg-get cfg "layer")))) 'STR)
        (setq fail (1+ fail))
        (ed:c1:say (strcat "  → " r)))
      (T
        (setq done (1+ done))
        (if mv
          (progn
            (redraw r 3)
            (if (setq b2 (getpoint (cadr ns) "\n이동할 위치 (기준점 = 집은 점): "))
              (vla-Move (ed:KN:obj r) (ed:KN:p3 (trans (cadr ns) 1 0)) (ed:KN:p3 (trans b2 1 0))))
            (redraw r 4)))
        (if (= (ed:c1:cfg-get cfg "repeat") "off") (setq run nil)))))
  (if (> (+ done fail) 0) (ed:c1:report "ED_KN" done 0 fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 안 객체 꺼내 복사 로드 완료 — 명령: ED_KN")
(princ)
