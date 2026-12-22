;;;@ID        ED_CPD
;;;@이름      도면 비교
;;;@분류      Utility
;;;@명령      ED_CPD
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-07)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 CPD)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 3곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 머리말만 - @상태 CAD 실행 검증 (관리자 확인 2026-12-07 명령 이름 겹침 없음·화면 확인, 동작 같음) / 0.1.3 머리말에 '× n개' 묶음·'… 외 n건' 설명 줄 넣음 — 코드는 그대로 (관리자 2026-12-07) / 0.1.2 같은 번호 안에서 설명이 똑같은 변경은 한 줄로 묶어 '× n개' 로 적음 — 표·명령창 (관리자 2026-12-07) / 0.1.1 표의 번호와 도면의 번호를 잇는 연결선 — 번호 20개 이하는 자동, 넘으면 물어봄 (관리자 2026-12-07) / 0.1.0 최초 작성 — 다른 도면 파일과 비교해 바뀐 곳에 구름·번호를 그리고 무엇이 달라졌는지 표로 설명 (관리자 2026-12-07)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 지금 도면을 다른 도면 파일(예: 이전 판)과 비교해 바뀐 곳에 구름과 번호를 그리고, 무엇이 달라졌는지 설명 표를 넣습니다.
;;; 사용법 : ED_CPD → [파일 선택(F)/표시 지우기(D)/설정(S)] (Enter = 파일 선택) → 비교할 도면 고르기
;;;           → 구름·번호가 자동으로 그려짐 → 설명 표를 넣을 자리(왼쪽 위)를 클릭 (Enter = 넣지 않음)
;;;           → 표의 번호와 도면의 번호를 연결선으로 이음 (번호가 20개를 넘으면 그릴지 물어봄)
;;; 구분   : 추가(초록) · 삭제(빨강, 지워진 모양도 다시 그림) · 변경(주황) · 숨은 변경(자홍)
;;;           숨은 변경 = 눈으로는 알 수 없는 것 — 같은 자리에 겹쳐 추가·삭제된 객체, 모양은 같고 레이어·색·선종류·
;;;           선가중치만 바뀐 객체, 꺼지거나 동결된 레이어의 변경
;;; 표시   : 모두 CPD 레이어(출력 안 함)에 그립니다. 다시 비교하면 이전 표시는 지우고 새로 그립니다.
;;;           표시만 지우려면 ED_CPD → 표시 지우기(D). U 한 번이면 비교 전으로 돌아갑니다.
;;; 묶음   : 같은 번호 안에서 설명이 똑같은 변경은 한 줄로 묶어 '× n개'로 적습니다 (표·명령창).
;;;           묶은 뒤에도 번호마다 8줄을 넘으면 나머지는 '… 외 n건'으로 셉니다.
;;; 범위   : 모형 공간만 비교합니다 (배치·외부참조 안쪽은 보지 않음). 비교한 파일은 바뀌지 않습니다.
;;; 기억   : 좌표 오차(기본 0.1)·마지막으로 고른 폴더.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CPD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CPD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_CPD 도면 비교 ----------
;;; 근거: Docs/DECISIONS.md [12-07] CPD (관리자 결정: 이름 CPD · 바뀐 곳 표시와 설명 · 겹친 것처럼 안 보이는 변경도 알림
;;;       · 표시는 현재 도면 전용 레이어 · 구름·번호 자동, 그 뒤 표 자리 클릭 · 비교 대상은 파일 선택)
;;;  · 읽기: 고른 파일을 임시 폴더에 ED_CPD_OLD.dwg 로 복사해 외부참조(겹침)로 붙이고, 블록 정의를 훑어 읽은 뒤 바로 뗌
;;;          (LT 는 ObjectDBX 가 안 됨 — 탐색 시험 CPD0). 외부참조 안 이름은 'ED_CPD_OLD|' 가 붙으므로 떼어 내고 비교
;;;  · 짝짓기: ① 객체 정보가 통째로 같은 것 ② 같은 파일 계열이면 핸들이 같은 것 ③ 같은 종류·같은 기준점 ④ 나머지는 추가·삭제
;;;  · 객체 정보 = FOD 와 같은 방식(좌표는 오차 눈금, 그 밖 숫자는 0.000001). 블록은 블록 정의 안쪽 모양까지 지문으로 비교
;;;  설정 (ED_CPD.txt, 기억함): tol = 좌표 오차, lastdir = 마지막으로 고른 폴더
(setq ed:CPD:*defaults* '(("tol" . "0.1") ("lastdir" . "")))
(setq ed:CPD:*xname* "ED_CPD_OLD")     ; 붙이는 외부참조 이름 (임시 파일 이름)
(setq ed:CPD:*layer* "CPD")            ; 표시 레이어 (7번, 출력 안 함)
(setq ed:CPD:*paper-h* 2.5)            ; 종이 위 글자 높이(mm) → 도면에서는 × 축척
(setq ed:CPD:*atol* 1e-6)              ; 좌표가 아닌 숫자 비교 눈금
(setq ed:CPD:*many* 1000)              ; 이보다 많이 달라지면 계속할지 물음
(setq ed:CPD:*row-max* 8)              ; 표에서 번호 하나에 보일 줄 수
(setq ed:CPD:*link-auto* 20)           ; 번호가 이 수 이하면 연결선을 묻지 않고 그림
(setq ed:CPD:*table-max* 300)          ; 표 전체 줄 수 한도
(setq ed:CPD:*list-max* 30)            ; 명령창에 보일 줄 수
;;; 구분 → 색
(setq ed:CPD:*colors* '(("추가" . 3) ("삭제" . 1) ("변경" . 30) ("숨은 변경" . 6)))
;;; 객체 정보에서 늘 빼는 그룹 코드: 객체 이름·핸들·반응·소유·사전·배치·공간
(setq ed:CPD:*skip-codes* '(-1 5 102 330 360 410 67))
;;; 겉모양 속성 (모양 열쇠에서 빼고 속성 열쇠로)
(setq ed:CPD:*prop-codes* '(8 6 62 370 420 430 440 48 60))
;;; 지워진 것을 다시 그릴 수 있는 종류
(setq ed:CPD:*ghost-types* '("LINE" "ARC" "CIRCLE" "LWPOLYLINE" "TEXT" "MTEXT" "ELLIPSE" "SPLINE" "POINT" "SOLID"))
;;; 종류 → 보일 이름
(setq ed:CPD:*names* '(("LINE" . "선") ("ARC" . "호") ("CIRCLE" . "원") ("LWPOLYLINE" . "폴리선") ("POLYLINE" . "폴리선")
                       ("TEXT" . "문자") ("MTEXT" . "여러 줄 문자") ("INSERT" . "블록") ("HATCH" . "해치")
                       ("DIMENSION" . "치수") ("LEADER" . "지시선") ("MULTILEADER" . "지시선") ("ACAD_TABLE" . "표")
                       ("SPLINE" . "스플라인") ("ELLIPSE" . "타원") ("POINT" . "점") ("SOLID" . "솔리드")
                       ("ATTDEF" . "속성 정의") ("IMAGE" . "이미지") ("OLE2FRAME" . "OLE") ("WIPEOUT" . "가리기")
                       ("REGION" . "영역") ("MLINE" . "여러 줄") ("TOLERANCE" . "공차") ("RAY" . "광선") ("XLINE" . "구성선")))
;;; 실행 중 상태 (오류 때 정리용)
(setq ed:CPD:*ucs* nil ed:CPD:*tmp* nil ed:CPD:*bh* nil ed:CPD:*bids* nil)

;;; ---------- 작은 도구 ----------
(defun ed:CPD:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)
(defun ed:CPD:num (x g / s)
  (setq s (rtos (/ x g) 2 0))
  (if (= s "-0") "0" s)
)
(defun ed:CPD:pt (p g)
  (strcat (ed:CPD:num (car p) g) "," (ed:CPD:num (cadr p) g) "," (ed:CPD:num (if (caddr p) (caddr p) 0.0) g))
)
;;; 보일 숫자: 소수 둘째 자리까지, 끝의 0 없앰
(defun ed:CPD:fmt (x / s)
  (setq s (rtos x 2 2))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
(defun ed:CPD:short (s n)
  (if (null s) (setq s ""))
  (setq s (vl-string-translate "\t" " " s))
  (while (vl-string-search "\\P" s) (setq s (vl-string-subst " " "\\P" s)))
  (if (> (strlen s) n) (strcat (substr s 1 n) "…") s)
)
(defun ed:CPD:secs (t0) (rtos (* 86400.0 (- (getvar "DATE") t0)) 2 1))
;;; 'ED_CPD_OLD|이름' → '이름'
(defun ed:CPD:strip (s / p)
  (setq p (strcat ed:CPD:*xname* "|"))
  (if (and (= (type s) 'STR) (> (strlen s) (strlen p)) (= (strcase (substr s 1 (strlen p))) (strcase p)))
    (substr s (1+ (strlen p)))
    s)
)
(defun ed:CPD:tname (ty) (cond ((cdr (assoc ty ed:CPD:*names*))) (ty)))
(defun ed:CPD:get (k al) (cdr (assoc k al)))
;;; 글자 목록 → 줄바꿈으로 이은 글자 하나 (100 개씩 묶어 이음)
(defun ed:CPD:join (lst / part parts n)
  (setq n 0)
  (foreach s lst
    (setq part (cons s (cons "\n" part)) n (1+ n))
    (if (= n 100) (setq parts (cons (apply 'strcat (reverse part)) parts) part nil n 0)))
  (if part (setq parts (cons (apply 'strcat (reverse part)) parts)))
  (apply 'strcat (cons "" (reverse parts)))
)
;;; 블록 안쪽 모양 글자 → 짧은 번호 "B1" "B2" … (두 도면이 같은 표를 씀 — 안쪽이 같으면 같은 번호)
(defun ed:CPD:intern (s / m)
  (if (setq m (assoc s ed:CPD:*bids*))
    (cdr m)
    (progn (setq m (strcat "B" (itoa (1+ (length ed:CPD:*bids*)))) ed:CPD:*bids* (cons (cons s m) ed:CPD:*bids*)) m))
)
;;; 레이어 상태: T = 꺼짐·동결 (화면에 안 보임)
(defun ed:CPD:hidden-layer-p (nm / r)
  (setq r (tblsearch "LAYER" nm))
  (and r (or (= 1 (logand 1 (cdr (assoc 70 r)))) (< (cdr (assoc 62 r)) 0)))
)

;;; ---------- 객체 정보 → 열쇠 ----------
;;; 그룹 코드 c 의 값 하나 → 글자. 외부참조 이름 머리는 떼고, 다른 객체를 가리키는 값은 그 객체의 이름(없으면 종류)으로
(defun ed:CPD:val (c v g / rg r)
  (setq rg (if (or (<= 10 c 18) (<= 20 c 28) (<= 30 c 37) (<= 110 c 112)) g ed:CPD:*atol*))
  (cond
    ((= (type v) 'REAL) (ed:CPD:num v rg))
    ((= (type v) 'INT) (itoa v))
    ((= (type v) 'STR) (ed:CPD:strip v))
    ((= (type v) 'ENAME)
      (setq r (vl-catch-all-apply 'entget (list v)))
      (cond ((or (vl-catch-all-error-p r) (null r)) "#?")
            ((assoc 2 r) (strcat "#" (strcase (ed:CPD:strip (cdr (assoc 2 r))))))
            (T (strcat "#" (cdr (assoc 0 r))))))
    ((= (type v) 'LIST)
      (apply 'strcat (mapcar '(lambda (x) (strcat (if (numberp x) (ed:CPD:num (float x) rg) (vl-princ-to-string x)) ",")) v)))
    (T (vl-princ-to-string v)))
)
;;; 겉모양 속성 열쇠
(defun ed:CPD:props-key (d g / out)
  (foreach c ed:CPD:*prop-codes*
    (setq out (cons (strcat (itoa c) "=" (if (assoc c d) (ed:CPD:val c (cdr (assoc c d)) g) "-")) out)))
  (apply 'strcat (mapcar '(lambda (s) (strcat s "|")) (reverse out)))
)
;;; 모양 열쇠 (블록 말고). 옛 폴리선(POLYLINE)은 정점 좌표도 넣음
(defun ed:CPD:gen-key (e d g / ty out n310 first last c n vd)
  (setq ty (cdr (assoc 0 d)) out (list ty) n310 0)
  (foreach x d
    (setq c (car x))
    (cond
      ((member c ed:CPD:*skip-codes*) nil)
      ((member c ed:CPD:*prop-codes*) nil)
      ((and (= c 2) (member ty '("DIMENSION" "ACAD_TABLE"))) nil)   ; 숨은 블록 이름 (*D… *T…)
      ((and (= c 343) (= ty "ACAD_TABLE")) nil)
      ((= c 310)
        (setq n310 (+ n310 (strlen (cdr x))))
        (if (null first) (setq first (cdr x)))
        (setq last (cdr x)))
      (T (setq out (cons (strcat (itoa c) "=" (ed:CPD:val c (cdr x) g)) out)))))
  (if (> n310 0) (setq out (cons (strcat "310=" (itoa n310) ":" first ":" last) out)))
  (if (= ty "POLYLINE")
    (progn
      (setq n (entnext e))
      (while (and n (= "VERTEX" (cdr (assoc 0 (setq vd (entget n))))))
        (setq out (cons (strcat "V=" (ed:CPD:pt (cdr (assoc 10 vd)) g) ":" (ed:CPD:num (cond ((cdr (assoc 42 vd))) (0.0)) ed:CPD:*atol*)) out)
              n (entnext n)))))
  (apply 'strcat (mapcar '(lambda (s) (strcat s "|")) (reverse out)))
)
;;; 블록의 속성값 → (("태그" . "값") …) 태그순
(defun ed:CPD:attrs (e / n d out)
  (setq n (entnext e))
  (while (and n (= "ATTRIB" (cdr (assoc 0 (setq d (entget n))))))
    (setq out (cons (cons (strcase (cdr (assoc 2 d))) (cdr (assoc 1 d))) out) n (entnext n)))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)
;;; 보일 블록 이름 (동적 블록 *U 는 원래 이름)
(defun ed:CPD:bdisp (e d / nm r)
  (setq nm (cdr (assoc 2 d)))
  (if (wcmatch nm "`*U*,*|`*U*")
    (progn
      (setq r (vl-catch-all-apply '(lambda () (vla-get-EffectiveName (vlax-ename->vla-object e)))))
      (if (and (not (vl-catch-all-error-p r)) (= (type r) 'STR)) (setq nm r))))
  (ed:CPD:strip nm)
)
;;; 블록 정의의 안쪽 모양 지문 (블록마다 한 번만 셈)
(defun ed:CPD:bhash (bn / m tb e d ks r)
  (cond
    ((setq m (assoc bn ed:CPD:*bh*)) (cdr m))
    (T
      (setq ed:CPD:*bh* (cons (cons bn "…") ed:CPD:*bh*))          ; 자기 자신을 다시 부르지 않게
      (setq tb (tblsearch "BLOCK" bn))
      (cond
        ((null tb) (setq r "?"))
        ((= 4 (logand 4 (cdr (assoc 70 tb)))) (setq r "XREF"))
        (T
          (setq e (cdr (assoc -2 tb)))
          (while e
            (setq d (entget e))
            (if (not (member (cdr (assoc 0 d)) '("ATTRIB" "VERTEX" "SEQEND")))
              (setq ks (cons (ed:CPD:full (ed:CPD:keys e d ed:CPD:*g*)) ks)))
            (setq e (entnext e)))
          (setq r (ed:CPD:intern (ed:CPD:join (acad_strlsort ks))))))
      (setq ed:CPD:*bh* (cons (cons bn r) ed:CPD:*bh*))
      r))
)
(defun ed:CPD:ang (a)
  (while (< a 0) (setq a (+ a pi pi)))
  (while (>= a (- (+ pi pi) 1e-9)) (setq a (- a pi pi)))
  a
)
;;; 블록 모양 열쇠: 이름 · 안쪽 지문 · 삽입점 · 축척 · 회전 · 배열 · 속성값
(defun ed:CPD:ins-key (e d g)
  (strcat "INSERT|" (strcase (ed:CPD:bdisp e d)) "{" (ed:CPD:bhash (cdr (assoc 2 d))) "}|" (ed:CPD:pt (cdr (assoc 10 d)) g)
          "|" (ed:CPD:num (cond ((cdr (assoc 41 d))) (1.0)) ed:CPD:*atol*)
          "|" (ed:CPD:num (cond ((cdr (assoc 42 d))) (1.0)) ed:CPD:*atol*)
          "|" (ed:CPD:num (cond ((cdr (assoc 43 d))) (1.0)) ed:CPD:*atol*)
          "|" (ed:CPD:num (ed:CPD:ang (cond ((cdr (assoc 50 d))) (0.0))) ed:CPD:*atol*)
          "|" (itoa (cond ((cdr (assoc 70 d))) (0))) "x" (itoa (cond ((cdr (assoc 71 d))) (0)))
          "|" (ed:CPD:num (cond ((cdr (assoc 44 d))) (0.0)) g) "x" (ed:CPD:num (cond ((cdr (assoc 45 d))) (0.0)) g)
          (if (assoc 210 d) (strcat "|" (ed:CPD:pt (cdr (assoc 210 d)) ed:CPD:*atol*)) "")
          "|" (apply 'strcat (mapcar '(lambda (p) (strcat (car p) "=" (cdr p) ";")) (ed:CPD:attrs e))))
)
;;; → (모양 열쇠 . 속성 열쇠)
(defun ed:CPD:keys (e d g)
  (cons (if (= (cdr (assoc 0 d)) "INSERT") (ed:CPD:ins-key e d g) (ed:CPD:gen-key e d g))
        (ed:CPD:props-key d g))
)
(defun ed:CPD:full (kp) (strcat (car kp) "§" (cdr kp)))

;;; ---------- 객체 하나 → 기록 ----------
;;; 기록 = (핸들 객체 종류 모양열쇠 속성열쇠 정보 범위 안보임 다시그릴정보 전체열쇠)
(defun ed:CPD:bbox (e d / r pts)
  (setq r (vl-catch-all-apply
            '(lambda (/ o a b) (setq o (vlax-ename->vla-object e))
               (vla-GetBoundingBox o 'a 'b)
               (list (vlax-safearray->list a) (vlax-safearray->list b)))))
  (if (or (vl-catch-all-error-p r) (null r))
    (progn
      (foreach x d (if (and (member (car x) '(10 11 12 13 14 15 16 17 18)) (listp (cdr x))) (setq pts (cons (cdr x) pts))))
      (if pts
        (list (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts)))
              (list (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts))))))
    (list (list (car (car r)) (cadr (car r))) (list (car (cadr r)) (cadr (cadr r)))))
)
;;; 기준점: 보통 10. 맞춤(정렬)이 있는 문자는 11 (내용이 바뀌면 10 은 CAD 가 다시 계산하므로)
(defun ed:CPD:base (d)
  (if (and (member (cdr (assoc 0 d)) '("TEXT" "ATTDEF"))
           (or (/= 0 (cond ((cdr (assoc 72 d))) (0))) (/= 0 (cond ((cdr (assoc 74 d))) ((cdr (assoc 73 d))) (0))))
           (assoc 11 d))
    (cdr (assoc 11 d))
    (cdr (assoc 10 d)))
)
(defun ed:CPD:info (e d / ty al p q)
  (setq ty (cdr (assoc 0 d)))
  (setq al (list (cons "L" (ed:CPD:strip (cdr (assoc 8 d)))) (cons "C" (cdr (assoc 62 d)))
                 (cons "LT" (ed:CPD:strip (cdr (assoc 6 d)))) (cons "LW" (cdr (assoc 370 d)))
                 (cons "LS" (cdr (assoc 48 d))) (cons "V" (cdr (assoc 60 d))) (cons "P" (ed:CPD:base d))))
  (cond
    ((member ty '("TEXT" "MTEXT" "ATTDEF")) (setq al (append al (list (cons "T" (cdr (assoc 1 d))) (cons "H" (cdr (assoc 40 d)))))))
    ((= ty "DIMENSION") (setq al (append al (list (cons "T" (cdr (assoc 1 d))) (cons "M" (cdr (assoc 42 d)))))))
    ((= ty "INSERT")
      (setq al (append al (list (cons "B" (ed:CPD:bdisp e d)) (cons "BH" (ed:CPD:bhash (cdr (assoc 2 d))))
                                (cons "A" (ed:CPD:attrs e))
                                (cons "S" (list (cond ((cdr (assoc 41 d))) (1.0)) (cond ((cdr (assoc 42 d))) (1.0))
                                                (ed:CPD:ang (cond ((cdr (assoc 50 d))) (0.0)))))))))
    ((= ty "LINE")
      (setq p (cdr (assoc 10 d)) q (cdr (assoc 11 d)))
      (setq al (append al (list (cons "LEN" (distance p q))))))
    ((member ty '("CIRCLE" "ARC")) (setq al (append al (list (cons "R" (cdr (assoc 40 d)))))))
    ((= ty "LWPOLYLINE") (setq al (append al (list (cons "N" (cdr (assoc 90 d))))))))
  al
)
;;; 지워진 것을 다시 그릴 정보 (단순한 종류만): 소유·핸들·이름 머리 정리
(defun ed:CPD:ghost (d / ty out)
  (setq ty (cdr (assoc 0 d)))
  (if (member ty ed:CPD:*ghost-types*)
    (progn
      (foreach x d
        (cond
          ((member (car x) '(-1 5 102 330 360 410 67 6 62 370 420 430 440 340)) nil)
          ((= (type (cdr x)) 'ENAME) nil)
          ((= (type (cdr x)) 'STR) (setq out (cons (cons (car x) (ed:CPD:strip (cdr x))) out)))
          (T (setq out (cons x out)))))
      (reverse out)))
)
(defun ed:CPD:rec (e g old / d kp lay hid)
  (setq d (entget e) kp (ed:CPD:keys e d g) lay (cdr (assoc 8 d)))
  (setq hid (ed:CPD:hidden-layer-p lay))
  (list (cdr (assoc 5 d)) e (cdr (assoc 0 d)) (car kp) (cdr kp) (ed:CPD:info e d) (ed:CPD:bbox e d) hid
        (if old (ed:CPD:ghost d)) (ed:CPD:full kp))
)
(defun ed:CPD:r-h (r) (nth 0 r))
(defun ed:CPD:r-ty (r) (nth 2 r))
(defun ed:CPD:r-geo (r) (nth 3 r))
(defun ed:CPD:r-info (r) (nth 5 r))
(defun ed:CPD:r-box (r) (nth 6 r))
(defun ed:CPD:r-hid (r) (nth 7 r))
(defun ed:CPD:r-full (r) (nth 9 r))

;;; ---------- 읽기 ----------
;;; 현재 도면 모형 공간 (표시 레이어 빼고)
(defun ed:CPD:read-current (g / out)
  (foreach e (ed:CPD:ss-list (ssget "_X" '((410 . "Model"))))
    (if (/= (strcase (cdr (assoc 8 (entget e)))) (strcase ed:CPD:*layer*))
      (setq out (cons (ed:CPD:rec e g nil) out))))
  out
)
;;; 비교할 파일을 외부참조로 붙임 → T / 안내 문구
(defun ed:CPD:attach (path / tmp)
  (ed:CPD:detach)
  (setq tmp (strcat (getvar "TEMPPREFIX") ed:CPD:*xname* ".dwg"))
  (if (findfile tmp) (vl-file-delete tmp))
  (cond
    ((findfile tmp) "임시 파일을 지울 수 없습니다 (다른 곳에서 쓰는 중).")
    ((not (vl-file-copy path tmp)) "비교할 파일을 임시 폴더로 복사하지 못했습니다.")
    (T
      (setq ed:CPD:*tmp* tmp)
      (if (= 0 (getvar "WORLDUCS")) (progn (command-s "_.UCS" "_W") (setq ed:CPD:*ucs* T)))
      (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-XREF" "_O" tmp "_non" '(0.0 0.0 0.0) "1" "1" "0")))
      (if (tblsearch "BLOCK" ed:CPD:*xname*) T "비교할 파일을 외부참조로 붙이지 못했습니다 (도면 파일이 아니거나 손상됨).")))
)
;;; 붙인 외부참조 안쪽 (모형 공간) → 기록 목록
(defun ed:CPD:read-old (g / tb e d ty out)
  (if (setq tb (tblsearch "BLOCK" ed:CPD:*xname*))
    (progn
      (setq e (cdr (assoc -2 tb)))
      (while e
        (setq d (entget e) ty (cdr (assoc 0 d)))
        (if (and (not (member ty '("ATTRIB" "VERTEX" "SEQEND")))
                 (/= (strcase (ed:CPD:strip (cdr (assoc 8 d)))) (strcase ed:CPD:*layer*)))
          (setq out (cons (ed:CPD:rec e g T) out)))
        (setq e (entnext e)))))
  out
)
;;; 붙인 것 떼기 · UCS 되돌리기 · 임시 파일 지우기 (오류 때도 부름)
(defun ed:CPD:detach ()
  (if (tblsearch "BLOCK" ed:CPD:*xname*) (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-XREF" "_D" ed:CPD:*xname*))))
  (if ed:CPD:*ucs* (progn (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.UCS" "_P"))) (setq ed:CPD:*ucs* nil)))
  (if (and ed:CPD:*tmp* (findfile ed:CPD:*tmp*)) (vl-file-delete ed:CPD:*tmp*))
  (setq ed:CPD:*tmp* nil)
)

;;; ---------- 짝짓기 ----------
;;; olds·news 를 열쇠 kf 로 짝지음 → (짝 목록  남은 old  남은 new). 열쇠가 같은 묶음 안에서는 핸들이 같은 것부터
(defun ed:CPD:pair-by (olds news kf / srt so sn ko kn go gn pairs lo ln m)
  (setq srt '(lambda (a b) (< (car a) (car b))))
  (setq so (vl-sort (mapcar '(lambda (r) (cons (apply kf (list r)) r)) olds) srt)
        sn (vl-sort (mapcar '(lambda (r) (cons (apply kf (list r)) r)) news) srt))
  (while (and so sn)
    (setq ko (caar so) kn (caar sn))
    (cond
      ((< ko kn) (setq lo (cons (cdar so) lo) so (cdr so)))
      ((> ko kn) (setq ln (cons (cdar sn) ln) sn (cdr sn)))
      (T
        (setq go nil gn nil)
        (while (and so (= (caar so) ko)) (setq go (cons (cdar so) go) so (cdr so)))
        (while (and sn (= (caar sn) ko)) (setq gn (cons (cdar sn) gn) sn (cdr sn)))
        (setq go (reverse go) gn (reverse gn))
        (foreach o go                                      ; 핸들이 같은 것부터
          (if (setq m (vl-some '(lambda (n) (if (= (ed:CPD:r-h n) (ed:CPD:r-h o)) n)) gn))
            (setq pairs (cons (list o m) pairs) gn (vl-remove m gn) go (vl-remove o go))))
        (while (and go gn) (setq pairs (cons (list (car go) (car gn)) pairs) go (cdr go) gn (cdr gn)))
        (setq lo (append go lo) ln (append gn ln)))))
  (list pairs (append (mapcar 'cdr so) lo) (append (mapcar 'cdr sn) ln))
)
(defun ed:CPD:k-full (r) (ed:CPD:r-full r))
(defun ed:CPD:k-handle (r) (strcat (ed:CPD:r-h r) "|" (ed:CPD:r-ty r)))
(defun ed:CPD:k-anchor (r / p)
  (setq p (ed:CPD:get "P" (ed:CPD:r-info r)))
  ;; 해치·영역의 10 은 기준점이 아니라서 빼고, 기준점이 없으면 짝지어지지 않는 열쇠로
  (if (and p (not (member (ed:CPD:r-ty r) '("HATCH" "REGION")))) (strcat (ed:CPD:r-ty r) "|" (ed:CPD:pt p ed:CPD:*g*)) (strcat "~" (ed:CPD:r-h r) "~" (vl-princ-to-string (nth 1 r))))
)
;;; olds·news → (같음 수  변경 짝  삭제  추가  같은 계열인가)
(defun ed:CPD:match (olds news / a n same lin b c pairs)
  (setq a (ed:CPD:pair-by olds news 'ed:CPD:k-full))
  (setq n (length (car a)) same 0)
  (foreach p (car a) (if (= (ed:CPD:r-h (car p)) (ed:CPD:r-h (cadr p))) (setq same (1+ same))))
  (setq lin (and (> n 0) (>= (* 2 same) n)))
  (if lin
    (setq b (ed:CPD:pair-by (cadr a) (caddr a) 'ed:CPD:k-handle))
    (setq b (list nil (cadr a) (caddr a))))
  (setq c (ed:CPD:pair-by (cadr b) (caddr b) 'ed:CPD:k-anchor))
  (setq pairs (append (car b) (car c)))
  (list n pairs (cadr c) (caddr c) lin)
)

;;; ---------- 설명 ----------
(defun ed:CPD:subj (r / ty info s)
  (setq ty (ed:CPD:r-ty r) info (ed:CPD:r-info r))
  (setq s (cond ((= ty "INSERT") (strcat "블록 '" (ed:CPD:get "B" info) "'"))
                ((member ty '("TEXT" "MTEXT")) (strcat (ed:CPD:tname ty) " '" (ed:CPD:short (ed:CPD:get "T" info) 20) "'"))
                (T (ed:CPD:tname ty))))
  (strcat s " [" (ed:CPD:get "L" info) "]")
)
(defun ed:CPD:col (c) (cond ((or (null c) (= c 256)) "BYLAYER") ((= c 0) "BYBLOCK") (T (itoa c))))
(defun ed:CPD:lw (w) (cond ((or (null w) (= w -1)) "BYLAYER") ((= w -2) "BYBLOCK") ((= w -3) "기본값") (T (strcat (ed:CPD:fmt (/ w 100.0)) "mm"))))
(defun ed:CPD:lt (s) (if (or (null s) (= (strcase s) "BYLAYER")) "BYLAYER" s))
(defun ed:CPD:neq (a b tol)
  (cond ((and (numberp a) (numberp b)) (not (equal a b tol)))
        (T (not (equal a b))))
)
;;; 짝 (old new) → 달라진 점 글자 목록
(defun ed:CPD:diffs (o n / io in out g p q aa ab tags x y t1)
  (setq io (ed:CPD:r-info o) in (ed:CPD:r-info n) g ed:CPD:*g*)
  (defun ed:CPD:add (s) (setq out (cons s out)))
  ;; 겉모양
  (if (/= (strcase (ed:CPD:get "L" io)) (strcase (ed:CPD:get "L" in)))
    (ed:CPD:add (strcat "레이어 " (ed:CPD:get "L" io) " → " (ed:CPD:get "L" in))))
  (if (/= (ed:CPD:col (ed:CPD:get "C" io)) (ed:CPD:col (ed:CPD:get "C" in)))
    (ed:CPD:add (strcat "색 " (ed:CPD:col (ed:CPD:get "C" io)) " → " (ed:CPD:col (ed:CPD:get "C" in)))))
  (if (/= (strcase (ed:CPD:lt (ed:CPD:get "LT" io))) (strcase (ed:CPD:lt (ed:CPD:get "LT" in))))
    (ed:CPD:add (strcat "선종류 " (ed:CPD:lt (ed:CPD:get "LT" io)) " → " (ed:CPD:lt (ed:CPD:get "LT" in)))))
  (if (/= (ed:CPD:lw (ed:CPD:get "LW" io)) (ed:CPD:lw (ed:CPD:get "LW" in)))
    (ed:CPD:add (strcat "선가중치 " (ed:CPD:lw (ed:CPD:get "LW" io)) " → " (ed:CPD:lw (ed:CPD:get "LW" in)))))
  (if (ed:CPD:neq (cond ((ed:CPD:get "LS" io)) (1.0)) (cond ((ed:CPD:get "LS" in)) (1.0)) 1e-6)
    (ed:CPD:add (strcat "선종류 축척 " (ed:CPD:fmt (cond ((ed:CPD:get "LS" io)) (1.0))) " → " (ed:CPD:fmt (cond ((ed:CPD:get "LS" in)) (1.0))))))
  (if (/= (cond ((ed:CPD:get "V" io)) (0)) (cond ((ed:CPD:get "V" in)) (0)))
    (ed:CPD:add (if (= 1 (cond ((ed:CPD:get "V" in)) (0))) "보이던 것이 숨김으로" "숨김이던 것이 보이게")))
  ;; 내용
  (if (and (or (ed:CPD:get "T" io) (ed:CPD:get "T" in)) (/= (ed:CPD:get "T" io) (ed:CPD:get "T" in)))
    (ed:CPD:add (strcat "내용 '" (ed:CPD:short (ed:CPD:get "T" io) 20) "' → '" (ed:CPD:short (ed:CPD:get "T" in) 20) "'")))
  (if (and (ed:CPD:get "H" io) (ed:CPD:get "H" in) (ed:CPD:neq (ed:CPD:get "H" io) (ed:CPD:get "H" in) 1e-6))
    (ed:CPD:add (strcat "글자 높이 " (ed:CPD:fmt (ed:CPD:get "H" io)) " → " (ed:CPD:fmt (ed:CPD:get "H" in)))))
  (if (and (ed:CPD:get "M" io) (ed:CPD:get "M" in) (ed:CPD:neq (ed:CPD:get "M" io) (ed:CPD:get "M" in) g))
    (ed:CPD:add (strcat "치수값 " (ed:CPD:fmt (ed:CPD:get "M" io)) " → " (ed:CPD:fmt (ed:CPD:get "M" in)))))
  ;; 블록
  (if (and (ed:CPD:get "B" io) (ed:CPD:get "B" in))
    (progn
      (if (/= (strcase (ed:CPD:get "B" io)) (strcase (ed:CPD:get "B" in)))
        (ed:CPD:add (strcat "블록 " (ed:CPD:get "B" io) " → " (ed:CPD:get "B" in)))
        (if (/= (ed:CPD:get "BH" io) (ed:CPD:get "BH" in)) (ed:CPD:add "블록 안쪽 모양 바뀜")))
      (setq x (ed:CPD:get "S" io) y (ed:CPD:get "S" in))
      (if (or (ed:CPD:neq (car x) (car y) 1e-6) (ed:CPD:neq (cadr x) (cadr y) 1e-6))
        (ed:CPD:add (strcat "축척 " (ed:CPD:fmt (car x)) " → " (ed:CPD:fmt (car y)))))
      (if (ed:CPD:neq (caddr x) (caddr y) 1e-6)
        (ed:CPD:add (strcat "회전 " (ed:CPD:fmt (* 180.0 (/ (caddr x) pi))) "° → " (ed:CPD:fmt (* 180.0 (/ (caddr y) pi))) "°")))
      (setq aa (ed:CPD:get "A" io) ab (ed:CPD:get "A" in))
      (foreach t1 (mapcar 'car ab) (if (not (member t1 tags)) (setq tags (cons t1 tags))))
      (foreach t1 (mapcar 'car aa) (if (not (member t1 tags)) (setq tags (cons t1 tags))))
      (foreach t1 (reverse tags)
        (if (/= (cdr (assoc t1 aa)) (cdr (assoc t1 ab)))
          (ed:CPD:add (strcat "속성 " t1 " '" (ed:CPD:short (cdr (assoc t1 aa)) 15) "' → '" (ed:CPD:short (cdr (assoc t1 ab)) 15) "'"))))))
  ;; 자리
  (setq p (ed:CPD:get "P" io) q (ed:CPD:get "P" in))
  (if (and p q (> (distance (list (car p) (cadr p)) (list (car q) (cadr q))) g))
    (ed:CPD:add (strcat (ed:CPD:fmt (distance (list (car p) (cadr p)) (list (car q) (cadr q)))) " 옮김 (가로 "
                        (ed:CPD:fmt (- (car q) (car p))) ", 세로 " (ed:CPD:fmt (- (cadr q) (cadr p))) ")")))
  ;; 모양 (위에서 설명되지 않은 것)
  (if (and (ed:CPD:get "LEN" io) (ed:CPD:get "LEN" in) (ed:CPD:neq (ed:CPD:get "LEN" io) (ed:CPD:get "LEN" in) g))
    (ed:CPD:add (strcat "길이 " (ed:CPD:fmt (ed:CPD:get "LEN" io)) " → " (ed:CPD:fmt (ed:CPD:get "LEN" in)))))
  (if (and (ed:CPD:get "R" io) (ed:CPD:get "R" in) (ed:CPD:neq (ed:CPD:get "R" io) (ed:CPD:get "R" in) g))
    (ed:CPD:add (strcat "반지름 " (ed:CPD:fmt (ed:CPD:get "R" io)) " → " (ed:CPD:fmt (ed:CPD:get "R" in)))))
  (if (and (ed:CPD:get "N" io) (ed:CPD:get "N" in) (/= (ed:CPD:get "N" io) (ed:CPD:get "N" in)))
    (ed:CPD:add (strcat "꼭짓점 " (itoa (ed:CPD:get "N" io)) "개 → " (itoa (ed:CPD:get "N" in)) "개")))
  (if (and (null out) (/= (ed:CPD:r-geo o) (ed:CPD:r-geo n))) (ed:CPD:add "모양 바뀜"))
  (reverse out)
)
;;; 정렬한 기록(모양 열쇠순)에서 모양 열쇠가 k 인 개수
(defun ed:CPD:geo-sorted (recs) (vl-sort recs '(lambda (a b) (< (ed:CPD:r-geo a) (ed:CPD:r-geo b)))))
;;; 남은 것(추가 또는 삭제) → 설명 항목. allnew = 현재 도면 기록 전체
;;;  추가: 같은 모양이 원래 있던 것과 겹치면 숨은 변경. 같은 모양이 여러 개 새로 생기면 하나만 '추가', 나머지는 겹침
;;;  삭제: 같은 모양이 지금 도면에 남아 있으면 숨은 변경. 같은 모양 여럿이 지워지면 하나만 '삭제', 나머지는 겹침
(defun ed:CPD:rest-items (recs allnew add / srt alls k grp cnt pre i out lay cat note)
  (setq srt (ed:CPD:geo-sorted recs) alls (ed:CPD:geo-sorted allnew))
  (while srt
    (setq k (ed:CPD:r-geo (car srt)) grp nil)
    (while (and srt (= (ed:CPD:r-geo (car srt)) k)) (setq grp (cons (car srt) grp) srt (cdr srt)))
    (while (and alls (< (ed:CPD:r-geo (car alls)) k)) (setq alls (cdr alls)))
    (setq cnt 0)
    (while (and alls (= (ed:CPD:r-geo (car alls)) k)) (setq cnt (1+ cnt) alls (cdr alls)))
    (setq pre (if add (- cnt (length grp)) cnt) i 0)
    (foreach r (reverse grp)
      (setq i (1+ i))
      (cond
        ((> pre 0) (setq cat "숨은 변경" note (if add " 같은 자리에 겹쳐 추가 (눈으로 안 보임)" " 삭제 (같은 모양이 남아 있어 눈으로 차이 없음)")))
        ((> i 1) (setq cat "숨은 변경" note (if add " 같은 자리에 겹쳐 추가 (눈으로 안 보임)" " 삭제 (겹쳐 있던 같은 객체)")))
        ((ed:CPD:r-hid r) (setq cat "숨은 변경" note (if add " 추가 (꺼짐·동결 레이어라 안 보임)" " 삭제 (꺼짐·동결 레이어라 안 보임)")))
        (T (setq cat (if add "추가" "삭제") note (if add " 추가" " 삭제"))))
      (setq out (cons (list cat (strcat (ed:CPD:subj r) note) (ed:CPD:r-box r) (if (not add) (nth 8 r))) out))))
  out
)
;;; 비교 결과 → 설명 항목 목록 ((구분 설명 범위 다시그릴정보) …)
(defun ed:CPD:items (res news / out ds o n cat)
  (foreach p (cadr res)
    (setq o (car p) n (cadr p) ds (ed:CPD:diffs o n))
    (if ds
      (progn
        (setq cat (if (or (= (ed:CPD:r-geo o) (ed:CPD:r-geo n)) (ed:CPD:r-hid o) (ed:CPD:r-hid n)) "숨은 변경" "변경"))
        (setq out (cons (list cat
                              (strcat (ed:CPD:subj n) ": "
                                      (apply 'strcat (cons (car ds) (mapcar '(lambda (s) (strcat ", " s)) (cdr ds))))
                                      (if (and (= cat "숨은 변경") (/= (ed:CPD:r-geo o) (ed:CPD:r-geo n))) " (꺼짐·동결 레이어)" ""))
                              (cond ((ed:CPD:r-box n)) ((ed:CPD:r-box o)))
                              nil)
                        out)))))
  (append (reverse out) (ed:CPD:rest-items (caddr res) news nil) (ed:CPD:rest-items (cadddr res) news T))
)

;;; ---------- 묶기 · 그리기 ----------
(defun ed:CPD:scale (/ s)
  (setq s (getvar "DIMSCALE"))
  (if (or (null s) (<= s 1.0)) (setq s (getvar "LTSCALE")))
  (if (or (null s) (<= s 1.0)) (setq s 100.0))
  s
)
(defun ed:CPD:near (a b m)
  (and (<= (- (car (car a)) m) (car (cadr b))) (<= (- (car (car b)) m) (car (cadr a)))
       (<= (- (cadr (car a)) m) (cadr (cadr b))) (<= (- (cadr (car b)) m) (cadr (cadr a))))
)
(defun ed:CPD:union (a b)
  (list (list (min (car (car a)) (car (car b))) (min (cadr (car a)) (cadr (car b))))
        (list (max (car (cadr a)) (car (cadr b))) (max (cadr (cadr a)) (cadr (cadr b)))))
)
;;; 항목 → 무리 ((범위 항목들) …), 가까운 것(m 안)끼리 묶음. 위에서 아래, 왼쪽에서 오른쪽 순
(defun ed:CPD:clusters (items m / cl nopos hit rest box its again band)
  (foreach it items
    (if (null (caddr it))
      (setq nopos (cons it nopos))
      (progn
        (setq box (caddr it) its (list it) rest nil)
        (foreach c cl
          (if (ed:CPD:near (car c) box m)
            (setq box (ed:CPD:union box (car c)) its (append (cadr c) its))
            (setq rest (cons c rest))))
        (setq cl (cons (list box its) rest)))))
  (setq again T)
  (while again                                           ; 커진 무리끼리 다시 겹치면 합침
    (setq again nil rest nil)
    (foreach c cl
      (if (setq hit (vl-some '(lambda (x) (if (ed:CPD:near (car x) (car c) m) x)) rest))
        (setq rest (cons (list (ed:CPD:union (car hit) (car c)) (append (cadr hit) (cadr c))) (vl-remove hit rest)) again T)
        (setq rest (cons c rest))))
    (setq cl rest))
  (setq band (* 4.0 m))
  (setq cl (vl-sort cl '(lambda (a b / ya yb)
                          (setq ya (fix (/ (cadr (cadr (car a))) band)) yb (fix (/ (cadr (cadr (car b))) band)))
                          (if (= ya yb) (< (car (car (car a))) (car (car (car b)))) (> ya yb)))))
  (setq cl (mapcar '(lambda (c) (list (car c) (reverse (cadr c)))) cl))
  (if nopos (setq cl (append cl (list (list nil (reverse nopos))))))
  cl
)
;;; 무리 색: 숨은 변경 > 삭제 > 추가 > 변경, 섞이면 숨은 변경이 있을 때만 자홍, 아니면 주황
(defun ed:CPD:cl-color (its / cats)
  (setq cats (mapcar 'car its))
  (cdr (assoc (cond ((member "숨은 변경" cats) "숨은 변경")
                    ((vl-every '(lambda (c) (= c (car cats))) cats) (car cats))
                    (T "변경"))
              ed:CPD:*colors*))
)
(defun ed:CPD:layer (/ e d)
  (if (not (tblsearch "LAYER" ed:CPD:*layer*))
    (entmake (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLayerTableRecord")
                   (cons 2 ed:CPD:*layer*) '(70 . 0) '(62 . 7) '(6 . "Continuous") '(290 . 0))))
  (if (setq e (tblobjname "LAYER" ed:CPD:*layer*))
    (progn
      (setq d (entget e))
      (setq d (subst (cons 70 (logand (cdr (assoc 70 d)) (~ 5))) (assoc 70 d) d))     ; 동결·잠김 풀기
      (setq d (subst (cons 62 (abs (cdr (assoc 62 d)))) (assoc 62 d) d))              ; 켜기
      (entmod d)))
)
;;; 표시 지우기 → 지운 개수
(defun ed:CPD:clear (/ n)
  (setq n 0)
  (if (tblsearch "LAYER" ed:CPD:*layer*)
    (progn
      (ed:CPD:layer)
      (foreach e (ed:CPD:ss-list (ssget "_X" (list (cons 8 ed:CPD:*layer*))))
        (entdel e) (setq n (1+ n)))))
  n
)
(defun ed:CPD:mk (l) (entmake (cons (car l) (cons (cons 8 ed:CPD:*layer*) (cdr l)))))   ; (0 . 종류) 바로 뒤에 레이어
(defun ed:CPD:mk-text (p s h col just)
  (ed:CPD:mk (list '(0 . "TEXT") (cons 62 col) (cons 10 p) (cons 11 p) (cons 40 h) (cons 1 s)
                   (cons 7 (getvar "TEXTSTYLE")) (cons 72 just) '(73 . 2)))
)
(defun ed:CPD:mk-line (p q) (ed:CPD:mk (list '(0 . "LINE") (cons 10 p) (cons 11 q))))
;;; 구름: 범위 box 를 pad 만큼 넓힌 사각형 둘레를 호로 (반시계, 볼록이 바깥)
(defun ed:CPD:cloud (box pad arc col / x1 y1 x2 y2 cs pts p q n i len)
  (setq x1 (- (car (car box)) pad) y1 (- (cadr (car box)) pad)
        x2 (+ (car (cadr box)) pad) y2 (+ (cadr (cadr box)) pad))
  (setq cs (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2)))
  (setq i 0)
  (while (< i 4)
    (setq p (nth i cs) q (nth (rem (1+ i) 4) cs) len (distance p q))
    (setq n (max 1 (fix (+ 0.5 (/ len arc)))))
    (foreach j (ed:CPD:range n)
      (setq pts (cons (list (+ (car p) (* (/ (float j) n) (- (car q) (car p))))
                            (+ (cadr p) (* (/ (float j) n) (- (cadr q) (cadr p))))) pts)))
    (setq i (1+ i)))
  (ed:CPD:mk (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 62 col) '(100 . "AcDbPolyline")
                           (cons 90 (length pts)) '(70 . 1))
                     (apply 'append (mapcar '(lambda (pt) (list (cons 10 pt) '(42 . 0.6))) (reverse pts)))))
  (list x1 y2)
)
(defun ed:CPD:range (n / i out) (setq i n) (while (> i 0) (setq i (1- i) out (cons i out))) out)
;;; 번호 (동그라미 + 숫자)
(defun ed:CPD:tag (p no h col)
  (ed:CPD:mk (list '(0 . "CIRCLE") (cons 62 col) (cons 10 p) (cons 40 (* 1.1 h))))
  (ed:CPD:mk-text p (itoa no) h col 1)
)
;;; 지워진 것 다시 그리기 (빨강)
(defun ed:CPD:ghost-draw (gd / d)
  (if gd
    (progn
      (setq d (vl-remove-if '(lambda (x) (member (car x) '(8 7))) gd))
      (if (and (assoc 7 gd) (tblsearch "STYLE" (cdr (assoc 7 gd)))) (setq d (append d (list (assoc 7 gd)))))
      (entmake (cons (car d) (append (list (cons 8 ed:CPD:*layer*) '(62 . 1)) (cdr d))))))
)
;;; 무리마다 구름·번호·지워진 모양 → 그린 무리 수
;;;  → 번호 자리 목록 ((번호 점 색) …)
(defun ed:CPD:draw-marks (cl h / no col p out)
  (setq no 0)
  (foreach c cl
    (setq no (1+ no))
    (if (car c)
      (progn
        (setq col (ed:CPD:cl-color (cadr c)))
        (foreach it (cadr c) (ed:CPD:ghost-draw (cadddr it)))
        (setq p (ed:CPD:cloud (car c) h (* 1.5 h) col))
        (ed:CPD:tag p no h col)
        (setq out (cons (list no p col) out)))))
  (reverse out)
)

;;; ---------- 설명 표 ----------
;;; 무리의 항목 → 같은 구분·같은 설명끼리 묶음 ((구분 설명 개수) …), 처음 나온 순서
(defun ed:CPD:group (its / k m out)
  (foreach it its
    (setq k (strcat (car it) "|" (cadr it)))
    (if (setq m (assoc k out))
      (setq out (subst (list k (cadr m) (caddr m) (1+ (cadddr m))) m out))
      (setq out (cons (list k (car it) (cadr it) 1) out))))
  (mapcar 'cdr (reverse out))
)
;;; 묶은 줄의 설명 글자: 2개 이상이면 '× n개'
(defun ed:CPD:gdesc (g)
  (if (> (caddr g) 1) (strcat (cadr g) " × " (itoa (caddr g)) "개") (cadr g))
)
;;; 표 줄 목록 ((번호 구분 설명 번호) …). 같은 번호 안에서 설명이 똑같은 것은 한 줄로 묶음
;;;  묶은 뒤에도 *row-max* 줄을 넘으면 나머지는 '… 외 n건'(건 = 바뀐 곳 수)
(defun ed:CPD:rows (cl / no out k gs rest)
  (setq no 0)
  (foreach c cl
    (setq no (1+ no) k 0 gs (ed:CPD:group (cadr c)) rest 0)
    (foreach g gs
      (setq k (1+ k))
      (if (<= k ed:CPD:*row-max*)
        (setq out (cons (list (if (= k 1) (if (car c) (itoa no) (strcat (itoa no) " (자리 모름)")) "") (car g) (ed:CPD:gdesc g)
                              (if (and (= k 1) (car c)) no)) out))
        (setq rest (+ rest (caddr g)))))
    (if (> rest 0) (setq out (cons (list "" "" (strcat "… 외 " (itoa rest) "건")) out))))
  (setq out (reverse out))
  (if (> (length out) ed:CPD:*table-max*)
    (setq out (append (ed:CPD:head out ed:CPD:*table-max*)
                      (list (list "" "" (strcat "… 나머지 " (itoa (- (length out) ed:CPD:*table-max*)) "줄은 생략")))))
    out)
)
(defun ed:CPD:head (l n / out) (while (and l (> n 0)) (setq out (cons (car l) out) l (cdr l) n (1- n))) (reverse out))
;;; 표 줄: (번호글자 구분 설명 [번호 — 무리 첫 줄에만]). 표 크기 (가로 세로)
(defun ed:CPD:table-size (rows h / w3)
  (setq w3 (* 30.0 h))
  (foreach r rows (setq w3 (max w3 (+ (* 2.0 h) (* 0.95 h (strlen (caddr r)))))))
  (list (+ (* 8.0 h) (* 7.0 h) w3) (* 2.0 h (+ 1 (length rows))) w3)
)
;;; 표 자리(왼쪽 위 p)에 겹치는 현재 도면 객체 수
(defun ed:CPD:overlaps (p sz news / box n)
  (setq box (list (list (car p) (- (cadr p) (cadr sz))) (list (+ (car p) (car sz)) (cadr p))) n 0)
  (foreach r news (if (and (ed:CPD:r-box r) (ed:CPD:near (ed:CPD:r-box r) box 0.0)) (setq n (1+ n))))
  n
)
;;;  → 번호 줄의 높이 목록 ((번호 . y) …)
(defun ed:CPD:draw-table (p rows title h / sz w1 w2 w3 x0 y0 rh y x i out)
  (setq sz (ed:CPD:table-size rows h) w1 (* 8.0 h) w2 (* 7.0 h) w3 (caddr sz)
        x0 (car p) y0 (cadr p) rh (* 2.0 h))
  (ed:CPD:mk-text (list x0 (+ y0 (* 1.2 h))) title (* 1.2 h) 7 0)
  ;; 가로선
  (setq i 0)
  (while (<= i (1+ (length rows)))
    (setq y (- y0 (* i rh)))
    (ed:CPD:mk-line (list x0 y) (list (+ x0 (car sz)) y))
    (setq i (1+ i)))
  ;; 세로선
  (setq y (- y0 (cadr sz)))
  (foreach x (list x0 (+ x0 w1) (+ x0 w1 w2) (+ x0 (car sz)))
    (ed:CPD:mk-line (list x y0) (list x y)))
  ;; 글자
  (setq i 0)
  (foreach r (cons (list "번호" "구분" "내용") rows)
    (setq y (- y0 (* (+ i 0.5) rh)) i (1+ i))
    (ed:CPD:mk-text (list (+ x0 (* 0.5 h)) y) (car r) h 7 0)
    (ed:CPD:mk-text (list (+ x0 w1 (* 0.5 h)) y) (cadr r) h (cond ((cdr (assoc (cadr r) ed:CPD:*colors*))) (7)) 0)
    (ed:CPD:mk-text (list (+ x0 w1 w2 (* 0.5 h)) y) (caddr r) h 7 0)
    (if (cadddr r) (setq out (cons (cons (cadddr r) y) out))))
  (reverse out)
)
;;; 연결선: 표의 번호 줄 끝(도면 번호가 있는 쪽) → 도면 번호 동그라미 가장자리. 색은 구름 색
;;;  tags = ((번호 점 색) …), ys = ((번호 . y) …), p = 표 왼쪽 위, sz = 표 크기 → 그린 수
(defun ed:CPD:draw-links (tags ys p sz h / n y a b r d)
  (setq n 0 r (* 1.1 h))
  (foreach tg tags
    (if (setq y (cdr (assoc (car tg) ys)))
      (progn
        (setq b (cadr tg)
              a (list (if (< (car b) (+ (car p) (/ (car sz) 2.0))) (car p) (+ (car p) (car sz))) y)
              d (distance a b))
        (if (> d r)
          (progn
            (ed:CPD:mk (list '(0 . "LINE") (cons 62 (caddr tg)) (cons 10 a)
                             (cons 11 (polar b (angle b a) r))))
            (setq n (1+ n)))))))
  n
)
;;; 연결선을 그릴까: 번호가 *link-auto* 이하면 그냥, 넘으면 물어봄
(defun ed:CPD:links-ok (n)
  (or (<= n ed:CPD:*link-auto*)
      (progn
        (initget "Y N")
        (= "Y" (getkword "
[ED_CPD] 수정된 부분이 많습니다. 수정된 부분 번호와 표의 각 번호를 연결하는 선을 표시할까요? [예(Y)/아니오(N)] <아니오>: "))))
)
;;; 표 넣을 자리 묻기 → 점 / nil. 기존 객체와 겹치면 알리고 다시 물음
(defun ed:CPD:ask-place (sz news / p n run)
  (setq run T)
  (while run
    (setq p (getpoint "\n[ED_CPD] 설명 표를 넣을 빈 곳(표 왼쪽 위)을 클릭하세요 <넣지 않음>: "))
    (cond
      ((null p) (setq run nil))
      ((> (setq n (ed:CPD:overlaps p sz news)) 0)
        (initget "Y N")
        (if (= "Y" (getkword (strcat "\n  그 자리에 객체 " (itoa n) "개와 겹칩니다. [그대로 넣기(Y)/다른 자리(N)] <다른 자리>: ")))
          (setq run nil)))
      (T (setq run nil))))
  p
)

;;; ---------- 파일 고르기 · 설정 ----------
(defun ed:CPD:tol (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "tol")))
  (if (and v (> v 0)) v 0.1)
)
(defun ed:CPD:pick (cfg / dir f)
  (setq dir (ed:c1:cfg-get cfg "lastdir"))
  (if (or (null dir) (= dir "") (not (vl-file-directory-p dir))) (setq dir (getvar "DWGPREFIX")))
  (if (= 1 (getvar "FILEDIA"))
    (setq f (getfiled "ED_CPD 비교할 도면 선택" (strcat (vl-string-right-trim "\\/" dir) "\\") "dwg" 0))
    (progn
      (setq f (vl-string-trim " \"" (getstring T "\n[ED_CPD] 비교할 도면 파일 경로: ")))
      (if (= f "") (setq f nil))))
  (cond
    ((null f) nil)
    ((not (findfile f)) (ed:c1:say (strcat "[ED_CPD] 파일이 없습니다: " f)) nil)
    ((/= (strcase (cond ((vl-filename-extension f)) (""))) ".DWG") (ed:c1:say "[ED_CPD] 도면 파일(.dwg)만 비교할 수 있습니다.") nil)
    (T (findfile f)))
)

;;; ---------- 비교 (명령 본체) ----------
;;; path 와 비교해 표시 → 항목 목록 (시험용으로 돌려줌)
(defun ed:CPD:compare (path cfg / g t0 nclr news olds r res items cl h sz p cnt title k tags ys)
  (setq g (ed:CPD:tol cfg) ed:CPD:*g* g ed:CPD:*bh* nil ed:CPD:*bids* nil t0 (getvar "DATE"))
  (setq nclr (ed:CPD:clear))
  (if (> nclr 0) (ed:c1:say (strcat "  이전 비교 표시 " (itoa nclr) "개를 지웠습니다.")))
  (ed:c1:say (strcat "  " (vl-filename-base path) (vl-filename-extension path) " 와 비교하는 중 …"))
  (setq news (ed:CPD:read-current g))
  (setq r (ed:CPD:attach path))
  (if (/= r T)
    (progn (ed:CPD:detach) (ed:c1:say (strcat "[ED_CPD] " r)) nil)
    (progn
      (setq olds (ed:CPD:read-old g))
      (ed:CPD:detach)
      (setq res (ed:CPD:match olds news))
      (setq items (ed:CPD:items res news))
      (setq ed:CPD:*last* (list res items nil))
      (ed:c1:say (strcat "[ED_CPD] 지금 도면 " (itoa (length news)) "개 · 비교한 도면 " (itoa (length olds)) "개 · 같음 "
                         (itoa (car res)) "개 · " (ed:CPD:secs t0) "초"
                         (if (nth 4 res) " (같은 도면의 다른 판으로 보고 객체마다 짝지음)" "")))
      (cond
        ((null items) (ed:c1:say "  달라진 곳이 없습니다.") nil)
        ((and (> (length items) ed:CPD:*many*)
              (progn (initget "Y N")
                     (/= "Y" (getkword (strcat "\n  달라진 곳이 " (itoa (length items)) "건으로 많습니다 (서로 다른 도면일 수 있음). [계속(Y)/그만(N)] <그만>: ")))))
          (ed:c1:say "  표시하지 않았습니다.") items)
        (T
          (setq h (* ed:CPD:*paper-h* (ed:CPD:scale)))
          (ed:CPD:layer)
          (setq cl (ed:CPD:clusters items (* 4.0 h)) ed:CPD:*last* (list res items cl))
          (setq tags (ed:CPD:draw-marks cl h) cnt (length tags))
          (setq k (mapcar '(lambda (c) (cons c (length (vl-remove-if-not '(lambda (it) (= (car it) c)) items)))) '("추가" "삭제" "변경" "숨은 변경")))
          (setq title (strcat "도면 비교 (ED_CPD) - " (vl-filename-base path) " 와 비교 · "
                              (apply 'strcat (mapcar '(lambda (x) (strcat (car x) " " (itoa (cdr x)) "  ")) k))))
          (ed:c1:say (strcat "  표시 " (itoa cnt) "곳 · " (apply 'strcat (mapcar '(lambda (x) (strcat (car x) " " (itoa (cdr x)) "  ")) k))))
          (ed:CPD:say-list cl)
          (setq sz (ed:CPD:table-size (ed:CPD:rows cl) h))
          (if (setq p (ed:CPD:ask-place sz news))
            (progn
              (setq ys (ed:CPD:draw-table p (ed:CPD:rows cl) title h))
              (ed:c1:say "  설명 표를 넣었습니다.")
              (if (and tags (ed:CPD:links-ok cnt))
                (ed:c1:say (strcat "  연결선 " (itoa (ed:CPD:draw-links tags ys p sz h)) "개를 그렸습니다."))))
            (ed:c1:say "  설명 표는 넣지 않았습니다."))
          (ed:c1:say (strcat "  표시는 " ed:CPD:*layer* " 레이어(출력 안 함)에 있습니다. 지우려면 ED_CPD → 표시 지우기(D)."))
          items))))
)
;;; 명령창에 번호별 설명 (앞 *list-max* 줄)
;;;  같은 번호 안에서 설명이 똑같은 것은 한 줄로 묶고 '× n개' 를 붙임
(defun ed:CPD:say-list (cl / no n)
  (setq no 0 n 0)
  (foreach c cl
    (setq no (1+ no))
    (foreach g (ed:CPD:group (cadr c))
      (setq n (1+ n))
      (if (<= n ed:CPD:*list-max*) (ed:c1:say (strcat "   " (itoa no) ". [" (car g) "] " (ed:CPD:gdesc g))))))
  (if (> n ed:CPD:*list-max*) (ed:c1:say (strcat "   … 나머지 " (itoa (- n ed:CPD:*list-max*)) "줄은 설명 표에서 보세요.")))
)
(defun ed:CPD:settings (cfg / v)
  (initget 6)
  (if (setq v (getdist (strcat "\n[ED_CPD] 좌표 오차 (이 거리 안이면 같은 자리로 봄) <" (ed:c1:cfg-get cfg "tol") ">: ")))
    (progn (setq cfg (ed:c1:cfg-set cfg "tol" (vl-princ-to-string v))) (ed:c1:cfg-save "ED_CPD" cfg)))
  cfg
)

(defun c:ED_CPD (/ *error* st cfg run k path n)
  (defun *error* (msg)
    (ed:CPD:detach)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CPD] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq cfg (ed:c1:cfg-load "ED_CPD" ed:CPD:*defaults*) run T)
  (while run
    (initget "F D S")
    (setq k (getkword (strcat "\n[ED_CPD 오차 " (ed:c1:cfg-get cfg "tol") "] 비교할 도면 [파일 선택(F)/표시 지우기(D)/설정(S)] <파일 선택>: ")))
    (cond
      ((= k "S") (setq cfg (ed:CPD:settings cfg)))
      ((= k "D") (setq run nil))
      (T (setq run nil k "F"))))
  (cond
    ((= k "D")
      (setq n (ed:CPD:clear))
      (ed:c1:say (if (> n 0) (strcat "[ED_CPD] 비교 표시 " (itoa n) "개를 지웠습니다.") "[ED_CPD] 지울 비교 표시가 없습니다.")))
    ((setq path (ed:CPD:pick cfg))
      (setq cfg (ed:c1:cfg-set cfg "lastdir" (vl-filename-directory path)))
      (ed:c1:cfg-save "ED_CPD" cfg)
      (ed:CPD:compare path cfg)))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 도면 비교 로드 완료 - 명령: ED_CPD")
(princ)
