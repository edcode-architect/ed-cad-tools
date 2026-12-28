;;;@ID        ED_QO
;;;@이름      면적 (객체 선택)
;;;@분류      Quantity
;;;@명령      ED_QO
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G5)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 문자 높이 한 칸(기본 300) 직접 입력 — 문자 크기(mm)·도면 축척(K) 칸·안내 뺌, 기억한 값은 크기 × 축척으로 옮김 / 면적표 제목 직접 입력(비우면 면적표 + 단위) (관리자 2026-11-18) / 0.2.0 위치 묻기에 문자 크기(H), '쓰지 않음' 뺌 — Enter = 객체 중심 / 개별 면적: 위치를 찍으면 선택한 순서로 번호 + 그 자리에 면적표, Enter = 객체 중심마다 면적 / 빈 Enter 설정을 대화창으로 / 시작 묻기에 합산(A)·개별(E)·설정(S) 글자 옵션 (관리자 2026-11-17) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 결과 문자 TXT 레이어(7번색) 기본 / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체의 면적을 합산해 쓰거나(기본), 객체마다 씁니다(설정 '개별 면적').
;;; 사용법 : ED_QO → [합산] 객체 선택 또는 [합산(A)/개별(E)/설정(S)] <설정>  (A·E 는 바꾸고 기억, S·Enter = 설정 대화창)
;;;          (합산) 결과 쓸 위치 또는 [문자 선택(T)/문자 높이(H)] <객체 중심>
;;;          (개별) 번호·면적표 놓을 위치 또는 [문자 높이(H)] <객체 중심>
;;;                 위치를 찍으면 선택한 순서대로 객체 중심에 번호, 찍은 곳에 면적표 / Enter 면 객체 중심마다 면적
;;; 대상   : 폴리선·원·타원·스플라인·영역·해치. 열린 폴리선은 닫힌 것으로 보고 세고 개수 안내
;;; 필드   : 객체 중심에 쓰는 개별 면적을 필드로(설정) — 객체를 고치면 면적 문자도 바뀜. ㎡ 또는 평 하나일 때만, 반올림만
;;; 기억   : 합산/개별, 번호 모양, 필드, 머리말·꼬리말, 레이어, 쓰기 방식 (단위·소수·문자 높이는 공통 ED_QE)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [면적·길이 공통 QE]는 ED_QA·QO·QAT·QI·QL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QO: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QO — 이 아래만 수정합니다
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
(setq ed:QO:*eng* '(("unit" . "m2") ("du" . "mm") ("dec" . "2") ("rnd" . "round") ("comma" . "0")
                    ("th" . "3") ("scl" . "100") ("tht" . "") ("lu" . "m")))
(setq ed:QO:*eng-rule* '(("unit" "m2" "py" "both") ("du" "mm" "m") ("rnd" "round" "floor" "ceil")
                         ("comma" "0" "1") ("lu" "m" "mm")))
(setq ed:QO:*py* (/ 121.0 400.0))
;;; 쓰는 문자·표의 레이어 (관리자 결정 2026-11-02: 문자 TXT, 표 FOM, 둘 다 7번색). 없으면 7번색으로 만듦
(setq ed:QO:*txt-layer* "TXT")
(setq ed:QO:*tbl-layer* "FOM")
;;; 면적을 낼 수 있는 객체 / 길이를 잴 수 있는 객체
(setq ed:QO:*area-types* "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,REGION,HATCH")
(setq ed:QO:*len-types* "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE")
;;; 공통 설정 글자 (기능 설정 글자와 겹치지 않게)
(setq ed:QO:*eng-kw* "U D C R M H L")
(setq ed:QO:*eng-kp* "단위(U)/도면 단위(D)/소수(C)/처리(R)/쉼표(M)/문자 높이(H)/길이 표기(L)")

(defun ed:QO:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QO:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QO:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
(defun ed:QO:space (/ doc)
  (setq doc (ed:QO:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:QO:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:QO:p3 (p) (vlax-3d-point (ed:QO:3 p)))

;;; ---------- 설정 ----------
;;; 값이 정해진 목록 밖이면 기본값(목록 첫째)으로
(defun ed:QO:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 문자 높이(tht)가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
(defun ed:QO:eng-load (/ eng)
  (setq eng (ed:QO:fix (ed:c1:cfg-load "ED_QE" ed:QO:*eng*) ed:QO:*eng-rule*))
  (if (not (distof (ed:c1:cfg-get eng "tht") 2))
    (setq eng (ed:c1:cfg-set eng "tht" (ed:QO:hstr (* (ed:QO:num eng "th" 3.0) (ed:QO:num eng "scl" 100.0))))))
  eng
)
(defun ed:QO:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
(defun ed:QO:dec (eng) (max 0 (min 6 (atoi (ed:c1:cfg-get eng "dec")))))
(defun ed:QO:th (eng) (ed:QO:num eng "tht" 300.0))
;;; 높이 숫자 → 글자 (소수 2자리까지, 끝 0 뺌: 300 · 2.5)
(defun ed:QO:hstr (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:QO:flip (cfg key a b) (ed:c1:cfg-set cfg key (if (= (ed:c1:cfg-get cfg key) a) b a)))
;;; 문자 묻기: Enter = 그대로, 공백 하나 = 비움
(defun ed:QO:ask-str (msg cur / s)
  (setq s (getstring T (strcat "\n" msg " (공백 하나 = 비움) <" cur ">: ")))
  (cond ((= s "") cur) ((= (vl-string-trim " " s) "") "") (T s))
)
(defun ed:QO:eng-show (eng)
  (strcat (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡ (평)"))))
          " / 도면 " (ed:c1:cfg-get eng "du") " / 소수 " (itoa (ed:QO:dec eng))
          (cdr (assoc (ed:c1:cfg-get eng "rnd") '(("round" . " 반올림") ("floor" . " 내림") ("ceil" . " 올림"))))
          (if (= (ed:c1:cfg-get eng "comma") "1") " 쉼표" "")
          " / 길이 " (ed:c1:cfg-get eng "lu") " / 문자 높이 " (ed:c1:cfg-get eng "tht"))
)
;;; 공통 설정 한 가지 바꾸고 저장 → eng
(defun ed:QO:eng-set (eng kw / v)
  (cond
    ((= kw "U")
      (initget "M P B")
      (setq v (getkword "\n면적 단위 [㎡(M)/평(P)/㎡와평(B)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "unit" (cdr (assoc v '(("M" . "m2") ("P" . "py") ("B" . "both"))))))))
    ((= kw "D") (setq eng (ed:QO:flip eng "du" "mm" "m")))
    ((= kw "C")
      (initget 4)
      (setq v (getint (strcat "\n결과 소수 자리 (0~6) <" (itoa (ed:QO:dec eng)) ">: ")))
      (if v (setq eng (ed:c1:cfg-set eng "dec" (itoa (min v 6))))))
    ((= kw "R")
      (initget "R F C")
      (setq v (getkword "\n소수 처리 [반올림(R)/내림(F)/올림(C)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "rnd" (cdr (assoc v '(("R" . "round") ("F" . "floor") ("C" . "ceil"))))))))
    ((= kw "M") (setq eng (ed:QO:flip eng "comma" "0" "1")))
    ((= kw "H")
      (setq v (getreal (strcat "\n문자 높이 <" (ed:c1:cfg-get eng "tht") ">: ")))
      (if (and v (> v 0)) (setq eng (ed:c1:cfg-set eng "tht" (ed:QO:hstr v)))))
    ((= kw "L") (setq eng (ed:QO:flip eng "lu" "m" "mm"))))
  (ed:c1:cfg-save "ED_QE" eng)
  eng
)

;;; ---------- 숫자 ----------
(defun ed:QO:flr (x) (- x (rem x 1.0)))
(defun ed:QO:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
;;; 숫자 v → 문자열 (소수 d 자리, rnd 처리, cm "1" = 쉼표). rtos 의 DIMZIN 영향을 받지 않게 직접 만듦
(defun ed:QO:fmt (v d rnd cm / x eps n s i)
  (setq x (* (abs v) (expt 10.0 d)) eps (max 1e-7 (* x 1e-12)))
  (setq n (cond ((= rnd "floor") (ed:QO:flr (+ x eps)))
                ((= rnd "ceil") (if (> (- x (ed:QO:flr x)) eps) (+ 1.0 (ed:QO:flr x)) (ed:QO:flr x)))
                (T (ed:QO:flr (+ x 0.5 eps)))))
  (setq s (rtos n 2 0))
  (while (<= (strlen s) d) (setq s (strcat "0" s)))
  (setq i (- (strlen s) d))
  (strcat (if (and (< v 0) (> n 0)) "-" "")
          (if (= cm "1") (ed:QO:commas (substr s 1 i)) (substr s 1 i))
          (if (> d 0) (strcat "." (substr s (1+ i))) ""))
)
(defun ed:QO:val (s) (atof (vl-list->string (vl-remove 44 (vl-string->list s)))))
;;; 도면 단위 면적 → ㎡
(defun ed:QO:m2 (a eng) (if (= (ed:c1:cfg-get eng "du") "m") a (/ a 1e6)))
;;; 결과 자리수로 처리한 ㎡ 값 (표의 소계·합계가 칸 숫자의 합이 되게)
(defun ed:QO:m2r (m eng) (ed:QO:val (ed:QO:fmt m (ed:QO:dec eng) (ed:c1:cfg-get eng "rnd") "0")))
;;; ㎡ 값 → "84.92㎡" / "25.69평" / "84.92㎡ (25.69평)". 평은 처리한 ㎡ 숫자에서 환산 (ED_M2P 와 같은 결과)
(defun ed:QO:m2-str (m eng / d r c s1 s2)
  (ed:QO:m2-fmt m eng T)
)
;;; ㎡ 값 → 숫자 문자열. unit 글자를 붙일지 u (nil = 숫자만, 표 칸용: "84.92" / "25.69" / "84.92 (25.69)")
(defun ed:QO:m2-fmt (m eng u / d r c s1 s2)
  (setq d (ed:QO:dec eng) r (ed:c1:cfg-get eng "rnd") c (ed:c1:cfg-get eng "comma"))
  (setq s1 (ed:QO:fmt m d r c)
        s2 (strcat (ed:QO:fmt (* (ed:QO:val s1) ed:QO:*py*) d r c) (if u "평" ""))
        s1 (strcat s1 (if u "㎡" "")))
  (cond ((= (ed:c1:cfg-get eng "unit") "py") s2)
        ((= (ed:c1:cfg-get eng "unit") "both") (strcat s1 " (" s2 ")"))
        (T s1))
)
;;; 단위 이름 (표 제목용)
(defun ed:QO:unit-name (eng)
  (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡, 평"))))
)
(defun ed:QO:area-str (a eng) (ed:QO:m2-str (ed:QO:m2 a eng) eng))
;;; 도면 단위 길이 → 숫자 문자열 (lu m = 소수, mm = 정수)
(defun ed:QO:len-str (l eng / m)
  (setq m (if (= (ed:c1:cfg-get eng "du") "m") l (/ l 1000.0)))
  (if (= (ed:c1:cfg-get eng "lu") "mm")
    (ed:QO:fmt (* m 1000.0) 0 (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma"))
    (ed:QO:fmt m (ed:QO:dec eng) (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma")))
)

;;; ---------- 객체 ----------
;;; 닫힌 객체인가 (열린 폴리선도 면적은 나오지만 '열린 객체'로 안내)
(defun ed:QO:closed-p (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond ((member tp '("CIRCLE" "REGION" "HATCH")) T)
        ((= tp "ELLIPSE") (equal (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2 pi) 1e-6))
        ((member tp '("LWPOLYLINE" "POLYLINE" "SPLINE"))
          (or (= 1 (logand 1 (cdr (assoc 70 ed))))
              (equal (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e) 1e-6)))
        (T nil))
)
;;; 객체 면적 (도면 단위) → (면적 닫힘) / nil.  vla Area (K12: 해치·영역은 vlax-curve 로 안 됨)
(defun ed:QO:area (e / o a)
  (if (and (setq o (ed:QO:obj e)) (setq a (ed:QO:try 'vla-get-Area (list o))) (numberp a))
    (list a (ed:QO:closed-p e)))
)
;;; 객체 길이 (도면 단위) / nil
(defun ed:QO:len (e / r)
  (setq r (vl-catch-all-apply '(lambda () (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))))
  (if (and (not (vl-catch-all-error-p r)) (numberp r)) r)
)
;;; 객체 범위 가운데 (월드) / nil
(defun ed:QO:center (e / o a b)
  (if (and (setq o (ed:QO:obj e)) (ed:QO:try 'vla-GetBoundingBox (list o 'a 'b)) a b)
    (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (vlax-safearray->list a) (vlax-safearray->list b)))
)
;;; 레이어 이름 (없으면 만듦). 빈 이름 = 현재 레이어
(defun ed:QO:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm))
           (setq ly (ed:QO:try 'vla-Add (list (vla-get-Layers (ed:QO:doc)) nm))) (/= ly T))
    (vl-catch-all-apply 'vla-put-Color (list ly 7)))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 문자 쓰기: 가운데 맞춤, pt(월드)·높이 h·각도 ang·레이어 lay → 객체 이름
(defun ed:QO:text (s pt h ang lay)
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 7 (getvar "TEXTSTYLE")) (cons 10 (ed:QO:3 pt)) (cons 11 (ed:QO:3 pt))
                  (cons 40 h) (cons 1 s) (cons 50 ang) '(72 . 1) '(73 . 2)))
)
;;; 결과 쓰기: 위치 찍기(P) / 도면 문자 골라 내용 바꾸기(T). Enter = 쓰지 않음
;;;  mode = 처음 물을 방식 → (만든·바꾼 객체 또는 nil, 이번에 쓴 방식)
(defun ed:QO:place (s h lay mode / p e)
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
      (p (ed:QO:text s (trans p 1 0) h 0.0 lay))
      ((and e (listp e))
        (if (and (wcmatch (cdr (assoc 0 (entget (car e)))) "TEXT,MTEXT") (not (ed:c1:locked-p (car e)))
                 (ed:QO:try 'vla-put-TextString (list (ed:QO:obj (car e)) s)))
          (car e)
          (progn (ed:c1:say "  → 문자(TEXT·MTEXT)가 아니거나 잠긴 레이어라 쓰지 않았습니다.") nil)))
      (T nil))
    mode)
)
;;; 선택 세트 → 객체 이름 목록
(defun ed:QO:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; ---------- CSV (엑셀 한글용 UTF-8 BOM, 사전 시험 K10) ----------
(defun ed:QO:csv-cell (s / i out ch)
  (if (or (vl-string-search "," s) (vl-string-search "\"" s))
    (progn
      (setq out "\"" i 1)
      (while (<= i (strlen s))
        (setq ch (substr s i 1) i (1+ i) out (strcat out (if (= ch "\"") "\"\"" ch))))
      (strcat out "\""))
    s)
)
;;; 줄들(칸 목록의 목록) → 경로 / nil
(defun ed:QO:csv-write (path rows / h)
  (if (and path (setq h (ed:c1:open path "w" "utf8-bom")))
    (progn
      (foreach r rows
        (write-line (vl-string-right-trim "," (apply 'strcat (mapcar '(lambda (c) (strcat (ed:QO:csv-cell c) ",")) r))) h))
      (close h)
      path))
)
;;; 저장 경로: dir = dwg(도면 폴더, 기본) / ask(저장 창, 지난 폴더 기억 last) → (경로 또는 nil  고친 cfg)
(defun ed:QO:csv-dest (cfg suffix / nm p)
  (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) "_" suffix ".csv"))
  (if (= (ed:c1:cfg-get cfg "dir") "ask")
    (progn
      (setq p (getfiled "CSV 저장" (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX")) nm) "csv" 1))
      (if p (setq cfg (ed:c1:cfg-set cfg "last" (vl-filename-directory p)))))
    (setq p (strcat (getvar "DWGPREFIX") nm)))
  (list p cfg)
)
;;; 표 모든 칸: 가운데 맞춤·문자 높이 h (사용감 확인 2026-11-02: 글자가 칸 아래로 붙음)
(defun ed:QO:tbl-cells (tb nr nc h / i j)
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
;;;   show : sum = 합산 하나 쓰기 (기본 — 여러 객체를 선택해도 합산) / each = 개별 면적
;;;          개별: 위치를 찍으면 선택한 순서대로 객체 중심에 번호 + 찍은 곳에 면적표 / Enter = 객체 중심마다 면적
;;;   nf   : 개별 면적 번호 모양 n = 1 2 3 / c = ① ② ③ (20 넘으면 (21), ED_QAT 와 같음)
;;;   fld  : 1 = 객체 중심에 쓰는 개별 면적을 필드로 (객체를 고치면 면적 문자도 바뀜 — 사전 시험 K9, 관리자 결정 Q-Q3)
;;;   pre / suf / lay : 머리말·꼬리말·레이어(비움 = 현재 레이어). 면적표 칸은 숫자만, 단위는 제목에 (ED_QAT 와 같음)
;;;   wr   : 합산 결과 위치 묻기를 P = 위치 찍기 / T = 문자 선택 으로 시작 (지난번 것 기억)
(setq ed:QO:*defaults* '(("show" . "sum") ("nf" . "n") ("fld" . "0") ("pre" . "") ("suf" . "") ("lay" . "TXT") ("wr" . "P") ("ttl" . "")))
(setq ed:QO:*rule* '(("show" "sum" "each") ("nf" "n" "c") ("fld" "0" "1") ("wr" "P" "T")))
;;; 면적표 (ED_QAT 와 같은 모양: 제목 면적표(㎡), 모든 칸 가운데 맞춤, 표는 FOM 레이어)
(setq ed:QO:*circled* "①②③④⑤⑥⑦⑧⑨⑩⑪⑫⑬⑭⑮⑯⑰⑱⑲⑳")
(setq ed:QO:*circ-tbl* 1.5)   ; 원문자 높이 = 문자 높이 × 이 값 (표 번호 칸·객체 중심 번호, ED_QAT 와 같음)
(setq ed:QO:*col-pad* 2.0)    ; 칸 너비 = 가장 긴 글자 폭 + 문자 높이 × 이 값 (양쪽 여백 합)
(setq ed:QO:*col-min* 4.0)    ; 칸 최소 너비 = 문자 높이 × 이 값
(setq ed:QO:*row-h* 2.5)      ; 표 줄 높이 = 문자 높이 × 이 값
(setq ed:QO:*tmp* nil)        ; 대화창 임시 DCL 파일

;;; 처리: 객체 목록 → ((객체 면적 닫힘) …)  면적을 못 내는 객체는 뺌. 순서 = 선택한 순서
(defun ed:QO:collect (lst / out a)
  (foreach e lst (if (setq a (ed:QO:area e)) (setq out (cons (list e (car a) (cadr a)) out))))
  (reverse out)
)
;;; 객체 번호 문자열 (64비트: GetObjectIdString, 안 되면 ObjectID)
(defun ed:QO:id (o / r)
  (setq r (vl-catch-all-apply 'vla-GetObjectIdString (list (vla-get-Utility (ed:QO:doc)) o :vlax-false)))
  (if (or (vl-catch-all-error-p r) (/= (type r) 'STR))
    (setq r (vl-catch-all-apply '(lambda () (itoa (vla-get-ObjectID o))))))
  (if (= (type r) 'STR) r)
)
;;; 면적 필드 글자 (K9 형식 %lu2%pr2%ps[,㎡]%ct8[1.0E-006]) / nil (㎡ (평) 함께 쓰기는 필드 하나로 안 됨)
;;;  필드는 반올림만 됩니다 (내림·올림 설정은 일반 문자에만)
(defun ed:QO:field (o eng pre suf / id u ct)
  (setq u (ed:c1:cfg-get eng "unit"))
  (if (and (/= u "both") (setq id (ed:QO:id o)))
    (progn
      (setq ct (if (= u "py")
                 (if (= (ed:c1:cfg-get eng "du") "m") "0.3025" "3.025E-007")
                 (if (= (ed:c1:cfg-get eng "du") "m") "1" "1.0E-006")))
      (strcat "%<\\AcObjProp Object(%<\\_ObjId " id ">%).Area \\f \"%lu2%pr" (itoa (ed:QO:dec eng))
              (if (= (ed:c1:cfg-get eng "comma") "1") "%th44" "")
              "%ps[" pre "," (if (= u "py") "평" "㎡") suf "]%ct8[" ct "]\">%")))
)
;;; 처리: 개별 면적 하나 쓰기 (객체 범위 가운데) → 만든 객체 / nil
(defun ed:QO:write-each (it eng cfg / c h lay s fs m)
  (setq c (ed:QO:center (car it)) h (ed:QO:th eng) lay (ed:QO:layer (ed:c1:cfg-get cfg "lay")))
  (if c
    (if (and (= (ed:c1:cfg-get cfg "fld") "1")
             (setq fs (ed:QO:field (ed:QO:obj (car it)) eng (ed:c1:cfg-get cfg "pre") (ed:c1:cfg-get cfg "suf")))
             (setq m (ed:QO:try 'vla-AddMText (list (ed:QO:space) (ed:QO:p3 c) 0.0 fs)))
             (/= m T))
      (progn
        (vla-put-Height m h)
        (vla-put-AttachmentPoint m 5)
        (vla-put-InsertionPoint m (ed:QO:p3 c))
        (vla-put-Layer m lay)
        (vlax-vla-object->ename m))
      (progn
        (setq s (strcat (ed:c1:cfg-get cfg "pre") (ed:QO:area-str (cadr it) eng) (ed:c1:cfg-get cfg "suf")))
        (ed:QO:text s c h 0.0 lay))))
)

;;; ※ 아래 '합산'·'개별 면적'·'설정 대화창' 은 ED_QA 에도 같은 코드 (글자만 '영역 중심'·해치 남김) — 고칠 때 함께
;;; ---------- 합산 ----------
;;; 여러 객체 범위 전체의 가운데 (월드) / nil — 합산 결과의 '객체 중심' (하나면 그 객체 범위 가운데)
(defun ed:QO:center-all (items / o a b lo hi)
  (foreach it items
    (setq a nil b nil)
    (if (and (setq o (ed:QO:obj (car it))) (ed:QO:try 'vla-GetBoundingBox (list o 'a 'b)) a b)
      (setq a (vlax-safearray->list a) b (vlax-safearray->list b)
            lo (if lo (mapcar 'min lo a) a) hi (if hi (mapcar 'max hi b) b))))
  (if lo (mapcar '(lambda (x y) (/ (+ x y) 2.0)) lo hi))
)
;;; 문자(TEXT·MTEXT)이고 잠기지 않았으면 내용을 s 로 바꿈 → 객체 이름 / nil
(defun ed:QO:put-text (e s)
  (if (and (wcmatch (cdr (assoc 0 (entget e))) "TEXT,MTEXT") (not (ed:c1:locked-p e))
           (ed:QO:try 'vla-put-TextString (list (ed:QO:obj e) s)))
    e)
)
;;; 처리: 합산 결과 쓰기 — 위치 찍기(P) / 도면 문자 선택해 내용 바꾸기(T) / 문자 높이(H) / Enter = 객체 중심 c
;;;  mode = 처음 물을 방식. 빈 곳을 찍으면(문자 선택) 다시 물음 → (만든·바꾼 객체 또는 nil  이번에 쓴 방식  eng)
(defun ed:QO:put-sum (s c eng lay mode / p e r done cen)
  (while (not done)
    (if (= mode "T")
      (progn
        (setvar "ERRNO" 0)
        (initget "P H")
        (setq e (entsel (strcat "\n결과 [" s "] 넣을 문자 선택 또는 [위치 찍기(P)/문자 높이(H)] <객체 중심>: ")))
        (cond ((= e "P") (setq mode "P"))
              ((= e "H") (setq eng (ed:QO:eng-set eng "H")))
              ((and (null e) (= (getvar "ERRNO") 7)) (ed:c1:say "  → 찍은 곳에 객체가 없습니다. 다시 선택하세요."))
              ((null e) (setq done T cen T))
              ((setq r (ed:QO:put-text (car e) s)) (setq done T))
              (T (ed:c1:say "  → 문자(TEXT·MTEXT)가 아니거나 잠긴 레이어입니다. 다시 선택하세요."))))
      (progn
        (initget "T H")
        (setq p (getpoint (strcat "\n결과 [" s "] 쓸 위치 또는 [문자 선택(T)/문자 높이(H)] <객체 중심>: ")))
        (cond ((= p "T") (setq mode "T"))
              ((= p "H") (setq eng (ed:QO:eng-set eng "H")))
              (p (setq r (ed:QO:text s (trans p 1 0) (ed:QO:th eng) 0.0 lay) done T))
              (T (setq done T cen T))))))
  (if (and cen c) (setq r (ed:QO:text s c (ed:QO:th eng) 0.0 lay)))
  (list r mode eng)
)

;;; ---------- 개별 면적 (번호·면적표) ----------
;;; 번호 글자
(defun ed:QO:no (i cfg)
  (if (= (ed:c1:cfg-get cfg "nf") "c")
    (if (<= i 20) (substr ed:QO:*circled* i 1) (strcat "(" (itoa i) ")"))
    (itoa i))
)
;;; 번호 문자 s 의 높이: 원문자 한 글자면 h × 1.5, (21)·숫자 번호는 h
(defun ed:QO:no-h (s h)
  (if (and (= (strlen s) 1) (vl-string-search s ed:QO:*circled*)) (* ed:QO:*circ-tbl* h) h)
)
;;; 처리: 면적표 내용 → (머리글 (줄 …))  번호는 선택한 순서, 합계는 칸 숫자(처리한 ㎡)의 합
(defun ed:QO:build (items eng cfg / rows i m tot)
  (setq i 0 tot 0.0)
  (foreach it items
    (setq i (1+ i) m (ed:QO:m2r (ed:QO:m2 (cadr it) eng) eng) tot (+ tot m)
          rows (cons (list (ed:QO:no i cfg) (ed:QO:m2-fmt m eng nil)) rows)))
  (list '("번호" "면적") (reverse (cons (list "합계" (ed:QO:m2-fmt tot eng nil)) rows)))
)
;;; 처리: 객체 중심(범위 가운데)마다 번호 문자 → 만든 개수
(defun ed:QO:mark (items eng cfg / i n c s h lay)
  (setq i 0 n 0 h (ed:QO:th eng) lay (ed:QO:layer (ed:c1:cfg-get cfg "lay")))
  (foreach it items
    (setq i (1+ i) s (ed:QO:no i cfg))
    (if (and (setq c (ed:QO:center (car it))) (ed:QO:text s c (ed:QO:no-h s h) 0.0 lay)) (setq n (1+ n))))
  n
)
;;; 표 제목: 설정 ttl (직접 입력), 비우면 면적표(단위) — 관리자 2026-11-18
(defun ed:QO:title (eng cfg / s)
  (setq s (vl-string-trim " " (cond ((ed:c1:cfg-get cfg "ttl")) (""))))
  (if (= s "") (strcat "면적표(" (ed:QO:unit-name eng) ")") s)
)
;;; 처리: 표(TABLE) 만들기 at(월드), 문자 높이 h, 제목 ttl → 표 객체 (FOM 레이어, 모든 칸 가운데 맞춤. K11: 채우는 동안 갱신 멈춤)
(defun ed:QO:table (hdr rows at h ttl / nc tb i j)
  (setq nc (length hdr))
  (setq tb (vla-AddTable (ed:QO:space) (ed:QO:p3 at) (+ 2 (length rows)) nc (* ed:QO:*row-h* h) (* 10.0 h)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-true))
  (vl-catch-all-apply 'vla-put-Layer (list tb (ed:QO:layer ed:QO:*tbl-layer*)))
  (vla-SetText tb 0 0 ttl)
  (setq j 0)
  (foreach c hdr (vla-SetText tb 1 j c) (setq j (1+ j)))
  (setq i 2)
  (foreach r rows
    (setq j 0)
    (foreach c r (vla-SetText tb i j c) (setq j (1+ j)))
    (setq i (1+ i)))
  (ed:QO:tbl-cells tb (+ 2 (length rows)) nc h)
  ;; 번호 칸의 원문자(①…⑳)만 크게. (21)·숫자 번호·합계 칸은 그대로
  (setq i 2)
  (foreach r rows
    (if (/= (ed:QO:no-h (car r) h) h)
      (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i 0 (ed:QO:no-h (car r) h))))
    (setq i (1+ i)))
  (ed:QO:fit-cols tb hdr rows h ttl)
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-false))
  tb
)
;;; 글자 s(높이 h, 글자 모양 st)의 폭 — textbox, 못 재면 글자 수 × h (ED_QAT 와 같음)
(defun ed:QO:tw (s h st / b)
  (setq b (if (/= s "") (vl-catch-all-apply 'textbox (list (list (cons 1 s) (cons 40 h) (cons 7 st))))))
  (cond ((= s "") 0.0)
        ((and b (not (vl-catch-all-error-p b))) (- (car (cadr b)) (car (car b))))
        (T (* (strlen s) h)))
)
;;; 칸 너비 = 그 칸에서 가장 긴 글자 폭 + 양쪽 여백, 최소 *col-min*. 제목이 다 안 들어가면 마지막 칸을 넓힘 (ED_QAT 와 같음)
(defun ed:QO:fit-cols (tb hdr rows h ttl / st j ws w tot)
  (setq st (vl-catch-all-apply 'vla-GetCellTextStyle (list tb 2 0)))
  (if (or (vl-catch-all-error-p st) (not (tblsearch "STYLE" st))) (setq st "Standard"))
  (setq j 0)
  (foreach c hdr
    (setq w (ed:QO:tw c h st))
    (foreach r rows
      (setq w (max w (ed:QO:tw (nth j r) (if (= c "번호") (ed:QO:no-h (nth j r) h) h) st))))
    (setq ws (cons (max (+ w (* ed:QO:*col-pad* h)) (* ed:QO:*col-min* h)) ws)
          j (1+ j)))
  (setq ws (reverse ws) tot (apply '+ ws) w (+ (ed:QO:tw ttl h st) (* ed:QO:*col-pad* h)))
  (if (> w tot) (setq ws (append (reverse (cdr (reverse ws))) (list (+ (last ws) (- w tot))))))
  (setq j 0)
  (foreach w ws (vl-catch-all-apply 'vla-SetColumnWidth (list tb j w)) (setq j (1+ j)))
)
;;; 개별 면적 위치 묻기 (문자 높이(H) 를 고치면 다시 물음) → (점(UCS) 또는 nil  eng)
(defun ed:QO:ask-each (eng / p)
  (while (progn
           (initget "H")
           (setq p (getpoint "\n번호·면적표 놓을 위치 또는 [문자 높이(H)] <객체 중심>: "))
           (= p "H"))
    (setq eng (ed:QO:eng-set eng "H")))
  (list p eng)
)

;;; ---------- 설정 대화창 (객체 선택에서 빈 Enter) ----------
(defun ed:QO:show (cfg)
  (strcat (if (= (ed:c1:cfg-get cfg "show") "each")
            (strcat "개별 (번호 " (if (= (ed:c1:cfg-get cfg "nf") "c") "①" "1") ")")
            "합산")
          (if (= (ed:c1:cfg-get cfg "fld") "1") " (필드)" "")
          " / 머리말 '" (ed:c1:cfg-get cfg "pre") "' 꼬리말 '" (ed:c1:cfg-get cfg "suf") "'"
          " / 레이어 " (if (= (ed:c1:cfg-get cfg "lay") "") "현재" (ed:c1:cfg-get cfg "lay")))
)
(defun ed:QO:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
;;; 이름 칸 + 단추 줄
(defun ed:QO:rrow (lab key btns)
  (append (list "    : row {"
                (strcat "      : text { label = \"" lab "\"; width = 14; fixed_width = true; }")
                (strcat "      : radio_row { key = \"" key "\";"))
          (mapcar '(lambda (b) (ed:QO:radio (car b) (cadr b))) btns)
          (list "      }" "    }"))
)
(defun ed:QO:dcl ()
  (append
    (list "ed_qo : dialog {"
          "  label = \"면적 (객체 선택) 설정 (ED_QO)\";"
          "  : boxed_column {"
          "    label = \"여러 객체를 선택했을 때\";")
    (ed:QO:rrow "면적 쓰기" "show" '(("sum" "합산 (면적 하나)") ("each" "개별 면적")))
    (list "    : text { label = \"개별 면적: 위치를 찍으면 선택한 순서대로 객체에 번호, 찍은 곳에 면적표\"; }"
          "    : text { label = \"                Enter 면 객체 중심마다 면적\"; }")
    (ed:QO:rrow "번호 모양" "nf" '(("nfn" "1 2 3") ("nfc" "① ② ③")))
    (list "    : toggle { key = \"fld\"; label = \"객체 중심에 쓰는 개별 면적을 필드로 (객체를 고치면 면적도 바뀜, 반올림만)\"; }"
          "  }"
          "  : boxed_column {"
          "    label = \"쓰는 문자\";"
          "    : edit_box { key = \"pre\"; label = \"머리말\"; edit_width = 20; }"
          "    : edit_box { key = \"suf\"; label = \"꼬리말\"; edit_width = 20; }"
          "    : edit_box { key = \"ttl\"; label = \"면적표 제목 (비우면 면적표 + 단위)\"; edit_width = 20; }"
          "    : edit_box { key = \"lay\"; label = \"레이어 (비우면 현재 레이어)\"; edit_width = 20; }"
          "  }"
          "  : boxed_column {"
          "    label = \"공통 설정 (ED_QA·QO·QAT·QI·QL 이 함께 씀)\";")
    (ed:QO:rrow "면적 단위" "unit" '(("m2" "㎡") ("py" "평") ("both" "㎡ (평)")))
    (ed:QO:rrow "도면 단위" "du" '(("dmm" "mm") ("dm" "m")))
    (ed:QO:rrow "소수 처리" "rnd" '(("round" "반올림") ("floor" "내림") ("ceil" "올림")))
    (list "    : row {"
          "      : edit_box { key = \"dec\"; label = \"소수 자리 (0~6)\"; edit_width = 4; }"
          "      : toggle { key = \"comma\"; label = \"천 단위 쉼표\"; }"
          "    }"
          "    : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
          "  }"
          "  : text { key = \"msg\"; width = 70; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
;;; 설정 → 화면
(defun ed:QO:d-put (eng cfg)
  (set_tile "show" (ed:c1:cfg-get cfg "show"))
  (set_tile "nf" (strcat "nf" (ed:c1:cfg-get cfg "nf")))
  (set_tile "fld" (ed:c1:cfg-get cfg "fld"))
  (foreach k '("pre" "suf" "lay" "ttl") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "unit" (ed:c1:cfg-get eng "unit"))
  (set_tile "du" (strcat "d" (ed:c1:cfg-get eng "du")))
  (set_tile "rnd" (ed:c1:cfg-get eng "rnd"))
  (set_tile "dec" (itoa (ed:QO:dec eng)))
  (set_tile "comma" (ed:c1:cfg-get eng "comma"))
  (set_tile "tht" (ed:c1:cfg-get eng "tht"))
)
;;; 화면 → (eng cfg)
(defun ed:QO:d-read (eng cfg / v)
  (if (member (setq v (get_tile "show")) '("sum" "each")) (setq cfg (ed:c1:cfg-set cfg "show" v)))
  (if (member (setq v (get_tile "nf")) '("nfn" "nfc")) (setq cfg (ed:c1:cfg-set cfg "nf" (substr v 3))))
  (setq cfg (ed:c1:cfg-set cfg "fld" (if (= (get_tile "fld") "1") "1" "0")))
  (foreach k '("pre" "suf" "ttl") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  (setq cfg (ed:c1:cfg-set cfg "lay" (vl-string-trim " " (get_tile "lay"))))
  (if (member (setq v (get_tile "unit")) '("m2" "py" "both")) (setq eng (ed:c1:cfg-set eng "unit" v)))
  (if (member (setq v (get_tile "du")) '("dmm" "dm")) (setq eng (ed:c1:cfg-set eng "du" (substr v 2))))
  (if (member (setq v (get_tile "rnd")) '("round" "floor" "ceil")) (setq eng (ed:c1:cfg-set eng "rnd" v)))
  (setq eng (ed:c1:cfg-set eng "comma" (if (= (get_tile "comma") "1") "1" "0")))
  (foreach k '("dec" "tht") (setq eng (ed:c1:cfg-set eng k (vl-string-trim " " (get_tile k)))))
  (list eng cfg)
)
;;; 값 확인 → 안내 글자 / nil
(defun ed:QO:chk (eng / d v)
  (setq d (ed:c1:cfg-get eng "dec"))
  (cond ((not (and d (wcmatch d "#") (<= (atoi d) 6))) "소수 자리는 0~6 숫자로 적습니다.")
        ((not (and (setq v (distof (ed:c1:cfg-get eng "tht") 2)) (> v 0))) "문자 높이는 0보다 큰 숫자로 적습니다."))
)
(defun ed:QO:d-show (r / e)
  (setq e (ed:QO:chk (car r)))
  (set_tile "msg" (if e (strcat "확인 필요: " e) "[확인] = 저장하고 객체 선택으로 / [닫기] = 바꾸지 않음"))
  e
)
;;; 대화창 → (eng cfg) / nil (취소·열지 못함)
(defun ed:QO:dialog (eng cfg / id st r)
  (setq st 0 id -1 r (list eng cfg) ed:QO:*tmp* (ed:c1:dcl-write (ed:QO:dcl)))
  (cond
    ((null ed:QO:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:QO:*tmp*)) 0) (not (new_dialog "ed_qo" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (ed:QO:d-put eng cfg)
     (ed:QO:d-show r)
     (foreach k '("dec" "tht") (action_tile k "(ed:QO:d-show (ed:QO:d-read eng cfg))"))
     (action_tile "accept" "(setq r (ed:QO:d-read eng cfg)) (if (null (ed:QO:d-show r)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:QO:*tmp* (ed:c1:dcl-delete ed:QO:*tmp*))
  (if (= st 1) r)
)
;;; 설정: 대화창 → 저장(공통 ED_QE·기능 ED_QO) → (eng cfg). 취소면 그대로
(defun ed:QO:settings (eng cfg / r)
  (if (setq r (ed:QO:dialog eng cfg))
    (progn
      (setq eng (ed:QO:fix (car r) ed:QO:*eng-rule*) cfg (ed:QO:fix (cadr r) ed:QO:*rule*))
      (setq eng (ed:c1:cfg-set eng "dec" (itoa (ed:QO:dec eng))))
      (ed:c1:cfg-save "ED_QE" eng)
      (ed:c1:cfg-save "ED_QO" cfg)
      (ed:c1:say (strcat "[ED_QO] 설정 저장 — " (ed:QO:eng-show eng) " / " (ed:QO:show cfg)))))
  (list eng cfg)
)

;;; ---------- 객체 선택 (첫 묻기에 글자 옵션) ----------
;;; 개발지침 4.5 2항 (ED_M2P 와 같은 방식): ssget 은 글자 옵션을 받지 못해 첫 묻기는 entsel
;;;  (선택 상자 커서, [합산(A)/개별(E)/설정(S)] 받음. CAD 기본 입력이라 옵션 클릭·커서 옆 안내가 그대로 됨)
;;;  객체를 찍으면 그 객체 + '객체 더 선택'(보통 CAD 선택, 먼저 찍은 것은 점선으로)
;;;  빈 곳을 찍으면(ERRNO 7) 바로 CAD 기본 선택(창·걸침·여러 개) — 그 첫 클릭은 창의 시작점이 되지 않음
;;;  0.2.0 첫 판의 getpoint 는 십자선만 보여 선택 상자가 안 보였음 (관리자 2026-11-17)
;;;  순서 = 선택한 순서, 같은 객체는 한 번 → 객체 이름 목록 / "A" "E" "S" / nil (Enter·오른쪽 클릭)
(setq ed:QO:*hl* nil)   ; 더 선택하는 동안 점선으로 보인 객체 (ESC 때 되돌림)
(defun ed:QO:unhl () (foreach e ed:QO:*hl* (vl-catch-all-apply 'redraw (list e 4))) (setq ed:QO:*hl* nil))
(defun ed:QO:pick (msg flt / r ss lst more done)
  (while (not done)
    (setvar "ERRNO" 0)
    (initget "A E S")
    (setq r (entsel msg))
    (cond
      ((= (type r) 'STR) (setq lst r done T))
      ((= (type r) 'LIST)
        (if (wcmatch (cdr (assoc 0 (entget (car r)))) ed:QO:*area-types*)
          (progn
            (setq lst (list (car r)) ed:QO:*hl* lst done T)
            (redraw (car r) 3)
            (ed:c1:say "  1개 선택 — 객체 더 선택 (Enter = 끝)")
            (if (setq more (ssget flt))
              (foreach e (ed:QO:ss-list more) (if (not (member e lst)) (setq lst (append lst (list e))))))
            (ed:QO:unhl))
          (ed:c1:say "  → 면적을 낼 수 없는 객체입니다 (폴리선·원·타원·스플라인·영역·해치). 다시 선택하세요.")))
      ((= (getvar "ERRNO") 7)
        (ed:c1:say "  빈 곳 — 창·걸침으로 선택하세요 (Enter = 처음 질문으로)")
        (if (setq ss (ssget flt)) (setq lst (ed:QO:ss-list ss) done T)))
      (T (setq lst nil done T))))
  lst
)
;;; 첫 묻기 글자
(defun ed:QO:pick-msg (cfg dflt)
  (strcat "\n[" (if (= (ed:c1:cfg-get cfg "show") "each") "개별 면적" "합산") "] 객체 선택 또는 [합산(A)/개별(E)/설정(S)] <" dflt ">: ")
)

;;; ---------- 명령 ----------
(defun c:ED_QO (/ *error* st eng cfg flt lst r items tot op n s pl tb asked)
  (defun *error* (msg)
    (ed:QO:unhl)
    (setq ed:QO:*tmp* (ed:c1:dcl-delete ed:QO:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QO] 오류: " msg)))
    (princ))
  (setq eng (ed:QO:eng-load) cfg (ed:QO:fix (ed:c1:cfg-load "ED_QO" ed:QO:*defaults*) ed:QO:*rule*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq flt (list (cons 0 ed:QO:*area-types*)))
  (ed:c1:say (strcat "[ED_QO] 면적 (객체 선택) — " (ed:QO:eng-show eng) " / " (ed:QO:show cfg)))
  ;; 미리 선택한 객체가 있으면 그대로 (지금 합산·개별 설정으로)
  (if (setq r (ssget "_I" flt))
    (progn (setq lst (ed:QO:ss-list r)) (sssetfirst nil nil))
    ;; 합산(A)·개별(E) = 바꾸고 기억, 다시 물음 / 설정(S) = 대화창 / Enter = 처음엔 대화창, 그 뒤엔 끝
    (while (progn
             (setq r (ed:QO:pick (ed:QO:pick-msg cfg (if asked "끝" "설정")) flt))
             (cond ((and r (listp r)) (setq lst r) nil)
                   ((and (null r) asked) nil)
                   ((= r "A") (ed:c1:cfg-save "ED_QO" (setq cfg (ed:c1:cfg-set cfg "show" "sum"))) T)
                   ((= r "E") (ed:c1:cfg-save "ED_QO" (setq cfg (ed:c1:cfg-set cfg "show" "each"))) T)
                   (T (setq r (ed:QO:settings eng cfg) eng (car r) cfg (cadr r) asked T) T)))))
  (cond
    ((null lst) (ed:c1:say "  → 선택한 객체가 없습니다."))
    ((null (setq items (ed:QO:collect lst))) (ed:c1:say "  → 면적을 낼 객체가 없습니다."))
    (T
      (setq tot 0.0 op 0 n 0)
      (foreach it items (setq tot (+ tot (cadr it))) (if (not (caddr it)) (setq op (1+ op))))
      (if (= (ed:c1:cfg-get cfg "show") "each")
        ;; 개별 면적: 위치를 찍으면 번호 + 면적표, Enter = 객체 중심마다 면적
        (progn
          (ed:c1:say (strcat "[ED_QO] 개별 면적 " (itoa (length items)) "개 (합계 " (ed:QO:area-str tot eng) ")"))
          (setq r (ed:QO:ask-each eng) eng (cadr r))
          (if (car r)
            (progn
              (setq tb (ed:QO:build items eng cfg) n (ed:QO:mark items eng cfg))
              (ed:QO:table (car tb) (cadr tb) (trans (car r) 1 0) (ed:QO:th eng) (ed:QO:title eng cfg))
              (foreach row (cadr tb) (ed:c1:say (strcat "  " (car row) "  " (cadr row))))
              (ed:c1:say (strcat "[ED_QO] 번호 " (itoa n) "개, " (ed:QO:title eng cfg) " 만듦")))
            (progn
              (ed:c1:say "  → 객체 중심")
              (if (and (= (ed:c1:cfg-get cfg "fld") "1") (= (ed:c1:cfg-get eng "unit") "both"))
                (ed:c1:say "  → ㎡ (평) 함께 쓰기는 필드로 만들 수 없어 일반 문자로 씁니다."))
              (foreach it items (if (ed:QO:write-each it eng cfg) (setq n (1+ n))))
              (ed:c1:say (strcat "[ED_QO] 개별 면적 객체 중심에 " (itoa n) "개 씀")))))
        ;; 합산 (기본)
        (progn
          (setq s (strcat (ed:c1:cfg-get cfg "pre") (ed:QO:area-str tot eng) (ed:c1:cfg-get cfg "suf")))
          (ed:c1:say (strcat "[ED_QO] " (itoa (length items)) "개 합계 " s))
          (setq pl (ed:QO:put-sum s (ed:QO:center-all items) eng (ed:QO:layer (ed:c1:cfg-get cfg "lay")) (ed:c1:cfg-get cfg "wr"))
                eng (caddr pl))
          (if (null (car pl)) (ed:c1:say "  → 결과를 쓰지 못했습니다."))
          (if (/= (cadr pl) (ed:c1:cfg-get cfg "wr"))
            (ed:c1:cfg-save "ED_QO" (setq cfg (ed:c1:cfg-set cfg "wr" (cadr pl)))))))
      (if (> op 0) (ed:c1:say (strcat "  열린 객체 " (itoa op) "개는 닫힌 것으로 보고 셈")))
      (if (< (length items) (length lst))
        (ed:c1:say (strcat "  면적을 내지 못한 객체 " (itoa (- (length lst) (length items))) "개 뺌")))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 면적 (객체 선택) 로드 완료 — 명령: ED_QO")
(princ)
