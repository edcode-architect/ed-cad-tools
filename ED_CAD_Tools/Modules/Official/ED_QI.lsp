;;;@ID        ED_QI
;;;@이름      길이·면적 누계
;;;@분류      Quantity
;;;@명령      ED_QI
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 문자 높이 한 칸(기본 300) 직접 입력 — 문자 크기(mm)·도면 축척(K) 칸·안내 뺌, 기억한 값은 크기 × 축척으로 옮김 (면적 공통 QE) (관리자 2026-11-18) / 0.2.0 설정을 명령창 글자에서 대화창으로 (기능 칸 + 공통 설정 칸, ED_QA·QO 와 같은 모양, 동작 같음, 관리자 2026-11-17) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 기능 이름만 바꿈 - '길이·면적 합산 조회' → '길이·면적 누계' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 결과 문자 TXT 레이어(7번색) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체를 고를 때마다 이번 개수와 누계 길이·면적을 명령창에 보여 줍니다 (같은 객체는 한 번만).
;;; 사용법 : ED_QI → 객체 선택 반복 (처음 빈 Enter = 설정 창) → 빈 Enter = 끝 → 결과 쓸 위치 (Enter = 쓰지 않음)
;;; 면적   : 닫힌 객체만(기본) / 열린 폴리선도
;;; 안 됨  : 떠 있는 창·클립보드 복사 (LISP 범위 밖) — 도면에 쓰기로 대신
;;; 기억   : 닫힌 객체만 (단위·소수는 공통)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [면적·길이 공통 QE]는 ED_QA·QO·QAT·QI·QL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QI: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QI — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [면적·길이 공통 QE] ED_QA·QO·QAT·QI·QL 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md K9(필드) K11(표) K12(면적: vla Area, 해치는 섬을 뺀 면적)
;;; 공통 설정은 ED_QE.txt 하나에 기억합니다 (다섯 명령이 같은 단위·소수를 씀)
;;;   unit  : m2 = ㎡ / py = 평 / both = ㎡ (평)       평 = ㎡ × 121/400 (ED_M2P 와 같은 계수)
;;;   du    : 도면 단위 mm / m
;;;   dec   : 결과 소수 자리 (0~6)   rnd : round 반올림 / floor 내림 / ceil 올림 (관리자 결정: 기본 소수 2·반올림)
;;;   comma : 1 = 천 단위 쉼표
;;;   tht   : 문자 높이 (도면에 그려지는 높이, 기본 300, 관리자 2026-11-18)
;;;   th·scl: 옛 기억값 — tht 가 비어 있을 때 한 번 th × scl 로 옮김. scl 은 ED_AF CHK 크기가 함께 쓰므로 지우지 않음
;;;   lu    : 길이 표기 m(소수) / mm(정수)
(setq ed:QI:*eng* '(("unit" . "m2") ("du" . "mm") ("dec" . "2") ("rnd" . "round") ("comma" . "0")
                    ("th" . "3") ("scl" . "100") ("tht" . "") ("lu" . "m")))
(setq ed:QI:*eng-rule* '(("unit" "m2" "py" "both") ("du" "mm" "m") ("rnd" "round" "floor" "ceil")
                         ("comma" "0" "1") ("lu" "m" "mm")))
(setq ed:QI:*py* (/ 121.0 400.0))
;;; 쓰는 문자·표의 레이어 (관리자 결정 2026-11-02: 문자 TXT, 표 FOM, 둘 다 7번색). 없으면 7번색으로 만듦
(setq ed:QI:*txt-layer* "TXT")
(setq ed:QI:*tbl-layer* "FOM")
;;; 면적을 낼 수 있는 객체 / 길이를 잴 수 있는 객체
(setq ed:QI:*area-types* "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,REGION,HATCH")
(setq ed:QI:*len-types* "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE")
;;; 공통 설정 글자 (기능 설정 글자와 겹치지 않게)
(setq ed:QI:*eng-kw* "U D C R M H L")
(setq ed:QI:*eng-kp* "단위(U)/도면 단위(D)/소수(C)/처리(R)/쉼표(M)/문자 높이(H)/길이 표기(L)")

(defun ed:QI:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QI:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QI:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
(defun ed:QI:space (/ doc)
  (setq doc (ed:QI:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:QI:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:QI:p3 (p) (vlax-3d-point (ed:QI:3 p)))

;;; ---------- 설정 ----------
;;; 값이 정해진 목록 밖이면 기본값(목록 첫째)으로
(defun ed:QI:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 문자 높이(tht)가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
(defun ed:QI:eng-load (/ eng)
  (setq eng (ed:QI:fix (ed:c1:cfg-load "ED_QE" ed:QI:*eng*) ed:QI:*eng-rule*))
  (if (not (distof (ed:c1:cfg-get eng "tht") 2))
    (setq eng (ed:c1:cfg-set eng "tht" (ed:QI:hstr (* (ed:QI:num eng "th" 3.0) (ed:QI:num eng "scl" 100.0))))))
  eng
)
(defun ed:QI:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
(defun ed:QI:dec (eng) (max 0 (min 6 (atoi (ed:c1:cfg-get eng "dec")))))
(defun ed:QI:th (eng) (ed:QI:num eng "tht" 300.0))
;;; 높이 숫자 → 글자 (소수 2자리까지, 끝 0 뺌: 300 · 2.5)
(defun ed:QI:hstr (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:QI:flip (cfg key a b) (ed:c1:cfg-set cfg key (if (= (ed:c1:cfg-get cfg key) a) b a)))
;;; 문자 묻기: Enter = 그대로, 공백 하나 = 비움
(defun ed:QI:ask-str (msg cur / s)
  (setq s (getstring T (strcat "\n" msg " (공백 하나 = 비움) <" cur ">: ")))
  (cond ((= s "") cur) ((= (vl-string-trim " " s) "") "") (T s))
)
(defun ed:QI:eng-show (eng)
  (strcat (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡ (평)"))))
          " / 도면 " (ed:c1:cfg-get eng "du") " / 소수 " (itoa (ed:QI:dec eng))
          (cdr (assoc (ed:c1:cfg-get eng "rnd") '(("round" . " 반올림") ("floor" . " 내림") ("ceil" . " 올림"))))
          (if (= (ed:c1:cfg-get eng "comma") "1") " 쉼표" "")
          " / 길이 " (ed:c1:cfg-get eng "lu") " / 문자 높이 " (ed:c1:cfg-get eng "tht"))
)
;;; 공통 설정 한 가지 바꾸고 저장 → eng
(defun ed:QI:eng-set (eng kw / v)
  (cond
    ((= kw "U")
      (initget "M P B")
      (setq v (getkword "\n면적 단위 [㎡(M)/평(P)/㎡와평(B)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "unit" (cdr (assoc v '(("M" . "m2") ("P" . "py") ("B" . "both"))))))))
    ((= kw "D") (setq eng (ed:QI:flip eng "du" "mm" "m")))
    ((= kw "C")
      (initget 4)
      (setq v (getint (strcat "\n결과 소수 자리 (0~6) <" (itoa (ed:QI:dec eng)) ">: ")))
      (if v (setq eng (ed:c1:cfg-set eng "dec" (itoa (min v 6))))))
    ((= kw "R")
      (initget "R F C")
      (setq v (getkword "\n소수 처리 [반올림(R)/내림(F)/올림(C)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "rnd" (cdr (assoc v '(("R" . "round") ("F" . "floor") ("C" . "ceil"))))))))
    ((= kw "M") (setq eng (ed:QI:flip eng "comma" "0" "1")))
    ((= kw "H")
      (setq v (getreal (strcat "\n문자 높이 <" (ed:c1:cfg-get eng "tht") ">: ")))
      (if (and v (> v 0)) (setq eng (ed:c1:cfg-set eng "tht" (ed:QI:hstr v)))))
    ((= kw "L") (setq eng (ed:QI:flip eng "lu" "m" "mm"))))
  (ed:c1:cfg-save "ED_QE" eng)
  eng
)

;;; ---------- 숫자 ----------
(defun ed:QI:flr (x) (- x (rem x 1.0)))
(defun ed:QI:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
;;; 숫자 v → 문자열 (소수 d 자리, rnd 처리, cm "1" = 쉼표). rtos 의 DIMZIN 영향을 받지 않게 직접 만듦
(defun ed:QI:fmt (v d rnd cm / x eps n s i)
  (setq x (* (abs v) (expt 10.0 d)) eps (max 1e-7 (* x 1e-12)))
  (setq n (cond ((= rnd "floor") (ed:QI:flr (+ x eps)))
                ((= rnd "ceil") (if (> (- x (ed:QI:flr x)) eps) (+ 1.0 (ed:QI:flr x)) (ed:QI:flr x)))
                (T (ed:QI:flr (+ x 0.5 eps)))))
  (setq s (rtos n 2 0))
  (while (<= (strlen s) d) (setq s (strcat "0" s)))
  (setq i (- (strlen s) d))
  (strcat (if (and (< v 0) (> n 0)) "-" "")
          (if (= cm "1") (ed:QI:commas (substr s 1 i)) (substr s 1 i))
          (if (> d 0) (strcat "." (substr s (1+ i))) ""))
)
(defun ed:QI:val (s) (atof (vl-list->string (vl-remove 44 (vl-string->list s)))))
;;; 도면 단위 면적 → ㎡
(defun ed:QI:m2 (a eng) (if (= (ed:c1:cfg-get eng "du") "m") a (/ a 1e6)))
;;; 결과 자리수로 처리한 ㎡ 값 (표의 소계·합계가 칸 숫자의 합이 되게)
(defun ed:QI:m2r (m eng) (ed:QI:val (ed:QI:fmt m (ed:QI:dec eng) (ed:c1:cfg-get eng "rnd") "0")))
;;; ㎡ 값 → "84.92㎡" / "25.69평" / "84.92㎡ (25.69평)". 평은 처리한 ㎡ 숫자에서 환산 (ED_M2P 와 같은 결과)
(defun ed:QI:m2-str (m eng / d r c s1 s2)
  (ed:QI:m2-fmt m eng T)
)
;;; ㎡ 값 → 숫자 문자열. unit 글자를 붙일지 u (nil = 숫자만, 표 칸용: "84.92" / "25.69" / "84.92 (25.69)")
(defun ed:QI:m2-fmt (m eng u / d r c s1 s2)
  (setq d (ed:QI:dec eng) r (ed:c1:cfg-get eng "rnd") c (ed:c1:cfg-get eng "comma"))
  (setq s1 (ed:QI:fmt m d r c)
        s2 (strcat (ed:QI:fmt (* (ed:QI:val s1) ed:QI:*py*) d r c) (if u "평" ""))
        s1 (strcat s1 (if u "㎡" "")))
  (cond ((= (ed:c1:cfg-get eng "unit") "py") s2)
        ((= (ed:c1:cfg-get eng "unit") "both") (strcat s1 " (" s2 ")"))
        (T s1))
)
;;; 단위 이름 (표 제목용)
(defun ed:QI:unit-name (eng)
  (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡, 평"))))
)
(defun ed:QI:area-str (a eng) (ed:QI:m2-str (ed:QI:m2 a eng) eng))
;;; 도면 단위 길이 → 숫자 문자열 (lu m = 소수, mm = 정수)
(defun ed:QI:len-str (l eng / m)
  (setq m (if (= (ed:c1:cfg-get eng "du") "m") l (/ l 1000.0)))
  (if (= (ed:c1:cfg-get eng "lu") "mm")
    (ed:QI:fmt (* m 1000.0) 0 (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma"))
    (ed:QI:fmt m (ed:QI:dec eng) (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma")))
)

;;; ---------- 객체 ----------
;;; 닫힌 객체인가 (열린 폴리선도 면적은 나오지만 '열린 객체'로 안내)
(defun ed:QI:closed-p (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond ((member tp '("CIRCLE" "REGION" "HATCH")) T)
        ((= tp "ELLIPSE") (equal (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2 pi) 1e-6))
        ((member tp '("LWPOLYLINE" "POLYLINE" "SPLINE"))
          (or (= 1 (logand 1 (cdr (assoc 70 ed))))
              (equal (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e) 1e-6)))
        (T nil))
)
;;; 객체 면적 (도면 단위) → (면적 닫힘) / nil.  vla Area (K12: 해치·영역은 vlax-curve 로 안 됨)
(defun ed:QI:area (e / o a)
  (if (and (setq o (ed:QI:obj e)) (setq a (ed:QI:try 'vla-get-Area (list o))) (numberp a))
    (list a (ed:QI:closed-p e)))
)
;;; 객체 길이 (도면 단위) / nil
(defun ed:QI:len (e / r)
  (setq r (vl-catch-all-apply '(lambda () (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))))
  (if (and (not (vl-catch-all-error-p r)) (numberp r)) r)
)
;;; 객체 범위 가운데 (월드) / nil
(defun ed:QI:center (e / o a b)
  (if (and (setq o (ed:QI:obj e)) (ed:QI:try 'vla-GetBoundingBox (list o 'a 'b)) a b)
    (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (vlax-safearray->list a) (vlax-safearray->list b)))
)
;;; 레이어 이름 (없으면 만듦). 빈 이름 = 현재 레이어
(defun ed:QI:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm))
           (setq ly (ed:QI:try 'vla-Add (list (vla-get-Layers (ed:QI:doc)) nm))) (/= ly T))
    (vl-catch-all-apply 'vla-put-Color (list ly 7)))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 문자 쓰기: 가운데 맞춤, pt(월드)·높이 h·각도 ang·레이어 lay → 객체 이름
(defun ed:QI:text (s pt h ang lay)
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 7 (getvar "TEXTSTYLE")) (cons 10 (ed:QI:3 pt)) (cons 11 (ed:QI:3 pt))
                  (cons 40 h) (cons 1 s) (cons 50 ang) '(72 . 1) '(73 . 2)))
)
;;; 결과 쓰기: 위치 찍기(P) / 도면 문자 골라 내용 바꾸기(T). Enter = 쓰지 않음
;;;  mode = 처음 물을 방식 → (만든·바꾼 객체 또는 nil, 이번에 쓴 방식)
(defun ed:QI:place (s h lay mode / p e)
  (if (= mode "T")
    (progn
      (initget "P")
      (setq e (entsel (strcat "\n결과 [" s "] 넣을 문자 선택 또는 [위치 찍기(P)] <쓰지 않음>: ")))
      (if (= e "P") (setq mode "P" e nil))))
  (if (= mode "P")
    (progn
      (initget "T")
      (setq p (getpoint (strcat "\n결과 [" s "] 쓸 위치 또는 [문자 선택(T)] <쓰지 않음>: ")))
      (if (= p "T") (setq mode "T" p nil e (entsel "\n결과를 넣을 문자 선택: ")))))
  (list
    (cond
      (p (ed:QI:text s (trans p 1 0) h 0.0 lay))
      ((and e (listp e))
        (if (and (wcmatch (cdr (assoc 0 (entget (car e)))) "TEXT,MTEXT") (not (ed:c1:locked-p (car e)))
                 (ed:QI:try 'vla-put-TextString (list (ed:QI:obj (car e)) s)))
          (car e)
          (progn (ed:c1:say "  → 문자(TEXT·MTEXT)가 아니거나 잠긴 레이어라 쓰지 않았습니다.") nil)))
      (T nil))
    mode)
)
;;; 선택 세트 → 객체 이름 목록
(defun ed:QI:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; ---------- CSV (엑셀 한글용 UTF-8 BOM, 사전 시험 K10) ----------
(defun ed:QI:csv-cell (s / i out ch)
  (if (or (vl-string-search "," s) (vl-string-search "\"" s))
    (progn
      (setq out "\"" i 1)
      (while (<= i (strlen s))
        (setq ch (substr s i 1) i (1+ i) out (strcat out (if (= ch "\"") "\"\"" ch))))
      (strcat out "\""))
    s)
)
;;; 줄들(칸 목록의 목록) → 경로 / nil
(defun ed:QI:csv-write (path rows / h)
  (if (and path (setq h (ed:c1:open path "w" "utf8-bom")))
    (progn
      (foreach r rows
        (write-line (vl-string-right-trim "," (apply 'strcat (mapcar '(lambda (c) (strcat (ed:QI:csv-cell c) ",")) r))) h))
      (close h)
      path))
)
;;; 저장 경로: dir = dwg(도면 폴더, 기본) / ask(저장 창, 지난 폴더 기억 last) → (경로 또는 nil  고친 cfg)
(defun ed:QI:csv-dest (cfg suffix / nm p)
  (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) "_" suffix ".csv"))
  (if (= (ed:c1:cfg-get cfg "dir") "ask")
    (progn
      (setq p (getfiled "CSV 저장" (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX")) nm) "csv" 1))
      (if p (setq cfg (ed:c1:cfg-set cfg "last" (vl-filename-directory p)))))
    (setq p (strcat (getvar "DWGPREFIX") nm)))
  (list p cfg)
)
;;; 표 모든 칸: 가운데 맞춤·문자 높이 h (사용감 확인 2026-11-02: 글자가 칸 아래로 붙음)
(defun ed:QI:tbl-cells (tb nr nc h / i j)
  (setq i 0)
  (while (< i nr)
    (setq j 0)
    (while (< j nc)
      (vl-catch-all-apply 'vla-SetCellAlignment (list tb i j 5))
      (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i j h))
      (setq j (1+ j)))
    (setq i (1+ i)))
)
;;; ---------- [면적·길이 공통 QE 끝] ----------

;;; 기본 설정 (키 . 문자열 값) — 기억함. 단위·소수·문자 높이는 공통(ED_QE)
;;;   co : 1 = 닫힌 객체만 면적에 셈 (기본) / 0 = 열린 폴리선도 닫힌 것으로 보고 셈
;;; 떠 있는 창·클립보드 복사는 없음 (LISP 대화창은 모달, 순수 AutoLISP 에 클립보드 함수 없음) → 명령창 누계 + 도면에 쓰기
(setq ed:QI:*defaults* '(("co" . "1")))
(setq ed:QI:*rule* '(("co" "1" "0")))
(setq ed:QI:*types* "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE,REGION,HATCH")

;;; 처리: 객체 목록 → (개수 길이합 길이개수 면적합 면적개수)
(defun ed:QI:sum (lst co / n l nl a na x r)
  (setq n 0 l 0.0 nl 0 a 0.0 na 0)
  (foreach e lst
    (setq n (1+ n))
    (if (setq x (ed:QI:len e)) (setq l (+ l x) nl (1+ nl)))
    (if (and (setq r (ed:QI:area e)) (or (cadr r) (not co))) (setq a (+ a (car r)) na (1+ na))))
  (list n l nl a na)
)
(defun ed:QI:add (s1 s2) (mapcar '+ s1 s2))
;;; 결과 한 줄: "길이 12.35m (3개) / 면적 4.50㎡ (2개)"
(defun ed:QI:line (s eng)
  (strcat "길이 " (ed:QI:len-str (cadr s) eng) (ed:c1:cfg-get eng "lu") " (" (itoa (caddr s)) "개)"
          " / 면적 " (ed:QI:area-str (nth 3 s) eng) " (" (itoa (nth 4 s)) "개)")
)

;;; 기능 칸 (면적에 셀 객체)
(defun ed:QI:show (cfg) (strcat "면적 " (if (= (ed:c1:cfg-get cfg "co") "1") "닫힌 객체만" "열린 객체도")))
(defun ed:QI:fdcl ()
  (list "  : boxed_column {" "    label = \"면적\";"
        "    : toggle { key = \"co\"; label = \"닫힌 객체만 면적에 셈 (끄면 열린 폴리선도 닫힌 것으로 보고 셈)\"; }"
        "  }")
)
(defun ed:QI:fput (cfg) (set_tile "co" (ed:c1:cfg-get cfg "co")))
(defun ed:QI:fread (cfg) (ed:c1:cfg-set cfg "co" (if (= (get_tile "co") "1") "1" "0")))
;;; ---------- 설정 대화창 (빈 Enter) — 공통 설정 칸은 ED_QAT·QI·QL 이 같은 코드 (고칠 때 함께, ED_QA·QO 는 길이 표기 칸 없음) ----------
;;;  0.2.0 명령창 글자 설정 → 대화창 (관리자 2026-11-17)
(setq ed:QI:*tmp* nil)   ; 대화창 임시 DCL 파일
(defun ed:QI:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
;;; 이름 칸 + 단추 줄
(defun ed:QI:rrow (lab key btns)
  (append (list "    : row {"
                (strcat "      : text { label = \"" lab "\"; width = 14; fixed_width = true; }")
                (strcat "      : radio_row { key = \"" key "\";"))
          (mapcar '(lambda (b) (ed:QI:radio (car b) (cadr b))) btns)
          (list "      }" "    }"))
)
;;; 공통 설정 칸 (ED_QE: 면적 단위·도면 단위·길이 표기·소수 처리·소수 자리·쉼표·문자 높이)
(defun ed:QI:eng-dcl ()
  (append
    (list "  : boxed_column {"
          "    label = \"공통 설정 (ED_QA·QO·QAT·QI·QL 이 함께 씀)\";")
    (ed:QI:rrow "면적 단위" "unit" '(("m2" "㎡") ("py" "평") ("both" "㎡ (평)")))
    (ed:QI:rrow "도면 단위" "du" '(("dmm" "mm") ("dm" "m")))
    (ed:QI:rrow "길이 표기" "lu" '(("lum" "m (소수)") ("lumm" "mm (정수)")))
    (ed:QI:rrow "소수 처리" "rnd" '(("round" "반올림") ("floor" "내림") ("ceil" "올림")))
    (list "    : row {"
          "      : edit_box { key = \"dec\"; label = \"소수 자리 (0~6)\"; edit_width = 4; }"
          "      : toggle { key = \"comma\"; label = \"천 단위 쉼표\"; }"
          "    }"
          "    : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
          "  }"))
)
;;; 대화창 전체 = 기능 칸 + 공통 칸 + 안내 줄
(defun ed:QI:dcl ()
  (append (list "ed_qi : dialog {" "  label = \"길이·면적 누계 설정 (ED_QI)\";")
          (ed:QI:fdcl)
          (ed:QI:eng-dcl)
          (list "  : text { key = \"msg\"; width = 70; }" "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }" "}"))
)
;;; 공통 설정 → 화면 / 화면 → 공통 설정
(defun ed:QI:eng-put (eng)
  (set_tile "unit" (ed:c1:cfg-get eng "unit"))
  (set_tile "du" (strcat "d" (ed:c1:cfg-get eng "du")))
  (set_tile "lu" (strcat "lu" (ed:c1:cfg-get eng "lu")))
  (set_tile "rnd" (ed:c1:cfg-get eng "rnd"))
  (set_tile "dec" (itoa (ed:QI:dec eng)))
  (set_tile "comma" (ed:c1:cfg-get eng "comma"))
  (set_tile "tht" (ed:c1:cfg-get eng "tht"))
)
(defun ed:QI:eng-read (eng / v)
  (if (member (setq v (get_tile "unit")) '("m2" "py" "both")) (setq eng (ed:c1:cfg-set eng "unit" v)))
  (if (member (setq v (get_tile "du")) '("dmm" "dm")) (setq eng (ed:c1:cfg-set eng "du" (substr v 2))))
  (if (member (setq v (get_tile "lu")) '("lum" "lumm")) (setq eng (ed:c1:cfg-set eng "lu" (substr v 3))))
  (if (member (setq v (get_tile "rnd")) '("round" "floor" "ceil")) (setq eng (ed:c1:cfg-set eng "rnd" v)))
  (setq eng (ed:c1:cfg-set eng "comma" (if (= (get_tile "comma") "1") "1" "0")))
  (foreach k '("dec" "tht") (setq eng (ed:c1:cfg-set eng k (vl-string-trim " " (get_tile k)))))
  eng
)
;;; 설정 → 화면 / 화면 → (eng cfg)
(defun ed:QI:d-put (eng cfg) (ed:QI:fput cfg) (ed:QI:eng-put eng))
(defun ed:QI:d-read (eng cfg) (list (ed:QI:eng-read eng) (ed:QI:fread cfg)))
;;; 값 확인 → 안내 글자 / nil
(defun ed:QI:chk (eng / d v)
  (setq d (ed:c1:cfg-get eng "dec"))
  (cond ((not (and d (wcmatch d "#") (<= (atoi d) 6))) "소수 자리는 0~6 숫자로 적습니다.")
        ((not (and (setq v (distof (ed:c1:cfg-get eng "tht") 2)) (> v 0))) "문자 높이는 0보다 큰 숫자로 적습니다."))
)
(defun ed:QI:d-show (r / e)
  (setq e (ed:QI:chk (car r)))
  (set_tile "msg" (if e (strcat "확인 필요: " e) "[확인] = 저장하고 객체 선택으로 / [닫기] = 바꾸지 않음"))
  e
)
;;; 대화창 → (eng cfg) / nil (취소·열지 못함)
(defun ed:QI:dialog (eng cfg / id st r)
  (setq st 0 id -1 r (list eng cfg) ed:QI:*tmp* (ed:c1:dcl-write (ed:QI:dcl)))
  (cond
    ((null ed:QI:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:QI:*tmp*)) 0) (not (new_dialog "ed_qi" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (ed:QI:d-put eng cfg)
     (ed:QI:d-show r)
     (foreach k '("dec" "tht") (action_tile k "(ed:QI:d-show (ed:QI:d-read eng cfg))"))
     (action_tile "accept" "(setq r (ed:QI:d-read eng cfg)) (if (null (ed:QI:d-show r)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:QI:*tmp* (ed:c1:dcl-delete ed:QI:*tmp*))
  (if (= st 1) r)
)
;;; 설정: 대화창 → 저장(공통 ED_QE·기능 ED_QI) → (eng cfg). 취소면 그대로
(defun ed:QI:settings (eng cfg / r)
  (if (setq r (ed:QI:dialog eng cfg))
    (progn
      (setq eng (ed:QI:fix (car r) ed:QI:*eng-rule*) cfg (ed:QI:fix (cadr r) ed:QI:*rule*))
      (setq eng (ed:c1:cfg-set eng "dec" (itoa (ed:QI:dec eng))))
      (ed:c1:cfg-save "ED_QE" eng)
      (ed:c1:cfg-save "ED_QI" cfg)
      (ed:c1:say (strcat "[ED_QI] 설정 저장 — " (ed:QI:eng-show eng) " / " (ed:QI:show cfg)))))
  (list eng cfg)
)

;;; ---------- 명령 ----------
;;; 고를 때마다 이번 / 누계를 명령창에 (같은 객체는 두 번 세지 않음). 빈 Enter = 끝 (처음 빈 Enter = 설정 창)
(defun c:ED_QI (/ *error* st eng cfg flt ss r seen new s tot first run dup pt)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QI] 오류: " msg)))
    (princ))
  (setq eng (ed:QI:eng-load) cfg (ed:QI:fix (ed:c1:cfg-load "ED_QI" ed:QI:*defaults*) ed:QI:*rule*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq flt (list (cons 0 ed:QI:*types*)) tot (list 0 0.0 0 0.0 0) first T run T)
  (ed:c1:say (strcat "[ED_QI] 길이·면적 합산 — " (ed:QI:eng-show eng)))
  (while run
    (ed:c1:say (if first "  객체 선택 (빈 Enter = 설정 창)" "  객체 더 선택 (빈 Enter = 끝)"))
    (setq ss (ssget flt))
    (cond
      ((and (null ss) first)
        (setq r (ed:QI:settings eng cfg) eng (car r) cfg (cadr r)))
      ((null ss) (setq run nil))
      (T
        (setq new nil dup 0)
        (foreach e (ed:QI:ss-list ss)
          (if (member e seen) (setq dup (1+ dup)) (setq new (cons e new) seen (cons e seen))))
        (setq s (ed:QI:sum new (= (ed:c1:cfg-get cfg "co") "1")) tot (ed:QI:add tot s))
        (ed:c1:say (strcat "  이번 " (itoa (car s)) "개: " (ed:QI:line s eng)
                           (if (> dup 0) (strcat " (이미 센 " (itoa dup) "개 뺌)") "")))
        (ed:c1:say (strcat "  누계 " (itoa (car tot)) "개: " (ed:QI:line tot eng)))))
    (setq first nil))
  (if (> (car tot) 0)
    (progn
      (ed:c1:say (strcat "[ED_QI] 합계 " (itoa (car tot)) "개: " (ed:QI:line tot eng)))
      (setq pt (getpoint "\n결과를 도면에 쓸 위치 (Enter = 쓰지 않음): "))
      (if pt
        (ed:QI:text (strcat "L=" (ed:QI:len-str (cadr tot) eng) (ed:c1:cfg-get eng "lu") "  A=" (ed:QI:area-str (nth 3 tot) eng))
                    (trans pt 1 0) (ed:QI:th eng) 0.0 (ed:QI:layer ed:QI:*txt-layer*)))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 길이·면적 누계 로드 완료 — 명령: ED_QI")
(princ)
