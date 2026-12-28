;;;@ID        ED_TBN
;;;@이름      번호 도형 문자 쓰기
;;;@분류      Text
;;;@명령      ED_TBN
;;;@유형      A
;;;@버전      0.2.8
;;;@기준버전  0.2.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 문자 높이 기본값 300 (비우면 지금처럼 현재 문자 높이). 옛 설정의 빈 높이는 한 번 300 으로 (관리자 2026-11-18) / 0.2.0 대화창 - 명령을 치면 대화창(시작 번호·증분·자릿수·머리말·꼬리말·숫자 쓰기·보기·도형 목록·여백·문자 높이·레이어)이 먼저 뜨고, S·찍기 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (관리자 2026-11-11) / 0.1.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 같은 자릿수는 같은 크기 도형(진행 폭·문자 높이 단위 올림), 타원·마름모 1:2 최소, 문자 레이어 TXT 기본(도형 SYM)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 찍는 점마다 번호 문자와 도형을 함께 씁니다 (1, 2, 3 … / A-01, A-02 …).
;;; 사용법 : ED_TBN → 대화창(시작 번호 <지난번 다음 번호>·증분·자릿수·머리말·꼬리말·도형·높이·여백·레이어)
;;;          → [점 찍기 시작] → 놓을 점 지정 또는 [대화창(S)] → 번호 + 도형 → 다음 점 … → Enter = 끝
;;;          찍기 전 빈 Enter = 대화창 다시 (스크립트 실행 중에는 대화창 없이 명령창에서 시작 번호)
;;; 번호   : 시작값·증분(음수면 줄어듦)·자릿수(0 채움, 3 → 007)·머리말·꼬리말. 숫자 끄기(N)면 머리말·꼬리말만
;;; 문자   : 현재 문자 스타일, 높이는 설정(기본 300, 비우면 현재 문자 높이), 중간 중심으로 찍은 점에
;;; 도형   : ED_TBX와 같은 7종, 여백 = 문자 높이 × 배수. 같은 자릿수·높이면 같은 크기
;;; 레이어 : 도형 SYM, 문자 TXT (기본값, 대화창에서 바꿈, 도면에 없으면 만듦)
;;; 기억   : 모든 설정과 '다음 번호'는 다음 실행 때도 유지 (찍을 때마다 저장 — ESC 해도 이어짐)
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TBN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TBN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  next : 다음 번호 / inc : 증분 / dig : 자릿수 / pre·suf : 머리말·꼬리말 / num : on·off(숫자 쓰기)
;;;  th : 문자 높이 (기본 300, 빈 값 = 현재 TEXTSIZE, 관리자 2026-11-18) / shape·mul·lay : 도형·여백 배수·도형 레이어 / tlay : 문자 레이어
;;;  thv : 기본값 바꿈 표시 — 2 가 아니면(0.2.0 까지 기억한 설정) 비어 있던 높이를 한 번 300 으로
(setq ed:TBN:*defaults*
  '(("next" . "1") ("inc" . "1") ("dig" . "1") ("pre" . "") ("suf" . "") ("num" . "on")
    ("th" . "300") ("shape" . "circle") ("mul" . "0.5") ("lay" . "SYM") ("tlay" . "TXT") ("thv" . "")))

;;; ---------- 도형 (ED_TBX·ED_TBN 공용, 고칠 때는 두 파일 함께) ----------
;;; 도형 이름표: (코드 키워드 이름)
(setq ed:TBN:*shapes*
  '(("rect" "R" "직사각형") ("circle" "C" "원") ("track" "K" "트랙(양끝 둥근 사각)")
    ("tri" "T" "정삼각형") ("hex" "H" "정육각형") ("ellipse" "E" "타원") ("diamond" "D" "마름모")))

;;; 같은 높이 문자는 같은 크기 도형이 되도록 — 폭·높이를 단위(문자 높이 × 0.5)로 올림
(setq ed:TBN:*snap* 0.5)
(defun ed:TBN:snap (v u / q n)
  (setq q (/ v u) n (fix q))
  (if (> (- q n) 1e-6) (setq n (1+ n)))
  (* u (max n 1))
)

;;; TEXT 엔티티 목록 ed 로 도형 기준 (가운데 폭 높이) — 잉크가 아닌 글자 진행 폭과 문자 높이 기준
;;;  (0.1.0은 글자 잉크 외곽을 써서 같은 높이 문자도 도형 크기가 조금씩 달랐음)
;;;  진행 폭 = textbox(내용+"H") − textbox("H")   (ED_TSB 방식)
;;;  가운데: 기준선 왼쪽(그룹 10)에서 폭/2, 높이/2 — 회전 없는 문자만
(defun ed:TBN:tbox (ed / h s adv u w hh p)
  (setq h (cdr (assoc 40 ed)) s (cdr (assoc 1 ed)) p (cdr (assoc 10 ed))
        adv (- (car (cadr (textbox (subst (cons 1 (strcat s "H")) (assoc 1 ed) ed))))
               (car (cadr (textbox (subst (cons 1 "H") (assoc 1 ed) ed)))))
        u (* h ed:TBN:*snap*)
        w (ed:TBN:snap adv u)
        hh (ed:TBN:snap h u))
  (list (list (+ (car p) (/ adv 2.0)) (+ (cadr p) (/ h 2.0))) w hh)
)

(defun ed:TBN:shape-name (code / r)
  (setq r (assoc code ed:TBN:*shapes*))
  (if r (caddr r) "직사각형")
)

;;; 지정 레이어 확인 — 빈 이름이면 현재 레이어, 도면에 없으면 만듦
(defun ed:TBN:layer (name)
  (if (or (null name) (= name ""))
    (getvar "CLAYER")
    (progn
      (if (not (tblsearch "LAYER" name))
        (vl-catch-all-apply 'vla-Add
          (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) name)))
      name))
)

;;; 닫힌 폴리선: pts = ((x y 볼록) ...)
(defun ed:TBN:pline (pts lay)
  (entmake
    (append
      (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay)
            '(100 . "AcDbPolyline") (cons 90 (length pts)) '(70 . 1))
      (apply 'append (mapcar '(lambda (p) (list (list 10 (car p) (cadr p)) (cons 42 (caddr p)))) pts))))
)

;;; 정다각형 꼭짓점 — 중심 (cx cy), 외접원 반지름 R, 꼭짓점 n개, 첫 꼭짓점 각도 a0
(defun ed:TBN:ngon (cx cy rr n a0 / out k a)
  (setq out nil k 0)
  (repeat n
    (setq a (+ a0 (/ (* 2 pi k) n))
          out (cons (list (+ cx (* rr (cos a))) (+ cy (* rr (sin a))) 0.0) out)
          k (1+ k)))
  (reverse out)
)

;;; 문자를 둘러싸는 도형 그리기 (WCS). c = 문자 가운데, w·h = 문자 폭·높이, m = 여백
;;;  직사각형: 문자 + 여백 / 원·정다각형: 문자 상자의 외접원 + 여백에 외접 / 트랙: 높이 + 여백을 반지름으로
;;;  타원: 직사각형(문자 + 여백) 모서리를 지나는 타원 / 마름모: 직사각형 모서리가 변의 가운데에 오는 마름모
(defun ed:TBN:draw (code c w h m lay / cx cy a b r0)
  (setq cx (car c) cy (cadr c)
        a (+ (/ w 2.0) m) b (+ (/ h 2.0) m)
        r0 (+ (sqrt (+ (* (/ w 2.0) (/ w 2.0)) (* (/ h 2.0) (/ h 2.0)))) m))
  (cond
    ((= code "circle")
      (entmake (list '(0 . "CIRCLE") (cons 8 lay) (list 10 cx cy 0.0) (cons 40 r0))))
    ((= code "track")
      (ed:TBN:pline (list (list (- cx (/ w 2.0)) (- cy b) 0.0) (list (+ cx (/ w 2.0)) (- cy b) 1.0)
                         (list (+ cx (/ w 2.0)) (+ cy b) 0.0) (list (- cx (/ w 2.0)) (+ cy b) 1.0)) lay))
    ((= code "tri")     (ed:TBN:pline (ed:TBN:ngon cx cy (* 2.0 r0) 3 (/ pi 2.0)) lay))
    ((= code "hex")     (ed:TBN:pline (ed:TBN:ngon cx cy (/ r0 (cos (/ pi 6.0))) 6 0.0) lay))
    ((= code "diamond")
      ;; 높이 1 : 너비 2 보다 홀쭉하면 너비를 높이의 2배로 (관리자 규칙). 이미 더 넓으면 그대로
      (setq a (max a (* 2 b)))
      (ed:TBN:pline (list (list (- cx (* 2 a)) cy 0.0) (list cx (- cy (* 2 b)) 0.0)
                         (list (+ cx (* 2 a)) cy 0.0) (list cx (+ cy (* 2 b)) 0.0)) lay))
    ((= code "ellipse")
      (setq a (* a (sqrt 2.0)) b (* b (sqrt 2.0))
            a (max a (* 2 b)))   ; 높이 1 : 너비 2 최소 (관리자 규칙)
      (entmake (list '(0 . "ELLIPSE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbEllipse")
                     (list 10 cx cy 0.0)
                     (if (>= a b) (list 11 a 0.0 0.0) (list 11 0.0 b 0.0))
                     '(210 0.0 0.0 1.0)
                     (cons 40 (if (>= a b) (/ b a) (/ a b))) '(41 . 0.0) (cons 42 (* 2 pi)))))
    (T
      (ed:TBN:pline (list (list (- cx a) (- cy b) 0.0) (list (+ cx a) (- cy b) 0.0)
                         (list (+ cx a) (+ cy b) 0.0) (list (- cx a) (+ cy b) 0.0)) lay)))
)

;;; 도형 고르기 — Enter = 지금 설정
(defun ed:TBN:ask-shape (cfg / v r)
  (initget "R C K T H E D")
  (setq v (getkword (strcat "\n도형 [직사각형(R)/원(C)/트랙(K)/정삼각형(T)/정육각형(H)/타원(E)/마름모(D)] <"
                            (ed:TBN:shape-name (ed:c1:cfg-get cfg "shape")) ">: ")))
  (if (and v (setq r (vl-some '(lambda (s) (if (= (cadr s) v) s)) ed:TBN:*shapes*)))
    (setq cfg (ed:c1:cfg-set cfg "shape" (car r))))
  cfg
)

;;; 여백 배수 묻기
(defun ed:TBN:ask-gap (cfg / v)
  (initget 4)
  (setq v (getreal (strcat "\n여백 = 문자 높이 × <" (ed:c1:cfg-get cfg "mul") ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "mul" (ed:TBN:num-str v))))
  cfg
)

;;; 레이어 묻기 — Enter = 그대로, . = 현재 레이어
(defun ed:TBN:ask-layer (cfg / v)
  (setq v (getstring T (strcat "\n도형을 그릴 레이어 (현재 레이어 = .) <"
                               (if (= (ed:c1:cfg-get cfg "lay") "") "현재 레이어" (ed:c1:cfg-get cfg "lay")) ">: ")))
  (cond ((= v "") cfg)
        ((= v ".") (ed:c1:cfg-set cfg "lay" ""))
        ((snvalid v) (ed:c1:cfg-set cfg "lay" v))
        (T (ed:c1:say "  레이어 이름으로 쓸 수 없는 글자가 있습니다. 그대로 둡니다.") cfg))
)

;;; 숫자 → 필요한 소수 자리만 (ED_TN 방식)
(defun ed:TBN:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (vl-string-right-trim "." s))
    s)
)

(defun ed:TBN:lay-label (cfg)
  (if (= (ed:c1:cfg-get cfg "lay") "") "현재 레이어" (ed:c1:cfg-get cfg "lay"))
)

;;; ---------- 번호 ----------
;;; 정수 n 을 자릿수 d 로 (0 채움)
(defun ed:TBN:pad (n d / s neg)
  (setq neg (< n 0) s (itoa (abs n)))
  (while (< (strlen s) d) (setq s (strcat "0" s)))
  (strcat (if neg "-" "") s)
)

;;; 지금 쓸 문자
(defun ed:TBN:label-text (cfg)
  (strcat (ed:c1:cfg-get cfg "pre")
          (if (= (ed:c1:cfg-get cfg "num") "off") ""
            (ed:TBN:pad (atoi (ed:c1:cfg-get cfg "next")) (atoi (ed:c1:cfg-get cfg "dig"))))
          (ed:c1:cfg-get cfg "suf"))
)

(defun ed:TBN:height (cfg)
  (cond ((distof (ed:c1:cfg-get cfg "th"))) ((getvar "TEXTSIZE")))
)

;;; 점 p(WCS)에 번호 문자 + 도형. 성공하면 T
(defun ed:TBN:place (p cfg / lay tlay th s e bx)
  (setq lay (ed:TBN:layer (ed:c1:cfg-get cfg "lay"))
        tlay (ed:TBN:layer (ed:c1:cfg-get cfg "tlay"))
        th (ed:TBN:height cfg)
        s (ed:TBN:label-text cfg))
  (setq e (entmake (list '(0 . "TEXT") (cons 8 tlay) (cons 7 (getvar "TEXTSTYLE"))
                         (cons 10 p) (cons 11 p) (cons 40 th) (cons 1 s) '(50 . 0.0)
                         '(72 . 1) '(73 . 2))))
  (if e
    (progn
      ;; 도형은 찍은 점(문자 중간 중심)에, 크기는 진행 폭·문자 높이를 단위로 올린 값 — 같은 자릿수면 같은 크기
      (setq bx (ed:TBN:tbox (entget (entlast))))
      (ed:TBN:draw (ed:c1:cfg-get cfg "shape") p (cadr bx) (caddr bx)
                  (* th (cond ((distof (ed:c1:cfg-get cfg "mul"))) (0.5))) lay)
      T))
)

;;; ---------- 설정 ----------
;;; 값 바로잡기 (읽을 때·대화창 뒤)
(defun ed:TBN:load-fix (cfg / k)
  (foreach k '("next" "inc" "dig")
    (if (not (wcmatch (ed:c1:cfg-get cfg k) "#*,-#*")) (setq cfg (ed:c1:cfg-set cfg k "1"))))
  (if (= (atoi (ed:c1:cfg-get cfg "inc")) 0) (setq cfg (ed:c1:cfg-set cfg "inc" "1")))
  (if (< (atoi (ed:c1:cfg-get cfg "dig")) 1) (setq cfg (ed:c1:cfg-set cfg "dig" "1")))
  (if (not (assoc (ed:c1:cfg-get cfg "shape") ed:TBN:*shapes*)) (setq cfg (ed:c1:cfg-set cfg "shape" "circle")))
  (if (null (distof (ed:c1:cfg-get cfg "mul"))) (setq cfg (ed:c1:cfg-set cfg "mul" "0.5")))
  ;; 옛 설정(빈 높이 = 그때 기본값)은 한 번 새 기본 300 으로 (관리자 2026-11-18 Q3)
  (if (/= (ed:c1:cfg-get cfg "thv") "2")
    (progn
      (if (= (vl-string-trim " " (ed:c1:cfg-get cfg "th")) "") (setq cfg (ed:c1:cfg-set cfg "th" "300")))
      (setq cfg (ed:c1:cfg-set cfg "thv" "2"))))
  cfg
)
(defun ed:TBN:load () (ed:TBN:load-fix (ed:c1:cfg-load "ED_TBN" ed:TBN:*defaults*)))

(defun ed:TBN:key (cfg)
  (strcat "다음 '" (ed:TBN:label-text cfg) "'"
          (if (= (ed:c1:cfg-get cfg "num") "off") "" (strcat " (증분 " (ed:c1:cfg-get cfg "inc") ")"))
          ", " (ed:TBN:shape-name (ed:c1:cfg-get cfg "shape"))
          ", 높이 " (ed:TBN:num-str (ed:TBN:height cfg))
          ", 레이어 도형 " (ed:TBN:lay-label cfg) " · 문자 "
          (if (= (ed:c1:cfg-get cfg "tlay") "") "현재 레이어" (ed:c1:cfg-get cfg "tlay")))
)

;;; 문자 묻기 — Enter = 그대로, . = 없음
(defun ed:TBN:ask-str (cfg key name / v)
  (setq v (getstring T (strcat "\n" name " (없음 = .) <"
                               (if (= (ed:c1:cfg-get cfg key) "") "없음" (strcat "'" (ed:c1:cfg-get cfg key) "'")) ">: ")))
  (cond ((= v "") cfg) ((= v ".") (ed:c1:cfg-set cfg key "")) (T (ed:c1:cfg-set cfg key v)))
)

;;; 정수 묻기 — Enter = 그대로. bits = initget 비트
(defun ed:TBN:ask-int (cfg key name bits / v)
  (initget bits)
  (setq v (getint (strcat "\n" name " <" (ed:c1:cfg-get cfg key) ">: ")))
  (if v (ed:c1:cfg-set cfg key (itoa v)) cfg)
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [점 찍기 시작] → 명령창에서 점마다 번호 + 도형, S = 대화창, 찍기 전 빈 Enter = 대화창 다시
(setq ed:TBN:*dcl*
  '("ed_tbn : dialog {"
    "  label = \"번호 도형 문자 쓰기 (ED_TBN)\";"
    "  : boxed_column { label = \"번호\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"next\"; label = \"시작 번호\"; edit_width = 6; fixed_width = true; }"
    "      : edit_box { key = \"inc\"; label = \"증분 (줄이려면 -)\"; edit_width = 4; fixed_width = true; }"
    "      : edit_box { key = \"dig\"; label = \"자릿수 (0 채움)\"; edit_width = 3; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"pre\"; label = \"머리말\"; edit_width = 10; fixed_width = true; }"
    "      : edit_box { key = \"suf\"; label = \"꼬리말\"; edit_width = 10; fixed_width = true; }"
    "    }"
    "    : toggle { key = \"num\"; label = \"숫자 쓰기 (끄면 머리말·꼬리말만)\"; }"
    "    : text { key = \"prev\"; width = 50; }"
    "  }"
    "  : boxed_column { label = \"도형\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : popup_list { key = \"shape\"; width = 26; fixed_width = true; }"
    "      : edit_box { key = \"mul\"; label = \"여백 = 문자 높이 ×\"; edit_width = 5; fixed_width = true; }"
    "    }"
    "  }"
    "  : row { fixed_width = true; alignment = left;"
    "    : edit_box { key = \"th\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
    "    : text { key = \"tht\"; width = 30; }"
    "  }"
    "  : boxed_column { label = \"레이어 (비우면 현재 레이어, 도면에 없으면 만듦)\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"도형\"; edit_width = 12; fixed_width = true; }"
    "      : edit_box { key = \"tlay\"; label = \"문자\"; edit_width = 12; fixed_width = true; }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"점 찍기 시작\"; is_default = true; width = 16; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:TBN:*nodlg* 를 켬
(defun ed:TBN:no-dlg-p () (or ed:TBN:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 정수 글자인가
(defun ed:TBN:int-p (s / v) (and s (setq v (distof s 2)) (equal v (fix v) 1e-9)))

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:TBN:dlg-grab (cfg / k v)
  (foreach k '("next" "inc" "dig" "th" "mul") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (foreach k '("pre" "suf") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  (foreach k '("lay" "tlay") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (if (setq v (nth (atoi (get_tile "shape")) ed:TBN:*shapes*)) (setq cfg (ed:c1:cfg-set cfg "shape" (car v))))
  (ed:c1:cfg-set cfg "num" (if (= (get_tile "num") "1") "on" "off"))
)

;;; 보기 글자 고침 (번호 칸을 바꿀 때마다)
(defun ed:TBN:dlg-prev (cfg / c)
  (setq c (ed:TBN:dlg-grab cfg))
  (mode_tile "next" (if (= (ed:c1:cfg-get c "num") "on") 0 1))
  (mode_tile "inc" (if (= (ed:c1:cfg-get c "num") "on") 0 1))
  (mode_tile "dig" (if (= (ed:c1:cfg-get c "num") "on") 0 1))
  (set_tile "prev"
    (if (and (= (ed:c1:cfg-get c "num") "on")
             (not (and (ed:TBN:int-p (ed:c1:cfg-get c "next")) (ed:TBN:int-p (ed:c1:cfg-get c "inc"))
                       (ed:TBN:int-p (ed:c1:cfg-get c "dig")))))
      "보기: (번호 칸을 확인하세요)"
      (strcat "보기: " (ed:TBN:label-text c) "  →  다음 "
              (ed:TBN:label-text (ed:c1:cfg-set c "next" (itoa (+ (atoi (ed:c1:cfg-get c "next")) (atoi (ed:c1:cfg-get c "inc")))))))))
)

(defun ed:TBN:dlg-init (cfg / i b k x)
  (start_list "shape") (mapcar 'add_list (mapcar 'caddr ed:TBN:*shapes*)) (end_list)
  (setq i 0 b 1)
  (foreach x ed:TBN:*shapes* (if (= (car x) (ed:c1:cfg-get cfg "shape")) (setq b i)) (setq i (1+ i)))
  (set_tile "shape" (itoa b))
  (foreach k '("next" "inc" "dig" "pre" "suf" "th" "mul" "lay" "tlay") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "num" (if (= (ed:c1:cfg-get cfg "num") "off") "0" "1"))
  (set_tile "tht" (strcat "(비우면 현재 문자 높이 " (ed:TBN:num-str (getvar "TEXTSIZE")) ")"))
  (set_tile "msg" "")
  (ed:TBN:dlg-prev cfg)
  (foreach k '("next" "inc" "dig" "pre" "suf" "num") (action_tile k "(ed:TBN:dlg-prev cfg)"))
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:TBN:dlg-check (cfg / v on)
  (setq on (= (ed:c1:cfg-get cfg "num") "on"))
  (cond
    ((and on (not (ed:TBN:int-p (ed:c1:cfg-get cfg "next")))) "시작 번호는 정수로 넣으세요.")
    ((and on (not (and (ed:TBN:int-p (ed:c1:cfg-get cfg "inc")) (/= (atoi (ed:c1:cfg-get cfg "inc")) 0))))
      "증분은 0 이 아닌 정수로 넣으세요 (줄이려면 -1).")
    ((and on (not (and (ed:TBN:int-p (ed:c1:cfg-get cfg "dig")) (>= (atoi (ed:c1:cfg-get cfg "dig")) 1))))
      "자릿수는 1 이상의 정수로 넣으세요 (1 = 0 을 채우지 않음).")
    ((and (not on) (= (ed:c1:cfg-get cfg "pre") "") (= (ed:c1:cfg-get cfg "suf") ""))
      "숫자 쓰기를 끄면 머리말이나 꼬리말이 있어야 합니다.")
    ((and (/= (ed:c1:cfg-get cfg "th") "") (not (and (setq v (distof (ed:c1:cfg-get cfg "th") 2)) (> v 0.0))))
      "문자 높이는 0보다 큰 숫자로 넣으세요 (비우면 현재 문자 높이).")
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "mul") 2)) (>= v 0.0))) "여백 배수는 0 이상의 숫자로 넣으세요.")
    ((vl-some '(lambda (k) (and (/= (ed:c1:cfg-get cfg k) "") (not (snvalid (ed:c1:cfg-get cfg k))))) '("lay" "tlay"))
      "레이어 이름에 쓸 수 없는 글자가 있습니다.")
    (T nil))
)

;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:TBN:dlg (cfg / path id st er k)
  (setq path (ed:c1:dcl-write ed:TBN:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_tbn" id))
    (progn
      (ed:TBN:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:TBN:dlg-grab cfg) er (ed:TBN:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_TBN] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (foreach k '("next" "inc" "dig")
        (if (ed:TBN:int-p (ed:c1:cfg-get cfg k)) (setq cfg (ed:c1:cfg-set cfg k (itoa (fix (distof (ed:c1:cfg-get cfg k) 2)))))))
      (setq cfg (ed:TBN:load-fix cfg))
      (ed:c1:cfg-save "ED_TBN" cfg)
      cfg))
)

;;; ---------- 명령 ----------
(defun c:ED_TBN (/ *error* st cfg c2 run p done)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TBN] 오류: " msg)))
    (princ))
  (setq cfg (ed:TBN:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T done 0)
  (ed:c1:say (strcat "[ED_TBN] 번호 도형 문자 쓰기 — " (ed:TBN:key cfg)))
  ;; 0.2.0 대화창이 먼저 (시작 번호 포함, 취소 = 끝). 스크립트 실행 중에는 전처럼 명령창에서 시작 번호
  (cond ((ed:TBN:no-dlg-p)
          (if (/= (ed:c1:cfg-get cfg "num") "off")
            (setq cfg (ed:TBN:ask-int cfg "next" "시작 번호" 0))))
        ((setq c2 (ed:TBN:dlg cfg)) (setq cfg c2) (ed:c1:say (strcat "  " (ed:TBN:key cfg))))
        (T (setq run nil)))
  (while run
    (initget "S")
    (setq p (getpoint (strcat "\n[ED_TBN] '" (ed:TBN:label-text cfg) "' 놓을 점 지정 또는 [대화창(S)] <"
                               (if (or (> done 0) (ed:TBN:no-dlg-p)) "끝" "대화창") ">: ")))
    (cond
      ((= p "S") (if (setq c2 (ed:TBN:dlg cfg)) (setq cfg c2)))
      ((= (type p) 'LIST)
        (if (ed:TBN:place (trans p 1 0) cfg)
          (progn
            (setq done (1+ done))
            (if (/= (ed:c1:cfg-get cfg "num") "off")
              (setq cfg (ed:c1:cfg-set cfg "next"
                          (itoa (+ (atoi (ed:c1:cfg-get cfg "next")) (atoi (ed:c1:cfg-get cfg "inc")))))))
            (ed:c1:cfg-save "ED_TBN" cfg))
          (ed:c1:say "  문자를 만들지 못했습니다.")))
      ;; 찍기 전 빈 Enter = 대화창 다시 (취소 = 끝), 찍은 뒤 = 끝
      ((or (> done 0) (ed:TBN:no-dlg-p)) (setq run nil))
      ((setq c2 (ed:TBN:dlg cfg)) (setq cfg c2))
      (T (setq run nil))))
  (ed:c1:report "ED_TBN" done 0 0)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 번호 도형 문자 쓰기 로드 완료 — 명령: ED_TBN")
(princ)
