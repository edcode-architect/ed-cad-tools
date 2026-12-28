;;;@ID        ED_QL
;;;@이름      길이 문자 넣기
;;;@분류      Quantity
;;;@명령      ED_QL
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 문자 높이 한 칸(기본 300) 직접 입력 — 문자 크기(mm)·도면 축척(K) 칸·안내 뺌, 기억한 값은 크기 × 축척으로 옮김 (면적 공통 QE) (관리자 2026-11-18) / 0.2.0 설정을 명령창 글자에서 대화창으로 (기능 칸 + 공통 설정 칸, ED_QA·QO 와 같은 모양, 동작 같음, 관리자 2026-11-17) / 0.1.4 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.3 기능 이름만 바꿈 - '객체 길이 쓰기' → '길이 문자 넣기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 결과 문자 TXT 레이어(7번색) 기본, 옵션 이름 폴리선 구간마다(G) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선·호·폴리선 등의 길이를 객체 옆에 씁니다.
;;; 사용법 : ED_QL → 객체 선택 (빈 Enter = 설정 창) → 바로 씀 (위치가 점 찍기면 객체마다 점)
;;; 위치   : 중간점(기본) / 점 찍기.  선 위(기본)/아래/가운데, 간격 = 문자 높이 × 0.5
;;; 방향   : 선 방향(거꾸로 읽히지 않게 뒤집음) / 수평. 폴리선 구간마다(설정)
;;; 숫자   : 길이 표기 m(소수, 기본 2자리) / mm(정수), 도면 단위 mm / m — 공통 설정
;;; 레이어 : 객체와 같게(기본) / 현재 / 지정
;;; 기억   : 위치, 선 기준, 방향, 구간마다, 머리말·꼬리말, 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [면적·길이 공통 QE]는 ED_QA·QO·QAT·QI·QL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QL — 이 아래만 수정합니다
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
(setq ed:QL:*eng* '(("unit" . "m2") ("du" . "mm") ("dec" . "2") ("rnd" . "round") ("comma" . "0")
                    ("th" . "3") ("scl" . "100") ("tht" . "") ("lu" . "m")))
(setq ed:QL:*eng-rule* '(("unit" "m2" "py" "both") ("du" "mm" "m") ("rnd" "round" "floor" "ceil")
                         ("comma" "0" "1") ("lu" "m" "mm")))
(setq ed:QL:*py* (/ 121.0 400.0))
;;; 쓰는 문자·표의 레이어 (관리자 결정 2026-11-02: 문자 TXT, 표 FOM, 둘 다 7번색). 없으면 7번색으로 만듦
(setq ed:QL:*txt-layer* "TXT")
(setq ed:QL:*tbl-layer* "FOM")
;;; 면적을 낼 수 있는 객체 / 길이를 잴 수 있는 객체
(setq ed:QL:*area-types* "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,REGION,HATCH")
(setq ed:QL:*len-types* "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE")
;;; 공통 설정 글자 (기능 설정 글자와 겹치지 않게)
(setq ed:QL:*eng-kw* "U D C R M H L")
(setq ed:QL:*eng-kp* "단위(U)/도면 단위(D)/소수(C)/처리(R)/쉼표(M)/문자 높이(H)/길이 표기(L)")

(defun ed:QL:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QL:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QL:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
(defun ed:QL:space (/ doc)
  (setq doc (ed:QL:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:QL:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:QL:p3 (p) (vlax-3d-point (ed:QL:3 p)))

;;; ---------- 설정 ----------
;;; 값이 정해진 목록 밖이면 기본값(목록 첫째)으로
(defun ed:QL:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 문자 높이(tht)가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
(defun ed:QL:eng-load (/ eng)
  (setq eng (ed:QL:fix (ed:c1:cfg-load "ED_QE" ed:QL:*eng*) ed:QL:*eng-rule*))
  (if (not (distof (ed:c1:cfg-get eng "tht") 2))
    (setq eng (ed:c1:cfg-set eng "tht" (ed:QL:hstr (* (ed:QL:num eng "th" 3.0) (ed:QL:num eng "scl" 100.0))))))
  eng
)
(defun ed:QL:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
(defun ed:QL:dec (eng) (max 0 (min 6 (atoi (ed:c1:cfg-get eng "dec")))))
(defun ed:QL:th (eng) (ed:QL:num eng "tht" 300.0))
;;; 높이 숫자 → 글자 (소수 2자리까지, 끝 0 뺌: 300 · 2.5)
(defun ed:QL:hstr (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:QL:flip (cfg key a b) (ed:c1:cfg-set cfg key (if (= (ed:c1:cfg-get cfg key) a) b a)))
;;; 문자 묻기: Enter = 그대로, 공백 하나 = 비움
(defun ed:QL:ask-str (msg cur / s)
  (setq s (getstring T (strcat "\n" msg " (공백 하나 = 비움) <" cur ">: ")))
  (cond ((= s "") cur) ((= (vl-string-trim " " s) "") "") (T s))
)
(defun ed:QL:eng-show (eng)
  (strcat (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡ (평)"))))
          " / 도면 " (ed:c1:cfg-get eng "du") " / 소수 " (itoa (ed:QL:dec eng))
          (cdr (assoc (ed:c1:cfg-get eng "rnd") '(("round" . " 반올림") ("floor" . " 내림") ("ceil" . " 올림"))))
          (if (= (ed:c1:cfg-get eng "comma") "1") " 쉼표" "")
          " / 길이 " (ed:c1:cfg-get eng "lu") " / 문자 높이 " (ed:c1:cfg-get eng "tht"))
)
;;; 공통 설정 한 가지 바꾸고 저장 → eng
(defun ed:QL:eng-set (eng kw / v)
  (cond
    ((= kw "U")
      (initget "M P B")
      (setq v (getkword "\n면적 단위 [㎡(M)/평(P)/㎡와평(B)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "unit" (cdr (assoc v '(("M" . "m2") ("P" . "py") ("B" . "both"))))))))
    ((= kw "D") (setq eng (ed:QL:flip eng "du" "mm" "m")))
    ((= kw "C")
      (initget 4)
      (setq v (getint (strcat "\n결과 소수 자리 (0~6) <" (itoa (ed:QL:dec eng)) ">: ")))
      (if v (setq eng (ed:c1:cfg-set eng "dec" (itoa (min v 6))))))
    ((= kw "R")
      (initget "R F C")
      (setq v (getkword "\n소수 처리 [반올림(R)/내림(F)/올림(C)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "rnd" (cdr (assoc v '(("R" . "round") ("F" . "floor") ("C" . "ceil"))))))))
    ((= kw "M") (setq eng (ed:QL:flip eng "comma" "0" "1")))
    ((= kw "H")
      (setq v (getreal (strcat "\n문자 높이 <" (ed:c1:cfg-get eng "tht") ">: ")))
      (if (and v (> v 0)) (setq eng (ed:c1:cfg-set eng "tht" (ed:QL:hstr v)))))
    ((= kw "L") (setq eng (ed:QL:flip eng "lu" "m" "mm"))))
  (ed:c1:cfg-save "ED_QE" eng)
  eng
)

;;; ---------- 숫자 ----------
(defun ed:QL:flr (x) (- x (rem x 1.0)))
(defun ed:QL:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
;;; 숫자 v → 문자열 (소수 d 자리, rnd 처리, cm "1" = 쉼표). rtos 의 DIMZIN 영향을 받지 않게 직접 만듦
(defun ed:QL:fmt (v d rnd cm / x eps n s i)
  (setq x (* (abs v) (expt 10.0 d)) eps (max 1e-7 (* x 1e-12)))
  (setq n (cond ((= rnd "floor") (ed:QL:flr (+ x eps)))
                ((= rnd "ceil") (if (> (- x (ed:QL:flr x)) eps) (+ 1.0 (ed:QL:flr x)) (ed:QL:flr x)))
                (T (ed:QL:flr (+ x 0.5 eps)))))
  (setq s (rtos n 2 0))
  (while (<= (strlen s) d) (setq s (strcat "0" s)))
  (setq i (- (strlen s) d))
  (strcat (if (and (< v 0) (> n 0)) "-" "")
          (if (= cm "1") (ed:QL:commas (substr s 1 i)) (substr s 1 i))
          (if (> d 0) (strcat "." (substr s (1+ i))) ""))
)
(defun ed:QL:val (s) (atof (vl-list->string (vl-remove 44 (vl-string->list s)))))
;;; 도면 단위 면적 → ㎡
(defun ed:QL:m2 (a eng) (if (= (ed:c1:cfg-get eng "du") "m") a (/ a 1e6)))
;;; 결과 자리수로 처리한 ㎡ 값 (표의 소계·합계가 칸 숫자의 합이 되게)
(defun ed:QL:m2r (m eng) (ed:QL:val (ed:QL:fmt m (ed:QL:dec eng) (ed:c1:cfg-get eng "rnd") "0")))
;;; ㎡ 값 → "84.92㎡" / "25.69평" / "84.92㎡ (25.69평)". 평은 처리한 ㎡ 숫자에서 환산 (ED_M2P 와 같은 결과)
(defun ed:QL:m2-str (m eng / d r c s1 s2)
  (ed:QL:m2-fmt m eng T)
)
;;; ㎡ 값 → 숫자 문자열. unit 글자를 붙일지 u (nil = 숫자만, 표 칸용: "84.92" / "25.69" / "84.92 (25.69)")
(defun ed:QL:m2-fmt (m eng u / d r c s1 s2)
  (setq d (ed:QL:dec eng) r (ed:c1:cfg-get eng "rnd") c (ed:c1:cfg-get eng "comma"))
  (setq s1 (ed:QL:fmt m d r c)
        s2 (strcat (ed:QL:fmt (* (ed:QL:val s1) ed:QL:*py*) d r c) (if u "평" ""))
        s1 (strcat s1 (if u "㎡" "")))
  (cond ((= (ed:c1:cfg-get eng "unit") "py") s2)
        ((= (ed:c1:cfg-get eng "unit") "both") (strcat s1 " (" s2 ")"))
        (T s1))
)
;;; 단위 이름 (표 제목용)
(defun ed:QL:unit-name (eng)
  (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡, 평"))))
)
(defun ed:QL:area-str (a eng) (ed:QL:m2-str (ed:QL:m2 a eng) eng))
;;; 도면 단위 길이 → 숫자 문자열 (lu m = 소수, mm = 정수)
(defun ed:QL:len-str (l eng / m)
  (setq m (if (= (ed:c1:cfg-get eng "du") "m") l (/ l 1000.0)))
  (if (= (ed:c1:cfg-get eng "lu") "mm")
    (ed:QL:fmt (* m 1000.0) 0 (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma"))
    (ed:QL:fmt m (ed:QL:dec eng) (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma")))
)

;;; ---------- 객체 ----------
;;; 닫힌 객체인가 (열린 폴리선도 면적은 나오지만 '열린 객체'로 안내)
(defun ed:QL:closed-p (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond ((member tp '("CIRCLE" "REGION" "HATCH")) T)
        ((= tp "ELLIPSE") (equal (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2 pi) 1e-6))
        ((member tp '("LWPOLYLINE" "POLYLINE" "SPLINE"))
          (or (= 1 (logand 1 (cdr (assoc 70 ed))))
              (equal (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e) 1e-6)))
        (T nil))
)
;;; 객체 면적 (도면 단위) → (면적 닫힘) / nil.  vla Area (K12: 해치·영역은 vlax-curve 로 안 됨)
(defun ed:QL:area (e / o a)
  (if (and (setq o (ed:QL:obj e)) (setq a (ed:QL:try 'vla-get-Area (list o))) (numberp a))
    (list a (ed:QL:closed-p e)))
)
;;; 객체 길이 (도면 단위) / nil
(defun ed:QL:len (e / r)
  (setq r (vl-catch-all-apply '(lambda () (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))))
  (if (and (not (vl-catch-all-error-p r)) (numberp r)) r)
)
;;; 객체 범위 가운데 (월드) / nil
(defun ed:QL:center (e / o a b)
  (if (and (setq o (ed:QL:obj e)) (ed:QL:try 'vla-GetBoundingBox (list o 'a 'b)) a b)
    (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (vlax-safearray->list a) (vlax-safearray->list b)))
)
;;; 레이어 이름 (없으면 만듦). 빈 이름 = 현재 레이어
(defun ed:QL:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm))
           (setq ly (ed:QL:try 'vla-Add (list (vla-get-Layers (ed:QL:doc)) nm))) (/= ly T))
    (vl-catch-all-apply 'vla-put-Color (list ly 7)))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 문자 쓰기: 가운데 맞춤, pt(월드)·높이 h·각도 ang·레이어 lay → 객체 이름
(defun ed:QL:text (s pt h ang lay)
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 7 (getvar "TEXTSTYLE")) (cons 10 (ed:QL:3 pt)) (cons 11 (ed:QL:3 pt))
                  (cons 40 h) (cons 1 s) (cons 50 ang) '(72 . 1) '(73 . 2)))
)
;;; 결과 쓰기: 위치 찍기(P) / 도면 문자 골라 내용 바꾸기(T). Enter = 쓰지 않음
;;;  mode = 처음 물을 방식 → (만든·바꾼 객체 또는 nil, 이번에 쓴 방식)
(defun ed:QL:place (s h lay mode / p e)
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
      (p (ed:QL:text s (trans p 1 0) h 0.0 lay))
      ((and e (listp e))
        (if (and (wcmatch (cdr (assoc 0 (entget (car e)))) "TEXT,MTEXT") (not (ed:c1:locked-p (car e)))
                 (ed:QL:try 'vla-put-TextString (list (ed:QL:obj (car e)) s)))
          (car e)
          (progn (ed:c1:say "  → 문자(TEXT·MTEXT)가 아니거나 잠긴 레이어라 쓰지 않았습니다.") nil)))
      (T nil))
    mode)
)
;;; 선택 세트 → 객체 이름 목록
(defun ed:QL:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; ---------- CSV (엑셀 한글용 UTF-8 BOM, 사전 시험 K10) ----------
(defun ed:QL:csv-cell (s / i out ch)
  (if (or (vl-string-search "," s) (vl-string-search "\"" s))
    (progn
      (setq out "\"" i 1)
      (while (<= i (strlen s))
        (setq ch (substr s i 1) i (1+ i) out (strcat out (if (= ch "\"") "\"\"" ch))))
      (strcat out "\""))
    s)
)
;;; 줄들(칸 목록의 목록) → 경로 / nil
(defun ed:QL:csv-write (path rows / h)
  (if (and path (setq h (ed:c1:open path "w" "utf8-bom")))
    (progn
      (foreach r rows
        (write-line (vl-string-right-trim "," (apply 'strcat (mapcar '(lambda (c) (strcat (ed:QL:csv-cell c) ",")) r))) h))
      (close h)
      path))
)
;;; 저장 경로: dir = dwg(도면 폴더, 기본) / ask(저장 창, 지난 폴더 기억 last) → (경로 또는 nil  고친 cfg)
(defun ed:QL:csv-dest (cfg suffix / nm p)
  (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) "_" suffix ".csv"))
  (if (= (ed:c1:cfg-get cfg "dir") "ask")
    (progn
      (setq p (getfiled "CSV 저장" (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX")) nm) "csv" 1))
      (if p (setq cfg (ed:c1:cfg-set cfg "last" (vl-filename-directory p)))))
    (setq p (strcat (getvar "DWGPREFIX") nm)))
  (list p cfg)
)
;;; 표 모든 칸: 가운데 맞춤·문자 높이 h (사용감 확인 2026-11-02: 글자가 칸 아래로 붙음)
(defun ed:QL:tbl-cells (tb nr nc h / i j)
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

;;; 기본 설정 (키 . 문자열 값) — 기억함. 단위(도면 mm/m, 길이 표기 m/mm)·소수·문자 높이는 공통(ED_QE)
;;;   pos  : mid = 중간점 / user = 객체마다 점 찍기
;;;   side : up = 선 위 / down = 선 아래 / mid = 선 가운데 (선과 문자 사이 간격 = 문자 높이 × 0.5)
;;;   dir  : line = 선 방향 (거꾸로 읽히지 않게 자동으로 뒤집음) / h = 수평
;;;   seg  : 1 = 폴리선 구간마다 따로
;;;   pre / suf : 머리말·꼬리말 (예 L= , m)
;;;   lm   : set = 지정 레이어(lay, 기본 TXT) / obj = 객체와 같은 레이어 / cur = 현재 레이어
;;;   머리말·꼬리말 기본은 비움 = 숫자만 (관리자 결정 2026-11-02)
(setq ed:QL:*defaults* '(("pos" . "mid") ("side" . "up") ("dir" . "line") ("seg" . "0") ("pre" . "") ("suf" . "")
                         ("lm" . "set") ("lay" . "TXT")))
(setq ed:QL:*rule* '(("pos" "mid" "user") ("side" "up" "down" "mid") ("dir" "line" "h") ("seg" "0" "1") ("lm" "set" "obj" "cur")))

;;; 읽히는 각도로: 오른쪽 아래(270° 넘음)·왼쪽(90°~270°)을 뒤집어 (−90°, 90°]
(defun ed:QL:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((and (> a (+ (/ pi 2) 1e-9)) (<= a (+ (* 1.5 pi) 1e-9))) (- a pi))
        ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        (T a))
)
;;; 곡선 위 점 pt 의 진행 각도
(defun ed:QL:tan (e pt / d)
  (setq d (vl-catch-all-apply 'vlax-curve-getFirstDeriv (list e (vlax-curve-getParamAtPoint e (vlax-curve-getClosestPointTo e pt)))))
  (if (or (vl-catch-all-error-p d) (null d) (equal (list (car d) (cadr d)) '(0.0 0.0) 1e-12)) 0.0 (angle '(0.0 0.0) d))
)
;;; 문자 하나: 길이 l, 놓을 점 pt(월드, 선 위), 선 각도 tang, 붙일지 off-p → 만든 문자
(defun ed:QL:label (l pt tang off-p eng cfg lay / h ang off s)
  (setq h (ed:QL:th eng)
        ang (if (= (ed:c1:cfg-get cfg "dir") "h") 0.0 (ed:QL:read-ang tang))
        off (cond ((not off-p) 0.0) ((= (ed:c1:cfg-get cfg "side") "down") (- h)) ((= (ed:c1:cfg-get cfg "side") "mid") 0.0) (T h))
        s (strcat (ed:c1:cfg-get cfg "pre") (ed:QL:len-str l eng) (ed:c1:cfg-get cfg "suf")))
  (ed:QL:text s (polar pt (+ ang (/ pi 2)) off) h ang lay)
)
;;; 처리: 객체 하나에 길이 쓰기 → 만든 문자 목록. 폴리선 구간마다(seg)는 구간 가운데마다
(defun ed:QL:write (e eng cfg / ed lay out i n d0 d1 l pt p)
  (setq ed (entget e)
        lay (cond ((= (ed:c1:cfg-get cfg "lm") "cur") (getvar "CLAYER"))
                  ((= (ed:c1:cfg-get cfg "lm") "set") (ed:QL:layer (ed:c1:cfg-get cfg "lay")))
                  (T (cdr (assoc 8 ed)))))
  (cond
    ((and (= (ed:c1:cfg-get cfg "seg") "1") (member (cdr (assoc 0 ed)) '("LWPOLYLINE" "POLYLINE")))
      (setq i 0 n (fix (+ 0.5 (vlax-curve-getEndParam e))))
      (while (< i n)
        (setq d0 (vlax-curve-getDistAtParam e i) d1 (vlax-curve-getDistAtParam e (1+ i)) l (- d1 d0))
        (if (> l 1e-9)
          (setq pt (vlax-curve-getPointAtDist e (+ d0 (/ l 2.0)))
                out (cons (ed:QL:label l pt (ed:QL:tan e pt) T eng cfg lay) out)))
        (setq i (1+ i))))
    ((and (setq l (ed:QL:len e)) (> l 1e-9))
      (if (= (ed:c1:cfg-get cfg "pos") "user")
        (progn
          (redraw e 3)
          (setq p (getpoint "\n이 객체의 길이를 쓸 위치 (Enter = 건너뜀): "))
          (redraw e 4)
          (if p (setq p (trans p 1 0) out (list (ed:QL:label l p (ed:QL:tan e p) nil eng cfg lay)))))
        (setq pt (vlax-curve-getPointAtDist e (/ l 2.0))
              out (list (ed:QL:label l pt (ed:QL:tan e pt) T eng cfg lay))))))
  (reverse out)
)

(defun ed:QL:show (cfg)
  (strcat (if (= (ed:c1:cfg-get cfg "pos") "user") "점 찍기" "중간점")
          " / " (cdr (assoc (ed:c1:cfg-get cfg "side") '(("up" . "선 위") ("down" . "선 아래") ("mid" . "선 가운데"))))
          " / " (if (= (ed:c1:cfg-get cfg "dir") "h") "수평" "선 방향")
          (if (= (ed:c1:cfg-get cfg "seg") "1") " / 폴리선 구간마다" "")
          " / 머리말 '" (ed:c1:cfg-get cfg "pre") "' 꼬리말 '" (ed:c1:cfg-get cfg "suf") "'"
          " / 레이어 " (cdr (assoc (ed:c1:cfg-get cfg "lm") '(("obj" . "객체와 같게") ("cur" . "현재") ("set" . "지정"))))
          (if (= (ed:c1:cfg-get cfg "lm") "set") (strcat " " (ed:c1:cfg-get cfg "lay")) ""))
)
;;; 기능 칸 (위치·방향·문자·레이어)
(defun ed:QL:fdcl ()
  (append
    (list "  : boxed_column {" "    label = \"길이 문자 위치\";")
    (ed:QL:rrow "위치" "pos" '(("pmid" "선 중간점") ("puser" "객체마다 점 찍기")))
    (ed:QL:rrow "선 기준" "side" '(("sup" "선 위") ("sdown" "선 아래") ("smid" "선 가운데")))
    (ed:QL:rrow "방향" "dir" '(("aline" "선 방향 (거꾸로 안 읽히게)") ("ah" "수평")))
    (list "    : toggle { key = \"seg\"; label = \"폴리선은 구간마다 따로\"; }"
          "  }"
          "  : boxed_column {" "    label = \"쓰는 문자\";"
          "    : edit_box { key = \"pre\"; label = \"머리말 (예 L=)\"; edit_width = 20; }"
          "    : edit_box { key = \"suf\"; label = \"꼬리말 (예 m)\"; edit_width = 20; }")
    (ed:QL:rrow "레이어" "lm" '(("lset" "지정") ("lobj" "객체와 같게") ("lcur" "현재")))
    (list "    : edit_box { key = \"lay\"; label = \"지정 레이어 이름 (비우면 현재 레이어)\"; edit_width = 20; }"
          "  }"))
)
(defun ed:QL:fput (cfg)
  (set_tile "pos" (strcat "p" (ed:c1:cfg-get cfg "pos")))
  (set_tile "side" (strcat "s" (ed:c1:cfg-get cfg "side")))
  (set_tile "dir" (strcat "a" (ed:c1:cfg-get cfg "dir")))
  (set_tile "lm" (strcat "l" (ed:c1:cfg-get cfg "lm")))
  (foreach k '("seg" "pre" "suf" "lay") (set_tile k (ed:c1:cfg-get cfg k)))
)
(defun ed:QL:fread (cfg / v)
  (if (member (setq v (get_tile "pos")) '("pmid" "puser")) (setq cfg (ed:c1:cfg-set cfg "pos" (substr v 2))))
  (if (member (setq v (get_tile "side")) '("sup" "sdown" "smid")) (setq cfg (ed:c1:cfg-set cfg "side" (substr v 2))))
  (if (member (setq v (get_tile "dir")) '("aline" "ah")) (setq cfg (ed:c1:cfg-set cfg "dir" (substr v 2))))
  (if (member (setq v (get_tile "lm")) '("lset" "lobj" "lcur")) (setq cfg (ed:c1:cfg-set cfg "lm" (substr v 2))))
  (setq cfg (ed:c1:cfg-set cfg "seg" (if (= (get_tile "seg") "1") "1" "0")))
  (foreach k '("pre" "suf") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  (setq cfg (ed:c1:cfg-set cfg "lay" (vl-string-trim " " (get_tile "lay"))))
  cfg
)
;;; ---------- 설정 대화창 (빈 Enter) — 공통 설정 칸은 ED_QAT·QI·QL 이 같은 코드 (고칠 때 함께, ED_QA·QO 는 길이 표기 칸 없음) ----------
;;;  0.2.0 명령창 글자 설정 → 대화창 (관리자 2026-11-17)
(setq ed:QL:*tmp* nil)   ; 대화창 임시 DCL 파일
(defun ed:QL:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
;;; 이름 칸 + 단추 줄
(defun ed:QL:rrow (lab key btns)
  (append (list "    : row {"
                (strcat "      : text { label = \"" lab "\"; width = 14; fixed_width = true; }")
                (strcat "      : radio_row { key = \"" key "\";"))
          (mapcar '(lambda (b) (ed:QL:radio (car b) (cadr b))) btns)
          (list "      }" "    }"))
)
;;; 공통 설정 칸 (ED_QE: 면적 단위·도면 단위·길이 표기·소수 처리·소수 자리·쉼표·문자 높이)
(defun ed:QL:eng-dcl ()
  (append
    (list "  : boxed_column {"
          "    label = \"공통 설정 (ED_QA·QO·QAT·QI·QL 이 함께 씀)\";")
    (ed:QL:rrow "면적 단위" "unit" '(("m2" "㎡") ("py" "평") ("both" "㎡ (평)")))
    (ed:QL:rrow "도면 단위" "du" '(("dmm" "mm") ("dm" "m")))
    (ed:QL:rrow "길이 표기" "lu" '(("lum" "m (소수)") ("lumm" "mm (정수)")))
    (ed:QL:rrow "소수 처리" "rnd" '(("round" "반올림") ("floor" "내림") ("ceil" "올림")))
    (list "    : row {"
          "      : edit_box { key = \"dec\"; label = \"소수 자리 (0~6)\"; edit_width = 4; }"
          "      : toggle { key = \"comma\"; label = \"천 단위 쉼표\"; }"
          "    }"
          "    : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
          "  }"))
)
;;; 대화창 전체 = 기능 칸 + 공통 칸 + 안내 줄
(defun ed:QL:dcl ()
  (append (list "ed_ql : dialog {" "  label = \"길이 문자 넣기 설정 (ED_QL)\";")
          (ed:QL:fdcl)
          (ed:QL:eng-dcl)
          (list "  : text { key = \"msg\"; width = 70; }" "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }" "}"))
)
;;; 공통 설정 → 화면 / 화면 → 공통 설정
(defun ed:QL:eng-put (eng)
  (set_tile "unit" (ed:c1:cfg-get eng "unit"))
  (set_tile "du" (strcat "d" (ed:c1:cfg-get eng "du")))
  (set_tile "lu" (strcat "lu" (ed:c1:cfg-get eng "lu")))
  (set_tile "rnd" (ed:c1:cfg-get eng "rnd"))
  (set_tile "dec" (itoa (ed:QL:dec eng)))
  (set_tile "comma" (ed:c1:cfg-get eng "comma"))
  (set_tile "tht" (ed:c1:cfg-get eng "tht"))
)
(defun ed:QL:eng-read (eng / v)
  (if (member (setq v (get_tile "unit")) '("m2" "py" "both")) (setq eng (ed:c1:cfg-set eng "unit" v)))
  (if (member (setq v (get_tile "du")) '("dmm" "dm")) (setq eng (ed:c1:cfg-set eng "du" (substr v 2))))
  (if (member (setq v (get_tile "lu")) '("lum" "lumm")) (setq eng (ed:c1:cfg-set eng "lu" (substr v 3))))
  (if (member (setq v (get_tile "rnd")) '("round" "floor" "ceil")) (setq eng (ed:c1:cfg-set eng "rnd" v)))
  (setq eng (ed:c1:cfg-set eng "comma" (if (= (get_tile "comma") "1") "1" "0")))
  (foreach k '("dec" "tht") (setq eng (ed:c1:cfg-set eng k (vl-string-trim " " (get_tile k)))))
  eng
)
;;; 설정 → 화면 / 화면 → (eng cfg)
(defun ed:QL:d-put (eng cfg) (ed:QL:fput cfg) (ed:QL:eng-put eng))
(defun ed:QL:d-read (eng cfg) (list (ed:QL:eng-read eng) (ed:QL:fread cfg)))
;;; 값 확인 → 안내 글자 / nil
(defun ed:QL:chk (eng / d v)
  (setq d (ed:c1:cfg-get eng "dec"))
  (cond ((not (and d (wcmatch d "#") (<= (atoi d) 6))) "소수 자리는 0~6 숫자로 적습니다.")
        ((not (and (setq v (distof (ed:c1:cfg-get eng "tht") 2)) (> v 0))) "문자 높이는 0보다 큰 숫자로 적습니다."))
)
(defun ed:QL:d-show (r / e)
  (setq e (ed:QL:chk (car r)))
  (set_tile "msg" (if e (strcat "확인 필요: " e) "[확인] = 저장하고 객체 선택으로 / [닫기] = 바꾸지 않음"))
  e
)
;;; 대화창 → (eng cfg) / nil (취소·열지 못함)
(defun ed:QL:dialog (eng cfg / id st r)
  (setq st 0 id -1 r (list eng cfg) ed:QL:*tmp* (ed:c1:dcl-write (ed:QL:dcl)))
  (cond
    ((null ed:QL:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:QL:*tmp*)) 0) (not (new_dialog "ed_ql" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (ed:QL:d-put eng cfg)
     (ed:QL:d-show r)
     (foreach k '("dec" "tht") (action_tile k "(ed:QL:d-show (ed:QL:d-read eng cfg))"))
     (action_tile "accept" "(setq r (ed:QL:d-read eng cfg)) (if (null (ed:QL:d-show r)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:QL:*tmp* (ed:c1:dcl-delete ed:QL:*tmp*))
  (if (= st 1) r)
)
;;; 설정: 대화창 → 저장(공통 ED_QE·기능 ED_QL) → (eng cfg). 취소면 그대로
(defun ed:QL:settings (eng cfg / r)
  (if (setq r (ed:QL:dialog eng cfg))
    (progn
      (setq eng (ed:QL:fix (car r) ed:QL:*eng-rule*) cfg (ed:QL:fix (cadr r) ed:QL:*rule*))
      (setq eng (ed:c1:cfg-set eng "dec" (itoa (ed:QL:dec eng))))
      (ed:c1:cfg-save "ED_QE" eng)
      (ed:c1:cfg-save "ED_QL" cfg)
      (ed:c1:say (strcat "[ED_QL] 설정 저장 — " (ed:QL:eng-show eng) " / " (ed:QL:show cfg)))))
  (list eng cfg)
)

;;; ---------- 명령 ----------
(defun c:ED_QL (/ *error* st eng cfg flt ss r n k)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QL] 오류: " msg)))
    (princ))
  (setq eng (ed:QL:eng-load) cfg (ed:QL:fix (ed:c1:cfg-load "ED_QL" ed:QL:*defaults*) ed:QL:*rule*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq flt (list (cons 0 ed:QL:*len-types*)) n 0 k 0)
  (ed:c1:say (strcat "[ED_QL] 길이 문자 넣기 — " (ed:QL:eng-show eng) " / " (ed:QL:show cfg)))
  (ed:c1:say "  길이를 쓸 객체 선택 (빈 Enter = 설정 창)")
  (setq ss (ssget flt))
  (if (null ss)
    (progn
      (setq r (ed:QL:settings eng cfg) eng (car r) cfg (cadr r))
      (ed:c1:say "  길이를 쓸 객체 선택 (빈 Enter = 끝)")
      (setq ss (ssget flt))))
  (if ss
    (progn
      (foreach e (ed:QL:ss-list ss)
        (setq r (ed:QL:write e eng cfg))
        (if r (setq n (1+ n) k (+ k (length r)))))
      (ed:c1:say (strcat "[ED_QL] 객체 " (itoa n) "개에 길이 " (itoa k) "개 씀"
                         (if (< n (sslength ss)) (strcat " (건너뜀 " (itoa (- (sslength ss) n)) ")") ""))))
    (ed:c1:say "  → 선택한 객체가 없습니다."))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 길이 문자 넣기 로드 완료 — 명령: ED_QL")
(princ)
