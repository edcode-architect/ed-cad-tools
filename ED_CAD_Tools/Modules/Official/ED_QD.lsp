;;;@ID        ED_QD
;;;@이름      구적도
;;;@분류      Quantity
;;;@명령      ED_QD
;;;@유형      A
;;;@버전      0.1.17
;;;@기준버전  0.1.16
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.17 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.16 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.15 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.14 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.13 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.12 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.11 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.10 문자 높이(H) 직접 입력(기본 300) — 문자 크기(mm)·도면 축척(K)·안내 뺌, 기억한 값은 크기 × 축척으로 옮김 / 설정(S)을 대화창으로 (구적표 제목 직접 입력 — 비우면 구적표 + 단위, 번호 모양·식 맞춤·CSV·공통 설정) (관리자 2026-11-18) / 0.1.9 산출식 칸 너비 = 문자 높이 × 10 (문자 300 → 3000), 식이 더 길 때만 넓힘 (관리자 2026-11-09) / 0.1.8 구적표 칸 너비를 글자에 맞춤 (가장 긴 글자 폭 + 양쪽 여백 문자 높이 2배) — 산출식 칸 좌우 여백이 많던 것 (관리자 2026-11-09) / 0.1.7 구적표 줄 높이를 문자 높이의 2.0 → 2.5배로 (칸 테두리 간격 넓힘, 관리자 2026-11-09) / 0.1.6 조각 안에 쓰는 원문자 번호도 문자 크기의 1.5배 (표와 같게, 관리자 2026-11-09) / 0.1.5 구적표 번호 칸의 원문자(①…)를 표 문자의 1.5배 높이로 (도면에 쓰는 번호는 그대로, 관리자 2026-11-09) / 0.1.4 안쪽 점(P)으로 만든 경계 폴리선은 끝낼 때 지움 (선택한 객체는 그대로, 관리자 2026-11-09) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 직각삼각형은 직각을 낀 두 변을 밑변·높이로 (가로×세로÷2, 그룹 6 결정 30)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 나눈 조각을 순서대로 골라 번호(①…)를 쓰고, 구적표(번호·산출식·면적·합계)를 만듭니다.
;;; 사용법 : ED_QD → 조각 선택(테두리 클릭) 또는 P = 조각 안쪽 점(경계 명령으로 닫힌 폴리선을 만들어 씀)
;;;          → 되돌리기 U = 마지막 조각 빼기 → Enter = 끝 → 표 놓을 위치 (Enter = 표 없이)
;;; 산출식 : 직사각형 가로×세로, 삼각형 밑변×높이÷2 — 직각삼각형은 직각을 낀 가로×세로÷2 (m, 결과 소수 자리). 그 밖은 다각형·곡선 포함·원 반지름
;;;          한 줄 위의 꼭짓점(경계 명령이 교점마다 만드는 점)은 빼고 판단
;;; 식 맞춤 : 켜면(기본) 직사각형·삼각형 면적 = 표의 치수로 계산한 값. 도형 면적과 다르면 명령창에 함께 알림
;;; 합계   : 칸에 적힌 조각 면적(결과 자리수로 처리)의 합 — 표만 보고 검산해도 맞음
;;; 공통   : 단위·소수·처리·문자 높이는 ED_QA·QAT 등과 같은 ED_QE.txt
;;; 레이어 : 번호 TXT, 표 FOM (없으면 7번색으로 만듦). 안쪽 점으로 만든 경계 폴리선은 끝낼 때 지움 (선택한 객체는 그대로)
;;; 기억   : 번호 모양, 식 맞춤, 표 제목, CSV 저장·폴더 — 설정(S)은 대화창 (첫 조각 선택 전)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [면적·길이 공통 QE]는 ED_QA·QO·QAT·QI·QL·QD 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:QD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_QD — 이 아래만 수정합니다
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
(setq ed:QD:*eng* '(("unit" . "m2") ("du" . "mm") ("dec" . "2") ("rnd" . "round") ("comma" . "0")
                    ("th" . "3") ("scl" . "100") ("tht" . "") ("lu" . "m")))
(setq ed:QD:*eng-rule* '(("unit" "m2" "py" "both") ("du" "mm" "m") ("rnd" "round" "floor" "ceil")
                         ("comma" "0" "1") ("lu" "m" "mm")))
(setq ed:QD:*py* (/ 121.0 400.0))
;;; 쓰는 문자·표의 레이어 (관리자 결정 2026-11-02: 문자 TXT, 표 FOM, 둘 다 7번색). 없으면 7번색으로 만듦
(setq ed:QD:*txt-layer* "TXT")
(setq ed:QD:*tbl-layer* "FOM")
;;; 면적을 낼 수 있는 객체 / 길이를 잴 수 있는 객체
(setq ed:QD:*area-types* "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,REGION,HATCH")
(setq ed:QD:*len-types* "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE")
;;; 공통 설정 글자 (기능 설정 글자와 겹치지 않게)
(setq ed:QD:*eng-kw* "U D C R M H L")
(setq ed:QD:*eng-kp* "단위(U)/도면 단위(D)/소수(C)/처리(R)/쉼표(M)/문자 높이(H)/길이 표기(L)")

(defun ed:QD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:QD:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:QD:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
(defun ed:QD:space (/ doc)
  (setq doc (ed:QD:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:QD:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:QD:p3 (p) (vlax-3d-point (ed:QD:3 p)))

;;; ---------- 설정 ----------
;;; 값이 정해진 목록 밖이면 기본값(목록 첫째)으로
(defun ed:QD:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 문자 높이(tht)가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
(defun ed:QD:eng-load (/ eng)
  (setq eng (ed:QD:fix (ed:c1:cfg-load "ED_QE" ed:QD:*eng*) ed:QD:*eng-rule*))
  (if (not (distof (ed:c1:cfg-get eng "tht") 2))
    (setq eng (ed:c1:cfg-set eng "tht" (ed:QD:hstr (* (ed:QD:num eng "th" 3.0) (ed:QD:num eng "scl" 100.0))))))
  eng
)
(defun ed:QD:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
(defun ed:QD:dec (eng) (max 0 (min 6 (atoi (ed:c1:cfg-get eng "dec")))))
(defun ed:QD:th (eng) (ed:QD:num eng "tht" 300.0))
;;; 높이 숫자 → 글자 (소수 2자리까지, 끝 0 뺌: 300 · 2.5)
(defun ed:QD:hstr (v / s)
  (setq s (rtos v 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:QD:flip (cfg key a b) (ed:c1:cfg-set cfg key (if (= (ed:c1:cfg-get cfg key) a) b a)))
;;; 문자 묻기: Enter = 그대로, 공백 하나 = 비움
(defun ed:QD:ask-str (msg cur / s)
  (setq s (getstring T (strcat "\n" msg " (공백 하나 = 비움) <" cur ">: ")))
  (cond ((= s "") cur) ((= (vl-string-trim " " s) "") "") (T s))
)
(defun ed:QD:eng-show (eng)
  (strcat (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡ (평)"))))
          " / 도면 " (ed:c1:cfg-get eng "du") " / 소수 " (itoa (ed:QD:dec eng))
          (cdr (assoc (ed:c1:cfg-get eng "rnd") '(("round" . " 반올림") ("floor" . " 내림") ("ceil" . " 올림"))))
          (if (= (ed:c1:cfg-get eng "comma") "1") " 쉼표" "")
          " / 길이 " (ed:c1:cfg-get eng "lu") " / 문자 높이 " (ed:c1:cfg-get eng "tht"))
)
;;; 공통 설정 한 가지 바꾸고 저장 → eng
(defun ed:QD:eng-set (eng kw / v)
  (cond
    ((= kw "U")
      (initget "M P B")
      (setq v (getkword "\n면적 단위 [㎡(M)/평(P)/㎡와평(B)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "unit" (cdr (assoc v '(("M" . "m2") ("P" . "py") ("B" . "both"))))))))
    ((= kw "D") (setq eng (ed:QD:flip eng "du" "mm" "m")))
    ((= kw "C")
      (initget 4)
      (setq v (getint (strcat "\n결과 소수 자리 (0~6) <" (itoa (ed:QD:dec eng)) ">: ")))
      (if v (setq eng (ed:c1:cfg-set eng "dec" (itoa (min v 6))))))
    ((= kw "R")
      (initget "R F C")
      (setq v (getkword "\n소수 처리 [반올림(R)/내림(F)/올림(C)]: "))
      (if v (setq eng (ed:c1:cfg-set eng "rnd" (cdr (assoc v '(("R" . "round") ("F" . "floor") ("C" . "ceil"))))))))
    ((= kw "M") (setq eng (ed:QD:flip eng "comma" "0" "1")))
    ((= kw "H")
      (setq v (getreal (strcat "\n문자 높이 <" (ed:c1:cfg-get eng "tht") ">: ")))
      (if (and v (> v 0)) (setq eng (ed:c1:cfg-set eng "tht" (ed:QD:hstr v)))))
    ((= kw "L") (setq eng (ed:QD:flip eng "lu" "m" "mm"))))
  (ed:c1:cfg-save "ED_QE" eng)
  eng
)

;;; ---------- 숫자 ----------
(defun ed:QD:flr (x) (- x (rem x 1.0)))
(defun ed:QD:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
;;; 숫자 v → 문자열 (소수 d 자리, rnd 처리, cm "1" = 쉼표). rtos 의 DIMZIN 영향을 받지 않게 직접 만듦
(defun ed:QD:fmt (v d rnd cm / x eps n s i)
  (setq x (* (abs v) (expt 10.0 d)) eps (max 1e-7 (* x 1e-12)))
  (setq n (cond ((= rnd "floor") (ed:QD:flr (+ x eps)))
                ((= rnd "ceil") (if (> (- x (ed:QD:flr x)) eps) (+ 1.0 (ed:QD:flr x)) (ed:QD:flr x)))
                (T (ed:QD:flr (+ x 0.5 eps)))))
  (setq s (rtos n 2 0))
  (while (<= (strlen s) d) (setq s (strcat "0" s)))
  (setq i (- (strlen s) d))
  (strcat (if (and (< v 0) (> n 0)) "-" "")
          (if (= cm "1") (ed:QD:commas (substr s 1 i)) (substr s 1 i))
          (if (> d 0) (strcat "." (substr s (1+ i))) ""))
)
(defun ed:QD:val (s) (atof (vl-list->string (vl-remove 44 (vl-string->list s)))))
;;; 도면 단위 면적 → ㎡
(defun ed:QD:m2 (a eng) (if (= (ed:c1:cfg-get eng "du") "m") a (/ a 1e6)))
;;; 결과 자리수로 처리한 ㎡ 값 (표의 소계·합계가 칸 숫자의 합이 되게)
(defun ed:QD:m2r (m eng) (ed:QD:val (ed:QD:fmt m (ed:QD:dec eng) (ed:c1:cfg-get eng "rnd") "0")))
;;; ㎡ 값 → "84.92㎡" / "25.69평" / "84.92㎡ (25.69평)". 평은 처리한 ㎡ 숫자에서 환산 (ED_M2P 와 같은 결과)
(defun ed:QD:m2-str (m eng / d r c s1 s2)
  (ed:QD:m2-fmt m eng T)
)
;;; ㎡ 값 → 숫자 문자열. unit 글자를 붙일지 u (nil = 숫자만, 표 칸용: "84.92" / "25.69" / "84.92 (25.69)")
(defun ed:QD:m2-fmt (m eng u / d r c s1 s2)
  (setq d (ed:QD:dec eng) r (ed:c1:cfg-get eng "rnd") c (ed:c1:cfg-get eng "comma"))
  (setq s1 (ed:QD:fmt m d r c)
        s2 (strcat (ed:QD:fmt (* (ed:QD:val s1) ed:QD:*py*) d r c) (if u "평" ""))
        s1 (strcat s1 (if u "㎡" "")))
  (cond ((= (ed:c1:cfg-get eng "unit") "py") s2)
        ((= (ed:c1:cfg-get eng "unit") "both") (strcat s1 " (" s2 ")"))
        (T s1))
)
;;; 단위 이름 (표 제목용)
(defun ed:QD:unit-name (eng)
  (cdr (assoc (ed:c1:cfg-get eng "unit") '(("m2" . "㎡") ("py" . "평") ("both" . "㎡, 평"))))
)
(defun ed:QD:area-str (a eng) (ed:QD:m2-str (ed:QD:m2 a eng) eng))
;;; 도면 단위 길이 → 숫자 문자열 (lu m = 소수, mm = 정수)
(defun ed:QD:len-str (l eng / m)
  (setq m (if (= (ed:c1:cfg-get eng "du") "m") l (/ l 1000.0)))
  (if (= (ed:c1:cfg-get eng "lu") "mm")
    (ed:QD:fmt (* m 1000.0) 0 (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma"))
    (ed:QD:fmt m (ed:QD:dec eng) (ed:c1:cfg-get eng "rnd") (ed:c1:cfg-get eng "comma")))
)

;;; ---------- 객체 ----------
;;; 닫힌 객체인가 (열린 폴리선도 면적은 나오지만 '열린 객체'로 안내)
(defun ed:QD:closed-p (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond ((member tp '("CIRCLE" "REGION" "HATCH")) T)
        ((= tp "ELLIPSE") (equal (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2 pi) 1e-6))
        ((member tp '("LWPOLYLINE" "POLYLINE" "SPLINE"))
          (or (= 1 (logand 1 (cdr (assoc 70 ed))))
              (equal (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e) 1e-6)))
        (T nil))
)
;;; 객체 면적 (도면 단위) → (면적 닫힘) / nil.  vla Area (K12: 해치·영역은 vlax-curve 로 안 됨)
(defun ed:QD:area (e / o a)
  (if (and (setq o (ed:QD:obj e)) (setq a (ed:QD:try 'vla-get-Area (list o))) (numberp a))
    (list a (ed:QD:closed-p e)))
)
;;; 객체 길이 (도면 단위) / nil
(defun ed:QD:len (e / r)
  (setq r (vl-catch-all-apply '(lambda () (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))))
  (if (and (not (vl-catch-all-error-p r)) (numberp r)) r)
)
;;; 객체 범위 가운데 (월드) / nil
(defun ed:QD:center (e / o a b)
  (if (and (setq o (ed:QD:obj e)) (ed:QD:try 'vla-GetBoundingBox (list o 'a 'b)) a b)
    (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (vlax-safearray->list a) (vlax-safearray->list b)))
)
;;; 레이어 이름 (없으면 만듦). 빈 이름 = 현재 레이어
(defun ed:QD:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm))
           (setq ly (ed:QD:try 'vla-Add (list (vla-get-Layers (ed:QD:doc)) nm))) (/= ly T))
    (vl-catch-all-apply 'vla-put-Color (list ly 7)))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 문자 쓰기: 가운데 맞춤, pt(월드)·높이 h·각도 ang·레이어 lay → 객체 이름
(defun ed:QD:text (s pt h ang lay)
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 7 (getvar "TEXTSTYLE")) (cons 10 (ed:QD:3 pt)) (cons 11 (ed:QD:3 pt))
                  (cons 40 h) (cons 1 s) (cons 50 ang) '(72 . 1) '(73 . 2)))
)
;;; 결과 쓰기: 위치 찍기(P) / 도면 문자 골라 내용 바꾸기(T). Enter = 쓰지 않음
;;;  mode = 처음 물을 방식 → (만든·바꾼 객체 또는 nil, 이번에 쓴 방식)
(defun ed:QD:place (s h lay mode / p e)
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
      (p (ed:QD:text s (trans p 1 0) h 0.0 lay))
      ((and e (listp e))
        (if (and (wcmatch (cdr (assoc 0 (entget (car e)))) "TEXT,MTEXT") (not (ed:c1:locked-p (car e)))
                 (ed:QD:try 'vla-put-TextString (list (ed:QD:obj (car e)) s)))
          (car e)
          (progn (ed:c1:say "  → 문자(TEXT·MTEXT)가 아니거나 잠긴 레이어라 쓰지 않았습니다.") nil)))
      (T nil))
    mode)
)
;;; 선택 세트 → 객체 이름 목록
(defun ed:QD:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; ---------- CSV (엑셀 한글용 UTF-8 BOM, 사전 시험 K10) ----------
(defun ed:QD:csv-cell (s / i out ch)
  (if (or (vl-string-search "," s) (vl-string-search "\"" s))
    (progn
      (setq out "\"" i 1)
      (while (<= i (strlen s))
        (setq ch (substr s i 1) i (1+ i) out (strcat out (if (= ch "\"") "\"\"" ch))))
      (strcat out "\""))
    s)
)
;;; 줄들(칸 목록의 목록) → 경로 / nil
(defun ed:QD:csv-write (path rows / h)
  (if (and path (setq h (ed:c1:open path "w" "utf8-bom")))
    (progn
      (foreach r rows
        (write-line (vl-string-right-trim "," (apply 'strcat (mapcar '(lambda (c) (strcat (ed:QD:csv-cell c) ",")) r))) h))
      (close h)
      path))
)
;;; 저장 경로: dir = dwg(도면 폴더, 기본) / ask(저장 창, 지난 폴더 기억 last) → (경로 또는 nil  고친 cfg)
(defun ed:QD:csv-dest (cfg suffix / nm p)
  (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) "_" suffix ".csv"))
  (if (= (ed:c1:cfg-get cfg "dir") "ask")
    (progn
      (setq p (getfiled "CSV 저장" (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX")) nm) "csv" 1))
      (if p (setq cfg (ed:c1:cfg-set cfg "last" (vl-filename-directory p)))))
    (setq p (strcat (getvar "DWGPREFIX") nm)))
  (list p cfg)
)
;;; 표 모든 칸: 가운데 맞춤·문자 높이 h (사용감 확인 2026-11-02: 글자가 칸 아래로 붙음)
(defun ed:QD:tbl-cells (tb nr nc h / i j)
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

;;; ---------- ED_QD 구적도 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-7 (결정 12: 반자동 분할, 조각 면적 반올림 후 합산)
;;;  · 조각을 순서대로 고름 — 닫힌 객체 선택(O) 또는 조각 안쪽 점(P: CAD 경계 명령으로 닫힌 폴리선을 만듦)
;;;  · 고를 때마다 조각 안에 번호(① …)를 씀 → 끝나면 구적표(번호·산출식·면적) + 합계
;;;  · 산출식: 직사각형 = 가로×세로, 삼각형 = 밑변×높이÷2 (m, 결과 소수 자리), 그 밖 = '다각형'·'곡선 포함'·'원 반지름'
;;;    한 줄 위에 있는 꼭짓점(경계 명령이 교점마다 만드는 점)은 빼고 모양을 판단함
;;;  · 식 맞춤(기본 켬): 직사각형·삼각형의 면적 = 표에 적힌 치수로 계산한 값 → 표만 보고 검산해도 맞음
;;;    도형 면적과 차이가 나면 명령창에 '도형 면적'을 함께 알림. 끄면 면적 = 도형 면적
;;;  · 합계 = 칸에 적힌 조각 면적(결과 자리수로 처리한 값)의 합 (결정 12)
;;;  · 단위·소수·처리·문자 높이는 면적 공통(ED_QE.txt) — ED_QA·QAT 와 같은 값
;;;  설정 (모두 기억함, ED_QD.txt): nf 번호 모양 c = ① / n = 1, fit 식 맞춤, csv·dir·last CSV 저장
(setq ed:QD:*defaults* '(("nf" . "c") ("fit" . "1") ("csv" . "0") ("dir" . "dwg") ("last" . "") ("ttl" . "")))
(setq ed:QD:*rule* '(("nf" "c" "n") ("fit" "1" "0") ("csv" "0" "1") ("dir" "dwg" "ask")))
;;; 원 번호 글자 (글자 그대로 — ED_QAT 와 같음). 20 을 넘으면 (21)
(setq ed:QD:*circled* "①②③④⑤⑥⑦⑧⑨⑩⑪⑫⑬⑭⑮⑯⑰⑱⑲⑳")
(setq ed:QD:*circ-tbl* 1.5)   ; 원문자(①…⑳) 높이 = 문자 높이 × 이 값 — 구적표 번호 칸과 조각 안 번호 모두 (원문자가 숫자보다 작아 보임)
(setq ed:QD:*col-pad* 2.0)   ; 구적표 칸 너비 = 가장 긴 글자 폭 + 문자 높이 × 이 값 (양쪽 여백 합, 0.1.7 까지는 고정 너비 번호 6·산출식 20·면적 14)
(setq ed:QD:*col-min* 4.0)   ; 구적표 칸 최소 너비 = 문자 높이 × 이 값
(setq ed:QD:*col-fix* '(("산출식" . 10.0)))   ; 칸별 너비 = 문자 높이 × 값 (문자 300 → 3000). 글자가 더 길 때만 넓힘 (관리자 2026-11-09)
(setq ed:QD:*row-h* 2.5)     ; 구적표 줄 높이 = 표 문자 높이 × 이 값 (0.1.6 까지 2.0 — 원문자를 키운 뒤 칸이 좁아 보여 넓힘)
;;; 번호 문자 s 의 높이: 원문자 한 글자면 h × 1.5, (21)·숫자 번호는 h
(defun ed:QD:no-h (s h)
  (if (and (= (strlen s) 1) (vl-string-search s ed:QD:*circled*)) (* ed:QD:*circ-tbl* h) h)
)
;;; 꼭짓점 정리 허용 오차: 같은 점(도면 단위), 한 줄 위 판정(사인 값), 직각 판정(코사인 값)
(setq ed:QD:*tol-pt* 1e-6)
(setq ed:QD:*tol-col* 1e-7)
(setq ed:QD:*tol-rt* 1e-7)
;;; 점 표시 중인 조각 (*error* 에서 표시를 끄려고 둠)
(setq ed:QD:*hl* nil)
(setq ed:QD:*tmp* nil)        ; 대화창 임시 DCL 파일

;;; ---------- 설정 ----------
(defun ed:QD:show (cfg)
  (strcat "번호 " (if (= (ed:c1:cfg-get cfg "nf") "c") "①" "1")
          " / 식 맞춤 " (if (= (ed:c1:cfg-get cfg "fit") "1") "켬" "끔")
          " / CSV " (if (= (ed:c1:cfg-get cfg "csv") "1") (if (= (ed:c1:cfg-get cfg "dir") "ask") "저장(폴더 지정)" "저장(도면 폴더)") "안 함")
          " / 제목 " (if (= (vl-string-trim " " (ed:c1:cfg-get cfg "ttl")) "") "구적표 + 단위" (ed:c1:cfg-get cfg "ttl")))
)
;;; ---------- 설정 대화창 (조각 받기에서 설정(S), 첫 조각 전) ----------
(defun ed:QD:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
;;; 이름 칸 + 단추 줄
(defun ed:QD:rrow (lab key btns)
  (append (list "    : row {"
                (strcat "      : text { label = \"" lab "\"; width = 14; fixed_width = true; }")
                (strcat "      : radio_row { key = \"" key "\";"))
          (mapcar '(lambda (b) (ed:QD:radio (car b) (cadr b))) btns)
          (list "      }" "    }"))
)
(defun ed:QD:dcl ()
  (append
    (list "ed_qd : dialog {"
          "  label = \"구적도 설정 (ED_QD)\";"
          "  : boxed_column {"
          "    label = \"구적표\";"
          "    : edit_box { key = \"ttl\"; label = \"표 제목 (비우면 구적표 + 단위)\"; edit_width = 20; }")
    (ed:QD:rrow "번호 모양" "nf" '(("nfc" "① ② ③") ("nfn" "1 2 3")))
    (list "    : toggle { key = \"fit\"; label = \"식 맞춤 (직사각형·삼각형 면적 = 표에 적힌 치수로 계산한 값)\"; }"
          "  }"
          "  : boxed_column {"
          "    label = \"CSV (엑셀)\";"
          "    : toggle { key = \"csv\"; label = \"구적표 내용을 CSV 로도 저장\"; }")
    (ed:QD:rrow "저장 폴더" "dir" '(("fdwg" "도면 폴더") ("fask" "저장 창에서 선택")))
    (list "  }"
          "  : boxed_column {"
          "    label = \"공통 설정 (ED_QA·QO·QAT·QI·QL·QD 가 함께 씀)\";")
    (ed:QD:rrow "면적 단위" "unit" '(("m2" "㎡") ("py" "평") ("both" "㎡ (평)")))
    (ed:QD:rrow "도면 단위" "du" '(("dmm" "mm") ("dm" "m")))
    (ed:QD:rrow "소수 처리" "rnd" '(("round" "반올림") ("floor" "내림") ("ceil" "올림")))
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
(defun ed:QD:d-put (eng cfg)
  (set_tile "ttl" (ed:c1:cfg-get cfg "ttl"))
  (set_tile "nf" (strcat "nf" (ed:c1:cfg-get cfg "nf")))
  (set_tile "dir" (strcat "f" (ed:c1:cfg-get cfg "dir")))
  (foreach k '("fit" "csv") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "unit" (ed:c1:cfg-get eng "unit"))
  (set_tile "du" (strcat "d" (ed:c1:cfg-get eng "du")))
  (set_tile "rnd" (ed:c1:cfg-get eng "rnd"))
  (set_tile "dec" (itoa (ed:QD:dec eng)))
  (set_tile "comma" (ed:c1:cfg-get eng "comma"))
  (set_tile "tht" (ed:c1:cfg-get eng "tht"))
)
;;; 화면 → (eng cfg)
(defun ed:QD:d-read (eng cfg / v)
  (setq cfg (ed:c1:cfg-set cfg "ttl" (get_tile "ttl")))
  (if (member (setq v (get_tile "nf")) '("nfn" "nfc")) (setq cfg (ed:c1:cfg-set cfg "nf" (substr v 3))))
  (if (member (setq v (get_tile "dir")) '("fdwg" "fask")) (setq cfg (ed:c1:cfg-set cfg "dir" (substr v 2))))
  (foreach k '("fit" "csv") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  (if (member (setq v (get_tile "unit")) '("m2" "py" "both")) (setq eng (ed:c1:cfg-set eng "unit" v)))
  (if (member (setq v (get_tile "du")) '("dmm" "dm")) (setq eng (ed:c1:cfg-set eng "du" (substr v 2))))
  (if (member (setq v (get_tile "rnd")) '("round" "floor" "ceil")) (setq eng (ed:c1:cfg-set eng "rnd" v)))
  (setq eng (ed:c1:cfg-set eng "comma" (if (= (get_tile "comma") "1") "1" "0")))
  (foreach k '("dec" "tht") (setq eng (ed:c1:cfg-set eng k (vl-string-trim " " (get_tile k)))))
  (list eng cfg)
)
;;; 값 확인 → 안내 글자 / nil
(defun ed:QD:chk (eng / d v)
  (setq d (ed:c1:cfg-get eng "dec"))
  (cond ((not (and d (wcmatch d "#") (<= (atoi d) 6))) "소수 자리는 0~6 숫자로 적습니다.")
        ((not (and (setq v (distof (ed:c1:cfg-get eng "tht") 2)) (> v 0))) "문자 높이는 0보다 큰 숫자로 적습니다."))
)
(defun ed:QD:d-show (r / e)
  (setq e (ed:QD:chk (car r)))
  (set_tile "msg" (if e (strcat "확인 필요: " e) "[확인] = 저장하고 조각 선택으로 / [닫기] = 바꾸지 않음"))
  e
)
;;; 대화창 → (eng cfg) / nil (취소·열지 못함)
(defun ed:QD:dialog (eng cfg / id st r)
  (setq st 0 id -1 r (list eng cfg) ed:QD:*tmp* (ed:c1:dcl-write (ed:QD:dcl)))
  (cond
    ((null ed:QD:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:QD:*tmp*)) 0) (not (new_dialog "ed_qd" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (ed:QD:d-put eng cfg)
     (ed:QD:d-show r)
     (foreach k '("dec" "tht") (action_tile k "(ed:QD:d-show (ed:QD:d-read eng cfg))"))
     (action_tile "accept" "(setq r (ed:QD:d-read eng cfg)) (if (null (ed:QD:d-show r)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:QD:*tmp* (ed:c1:dcl-delete ed:QD:*tmp*))
  (if (= st 1) r)
)
;;; 설정: 대화창 → 저장(공통 ED_QE·기능 ED_QD) → (eng cfg). 취소면 그대로
(defun ed:QD:settings (eng cfg / r)
  (if (setq r (ed:QD:dialog eng cfg))
    (progn
      (setq eng (ed:QD:fix (car r) ed:QD:*eng-rule*) cfg (ed:QD:fix (cadr r) ed:QD:*rule*))
      (setq eng (ed:c1:cfg-set eng "dec" (itoa (ed:QD:dec eng))))
      (ed:c1:cfg-save "ED_QE" eng)
      (ed:c1:cfg-save "ED_QD" cfg)
      (ed:c1:say (strcat "[ED_QD] 설정 저장 — " (ed:QD:eng-show eng) " / " (ed:QD:show cfg)))))
  (list eng cfg)
)

;;; ---------- 꼭짓점·모양 ----------
;;; 곡선 없는 경량 폴리선 → 꼭짓점 목록 (월드 2D, 닫는 점 뺌) / nil
(defun ed:QD:raw-pts (e / ed z pts)
  (setq ed (entget e))
  (if (and (= (cdr (assoc 0 ed)) "LWPOLYLINE")
           (not (vl-some '(lambda (x) (and (= (car x) 42) (not (equal (cdr x) 0.0 1e-9)))) ed)))
    (progn
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)))
      (foreach x ed
        (if (= (car x) 10)
          (setq pts (cons (ed:QD:2d (trans (list (cadr x) (caddr x) z) e 0)) pts))))
      (setq pts (reverse pts))
      (if (and (> (length pts) 1) (equal (car pts) (last pts) ed:QD:*tol-pt*))
        (setq pts (reverse (cdr (reverse pts)))))
      pts))
)
(defun ed:QD:2d (p) (list (float (car p)) (float (cadr p))))
;;; b 가 a→c 한 줄 위(되돌아가지 않음)에 있는가
(defun ed:QD:on-line (a b c / ux uy vx vy lu lv)
  (setq ux (- (car b) (car a)) uy (- (cadr b) (cadr a)) vx (- (car c) (car b)) vy (- (cadr c) (cadr b))
        lu (distance a b) lv (distance b c))
  (and (> lu 0.0) (> lv 0.0)
       (<= (abs (- (* ux vy) (* uy vx))) (* ed:QD:*tol-col* lu lv))
       (> (+ (* ux vx) (* uy vy)) 0.0))
)
;;; 꼭짓점 정리: 겹친 점·한 줄 위의 점을 뺌 (닫힌 둘레로 보고 반복)
(defun ed:QD:simplify (pts / chg n i a b c out)
  (setq chg T)
  (while (and chg (> (length pts) 2))
    (setq chg nil n (length pts) i 0 out nil)
    (while (< i n)
      (setq a (nth (rem (+ i n -1) n) pts) b (nth i pts) c (nth (rem (1+ i) n) pts))
      (if (and (not chg) (or (equal a b ed:QD:*tol-pt*) (ed:QD:on-line a b c)))
        (setq chg T)
        (setq out (cons b out)))
      (setq i (1+ i)))
    (setq pts (reverse out)))
  pts
)
;;; 신발끈 공식 넓이 (부호 있음)
(defun ed:QD:sarea (pts / s n i p q)
  (setq s 0.0 n (length pts) i 0)
  (while (< i n)
    (setq p (nth i pts) q (nth (rem (1+ i) n) pts)
          s (+ s (- (* (car p) (cadr q)) (* (car q) (cadr p))))
          i (1+ i)))
  (/ s 2.0)
)
;;; 네 점이 직사각형이면 (가로 세로) 도면 단위 — 가로 = 수평에 가까운 변 / nil
(defun ed:QD:rect (pts / ok i n a b c u v)
  (if (= (length pts) 4)
    (progn
      (setq ok T i 0 n 4)
      (while (and ok (< i n))
        (setq a (nth i pts) b (nth (rem (+ i 1) n) pts) c (nth (rem (+ i 2) n) pts)
              u (distance a b) v (distance b c))
        (if (or (<= u 0.0) (<= v 0.0)
                (> (abs (+ (* (- (car b) (car a)) (- (car c) (car b))) (* (- (cadr b) (cadr a)) (- (cadr c) (cadr b)))))
                   (* ed:QD:*tol-rt* u v)))
          (setq ok nil))
        (setq i (1+ i)))
      (if ok
        (progn
          (setq a (nth 0 pts) b (nth 1 pts) c (nth 2 pts))
          (if (>= (abs (cos (angle a b))) (abs (sin (angle a b))))
            (list (distance a b) (distance b c))
            (list (distance b c) (distance a b)))))))
)
;;; 세 점 → (밑변 높이) / nil  (결정 30)
;;;  직각삼각형(한 각이 직각, 허용 오차 *tol-rt* — 직사각형 판정과 같은 코사인 값)이면 직각을 낀 두 변을 밑변·높이로:
;;;    가로에 가까운 변 = 밑변(가로), 다른 변 = 높이(세로) → 표에 '가로×세로÷2'
;;;  직각이 아니면 밑변 = 가장 긴 변, 높이 = 넓이×2 ÷ 밑변
(defun ed:QD:tri (pts / i a b c u v ar bb)
  (if (= (length pts) 3)
    (progn
      (setq ar (abs (ed:QD:sarea pts)) i 0)
      (while (and (< i 3) (null bb))
        (setq a (nth (rem (+ i 2) 3) pts) b (nth i pts) c (nth (rem (1+ i) 3) pts)
              u (distance b a) v (distance b c))
        (if (and (> u 0.0) (> v 0.0)
                 (<= (abs (+ (* (- (car a) (car b)) (- (car c) (car b))) (* (- (cadr a) (cadr b)) (- (cadr c) (cadr b)))))
                     (* ed:QD:*tol-rt* u v)))
          (setq bb (if (>= (abs (cos (angle b c))) (abs (sin (angle b c)))) (list v u) (list u v))))
        (setq i (1+ i)))
      (cond
        ((<= ar 0.0) nil)
        (bb bb)
        (T
          (setq bb (max (distance (car pts) (cadr pts)) (distance (cadr pts) (caddr pts)) (distance (caddr pts) (car pts))))
          (if (> bb 0.0) (list bb (/ (* 2.0 ar) bb)))))))
)

;;; ---------- 번호 위치 ----------
;;; 점이 다각형 안에 있는가 (반직선 교차)
(defun ed:QD:inside (p pts / in n i a b)
  (setq n (length pts) i 0)
  (while (< i n)
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts))
    (if (and (/= (> (cadr a) (cadr p)) (> (cadr b) (cadr p)))
             (< (car p) (+ (car a) (/ (* (- (car b) (car a)) (- (cadr p) (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq i (1+ i)))
  in
)
;;; 무게중심 (넓이 0 이면 nil)
(defun ed:QD:centroid (pts / s cx cy n i p q k)
  (setq s (ed:QD:sarea pts) cx 0.0 cy 0.0 n (length pts) i 0)
  (if (> (abs s) 0.0)
    (progn
      (while (< i n)
        (setq p (nth i pts) q (nth (rem (1+ i) n) pts)
              k (- (* (car p) (cadr q)) (* (car q) (cadr p)))
              cx (+ cx (* (+ (car p) (car q)) k)) cy (+ cy (* (+ (cadr p) (cadr q)) k))
              i (1+ i)))
      (list (/ cx (* 6.0 s)) (/ cy (* 6.0 s)))))
)
;;; 높이 y 수평선이 다각형 안을 지나는 가장 긴 구간의 가운데 / nil
(defun ed:QD:inner (pts y / xs n i a b best m)
  (setq n (length pts) i 0)
  (while (< i n)
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts))
    (if (/= (> (cadr a) y) (> (cadr b) y))
      (setq xs (cons (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a)))) xs)))
    (setq i (1+ i)))
  (setq xs (vl-sort xs '<) best 0.0)
  (while (cadr xs)
    (if (> (- (cadr xs) (car xs)) best)
      (setq best (- (cadr xs) (car xs)) m (list (/ (+ (car xs) (cadr xs)) 2.0) y)))
    (setq xs (cddr xs)))
  m
)
;;; 번호 놓을 점 (월드): 무게중심이 안이면 그 점, 아니면 무게중심 높이의 가장 넓은 안쪽 구간 가운데
;;;  (and 는 마지막 값이 아니라 T 를 돌려주므로 점은 setq 로 받아 따로 돌려줌)
(defun ed:QD:label-pt (e pts / c m)
  (cond
    ((and pts (setq c (ed:QD:centroid pts)) (ed:QD:inside c pts)) c)
    ((and pts c (setq m (ed:QD:inner pts (cadr c)))) m)
    (T (ed:QD:center e)))
)

;;; ---------- 조각 하나 계산 ----------
;;; 도면 단위 길이 → m 숫자 문자열 (결과 소수 자리·처리, 쉼표 없음)
(defun ed:QD:d (v eng)
  (ed:QD:fmt (if (= (ed:c1:cfg-get eng "du") "m") v (/ v 1000.0)) (ed:QD:dec eng) (ed:c1:cfg-get eng "rnd") "0")
)
;;; 조각 e → (산출식 면적㎡(처리) 도형면적㎡(처리) 번호점) / nil(면적 못 냄)
(defun ed:QD:piece (e eng cfg / ar geo pts r tr s1 s2 ed expr m)
  (if (setq ar (ed:QD:area e))
    (progn
      (setq geo (ed:QD:m2r (ed:QD:m2 (car ar) eng) eng)
            ed (entget e)
            pts (ed:QD:raw-pts e))
      (if pts (setq pts (ed:QD:simplify pts)))
      (cond
        ((and pts (setq r (ed:QD:rect pts)))
          (setq s1 (ed:QD:d (car r) eng) s2 (ed:QD:d (cadr r) eng)
                expr (strcat s1 "×" s2)
                m (if (= (ed:c1:cfg-get cfg "fit") "1") (ed:QD:m2r (* (ed:QD:val s1) (ed:QD:val s2)) eng) geo)))
        ((and pts (setq tr (ed:QD:tri pts)))
          (setq s1 (ed:QD:d (car tr) eng) s2 (ed:QD:d (cadr tr) eng)
                expr (strcat s1 "×" s2 "÷2")
                m (if (= (ed:c1:cfg-get cfg "fit") "1") (ed:QD:m2r (/ (* (ed:QD:val s1) (ed:QD:val s2)) 2.0) eng) geo)))
        ((= (cdr (assoc 0 ed)) "CIRCLE")
          (setq expr (strcat "원 반지름 " (ed:QD:d (cdr (assoc 40 ed)) eng)) m geo))
        ((or pts (member (cdr (assoc 0 ed)) '("POLYLINE" "HATCH" "REGION")))
          (setq expr "다각형" m geo))
        (T (setq expr "곡선 포함" m geo)))
      (list expr m geo (ed:QD:label-pt e pts))))
)
;;; 번호 글자
(defun ed:QD:no (i cfg)
  (if (= (ed:c1:cfg-get cfg "nf") "c")
    (if (<= i 20) (substr ed:QD:*circled* i 1) (strcat "(" (itoa i) ")"))
    (itoa i))
)

;;; ---------- 표 ----------
;;; 조각 목록 ((객체 번호문자 경계로만듦 산출식 면적 도형면적 번호) …) → (머리글 줄들). 합계 = 칸 면적의 합
(defun ed:QD:build (items eng / rows tot it)
  (setq tot 0.0)
  (foreach it items
    (setq tot (+ tot (nth 4 it))
          rows (cons (list (nth 6 it) (nth 3 it) (ed:QD:m2-fmt (nth 4 it) eng nil)) rows)))
  (list '("번호" "산출식" "면적") (reverse (cons (list "합계" "" (ed:QD:m2-fmt tot eng nil)) rows)))
)
(defun ed:QD:sum (items / tot) (setq tot 0.0) (foreach it items (setq tot (+ tot (nth 4 it)))) tot)
;;; 표 제목: 설정 ttl (직접 입력), 비우면 구적표(단위) — 관리자 2026-11-18
(defun ed:QD:title (eng cfg / s)
  (setq s (vl-string-trim " " (cond ((ed:c1:cfg-get cfg "ttl")) (""))))
  (if (= s "") (strcat "구적표(" (ed:QD:unit-name eng) ")") s)
)
;;; 표(TABLE) at(월드), 문자 높이 h → 표 객체 (FOM 레이어, 모든 칸 가운데 맞춤) — ED_QAT 와 같은 방식
(defun ed:QD:table (hdr rows at h ttl / nc tb i j w r)
  (setq nc (length hdr))
  (setq tb (vla-AddTable (ed:QD:space) (ed:QD:p3 at) (+ 2 (length rows)) nc (* ed:QD:*row-h* h) (* 10.0 h)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-true))
  (vl-catch-all-apply 'vla-put-Layer (list tb (ed:QD:layer ed:QD:*tbl-layer*)))
  (setq j 0)
  (foreach c hdr
    (setq w (cdr (assoc c '(("번호" . 6.0) ("산출식" . 20.0)))))
    (vla-SetColumnWidth tb j (* (if w w 14.0) h))
    (vla-SetText tb 1 j c)
    (setq j (1+ j)))
  (vla-SetText tb 0 0 ttl)
  (setq i 2)
  (foreach r rows
    (setq j 0)
    (foreach c r (vla-SetText tb i j c) (setq j (1+ j)))
    (setq i (1+ i)))
  (ed:QD:tbl-cells tb (+ 2 (length rows)) nc h)
  ;; 번호 칸의 원문자(①…⑳)만 크게. (21) 같은 괄호 번호·숫자 번호·합계 칸은 그대로
  (setq i 2)
  (foreach r rows
    (if (/= (ed:QD:no-h (car r) h) h)
      (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i 0 (ed:QD:no-h (car r) h))))
    (setq i (1+ i)))
  (ed:QD:fit-cols tb hdr rows h ttl)
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-false))
  tb
)
;;; 글자 s(높이 h, 글자 모양 st)의 폭 — textbox, 못 재면 글자 수 × h
(defun ed:QD:tw (s h st / b)
  (setq b (if (/= s "") (vl-catch-all-apply 'textbox (list (list (cons 1 s) (cons 40 h) (cons 7 st))))))
  (cond ((= s "") 0.0)
        ((and b (not (vl-catch-all-error-p b))) (- (car (cadr b)) (car (car b))))
        (T (* (strlen s) h)))
)
;;; 칸 너비 = 그 칸에서 가장 긴 글자 폭 + 양쪽 여백(문자 높이 × *col-pad*), 최소 *col-min*.
;;; 제목 줄(합친 칸)이 다 안 들어가면 마지막 칸을 넓힘
(defun ed:QD:fit-cols (tb hdr rows h ttl / st j ws w tot fx)
  (setq st (vl-catch-all-apply 'vla-GetCellTextStyle (list tb 2 0)))
  (if (or (vl-catch-all-error-p st) (not (tblsearch "STYLE" st))) (setq st "Standard"))
  (setq j 0)
  (foreach c hdr
    (setq w (ed:QD:tw c h st) fx (cdr (assoc c ed:QD:*col-fix*)))
    (foreach r rows
      (setq w (max w (ed:QD:tw (nth j r) (if (= c "번호") (ed:QD:no-h (nth j r) h) h) st))))
    (setq w (+ w (* ed:QD:*col-pad* h)))
    (setq ws (cons (if fx (max w (* fx h)) (max w (* ed:QD:*col-min* h))) ws)
          j (1+ j)))
  (setq ws (reverse ws) tot (apply '+ ws) w (+ (ed:QD:tw ttl h st) (* ed:QD:*col-pad* h)))
  (if (> w tot) (setq ws (append (reverse (cdr (reverse ws))) (list (+ (last ws) (- w tot))))))
  (setq j 0)
  (foreach w ws (vl-catch-all-apply 'vla-SetColumnWidth (list tb j w)) (setq j (1+ j)))
)

;;; ---------- 조각 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 / 'empty(빈 곳) / nil(Enter)
(defun ed:QD:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (initget kws)
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)
(defun ed:QD:lay-locked (nm / ly)
  (setq ly (tblsearch "LAYER" nm))
  (and ly (= 4 (logand 4 (cdr (assoc 70 ly)))))
)
;;; 안쪽 점 p(UCS) → 경계 명령으로 만든 닫힌 폴리선 하나 / nil (못 찾음·섬이 있으면 만든 것을 지우고 nil)
;;;  객체 스냅은 명령 동안만 끔 (OSMODE 16384 비트)
(defun ed:QD:bound (p / mk os ok new x)
  (setq mk (entlast) os (getvar "OSMODE"))
  (setvar "OSMODE" (logior os 16384))
  (setq ok (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-BOUNDARY" p ""))))))
  (setvar "OSMODE" os)
  (setq x (if mk (entnext mk) (entnext)))
  (while x (setq new (cons x new) x (entnext x)))
  (cond
    ((and ok (= (length new) 1) (= (cdr (assoc 0 (entget (car new)))) "LWPOLYLINE")) (car new))
    (T
      (foreach x new (entdel x))
      (ed:c1:say (if new "  → 안에 섬(다른 닫힌 경계)이 있어 조각으로 쓰지 않았습니다. 섬을 뺀 조각은 직접 그려 선택하세요."
                         "  → 닫힌 경계를 찾지 못했습니다 (선이 끊겼거나 화면 밖)."))
      nil))
)
;;; 조각 하나 받아들이기 → 새 항목 / nil
(defun ed:QD:accept (e bnd items eng cfg / pc no tx)
  (cond
    ((not (wcmatch (cdr (assoc 0 (entget e))) ed:QD:*area-types*))
      (ed:c1:say "  → 면적을 낼 수 없는 객체입니다 (닫힌 폴리선·원·해치 등)."))
    ((vl-some '(lambda (it) (eq (car it) e)) items)
      (ed:c1:say "  → 이미 선택한 조각입니다."))
    ((null (setq pc (ed:QD:piece e eng cfg)))
      (ed:c1:say "  → 면적을 내지 못했습니다."))
    (T
      (if (not (ed:QD:closed-p e)) (ed:c1:say "  ※ 닫히지 않은 객체입니다 — 시작점과 끝점을 이은 면적으로 계산합니다."))
      (setq no (ed:QD:no (1+ (length items)) cfg)
            tx (ed:QD:text no (cadddr pc) (ed:QD:no-h no (ed:QD:th eng)) 0.0 (ed:QD:layer ed:QD:*txt-layer*)))
      (redraw e 3)
      (setq ed:QD:*hl* (cons e ed:QD:*hl*))
      (ed:c1:say (strcat "  " no " " (car pc) " = " (ed:QD:m2-str (cadr pc) eng)
                         (if (equal (cadr pc) (caddr pc) 1e-9) "" (strcat "  (도형 면적 " (ed:QD:m2-str (caddr pc) eng) ")"))))
      (list e tx bnd (car pc) (cadr pc) (caddr pc) no)))
)
;;; 반복: 순서대로 조각 받기 → (항목 목록 eng cfg). mode O = 객체 / P = 안쪽 점
(defun ed:QD:loop (eng cfg / run mode r it nx p e items)
  (setq run T mode "O")
  (while run
    (setq nx (ed:QD:no (1+ (length items)) cfg))
    (if (= mode "O")
      (setq r (ed:QD:pick (strcat "\n[ED_QD] " nx " 조각 선택 또는 [안쪽 점(P)/되돌리기(U)/설정(S)] <끝>: ") "P U S"))
      (progn
        (initget "O U S")
        (setq r (getpoint (strcat "\n[ED_QD] " nx " 조각 안쪽 점 또는 [객체 선택(O)/되돌리기(U)/설정(S)] <끝>: ")))))
    (cond
      ((null r) (setq run nil))
      ((= r 'empty) (ed:c1:say "  → 빈 곳입니다. 조각의 테두리를 선택하거나 P 로 안쪽 점을 찍으세요."))
      ((member r '("O" "P")) (setq mode r))
      ((= r "S")
        (if items
          (ed:c1:say "  → 설정은 첫 조각을 선택하기 전에만 바꿉니다 (번호·산출식이 이미 쓰였음).")
          (setq p (ed:QD:settings eng cfg) eng (car p) cfg (cadr p))))
      ((= r "U")
        (if (setq it (car items))
          (progn
            (if (and (cadr it) (entget (cadr it))) (entdel (cadr it)))
            (redraw (car it) 4)
            (setq ed:QD:*hl* (vl-remove (car it) ed:QD:*hl*))
            (if (caddr it) (entdel (car it)))
            (setq items (cdr items))
            (ed:c1:say (strcat "  → " (nth 6 it) " 조각을 뺐습니다.")))
          (ed:c1:say "  → 되돌릴 조각이 없습니다.")))
      ((= mode "P")
        (if (and (setq e (ed:QD:bound r)) (setq it (ed:QD:accept e T items eng cfg)))
          (setq items (cons it items))
          (if (and e (entget e)) (entdel e))))
      ((setq it (ed:QD:accept (car r) nil items eng cfg))
        (setq items (cons it items)))))
  (list (reverse items) eng cfg)
)
(defun ed:QD:unmark (/ x)
  (foreach x ed:QD:*hl* (if (entget x) (redraw x 4)))
  (setq ed:QD:*hl* nil)
)
;;; 안쪽 점(P)으로 만든 경계 폴리선 지우기 (항목의 셋째 = 경계로 만듦). 선택한 객체는 지우지 않음
(defun ed:QD:drop-bnd (items / it)
  (foreach it items
    (if (and (caddr it) (car it) (entget (car it))) (entdel (car it))))
)

;;; ---------- 명령 ----------
(defun c:ED_QD (/ *error* st eng cfg r items tb at cp nb)
  (defun *error* (msg)
    (ed:QD:unmark)
    (ed:QD:drop-bnd items)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_QD] 오류: " msg)))
    (princ))
  (setq eng (ed:QD:eng-load) cfg (ed:QD:fix (ed:c1:cfg-load "ED_QD" ed:QD:*defaults*) ed:QD:*rule*))
  (setq ed:QD:*hl* nil)
  (if (ed:QD:lay-locked ed:QD:*txt-layer*)
    (ed:c1:say (strcat "[ED_QD] " ed:QD:*txt-layer* " 레이어가 잠겨 있어 번호를 쓸 수 없습니다."))
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
      (setvar "CMDECHO" 0)
      (ed:c1:say (strcat "[ED_QD] 구적도 — " (ed:QD:eng-show eng) " / " (ed:QD:show cfg)))
      (ed:c1:say "  조각을 순서대로 선택하세요. 선을 그어 나눈 경우 P 를 누르고 조각 안쪽을 찍으면 닫힌 폴리선을 만들어 씁니다.")
      (setq r (ed:QD:loop eng cfg) items (car r) eng (cadr r) cfg (caddr r))
      (ed:QD:unmark)
      (if items
        (progn
          (setq tb (ed:QD:build items eng)
                nb (length (vl-remove-if-not 'caddr items)))
          (foreach r (cadr tb) (ed:c1:say (strcat "  " (car r) "  " (cadr r) "  " (caddr r))))
          (setq at (getpoint "\n구적표 놓을 위치 (Enter = 표 없이 끝): "))
          (if at (ed:QD:table (car tb) (cadr tb) (trans at 1 0) (ed:QD:th eng) (ed:QD:title eng cfg)))
          (if (= (ed:c1:cfg-get cfg "csv") "1")
            (progn
              (setq cp (ed:QD:csv-dest cfg "구적표"))
              (if (/= (cadr cp) cfg) (ed:c1:cfg-save "ED_QD" (setq cfg (cadr cp))))
              (if (car cp)
                (ed:c1:say (if (ed:QD:csv-write (car cp) (append (list (list (ed:QD:title eng cfg)) (car tb)) (cadr tb)))
                             (strcat "[ED_QD] CSV 저장: " (car cp))
                             "[ED_QD] CSV를 저장하지 못했습니다 (폴더 쓰기 권한·엑셀에서 열려 있는지 확인).")))))
          (ed:c1:say (strcat "[ED_QD] 조각 " (itoa (length items)) "개, 합계 " (ed:QD:m2-str (ed:QD:sum items) eng)
                             (if (> nb 0) (strcat " / 안쪽 점으로 만든 경계 폴리선 " (itoa nb) "개는 지움") "")))
          (ed:QD:drop-bnd items))
        (ed:c1:say "[ED_QD] 선택한 조각이 없습니다."))
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 구적도 로드 완료 — 명령: ED_QD")
(princ)
