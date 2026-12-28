;;;@ID        ED_SCD
;;;@이름      철골 부재 그리기
;;;@분류      Architecture
;;;@명령      ED_SCD
;;;@유형      B
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.6 선종류 - 숨은선 HID·중심선 CEN 은 사무소 선종류 파일에만 있어 다른 PC 에서는 HIDDEN·CENTER 로 그려져 모양이 달랐음 → 도면·선종류 파일에 없으면 사무소 정의(HID 1.5,-0.8 · CEN 60,-1,0,-1)로 직접 만들고, 도면에 HIDDEN·CENTER 만 있어도 HID·CEN 을 먼저 씀 (관리자 결정 2026-12-10) / 0.1.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.2 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) · 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-08 대화창·그룹별 모양·기준점·레이어·리본 아이콘, 동작 같음) / 0.1.0 최초 작성 — 철골 부재 단위 중량표(KS)의 규격대로 철골 부재 단면을 닫힌 폴리선으로 그림. 대화창에서 6개 그룹(H형강 48 — 기둥 그리기 COD 목록 그대로·필렛까지, ㄱ형강 등변 47, ㄷ형강 14, C형강 31, 각형강관 정사각형 59·직사각형 61, 원형강관 49) 가운데 그룹과 규격을 선택, 클릭한 점 = 그룹마다 정한 기준점(H형강·각형강관·원형강관 부재 중심, ㄱ형강 두 변이 만나는 모서리, ㄷ형강·C형강 긴 변(웨브 바깥면) 가운데), 레이어는 그룹마다(아래), 반복 그리기(명령창 U = 방금 그린 부재 지우기, S = 대화창, Enter = 끝), 그룹과 그룹마다 마지막 규격 기억, 각형강관만 가운데에 X 오픈 표시(안쪽 사각형 대각선 2개, CEN 레이어 선), 레이어는 H형강 COL(2번)·ㄱ형강·ㄷ형강·각형강관·원형강관 STL(7번)·C형강 COR(4번) (관리자 2026-12-08)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 클릭한 점을 기준점으로 삼아 철골 부재 단면(닫힌 폴리선)을 규격대로 그립니다.
;;; 사용법 : ED_SCD → 대화창(부재 그룹·규격) [확인] → 기준점이 될 점 클릭 → 반복.
;;;          명령창에서 U = 방금 그린 부재 지우기, S = 대화창, Enter = 끝.
;;; 그룹   : H형강 · ㄱ형강(등변) · ㄷ형강 · C형강 · 각형강관(정사각형·직사각형) · 원형강관.
;;;          규격은 철골 부재 단위 중량표의 치수만 씀 (H형강은 기둥 그리기 ED_COD 와 같은 48가지).
;;; 모양   : 춤(첫 숫자)이 UCS 세로 방향. H형강은 플랜지가 위아래(工 모양)이고 필렛(r)까지 그림.
;;;          ㄱ형강은 꺾인 곳이 왼쪽 아래(다리는 오른쪽·위로), ㄷ형강·C형강은 웨브가 왼쪽(오른쪽이 열림).
;;;          각형강관은 A(세로) × B(가로), 원형강관은 외경. 강관은 바깥·안쪽 닫힌 폴리선 2개.
;;;          각형강관만 가운데에 X 오픈 표시 — 안쪽 사각형의 두 대각선을 CEN 레이어 선으로.
;;;          ㄱ형강·ㄷ형강·C형강·각형강관은 표에 모서리 반지름이 없어 모서리를 곧게 그림. ㄷ형강 플랜지는 두께 t2 로 고르게.
;;; 기준점 : 클릭한 점 = H형강·각형강관·원형강관은 부재 중심, ㄱ형강은 두 변이 만나는 모서리(바깥),
;;;          ㄷ형강·C형강은 긴 변(웨브 바깥면)의 가운데.
;;; 레이어 : 단면 — H형강 COL(없으면 색 2번), ㄱ형강·ㄷ형강·각형강관·원형강관 STL(없으면 색 7번), C형강 COR(없으면 색 4번).
;;;          X 오픈 표시 CEN (없으면 색 1번·선종류 CEN 으로 만듦).
;;;          객체 ByLayer. 쓰는 레이어가 잠겨 있으면 그리지 않음.
;;; 기억   : 부재 그룹, 그룹마다 마지막에 선택한 규격 (설정 파일 ED_SCD.txt).
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 단면 변은 UCS 가로·세로 방향.
;;; 되돌리기: U 한 번으로 이번 실행 전체 (명령 중 U 는 방금 그린 부재 하나).
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SCD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SCD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;;   grp 부재 그룹 (H H형강, L ㄱ형강, U ㄷ형강, C C형강, B 각형강관, P 원형강관)
;;;   sH sL sU sC sB sP 그룹마다 마지막에 선택한 규격 이름 (아래 목록의 이름)
(setq ed:SCD:*def* '(("grp" . "H") ("sH" . "H-300×300×10×15") ("sL" . "L-50×50×6") ("sU" . "ㄷ-150×75×6.5×10")
                     ("sC" . "C-100×50×20×2.3") ("sB" . "□-100×100×3.2") ("sP" . "P-114.3×4.5 (100A)")))
;;; 부재 그룹 (설정 값, 대화창 이름) — 대화창 차례
(setq ed:SCD:*grps* '(("H" "H형강") ("L" "ㄱ형강 (등변)") ("U" "ㄷ형강") ("C" "C형강") ("B" "각형강관") ("P" "원형강관")))
;;; 레이어: 단면은 그룹마다 (그룹 레이어), 각형강관 가운데 X 오픈 표시 CEN
;;;   없으면 사무소 색·선종류로 만듦 (이름 색 선종류후보) — COL 2번, STL 7번, COR 4번, CEN 1번·선종류 CEN(없으면 CENTER)
(setq ed:SCD:*glays* '(("H" . "COL") ("L" . "STL") ("U" . "STL") ("C" . "COR") ("B" . "STL") ("P" . "STL")))
(setq ed:SCD:*ly-x* "CEN")
(setq ed:SCD:*lays* '(("COL" 2 nil) ("STL" 7 nil) ("COR" 4 nil) ("CEN" 1 ("CEN" "CENTER"))))
(setq ed:SCD:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)
;;; 대화창 그림 색 (AutoCAD 색 번호): 단면, 기준점, X 오픈 표시 / 그림 가장자리 여백(픽셀) / 호를 펴는 토막 수
(setq ed:SCD:*colors* '((SEC . 5) (BASE . 1) (MARK . 1)))
(setq ed:SCD:*margin* 12)
(setq ed:SCD:*arcseg* 12)
;;; 대화창 아래 안내
(setq ed:SCD:*how* "[확인] 뒤 기준점(빨간 점)이 될 점을 클릭")
(setq ed:SCD:*how2* "명령창 U = 방금 그린 부재 지우기, S = 이 대화창, Enter = 끝")

;;; ---------- 규격 목록 (철골 부재 단위 중량표의 치수만) ----------
;;; H형강 (H B t1 t2 r) — 기둥 그리기 ED_COD 의 목록 그대로 (관리자 표 12-06, * 규격 뺌). 48가지
;;;   H 춤, B 플랜지 너비, t1 웨브 두께, t2 플랜지 두께, r 필렛 반지름. 이름 H-H×B×t1×t2
(setq ed:SCD:*hlist*
  '((100 50 5 7 8) (100 100 6 8 10) (125 60 6 8 9) (125 125 6.5 9 10) (150 75 5 7 8) (148 100 6 9 11)
    (150 150 7 10 11) (175 90 5 8 9) (175 175 7.5 11 12) (198 99 4.5 7 11) (200 100 5.5 8 11) (194 150 6 9 13)
    (200 200 8 12 13) (200 204 12 12 13) (248 124 5 8 12) (250 125 6 9 12) (244 175 7 11 16) (250 250 9 14 16)
    (298 149 5.5 8 13) (300 150 6.5 9 13) (294 200 8 12 18) (294 302 12 12 18) (300 300 10 15 18)
    (300 305 15 15 18) (346 174 6 9 14) (350 175 7 11 14) (340 250 9 14 20) (344 348 10 16 20)
    (344 354 16 16 20) (350 350 12 19 20) (396 199 7 11 16) (400 200 8 13 16) (390 300 10 16 22)
    (400 400 13 21 22) (446 199 8 12 18) (450 200 9 14 18) (440 300 11 18 24) (496 199 9 14 20)
    (500 200 10 16 20) (482 300 11 15 26) (488 300 11 18 26) (596 199 10 15 22) (600 200 11 17 22)
    (582 300 12 17 28) (588 300 12 20 28) (700 300 13 24 28) (800 300 14 26 28) (900 300 16 28 28)))
;;; ㄱ형강 등변 (A t) — A 변 길이(H = B), t 두께. 이름 L-A×A×t. 47가지
(setq ed:SCD:*llist*
  '((25 3) (30 3) (40 3) (40 4) (40 5) (45 4) (45 5) (50 4) (50 5) (50 6) (60 4) (60 5) (60 6)
    (65 5) (65 6) (65 8) (70 6) (75 6) (75 9) (75 12) (80 6) (80 7) (90 6) (90 7) (90 9) (90 10) (90 13)
    (100 7) (100 8) (100 10) (100 13) (120 8) (130 9) (130 10) (130 12) (130 15)
    (150 10) (150 12) (150 15) (150 19) (175 12) (175 15) (200 15) (200 20) (200 25) (250 25) (250 35)))
;;; ㄷ형강 (H B t1 t2) — H 춤, B 플랜지 너비, t1 웨브 두께, t2 플랜지 두께. 이름 ㄷ-H×B×t1×t2. 14가지
(setq ed:SCD:*ulist*
  '((75 40 5 7) (100 50 5 7.5) (125 65 6 8) (150 75 6.5 10) (150 75 9 12.5) (200 80 7.5 11) (200 90 8 13.5)
    (250 90 9 13) (250 90 11 14.5) (300 90 9 13) (300 90 10 15.5) (380 100 10.5 16) (380 100 13 16.5) (380 100 13 20)))
;;; C형강 (H B C t) — H 춤, B 너비, C 립 길이, t 두께. 이름 C-H×B×C×t. 31가지
(setq ed:SCD:*clist*
  '((60 30 10 1.6) (60 30 10 2.0) (60 30 10 2.3) (75 45 15 1.6) (75 45 15 2.0) (75 45 15 2.3)
    (90 45 20 2.0) (90 45 20 2.3) (90 45 20 3.2) (90 50 20 3.2)
    (100 50 20 1.6) (100 50 20 2.0) (100 50 20 2.3) (100 50 20 2.6) (100 50 20 3.2)
    (125 50 20 2.0) (125 50 20 2.3) (125 50 20 3.2)
    (150 50 20 3.2) (150 65 20 3.2) (150 65 20 4.0) (150 65 20 4.5) (150 75 25 3.2)
    (200 75 20 3.2) (200 75 20 4.5) (200 75 20 5.0) (200 75 25 3.2) (200 75 25 4.0) (200 75 25 4.5)
    (200 80 20 4.0) (250 80 20 4.5)))
;;; 각형강관 (A B t) — A 세로, B 가로, t 두께. 이름 □-A×B×t. 정사각형 59 + 직사각형 61 = 120가지
;;;   직사각형 표에 같은 치수가 두 번 나온 줄(50×30 1.6·2.3, 200×100 4.5·6.0·9.0)은 한 번만
(setq ed:SCD:*blist*
  '((20 20 1.2) (20 20 1.6) (25 25 1.2) (25 25 1.6) (30 30 1.2) (30 30 1.6) (40 40 1.6) (40 40 2.3)
    (50 50 1.6) (50 50 2.3) (50 50 3.2) (60 60 1.6) (60 60 2.3) (60 60 3.2)
    (75 75 1.6) (75 75 2.3) (75 75 3.2) (75 75 4.5) (80 80 2.3) (80 80 3.2) (80 80 4.5) (90 90 2.3) (90 90 3.2)
    (100 100 2.3) (100 100 3.2) (100 100 4.0) (100 100 4.5) (100 100 6.0) (100 100 9.0) (100 100 12.0)
    (125 125 3.2) (125 125 4.5) (125 125 5.0) (125 125 6.0) (125 125 9.0) (125 125 12.0)
    (150 150 4.5) (150 150 5.0) (150 150 6.0) (150 150 9.0) (175 175 4.5) (175 175 5.0) (175 175 6.0)
    (200 200 4.5) (200 200 5.0) (200 200 6.0) (200 200 9.0) (200 200 12.0)
    (250 250 5.0) (250 250 6.0) (250 250 8.0) (250 250 9.0) (250 250 12.0)
    (300 300 4.5) (300 300 6.0) (300 300 9.0) (300 300 12.0) (350 350 9.0) (350 350 12.5)
    (30 20 1.2) (30 20 1.6) (40 20 1.2) (40 20 1.6) (50 30 1.6) (50 30 2.3) (60 30 1.6) (60 30 2.3) (60 30 3.2)
    (75 20 1.6) (75 20 2.3) (75 45 1.6) (75 45 2.3) (75 45 3.2) (80 40 1.6) (80 40 2.3) (80 40 3.2) (90 45 2.3) (90 45 3.2)
    (100 20 1.6) (100 20 2.3) (100 40 1.6) (100 40 2.3) (100 40 4.2) (100 50 1.6) (100 50 2.3) (100 50 3.2) (100 50 4.5)
    (125 40 1.6) (125 40 2.3) (125 75 2.3) (125 75 3.2) (125 75 4.0) (125 75 4.5) (125 75 6.0) (150 75 3.2)
    (150 80 4.5) (150 80 5.0) (150 80 6.0) (150 100 3.2) (150 100 4.5) (150 100 6.0) (150 100 9.0)
    (200 100 4.5) (200 100 6.0) (200 100 9.0) (200 150 4.5) (200 150 6.0) (200 150 9.0)
    (250 150 6.0) (250 150 9.0) (250 150 12.0) (300 200 6.0) (300 200 9.0) (300 200 12.0)
    (350 150 6.0) (350 150 9.0) (350 150 12.0) (400 200 6.0) (400 200 9.0) (400 200 12.0)))
;;; 원형강관 (호칭A 외경 t). 이름 P-외경×t (호칭A). 49가지
(setq ed:SCD:*plist*
  '((15 21.7 2.0) (20 27.2 2.0) (20 27.2 2.3) (25 34.0 2.3) (32 42.7 2.3) (32 42.7 2.8)
    (40 48.6 2.3) (40 48.6 2.8) (40 48.6 3.2) (50 60.5 2.3) (50 60.5 3.2) (50 60.5 4.0)
    (65 76.3 2.8) (65 76.3 3.2) (65 76.3 4.0) (80 89.1 2.8) (80 89.1 3.2) (80 89.1 4.0)
    (90 101.6 3.2) (90 101.6 4.0) (90 101.6 5.0) (100 114.3 3.2) (100 114.3 3.6) (100 114.3 4.5) (100 114.3 5.6)
    (125 139.8 3.6) (125 139.8 4.0) (125 139.8 4.5) (125 139.8 6.0)
    (150 165.2 4.5) (150 165.2 5.0) (150 165.2 6.0) (150 165.2 7.0)
    (175 190.7 4.5) (175 190.7 5.0) (175 190.7 6.0) (175 190.7 7.0)
    (200 216.3 4.5) (200 216.3 6.0) (200 216.3 7.0) (200 216.3 8.0)
    (250 267.4 6.0) (250 267.4 7.0) (250 267.4 8.0) (250 267.4 9.0)
    (300 318.5 6.0) (300 318.5 7.0) (300 318.5 8.0) (300 318.5 9.0)))

;;; ---------- 설정 ----------
(defun ed:SCD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 consp nil 오류
(defun ed:SCD:at (lst i) (if lst (nth i lst)))
(defun ed:SCD:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
(defun ed:SCD:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
;;; 목록에서 이름 자리 / nil
(defun ed:SCD:lpos (nm lst / i r)
  (setq i 0)
  (foreach x lst
    (if (and (null r) nm (= x nm)) (setq r i))
    (setq i (1+ i)))
  r
)
;;; 그룹 값 → 규격 목록
(defun ed:SCD:list (g)
  (cond ((= g "H") ed:SCD:*hlist*) ((= g "L") ed:SCD:*llist*) ((= g "U") ed:SCD:*ulist*)
        ((= g "C") ed:SCD:*clist*) ((= g "B") ed:SCD:*blist*) ((= g "P") ed:SCD:*plist*))
)
(defun ed:SCD:gname (g) (cadr (assoc g ed:SCD:*grps*)))
(defun ed:SCD:g (cfg) (ed:c1:cfg-get cfg "grp"))
;;; 설정의 지금 그룹 규격 이름
(defun ed:SCD:sel-name (cfg) (ed:c1:cfg-get cfg (strcat "s" (ed:SCD:g cfg))))
;;; 설정의 지금 그룹 규격 → 치수 목록 / nil(목록에 없음)
(defun ed:SCD:spec (cfg / g i)
  (setq g (ed:SCD:g cfg))
  (if (setq i (ed:SCD:lpos (ed:SCD:sel-name cfg) (ed:SCD:names g))) (nth i (ed:SCD:list g)))
)
;;; 그룹이 목록 밖이면 H, 규격 이름이 그 그룹 목록 밖이면 기본 규격으로
(defun ed:SCD:fix (cfg / k)
  (if (not (assoc (ed:SCD:g cfg) ed:SCD:*grps*)) (setq cfg (ed:c1:cfg-set cfg "grp" (cdr (assoc "grp" ed:SCD:*def*)))))
  (foreach g (mapcar 'car ed:SCD:*grps*)
    (setq k (strcat "s" g))
    (if (not (member (ed:c1:cfg-get cfg k) (ed:SCD:names g))) (setq cfg (ed:c1:cfg-set cfg k (cdr (assoc k ed:SCD:*def*))))))
  cfg
)

;;; ---------- 규격 이름·안내 ----------
;;; 숫자 → 글자 (정수면 소수점 없이, 아니면 소수 넷째 자리까지 뒤 0 뺌) — ED_COD 와 같음
(defun ed:SCD:num (v / s)
  (if (equal v (fix v) 1e-9)
    (itoa (fix v))
    (progn (setq s (vl-string-right-trim "0" (rtos v 2 4))) (vl-string-right-trim "." s)))
)
;;; 숫자 → 소수 한 자리 글자 (표처럼 2.0, 12.0) — rtos 는 DIMZIN 에 따라 뒤 0 을 빼므로 직접 만듦
(defun ed:SCD:d1 (v / n)
  (setq n (fix (+ (* v 10.0) 0.5)))
  (strcat (itoa (/ n 10)) "." (itoa (rem n 10)))
)
;;; 그룹 g 의 치수 s → 규격 이름
(defun ed:SCD:sname (g s)
  (cond
    ((= g "H") (strcat "H-" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 1 s)) "×" (ed:SCD:num (nth 2 s)) "×" (ed:SCD:num (nth 3 s))))
    ((= g "L") (strcat "L-" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 1 s))))
    ((= g "U") (strcat "ㄷ-" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 1 s)) "×" (ed:SCD:num (nth 2 s)) "×" (ed:SCD:num (nth 3 s))))
    ((= g "C") (strcat "C-" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 1 s)) "×" (ed:SCD:num (nth 2 s)) "×" (ed:SCD:d1 (nth 3 s))))
    ((= g "B") (strcat "□-" (ed:SCD:num (nth 0 s)) "×" (ed:SCD:num (nth 1 s)) "×" (ed:SCD:d1 (nth 2 s))))
    ((= g "P") (strcat "P-" (ed:SCD:d1 (nth 1 s)) "×" (ed:SCD:d1 (nth 2 s)) " (" (ed:SCD:num (nth 0 s)) "A)")))
)
(defun ed:SCD:names (g) (mapcar '(lambda (s) (ed:SCD:sname g s)) (ed:SCD:list g)))
;;; 규격 한 줄 안내 (대화창)
(defun ed:SCD:desc (cfg / g s)
  (setq g (ed:SCD:g cfg) s (ed:SCD:spec cfg))
  (cond
    ((null s) "규격을 목록에서 선택하세요")
    ((= g "H") (strcat "H " (ed:SCD:num (nth 0 s)) " · B " (ed:SCD:num (nth 1 s)) " · t1 " (ed:SCD:num (nth 2 s))
                       " · t2 " (ed:SCD:num (nth 3 s)) " · r " (ed:SCD:num (nth 4 s)) " (필렛까지 그림)"))
    ((= g "L") (strcat "A " (ed:SCD:num (nth 0 s)) " · B " (ed:SCD:num (nth 0 s)) " · t " (ed:SCD:num (nth 1 s))))
    ((= g "U") (strcat "H " (ed:SCD:num (nth 0 s)) " · B " (ed:SCD:num (nth 1 s)) " · t1 " (ed:SCD:num (nth 2 s))
                       " · t2 " (ed:SCD:num (nth 3 s))))
    ((= g "C") (strcat "H " (ed:SCD:num (nth 0 s)) " · B " (ed:SCD:num (nth 1 s)) " · C " (ed:SCD:num (nth 2 s))
                       " · t " (ed:SCD:d1 (nth 3 s))))
    ((= g "B") (strcat "A " (ed:SCD:num (nth 0 s)) " (세로) · B " (ed:SCD:num (nth 1 s)) " (가로) · t " (ed:SCD:d1 (nth 2 s))
                       " — 바깥·안쪽 폴리선 2개, 가운데 X 표시 (CEN)"))
    ((= g "P") (strcat "호칭 " (ed:SCD:num (nth 0 s)) "A · 외경 " (ed:SCD:d1 (nth 1 s)) " · t " (ed:SCD:d1 (nth 2 s))
                       " — 바깥·안쪽 폴리선 2개")))
)
;;; 명령창 한 줄
(defun ed:SCD:brief (cfg)
  (strcat (ed:SCD:gname (ed:SCD:g cfg)) " " (ed:SCD:sel-name cfg) " · 레이어 " (ed:SCD:glay (ed:SCD:g cfg)) " · 기준점 = " (ed:SCD:bname (ed:SCD:g cfg)))
)

;;; ---------- 단면 모양 ----------
;;; 그룹 g 의 치수 s → 고리 목록. 고리 = 점 (x y 볼록) 목록, 시계 반대 방향, 지역 좌표
;;;   원점 = 단면을 둘러싼 사각형의 왼쪽 아래 (기준점은 ed:SCD:base 로 따로), x = UCS 가로, y = UCS 세로 (춤이 세로)
(defun ed:SCD:tan (a) (/ (sin a) (cos a)))
;;; H형강 16점 (ED_COD 의 hshape 와 같은 점, 工 모양) — 가운데를 원점으로 만든 뒤 (B/2, H/2) 만큼 옮김
;;;   웨브와 플랜지 안쪽이 만나는 네 곳은 반지름 r 필렛 (시계 방향 1/4 호, 볼록 −tan(π/8))
(defun ed:SCD:hshape (s / hx hy xi xo yw r g)
  (setq hx (* 0.5 (car s)) hy (* 0.5 (cadr s)) xi (- (cadddr s) hx) xo (- hx (cadddr s))
        yw (* 0.5 (caddr s)) r (float (nth 4 s)) g (- (ed:SCD:tan (/ pi 8.0))))
  ;; (x y) → 90° 돌림 (−y, x) 뒤 (+hy, +hx) 옮김
  (mapcar '(lambda (q) (list (+ hy (- (cadr q))) (+ hx (car q)) (caddr q)))
          (list (list (- hx) (- hy) 0.0) (list xi (- hy) 0.0) (list xi (- (+ yw r)) g) (list (+ xi r) (- yw) 0.0)
                (list (- xo r) (- yw) g) (list xo (- (+ yw r)) 0.0) (list xo (- hy) 0.0) (list hx (- hy) 0.0)
                (list hx hy 0.0) (list xo hy 0.0) (list xo (+ yw r) g) (list (- xo r) yw 0.0)
                (list (+ xi r) yw g) (list xi (+ yw r) 0.0) (list xi hy 0.0) (list (- hx) hy 0.0)))
)
;;; 점 목록 (x y) → 곧은 고리 (볼록 0)
(defun ed:SCD:poly (pts) (mapcar '(lambda (p) (list (float (car p)) (float (cadr p)) 0.0)) pts))
;;; 사각형 (x1 y1 x2 y2) → 곧은 고리
(defun ed:SCD:rect (x1 y1 x2 y2) (ed:SCD:poly (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2))))
;;; 원 (중심 cx cy, 반지름 r) → 반원 두 개 고리 (볼록 1)
(defun ed:SCD:circ (cx cy r) (list (list (- cx r) cy 1.0) (list (+ cx r) cy 1.0)))
(defun ed:SCD:shape (g s / a b h c t1 t2 d r)
  (cond
    ((= g "H") (list (ed:SCD:hshape s)))
    ;; ㄱ: 꺾인 곳이 왼쪽 아래, 가로 다리(아래)·세로 다리(왼쪽)
    ((= g "L")
     (setq a (nth 0 s) t1 (nth 1 s))
     (list (ed:SCD:poly (list (list 0 0) (list a 0) (list a t1) (list t1 t1) (list t1 a) (list 0 a)))))
    ;; ㄷ: 웨브 왼쪽, 위아래 플랜지가 오른쪽으로
    ((= g "U")
     (setq h (nth 0 s) b (nth 1 s) t1 (nth 2 s) t2 (nth 3 s))
     (list (ed:SCD:poly (list (list 0 0) (list b 0) (list b t2) (list t1 t2) (list t1 (- h t2)) (list b (- h t2)) (list b h) (list 0 h)))))
    ;; C: 웨브 왼쪽, 플랜지 끝의 립이 안쪽(아래 립은 위로, 위 립은 아래로)
    ((= g "C")
     (setq h (nth 0 s) b (nth 1 s) c (nth 2 s) t1 (nth 3 s))
     (list (ed:SCD:poly (list (list 0 0) (list b 0) (list b c) (list (- b t1) c) (list (- b t1) t1) (list t1 t1)
                              (list t1 (- h t1)) (list (- b t1) (- h t1)) (list (- b t1) (- h c)) (list b (- h c))
                              (list b h) (list 0 h)))))
    ;; 각형강관: A 세로 × B 가로, 바깥·안쪽
    ((= g "B")
     (setq h (nth 0 s) b (nth 1 s) t1 (nth 2 s))
     (list (ed:SCD:rect 0 0 b h) (ed:SCD:rect t1 t1 (- b t1) (- h t1))))
    ;; 원형강관: 외경 d, 바깥·안쪽 원
    ((= g "P")
     (setq d (nth 1 s) t1 (nth 2 s) r (* 0.5 d))
     (list (ed:SCD:circ r r r) (ed:SCD:circ r r (- r t1)))))
)
;;; 그룹 g 의 치수 s → 가운데 X 오픈 표시 선 목록 ((x1 y1) (x2 y2)) — 각형강관만, 안쪽 사각형의 두 대각선. 그 밖은 nil
(defun ed:SCD:marks (g s / h b t1)
  (if (= g "B")
    (progn
      (setq h (float (nth 0 s)) b (float (nth 1 s)) t1 (float (nth 2 s)))
      (list (list (list t1 t1) (list (- b t1) (- h t1)))
            (list (list (- b t1) t1) (list t1 (- h t1))))))
)

;;; 그룹 g 의 치수 s → 기준점 (x y) 지역 좌표 — 클릭한 점이 이 자리에 옴
;;;   H형강·각형강관·원형강관: 부재 중심 / ㄱ형강: 두 변이 만나는 바깥 모서리 (0, 0)
;;;   ㄷ형강·C형강: 긴 변(웨브 바깥면, x = 0)의 가운데
(defun ed:SCD:base (g s)
  (cond
    ((member g '("H" "B")) (list (* 0.5 (nth 1 s)) (* 0.5 (nth 0 s))))
    ((= g "P") (list (* 0.5 (nth 1 s)) (* 0.5 (nth 1 s))))
    ((member g '("U" "C")) (list 0.0 (* 0.5 (nth 0 s))))
    (T (list 0.0 0.0)))
)
;;; 그룹 g 의 기준점 이름 (안내)
(defun ed:SCD:bname (g)
  (cond ((member g '("H" "B" "P")) "부재 중심") ((= g "L") "두 변이 만나는 모서리")
        (T "긴 변(웨브 바깥면) 가운데"))
)

;;; ---------- 레이어 ----------
;;; 선종류: names 앞 이름부터 — 도면에 있으면 그대로, 없으면 acadltiso.lin 등에서 불러옴, 그래도 없으면 *ltdefs* 정의(HID·CEN)로 만듦.
;;;  안 되면 다음 이름 (HID → HIDDEN, CEN → CENTER) → 이름 / nil
(defun ed:SCD:ltype (names / r f d)
  (foreach nm names
    (if (and (null r) (tblsearch "LTYPE" nm)) (setq r nm))
    (foreach fl (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin")))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if (and (null r) (setq f (findfile fl)))
        (progn
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:SCD:doc)) nm f))
          (if (tblsearch "LTYPE" nm) (setq r nm)))))
    (if (and (null r) (setq d (assoc nm ed:SCD:*ltdefs*)))
      (progn
        (ed:SCD:ltype-make d)
        (if (tblsearch "LTYPE" nm) (setq r nm)))))
  r
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:SCD:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; 레이어 nm (*lays* 의 이름). 없으면 사무소 색·선종류로 만듦 — 만들지 못하면 현재 레이어
(defun ed:SCD:lay (nm / d ly lt)
  (setq d (assoc nm ed:SCD:*lays*))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:SCD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Color (list ly (cadr d)))
          (if (and (caddr d) (setq lt (ed:SCD:ltype (caddr d))))
            (vl-catch-all-apply 'vla-put-Linetype (list ly lt)))))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 그룹 g 의 단면 레이어 이름
(defun ed:SCD:glay (g) (cdr (assoc g ed:SCD:*glays*)))
;;; 이번 그룹이 쓰는 레이어 (단면 레이어, 각형강관은 CEN 도)
(defun ed:SCD:used-lays (cfg / l)
  (setq l (ed:SCD:glay (ed:SCD:g cfg)))
  (if (= (ed:SCD:g cfg) "B") (list l ed:SCD:*ly-x*) (list l)))
;;; 이번 그룹이 쓰는 레이어 가운데 잠긴 것의 이름 / nil
(defun ed:SCD:ly-lock-p (cfg / out r)
  (foreach nm (ed:SCD:used-lays cfg)
    (setq r (tblsearch "LAYER" nm))
    (if (and (null out) r (= 4 (logand 4 (cdr (assoc 70 r))))) (setq out nm)))
  out
)

;;; ---------- 대화창 ----------
(defun ed:SCD:dcl ()
  (append
    (list "ed_scd : dialog {"
          "  label = \"철골 부재 그리기 (ED_SCD)\";"
          "  : row {"
          "    : boxed_radio_column {"
          "      key = \"grp\"; label = \"부재 그룹\";")
    (mapcar '(lambda (g) (strcat "      : radio_button { key = \"g" (car g) "\"; label = \"" (cadr g) "\"; }")) ed:SCD:*grps*)
    (list "    }"
          "    : boxed_column {"
          "      label = \"단면 - 빨간 점 = 기준점 (클릭한 점)\";"
          "      : image { key = \"img\"; width = 40; height = 15; color = -15; fixed_width = true; fixed_height = true; }"
          "    }"
          "  }"
          "  : popup_list { key = \"spec\"; label = \"규격\"; edit_width = 30; }"
          "  : text { key = \"info\"; width = 72; }"
          "  : text { key = \"how\"; width = 72; }"
          "  : text { key = \"how2\"; width = 72; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
(defun ed:SCD:color (k) (cdr (assoc k ed:SCD:*colors*)))
;;; 고리 → 그림용 점 (x y) 목록 — 호는 *arcseg* 토막으로 펴고, 첫 점으로 돌아와 닫음
(defun ed:SCD:flat (lp / out k a q pa pq b th r ang c s i m)
  (setq k 0 m ed:SCD:*arcseg*)
  (while (< k (length lp))
    (setq a (nth k lp) q (nth (rem (1+ k) (length lp)) lp) b (caddr a) k (1+ k)
          pa (list (car a) (cadr a)) pq (list (car q) (cadr q)) out (cons pa out))
    (if (not (equal b 0.0 1e-12))
      (progn
        ;; 볼록 b → 끼인각 th (+ 시계 반대), 반지름 r (th 부호), 중심 c
        (setq th (* 4.0 (atan b)) r (/ (distance pa pq) (* 2.0 (sin (* 0.5 th))))
              ang (+ (angle pa pq) (* 0.5 pi) (* -0.5 th))
              c (if (< r 0) (polar pa (+ ang pi) (- r)) (polar pa ang r))
              s (angle c pa) i 1)
        (while (< i m)
          (setq out (cons (polar c (+ s (* th (/ i (float m)))) (abs r)) out) i (1+ i))))))
  (reverse (cons (list (car (car lp)) (cadr (car lp))) out))
)
;;; 단면 그림: 규격 단면을 그림 칸에 맞게 줄여 가운데에, 기준점에 빨간 점
(defun ed:SCD:img-draw (cfg / iw ih s lps pts x1 y1 x2 y2 sc ox oy k a q mg)
  (setq iw (dimx_tile "img") ih (dimy_tile "img") s (ed:SCD:spec cfg) mg (* 2.0 ed:SCD:*margin*))
  (start_image "img")
  (fill_image 0 0 iw ih -15)
  (if s
    (progn
      (setq lps (mapcar 'ed:SCD:flat (ed:SCD:shape (ed:SCD:g cfg) s))
            pts (apply 'append lps)
            x1 (apply 'min (mapcar 'car pts)) x2 (apply 'max (mapcar 'car pts))
            y1 (apply 'min (mapcar 'cadr pts)) y2 (apply 'max (mapcar 'cadr pts))
            sc (min (/ (- iw mg) (max 1e-6 (- x2 x1))) (/ (- ih mg) (max 1e-6 (- y2 y1))))
            ox (* 0.5 (- iw (* sc (- x2 x1)))) oy (* 0.5 (+ ih (* sc (- y2 y1)))))
      ;; 그림 좌표는 y 가 아래로: X = ox + sc (x − x1), Y = oy − sc (y − y1)
      (foreach lp lps
        (setq k 0)
        (while (< (1+ k) (length lp))
          (setq a (nth k lp) q (nth (1+ k) lp) k (1+ k))
          (vector_image (fix (+ ox (* sc (- (car a) x1)))) (fix (- oy (* sc (- (cadr a) y1))))
                        (fix (+ ox (* sc (- (car q) x1)))) (fix (- oy (* sc (- (cadr q) y1)))) (ed:SCD:color 'SEC))))
      ;; 각형강관 가운데 X 오픈 표시
      (foreach m (ed:SCD:marks (ed:SCD:g cfg) s)
        (setq a (car m) q (cadr m))
        (vector_image (fix (+ ox (* sc (- (car a) x1)))) (fix (- oy (* sc (- (cadr a) y1))))
                      (fix (+ ox (* sc (- (car q) x1)))) (fix (- oy (* sc (- (cadr q) y1)))) (ed:SCD:color 'MARK)))
      (setq a (ed:SCD:base (ed:SCD:g cfg) s))
      (fill_image (- (fix (+ ox (* sc (- (car a) x1)))) 2) (- (fix (- oy (* sc (- (cadr a) y1)))) 2) 5 5 (ed:SCD:color 'BASE))))
  (end_image)
  nil
)
;;; 그림·안내 다시 그림
(defun ed:SCD:d-show (cfg)
  (ed:SCD:img-draw cfg)
  (set_tile "info" (strcat (ed:SCD:sel-name cfg) " : " (ed:SCD:desc cfg)))
  nil
)
;;; 규격 목록 칸을 지금 그룹으로 채우고 기억한 규격 선택
(defun ed:SCD:d-fill (cfg / nm i)
  (setq nm (ed:SCD:names (ed:SCD:g cfg)))
  (start_list "spec")
  (mapcar 'add_list nm)
  (end_list)
  (setq i (ed:SCD:lpos (ed:SCD:sel-name cfg) nm))
  (set_tile "spec" (itoa (if i i 0)))
)
;;; 그룹 단추 ($value = "gH" 등) → 새 설정
(defun ed:SCD:d-grp (cfg v)
  (if (assoc (substr v 2) ed:SCD:*grps*) (setq cfg (ed:c1:cfg-set cfg "grp" (substr v 2))))
  (ed:SCD:d-fill cfg)
  (ed:SCD:d-show cfg)
  cfg
)
;;; 규격 칸 ($value = 자리 글자) → 새 설정
(defun ed:SCD:d-spec (cfg v / nm)
  (if (setq nm (ed:SCD:at (ed:SCD:names (ed:SCD:g cfg)) (atoi v)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "s" (ed:SCD:g cfg)) nm)))
  (ed:SCD:d-show cfg)
  cfg
)
;;; 창을 처음 그림 (new_dialog 뒤)
(defun ed:SCD:d-init (cfg)
  (set_tile "grp" (strcat "g" (ed:SCD:g cfg)))
  (set_tile "how" ed:SCD:*how*)
  (set_tile "how2" ed:SCD:*how2*)
  (ed:SCD:d-fill cfg)
  (ed:SCD:d-show cfg)
)
;;; 대화창 → 새 설정 / nil(취소)
(defun ed:SCD:dialog (cfg / id st)
  (setq st 0 id -1 ed:SCD:*tmp* (ed:c1:dcl-write (ed:SCD:dcl)))
  (cond
    ((null ed:SCD:*tmp*) (ed:c1:say "[ED_SCD] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:SCD:*tmp*)) 0) (not (new_dialog "ed_scd" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED_SCD] 대화창을 열 수 없습니다."))
    (T
     (ed:SCD:d-init cfg)
     (action_tile "grp" "(setq cfg (ed:SCD:d-grp cfg $value))")
     (action_tile "spec" "(setq cfg (ed:SCD:d-spec cfg $value))")
     (action_tile "accept" "(setq cfg (ed:SCD:d-spec cfg (get_tile \"spec\"))) (if (ed:SCD:spec cfg) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:SCD:*tmp* (ed:c1:dcl-delete ed:SCD:*tmp*))
  (if (= st 1) cfg)
)
;;; 대화창 → 확인이면 저장하고 새 설정, 취소면 nil
(defun ed:SCD:ask (cfg / r)
  (if (setq r (ed:SCD:dialog cfg)) (progn (ed:c1:cfg-save "ED_SCD" r) r))
)

;;; ---------- 그리기 ----------
;;; 점 p (UCS) → 틀 (원점 x방향 y방향) WCS
(defun ed:SCD:frame (p)
  (list (trans (list (car p) (cadr p) (if (caddr p) (caddr p) 0.0)) 1 0)
        (trans '(1.0 0.0 0.0) 1 0 T)
        (trans '(0.0 1.0 0.0) 1 0 T))
)
;;; 지역 (x, y) → 도면 좌표
(defun ed:SCD:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
;;; 점 p (UCS) 를 기준점으로 부재 단면 그림 → 객체 목록 (폴리선들, 각형강관은 이어서 X 선 2개) / nil(규격이 없거나 만들지 못함 — 만든 것은 지움)
;;;   X 오픈 표시는 CEN 레이어 선(LINE), ByLayer
(defun ed:SCD:make (cfg p / s fr lay lx out e ok a b bp)
  (if (setq s (ed:SCD:spec cfg))
    (progn
      ;; 지역 좌표에서 기준점 bp 를 빼서 점 p 에 놓음
      (setq fr (ed:SCD:frame p) lay (ed:SCD:lay (ed:SCD:glay (ed:SCD:g cfg))) ok T bp (ed:SCD:base (ed:SCD:g cfg) s))
      (if (ed:SCD:marks (ed:SCD:g cfg) s) (setq lx (ed:SCD:lay ed:SCD:*ly-x*)))
      (foreach lp (ed:SCD:shape (ed:SCD:g cfg) s)
        (if ok
          (progn
            (setq e (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                                            (cons 90 (length lp)) '(70 . 1) '(43 . 0.0) (cons 38 (float (caddr (car fr)))))
                                      (apply 'append
                                             (mapcar '(lambda (q / pt) (setq pt (ed:SCD:lp fr (- (car q) (car bp)) (- (cadr q) (cadr bp))))
                                                        (list (list 10 (car pt) (cadr pt)) (cons 42 (caddr q))))
                                                     lp)))))
            (if e (setq out (cons e out)) (setq ok nil)))))
      (foreach m (ed:SCD:marks (ed:SCD:g cfg) s)
        (if ok
          (progn
            (setq a (ed:SCD:lp fr (- (car (car m)) (car bp)) (- (cadr (car m)) (cadr bp)))
                  b (ed:SCD:lp fr (- (car (cadr m)) (car bp)) (- (cadr (cadr m)) (cadr bp)))
                  e (entmakex (list '(0 . "LINE") (cons 8 lx) (cons 10 a) (cons 11 b))))
            (if e (setq out (cons e out)) (setq ok nil)))))
      (if ok (reverse out) (progn (foreach x out (entdel x)) nil))))
)
;;; 그린 부재 하나 지우기
(defun ed:SCD:undo1 (d) (foreach x d (if (entget x) (entdel x))))

;;; ---------- ED_SCD 명령 ----------
;;; 점을 받아 부재 그리기를 반복 (U = 방금 그린 부재 지우기, S = 대화창, Enter = 끝) → (그린 수 건너뜀(잠긴 레이어) 실패)
(defun ed:SCD:loop (cfg / run sh p res n k f done)
  (setq run T sh T n 0 k 0 f 0)
  (while run
    (if sh (ed:c1:say (strcat "[ED_SCD] " (ed:SCD:brief cfg))))
    (setq sh nil)
    (initget (strcat (if done "U " "") "S"))
    (setq p (getpoint (strcat "\n[ED_SCD] 기준점 (" (ed:SCD:sel-name cfg) " · " (ed:SCD:bname (ed:SCD:g cfg)) ") ["
                              (if done "되돌리기(U)/" "") "설정(S)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (if (setq res (ed:SCD:ask cfg)) (setq cfg res)) (setq sh T))
      ((= p "U")
       (ed:SCD:undo1 (car done))
       (setq done (cdr done) n (1- n))
       (ed:c1:say (strcat "[ED_SCD] 방금 그린 부재를 지웠습니다 (남은 부재 " (itoa n) "개).")))
      ((setq res (ed:SCD:ly-lock-p cfg))
       (setq k (1+ k))
       (ed:c1:say (strcat "[ED_SCD] 레이어 " res " 이(가) 잠겨 있어 그리지 않습니다.")))
      ((setq res (ed:SCD:make cfg p))
       (setq n (1+ n) done (cons res done))
       (ed:c1:say (strcat "[ED_SCD] " (ed:SCD:sel-name cfg) " " (itoa n) "개째 그림")))
      (T (setq f (1+ f)) (ed:c1:say "[ED_SCD] 부재를 만들지 못했습니다."))))
  (list n k f)
)

(defun c:ED_SCD (/ *error* st cfg r)
  (defun *error* (msg)
    (setq ed:SCD:*tmp* (ed:c1:dcl-delete ed:SCD:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SCD] 오류: " msg)))
    (princ))
  (if (not (ed:SCD:ucs-ok))
    (ed:c1:say "[ED_SCD] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq cfg (ed:SCD:fix (ed:c1:cfg-load "ED_SCD" ed:SCD:*def*)))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:SCD:script-p)) (setq cfg (ed:SCD:ask cfg)))
      (if cfg (setq r (ed:SCD:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_SCD" (car r) (cadr r) (caddr r)))))
  (princ)
)

(prompt "\n[ED] 철골 부재 그리기 로드 완료 — 명령: ED_SCD")
(princ)
