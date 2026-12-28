;;;@ID        ED_TAL
;;;@이름      문자 정렬
;;;@분류      Text
;;;@명령      ED_TAL
;;;@유형      B
;;;@버전      0.1.13
;;;@기준버전  0.1.12
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.13 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.12 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.11 @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-16 - 시작 때 대화창, 반복 한 번·두 번·Esc, 반복 뒤 U, 동작 같음) / 0.1.10 시작하면 대화창 먼저 (그 뒤 문자 선택, 미리 선택한 문자가 있으면 그것) · 정렬 뒤 반복 - 오른쪽 클릭·Space·Enter 한 번 = 대화창 없이 같은 설정으로 다시 (문자 선택부터), 이어서 한 번 더(문자를 선택하지 않고) = 대화창, Esc·다른 키 = 끝. 스크립트 실행 중에는 반복하지 않음 (관리자 요청 2026-12-16) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 JUSTIFYTEXT 명령이 없는 BricsCAD·ZWCAD 에서 문자 자리맞추기가 바뀌지 않던 문제 - 객체 특성으로 바꾸고 화면 위치는 그대로 (블록 JT, AutoCAD·LT 는 JUSTIFYTEXT 그대로, 대안 CAD 시험 2026-12-09) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 대화창 그림의 정렬점 크기를 2배로 (점 반폭 2 → 4, 선택한 점 4 → 8, 관리자 2026-11-12) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 정렬점 12개(그림 클릭), X축/Y축/지정 점 이동, 간격 4방식
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 문자의 정렬점을 고른 점으로 바꾸고, 한 줄로 맞춰 정렬합니다. (관리자 TSA 확장)
;;; 사용법 : ED_TAL → 대화창 (시작할 때마다 먼저 나옴)
;;;          → 그림에서 정렬점 클릭, 이동 방식·간격 선택 → [확인]
;;;          → 문자 선택 (미리 선택해 두었으면 그 문자)
;;;          → 기준점 지정 (Enter = 맨 위 또는 맨 왼쪽 문자 기준)
;;;          → 반복: 오른쪽 클릭·Space·Enter 한 번 = 같은 설정으로 다시 (대화창 없이 문자 선택부터)
;;;                  두 번 (문자 선택 물음에서 한 번 더) = 대화창,  Esc = 끝
;;; 이동 방식
;;;   X축만 맞춤 : 정렬점의 X를 기준점에 맞춤 (세로로 줄 세우기). 간격은 위→아래
;;;   Y축만 맞춤 : 정렬점의 Y를 기준점에 맞춤 (가로로 줄 세우기). 간격은 왼쪽→오른쪽
;;;   지정 점으로 : 맨 위 문자를 기준점에 놓고 나머지는 그 아래로 쌓기
;;; 정렬점    : 문자의 자리맞추기 설정도 고른 점으로 바뀝니다 (화면 위치는 그대로, 그다음 이동).
;;;             다중행 문자(MTEXT)는 기준선이 없어 왼쪽·중심·오른쪽(기준선)이 아래 줄로 바뀝니다.
;;; 기억   : 정렬점·이동 방식·간격 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 한 번의 실행이 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TAL: 로 시작합니다. (다른 파일과 충돌 방지)
;;;  3. 모든 변수는 함수의 / 뒤에 지역 변수로 적습니다.
;;;  4. 머리말의 @버전을 올리고, @기준버전·@수정자·@변경을 적습니다.
;;;  5. 고정값(거리, 높이 등)은 기능 구역 맨 위 기본 설정에 모읍니다.
;;;  6. 파일은 UTF-8(BOM 없음)로 저장합니다.
;;;  7. AI에게는 이 파일과 AI_개발지침.md를 함께 주고
;;;     "AI_개발지침.md에 따라 고쳐줘"라고 요청하세요.
;;;  8. 대화창 철칙: 버튼(action_tile)에서는 값만 읽고, 도면 수정은 창이 닫힌 뒤에 합니다.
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
;;; [기능 구역] ED_TAL — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  jp   : 정렬점 TL TC TR ML MC MR BL BC BR L C R  (L·C·R = 기준선 왼쪽·중심·오른쪽)
;;;  mode : mx = X축만 맞춤 / my = Y축만 맞춤 / mp = 지정 점으로 이동
;;;  gap  : g0 = 지금 간격 그대로 / g1 = 줄 간격 고정값 / g2 = 문자 높이 × 배수 / g3 = 처음·끝 사이 등간격
;;;  gval : 줄 간격 고정값 (정렬점 사이 거리),  gmul : 첫 문자 높이에 곱할 배수
(setq ed:TAL:*defaults*
  '(("jp" . "L") ("mode" . "mx") ("gap" . "g0") ("gval" . "500") ("gmul" . "1.6")))

;;; 정렬점 표: (코드 이름 TEXT용옵션 MTEXT용옵션 그림가로칸 그림세로줄)
;;;  옵션은 LT 기본 명령 JUSTIFYTEXT 의 것. MTEXT는 기준선이 없어 L·C·R → 아래 줄
;;;  그림가로칸 0·1·2 = 왼쪽·가운데·오른쪽,  그림세로줄 T=윗줄 M=가운데 B=아랫줄 L=기준선
(setq ed:TAL:*points*
  '(("TL" "좌상단"         "_TL"     "_TL" 0 "T") ("TC" "상단 중심"    "_TC"     "_TC" 1 "T")
    ("TR" "우상단"         "_TR"     "_TR" 2 "T") ("ML" "좌측 중간"    "_ML"     "_ML" 0 "M")
    ("MC" "중간 중심"      "_MC"     "_MC" 1 "M") ("MR" "우측 중간"    "_MR"     "_MR" 2 "M")
    ("BL" "좌하단"         "_BL"     "_BL" 0 "B") ("BC" "하단 중심"    "_BC"     "_BC" 1 "B")
    ("BR" "우하단"         "_BR"     "_BR" 2 "B") ("L"  "왼쪽(기준선)" "_Left"   "_BL" 0 "L")
    ("C"  "중심(기준선)"   "_Center" "_BC" 1 "L") ("R"  "오른쪽(기준선)" "_Right" "_BR" 2 "L")))

;;; 정렬점 그림 비율 (그림 가로·세로 크기에 곱함): 상자 좌·우, 윗줄, 기준선, 아랫줄
(setq ed:TAL:*fig* '((XL . 0.14) (XR . 0.86) (YT . 0.18) (YB . 0.64) (YD . 0.84)))

;;; 정렬점 크기 (반폭, 그림 화소): (보통 . 선택한 점) — 0.1.2 2배로 (관리자 2026-11-12)
(setq ed:TAL:*pt-size* '(4 . 8))

;;; 그림 색 (AutoCAD 색 번호): 상자, 기준선, 글자, 정렬점, 고른 정렬점
(setq ed:TAL:*colors* '((BOX . 8) (BASE . 3) (CHAR . 250) (PT . 5) (SEL . 1)))

;;; 대상 선택 필터
(setq ed:TAL:*filter* '((0 . "TEXT,MTEXT")))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다 (별도 .dcl 파일 없음)
(setq ed:TAL:*dcl*
  '("ed_tal : dialog {"
    "  label = \"문자 정렬 (ED_TAL)\";"
    "  : row {"
    "    : boxed_column {"
    "      label = \"정렬점 - 그림에서 클릭\";"
    "      : image_button { key = \"pts\"; width = 36; height = 11; color = -15; fixed_width = true; fixed_height = true; }"
    "      : text { key = \"ptname\"; width = 36; }"
    "    }"
    "    : column {"
    "      : boxed_radio_column {"
    "        label = \"이동 방식\"; key = \"mode\";"
    "        : radio_button { key = \"mx\"; label = \"X축만 맞춤 (세로로 줄 세우기)\"; }"
    "        : radio_button { key = \"my\"; label = \"Y축만 맞춤 (가로로 줄 세우기)\"; }"
    "        : radio_button { key = \"mp\"; label = \"지정 점으로 이동 (맨 위 문자를 점에)\"; }"
    "      }"
    "      : boxed_radio_column {"
    "        label = \"간격\"; key = \"gap\";"
    "        : radio_button { key = \"g0\"; label = \"지금 간격 그대로\"; }"
    "        : radio_button { key = \"g1\"; label = \"줄 간격 고정값\"; }"
    "        : radio_button { key = \"g2\"; label = \"문자 높이 × 배수\"; }"
    "        : radio_button { key = \"g3\"; label = \"처음·끝 사이 등간격\"; }"
    "      }"
    "      : row {"
    "        : edit_box { key = \"gval\"; label = \"고정값\"; edit_width = 8; }"
    "        : edit_box { key = \"gmul\"; label = \"배수\"; edit_width = 6; }"
    "      }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 64; }"
    "  : text { label = \"[확인] 뒤 문자를 선택합니다 (미리 선택한 문자가 있으면 그것).\"; }"
    "  : text { label = \"그다음 기준점 - Enter = 맨 위(Y축 맞춤은 맨 왼쪽) 문자 기준\"; }"
    "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
    "}"))

;;; ---------- 정렬점 그림 ----------

(defun ed:TAL:fig (key) (cdr (assoc key ed:TAL:*fig*)))
(defun ed:TAL:color (key) (cdr (assoc key ed:TAL:*colors*)))

;;; 정렬점 코드 → 그림 안의 (x y) 픽셀
(defun ed:TAL:pt-xy (code w h / rec xl xr yt yb yd row)
  (setq rec (assoc code ed:TAL:*points*)
        xl (* w (ed:TAL:fig 'XL)) xr (* w (ed:TAL:fig 'XR))
        yt (* h (ed:TAL:fig 'YT)) yb (* h (ed:TAL:fig 'YB)) yd (* h (ed:TAL:fig 'YD))
        row (nth 5 rec))
  (list (fix (+ xl (* (nth 4 rec) (/ (- xr xl) 2.0))))
        (fix (cond ((= row "T") yt) ((= row "M") (/ (+ yt yb) 2.0)) ((= row "B") yd) (T yb))))
)

;;; 'TEXT' 글자 하나를 선으로 그린다 (x0 왼쪽, s 글자 폭, yt 위, yb 기준선)
(defun ed:TAL:glyph (ch x0 s yt yb / c xm)
  (setq c (ed:TAL:color 'CHAR) xm (+ x0 (/ s 2)))
  (cond
    ((= ch "T")
      (vector_image x0 yt (+ x0 s) yt c)
      (vector_image xm yt xm yb c))
    ((= ch "E")
      (vector_image x0 yt x0 yb c)
      (vector_image x0 yt (+ x0 s) yt c)
      (vector_image x0 (/ (+ yt yb) 2) (+ x0 (fix (* s 0.8))) (/ (+ yt yb) 2) c)
      (vector_image x0 yb (+ x0 s) yb c))
    ((= ch "X")
      (vector_image x0 yt (+ x0 s) yb c)
      (vector_image (+ x0 s) yt x0 yb c)))
  nil
)

;;; 정렬점 그림 그리기 (jp = 고른 정렬점)
(defun ed:TAL:draw (jp / w h xl xr yt yb yd lw i x0 s p c sz)
  (setq w (dimx_tile "pts") h (dimy_tile "pts")
        xl (fix (* w (ed:TAL:fig 'XL))) xr (fix (* w (ed:TAL:fig 'XR)))
        yt (fix (* h (ed:TAL:fig 'YT))) yb (fix (* h (ed:TAL:fig 'YB))) yd (fix (* h (ed:TAL:fig 'YD))))
  (start_image "pts")
  (fill_image 0 0 w h -15)
  ;; 문자 외곽 상자(윗줄~아랫줄)와 기준선
  (setq c (ed:TAL:color 'BOX))
  (vector_image xl yt xr yt c)
  (vector_image xl yd xr yd c)
  (vector_image xl yt xl yd c)
  (vector_image xr yt xr yd c)
  (vector_image xl yb xr yb (ed:TAL:color 'BASE))
  ;; 글자 모양 TEXT
  (setq lw (/ (- xr xl) 4.0) i 0)
  (foreach ch '("T" "E" "X" "T")
    (setq x0 (fix (+ xl (* i lw) (* lw 0.2))) s (fix (* lw 0.6)) i (1+ i))
    (ed:TAL:glyph ch x0 s (+ yt 3) (- yb 2)))
  ;; 정렬점 12개 — 고른 점은 크게, 빨간색
  (foreach rec ed:TAL:*points*
    (setq p (ed:TAL:pt-xy (car rec) w h)
          sz (if (= (car rec) jp) (cdr ed:TAL:*pt-size*) (car ed:TAL:*pt-size*)))
    (fill_image (- (car p) sz) (- (cadr p) sz) (1+ (* 2 sz)) (1+ (* 2 sz))
                (if (= (car rec) jp) (ed:TAL:color 'SEL) (ed:TAL:color 'PT))))
  (end_image)
  nil
)

;;; 그림에서 클릭한 곳에 가장 가까운 정렬점 코드
(defun ed:TAL:nearest (x y / w h best bd d)
  (setq w (dimx_tile "pts") h (dimy_tile "pts") best nil bd nil)
  (foreach rec ed:TAL:*points*
    (setq d (distance (list x y) (ed:TAL:pt-xy (car rec) w h)))
    (if (or (null bd) (< d bd)) (setq best (car rec) bd d)))
  best
)

;;; 그림과 정렬점 이름 표시
(defun ed:TAL:show (jp)
  (ed:TAL:draw jp)
  (set_tile "ptname" (strcat "정렬점: " (cadr (assoc jp ed:TAL:*points*)) "  (" jp ")"))
)

;;; ---------- 대화창 ----------

;;; 간격 방식에 따라 입력 칸 켜기/끄기 (0 = 켬, 1 = 끔)
(defun ed:TAL:gap-mode (g)
  (mode_tile "gval" (if (= g "g1") 0 1))
  (mode_tile "gmul" (if (= g "g2") 0 1))
)

;;; 0보다 큰 숫자인가
(defun ed:TAL:pos-p (s / v)
  (setq v (distof s))
  (and v (> v 0))
)

;;; [확인] 때 대화창 값을 읽어 설정을 돌려준다. 입력이 잘못이면 안내하고 nil
(defun ed:TAL:read (cfg jp / g)
  (setq g (get_tile "gap"))
  (cond
    ((and (= g "g1") (not (ed:TAL:pos-p (get_tile "gval"))))
      (set_tile "msg" "줄 간격 고정값을 0보다 큰 숫자로 넣으세요.")
      nil)
    ((and (= g "g2") (not (ed:TAL:pos-p (get_tile "gmul"))))
      (set_tile "msg" "배수를 0보다 큰 숫자로 넣으세요.")
      nil)
    (T
      (setq cfg (ed:c1:cfg-set cfg "jp" jp)
            cfg (ed:c1:cfg-set cfg "mode" (get_tile "mode"))
            cfg (ed:c1:cfg-set cfg "gap" g)
            cfg (ed:c1:cfg-set cfg "gval" (get_tile "gval"))
            cfg (ed:c1:cfg-set cfg "gmul" (get_tile "gmul")))
      cfg))
)

;;; 대화창: (상태 설정) 을 돌려준다.  상태 1=확인, 0=취소
(defun ed:TAL:dialog (cfg / id st jp tmp)
  (setq jp (ed:c1:cfg-get cfg "jp") st 0 id -1)
  (if (not (assoc jp ed:TAL:*points*)) (setq jp "L"))
  (setq ed:TAL:*tmp* (ed:c1:dcl-write ed:TAL:*dcl*))
  (cond
    ((null ed:TAL:*tmp*)
      (ed:c1:say "[ED_TAL] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:TAL:*tmp*)) 0) (not (new_dialog "ed_tal" id)))
      (if (>= id 0) (unload_dialog id))
      (ed:c1:say "[ED_TAL] 대화창을 열 수 없습니다."))
    (T
      (set_tile "mode" (ed:c1:cfg-get cfg "mode"))
      (set_tile "gap" (ed:c1:cfg-get cfg "gap"))
      (set_tile "gval" (ed:c1:cfg-get cfg "gval"))
      (set_tile "gmul" (ed:c1:cfg-get cfg "gmul"))
      (ed:TAL:gap-mode (ed:c1:cfg-get cfg "gap"))
      (ed:TAL:show jp)
      (action_tile "pts" "(setq jp (ed:TAL:nearest $x $y)) (ed:TAL:show jp)")
      (action_tile "gap" "(ed:TAL:gap-mode $value)")
      (action_tile "accept" "(if (setq tmp (ed:TAL:read cfg jp)) (progn (setq cfg tmp) (done_dialog 1)))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog))
      (unload_dialog id)))
  (setq ed:TAL:*tmp* (ed:c1:dcl-delete ed:TAL:*tmp*))
  (list st cfg)
)

;;; ---------- 정렬 계산 ----------

;;; 미리 선택한 문자 (없으면 nil) — 대화창을 열기 전에 받아 둔다
(defun ed:TAL:pre (/ ss)
  (if (setq ss (ssget "_I" ed:TAL:*filter*)) (sssetfirst nil nil))
  ss
)

;;; 문자 선택 (대화창 [확인] 뒤)
(defun ed:TAL:select ()
  (ed:c1:say "[ED_TAL] 정렬할 문자를 선택하세요.")
  (ssget ed:TAL:*filter*)
)

;;; 문자의 현재 정렬점 (WCS)
;;;  TEXT : 왼쪽(기준선)이면 그룹 10, 그 밖에는 그룹 11 (문자 좌표계 → WCS 변환)
;;;  MTEXT: 그룹 10 (붙임점, WCS)
(defun ed:TAL:apt (e / ed h v)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (cdr (assoc 10 ed))
    (progn
      (setq h (cond ((cdr (assoc 72 ed))) (0))
            v (cond ((cdr (assoc 73 ed))) (0)))
      (trans (cdr (assoc (if (and (= h 0) (= v 0)) 10 11) ed)) e 0)))
)

;;; 처리할 문자 목록: ((ename 정렬점 높이) ...)
(defun ed:TAL:items (sets / out i e)
  (setq out nil)
  (foreach s sets
    (setq i 0)
    (repeat (sslength s)
      (setq e (ssname s i) i (1+ i)
            out (cons (list e (ed:TAL:apt e) (cdr (assoc 40 (entget e)))) out))))
  out
)

;;; 정렬 순서: Y축 맞춤은 왼쪽 → 오른쪽, 그 밖에는 위 → 아래
(defun ed:TAL:sort (items mode)
  (if (= mode "my")
    (vl-sort items '(lambda (a b) (< (car (cadr a)) (car (cadr b)))))
    (vl-sort items '(lambda (a b) (> (cadr (cadr a)) (cadr (cadr b))))))
)

;;; 줄 세우는 방향의 새 좌표 목록
;;;  cs : 원래 좌표 (정렬 순서),  s0 : 첫 문자의 새 좌표
;;;  gm : 간격 방식,  d : 부호 있는 간격 (g1·g2에서 사용)
;;;  g3(등간격)은 첫 문자 = s0, 마지막 문자 = 원래 자리, 그 사이를 고르게 나눈다
(defun ed:TAL:along (cs s0 gm d / n i cl out)
  (setq n (length cs) i 0 cl (last cs) out nil)
  (foreach c cs
    (setq out (cons
                (cond
                  ((= gm "g0") (+ c (- s0 (car cs))))
                  ((member gm '("g1" "g2")) (+ s0 (* d i)))
                  ((= n 1) s0)
                  (T (+ s0 (* (- cl s0) (/ (float i) (1- n))))))
                out)
          i (1+ i)))
  (reverse out)
)

;;; ---------- [블록 JT] JUSTIFYTEXT 가 없는 CAD 용 자리맞추기 (TAL·TAB·TSB 같은 내용, 2026-12-09) ----------
;;; BricsCAD·ZWCAD 에는 JUSTIFYTEXT 명령이 없음 (ZWCAD 는 부르면 말없이 아무 일 안 함) → 객체 특성으로 바꿈. AutoCAD·LT 는 JUSTIFYTEXT 그대로
(defun ed:TAL:nojt-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*,ZWCAD*"))
;;; 외곽 왼쪽 아래 점 / nil
(defun ed:TAL:jbox (o / a b r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'a 'b)))
  (if (not (vl-catch-all-error-p r)) (vlax-safearray->list a))
)
;;; 문자 하나(TEXT·MTEXT) 자리맞추기를 opt 로 — 화면 위치 그대로 (바꾸기 전·뒤 외곽 왼쪽 아래가 같도록 다시 옮김)
;;;  opt = JUSTIFYTEXT 옵션 ("_TL" … "_BR" "_Left" "_Center" "_Right" "_Middle") → T / nil
(defun ed:TAL:just1 (en opt / k o mt a b0 b1 p r)
  (setq k (strcase (vl-string-left-trim "_" opt))
        o (vlax-ename->vla-object en)
        mt (= (cdr (assoc 0 (entget en))) "MTEXT")
        a (cdr (assoc k (if mt
                          '(("TL" . 1) ("TC" . 2) ("TR" . 3) ("ML" . 4) ("MC" . 5) ("MR" . 6) ("BL" . 7) ("BC" . 8) ("BR" . 9)
                            ("LEFT" . 7) ("CENTER" . 8) ("RIGHT" . 9) ("MIDDLE" . 5))
                          '(("LEFT" . 0) ("CENTER" . 1) ("RIGHT" . 2) ("MIDDLE" . 4) ("TL" . 6) ("TC" . 7) ("TR" . 8)
                            ("ML" . 9) ("MC" . 10) ("MR" . 11) ("BL" . 12) ("BC" . 13) ("BR" . 14))))))
  (if (and a (setq b0 (ed:TAL:jbox o)))
    (progn
      (setq r (vl-catch-all-apply
                '(lambda ()
                   (if mt
                     (vla-put-AttachmentPoint o a)
                     (progn
                       (setq p (vla-get-InsertionPoint o))
                       (vla-put-Alignment o a)
                       (if (/= a 0) (vla-put-TextAlignmentPoint o p))))
                   (if (setq b1 (ed:TAL:jbox o)) (vla-Move o (vlax-3d-point b1) (vlax-3d-point b0))))))
      (not (vl-catch-all-error-p r))))
)
;;; 선택 묶음 모두 (JUSTIFYTEXT ss "" opt 와 같은 일)
(defun ed:TAL:just-ss (ss opt / i)
  (setq i 0)
  (repeat (sslength ss) (ed:TAL:just1 (ssname ss i) opt) (setq i (1+ i)))
)
;;; ---------- [블록 JT 끝] ----------
;;; ---------- 실행 (창이 닫힌 뒤) ----------
(defun ed:TAL:apply (ss cfg / rec mode gm i e tx mt skip done fail p items ref h0 d xs ys k from to)
  (setq rec (assoc (ed:c1:cfg-get cfg "jp") ed:TAL:*points*)
        mode (ed:c1:cfg-get cfg "mode")
        gm (ed:c1:cfg-get cfg "gap")
        skip 0 done 0 fail 0 tx (ssadd) mt (ssadd) i 0)
  (if (null rec) (setq rec (assoc "L" ed:TAL:*points*)))
  ;; 1. 잠긴 레이어 문자는 빼고, TEXT·MTEXT 나누기
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (cond
      ((ed:c1:locked-p e) (setq skip (1+ skip)))
      ((= (cdr (assoc 0 (entget e))) "MTEXT") (ssadd e mt))
      (T (ssadd e tx))))
  (if (= 0 (+ (sslength tx) (sslength mt)))
    (ed:c1:say "[ED_TAL] 처리할 문자가 없습니다 (모두 잠긴 레이어).")
    (progn
      ;; 2. 기준점 — 도면을 바꾸기 전에 받는다 (여기서 ESC 하면 아무것도 바뀌지 않음)
      (setq p (getpoint (strcat "\n[ED_TAL] 기준점 지정 (Enter = "
                                (if (= mode "my") "맨 왼쪽" "맨 위") " 문자 기준): ")))
      (if p (setq p (trans p 1 0)))
      ;; 3. 자리맞추기를 고른 정렬점으로 바꾼다 (화면 위치는 그대로) — LT 기본 명령 JUSTIFYTEXT
      ;; [호환 구역]
      (if (> (sslength tx) 0) (if (ed:TAL:nojt-p) (ed:TAL:just-ss tx (nth 2 rec)) (command "_.JUSTIFYTEXT" tx "" (nth 2 rec))))
      (if (> (sslength mt) 0) (if (ed:TAL:nojt-p) (ed:TAL:just-ss mt (nth 3 rec)) (command "_.JUSTIFYTEXT" mt "" (nth 3 rec))))
      ;; 4. 바뀐 정렬점을 읽어 순서대로 놓는다
      (setq items (ed:TAL:sort (ed:TAL:items (list tx mt)) mode)
            ref (if p p (cadr (car items)))
            h0 (caddr (car items)))
      (setq d (cond ((= gm "g1") (distof (ed:c1:cfg-get cfg "gval")))
                    ((= gm "g2") (* h0 (cond ((distof (ed:c1:cfg-get cfg "gmul"))) (0.0))))
                    (T 0.0)))
      (if (null d) (setq d 0.0))
      ;; 5. 새 위치 계산
      (setq xs (mapcar '(lambda (it) (car (cadr it))) items)
            ys (mapcar '(lambda (it) (cadr (cadr it))) items))
      (if (= mode "my")
        ;; Y축만: Y를 기준점에, 간격은 왼쪽 → 오른쪽
        (setq xs (ed:TAL:along xs (car xs) gm d)
              ys (mapcar '(lambda (y) (cadr ref)) ys))
        ;; X축만: 첫 문자 높이 그대로 / 지정 점: 첫 문자를 기준점에. 간격은 위 → 아래
        (setq ys (ed:TAL:along ys (if (= mode "mp") (cadr ref) (car ys)) gm (- d))
              xs (mapcar '(lambda (x) (car ref)) xs)))
      ;; 6. 옮기기
      (setq k 0)
      (foreach it items
        (setq e (car it)
              from (cadr it)
              to (list (nth k xs) (nth k ys) (caddr from))
              k (1+ k))
        (cond
          ((equal from to 1e-9) (setq done (1+ done)))
          ((vl-catch-all-error-p
             (vl-catch-all-apply 'vla-Move
               (list (vlax-ename->vla-object e) (vlax-3d-point from) (vlax-3d-point to))))
            (setq fail (1+ fail)))
          (T (setq done (1+ done)))))))
  (ed:c1:report "ED_TAL" done skip fail)
)

;;; ---------- 반복 (0.1.10) ----------
;;; 스크립트 실행 중인가 (그때는 반복하지 않음)
(defun ed:TAL:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))

;;; 정렬 뒤 키 기다리기 → 'again (오른쪽 클릭·Space·Enter) / nil (그 밖의 키 = 끝)
;;;  grread 값 (LT 2027, ED_MC 와 같음): Enter (2 13) · Space (2 32) · 오른쪽 클릭 (11 0) 다음 (12 점) / (25 …)
;;;  왼쪽 클릭 (3 점) 은 무시
(defun ed:TAL:wait (/ g k v a)
  (prompt "\n[ED_TAL] 오른쪽 클릭·Space·Enter = 같은 설정으로 다시 (두 번 = 대화창) / Esc = 끝: ")
  (while (null a)
    (setq g (grread nil 2 0) k (car g) v (cadr g))
    (cond
      ((= k 3) nil)
      ((and (= k 2) (member v '(13 32))) (setq a 'again))
      ((= k 11) (grread nil 2 0) (setq a 'again))
      ((= k 25) (setq a 'again))
      (T (setq a 'end))))
  (if (= a 'again) 'again)
)

;;; ---------- 명령 ----------
(defun c:ED_TAL (/ *error* st cfg ss res run)
  (defun *error* (msg)
    (setq ed:TAL:*tmp* (ed:c1:dcl-delete ed:TAL:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TAL] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TAL" ed:TAL:*defaults*)
        ss (ed:TAL:pre))
  ;; 시작하면 대화창 먼저 → [확인] 뒤 문자 선택 (미리 선택한 문자가 있으면 그것)
  (setq res (ed:TAL:dialog cfg)
        cfg (cadr res))
  (if (= (car res) 1)
    (progn
      (if (null ss) (setq ss (ed:TAL:select)))
      (if (null ss) (ed:c1:say "[ED_TAL] 선택된 문자가 없습니다."))
      (setq run (and ss T))
      (while run
        (ed:c1:cfg-save "ED_TAL" cfg)
        (setq st (ed:c1:begin '("CMDECHO")))
        (setvar "CMDECHO" 0)
        (ed:TAL:apply ss cfg)
        (setq st (ed:c1:end st)
              ss nil run nil)
        ;; 반복: 한 번 = 같은 설정으로 문자 선택부터, 선택 물음에서 한 번 더 = 대화창
        (if (and (not (ed:TAL:script-p)) (ed:TAL:wait))
          (progn
            (ed:c1:say "[ED_TAL] 정렬할 문자를 선택하세요 (오른쪽 클릭·Space·Enter = 대화창)")
            (if (setq ss (ssget ed:TAL:*filter*))
              (setq run T)
              (progn
                (setq res (ed:TAL:dialog cfg)
                      cfg (cadr res))
                (if (= (car res) 1)
                  (if (setq ss (ed:TAL:select))
                    (setq run T)
                    (ed:c1:say "[ED_TAL] 선택된 문자가 없습니다.")))))))))
    (if ss (sssetfirst nil ss)))
  (princ)
)

(prompt "\n[ED] 문자 정렬 로드 완료 — 명령: ED_TAL")
(princ)
