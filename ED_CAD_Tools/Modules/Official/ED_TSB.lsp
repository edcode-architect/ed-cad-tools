;;;@ID        ED_TSB
;;;@이름      문자 자르기
;;;@분류      Text
;;;@명령      ED_TSB
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 JUSTIFYTEXT 명령이 없는 BricsCAD·ZWCAD 에서 문자 자리맞추기가 바뀌지 않던 문제 - 객체 특성으로 바꾸고 화면 위치는 그대로 (블록 JT, AutoCAD·LT 는 JUSTIFYTEXT 그대로, 대안 CAD 시험 2026-12-09) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.2 선택 질문에 현재 설정(자른 뒤 위치) 표시 (지침 4.4, 설정 기억은 그대로)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 한 줄 문자(TEXT)를 마우스로 찍은 곳에서 두 개로 자릅니다. (관리자 TBR 확장)
;;; 사용법 : ED_TSB → 문자 선택(점선 표시) → 자를 곳 클릭 → 다음 문자 … 
;;;          자른 뒤 빈 상태 Enter = 끝. 아무것도 자르지 않고 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 자르는 곳: 클릭한 점에서 가장 가까운 글자 사이. 그 자리의 글자부터 뒤 문자가 됩니다.
;;;          자른 곳 양쪽 끝의 공백은 지웁니다.
;;; 자른 뒤 : 제자리(보이는 모양 그대로 두 문자로) / 아래 줄(뒤 문자를 높이 × 배수만큼 아래로)
;;;          두 문자 모두 원래 문자의 자리맞추기·특성을 그대로 씁니다.
;;; 기억   : 자른 뒤 위치·배수는 다음 실행 때도 유지되고, 선택 질문에 항상 보입니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TSB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TSB — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  mode : place = 제자리 분리 / line = 뒤 문자를 아래 줄로
;;;  mul  : 아래 줄 간격 = 문자 높이 × mul
(setq ed:TSB:*defaults* '(("mode" . "place") ("mul" . "1.5")))

;;; 자른 곳에서 지울 공백 (반각·전각)
(setq ed:TSB:*spaces* '(" " "　"))

;;; ---------- 글자 단위 ----------

;;; 문자 내용을 '글자' 목록으로 나눈다. %%c·%%d·%%p·%%nnn·\U+XXXX·\M+nXXXX 는 한 글자로 친다
;;; (특수 기호 코드 가운데를 자르지 않기 위해)
(defun ed:TSB:tokens (s / out i n c tk)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "%") (= (substr s (1+ i) 1) "%") (< (1+ i) n))
        (setq tk (if (wcmatch (substr s (+ i 2) 3) "###") (substr s i 5) (substr s i 3))))
      ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "U+"))
        (setq tk (substr s i 7)))
      ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "M+"))
        (setq tk (substr s i 8)))
      (T (setq tk c)))
    (setq out (cons tk out) i (+ i (strlen tk))))
  (reverse out)
)

(defun ed:TSB:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (strcat s x)))
  s
)

;;; 앞에서 k개 / 앞에서 k개를 뺀 나머지
(defun ed:TSB:take (lst k / out)
  (setq out nil)
  (repeat k (setq out (cons (car lst) out) lst (cdr lst)))
  (reverse out)
)
(defun ed:TSB:drop (lst k)
  (repeat k (setq lst (cdr lst)))
  lst
)

;;; 목록 앞쪽 공백 개수
(defun ed:TSB:lead-sp (lst / n)
  (setq n 0)
  (while (and lst (member (car lst) ed:TSB:*spaces*))
    (setq n (1+ n) lst (cdr lst)))
  n
)

;;; ---------- 크기·방향 계산 (모두 문자 좌표계 OCS) ----------

;;; textbox 로 잰 오른쪽 끝 x (글자 잉크의 끝, 마지막 글자 뒤 간격은 빠짐)
(defun ed:TSB:tbx (ed s / box)
  (setq box (textbox (vl-remove nil (list (cons 0 "TEXT") (cons 1 s)
                                          (assoc 40 ed) (assoc 41 ed) (assoc 51 ed) (assoc 7 ed)))))
  (if box (car (cadr box)) 0.0)
)

;;; 내용 s 를 이 문자의 글꼴·높이·폭 비율로 썼을 때 다음 글자가 시작하는 곳까지의 길이 (진행 폭)
;;;  textbox 는 마지막 글자의 잉크 끝까지만 재므로, 뒤에 기준 글자 H 를 붙여 잰 값에서
;;;  H 하나의 값을 뺀다 → 글자 사이 간격과 끝 공백까지 들어간 정확한 시작 위치 (0.1.1)
(defun ed:TSB:width (ed s)
  (if (= s "")
    0.0
    (- (ed:TSB:tbx ed (strcat s "H")) (ed:TSB:tbx ed "H")))
)

(defun ed:TSB:rot (ed) (cond ((cdr (assoc 50 ed))) (0.0)))
(defun ed:TSB:dir (ed) (list (cos (ed:TSB:rot ed)) (sin (ed:TSB:rot ed)) 0.0))
(defun ed:TSB:perp (ed) (list (- (sin (ed:TSB:rot ed))) (cos (ed:TSB:rot ed)) 0.0))
(defun ed:TSB:add (a b) (mapcar '+ a b))
(defun ed:TSB:sub (a b) (mapcar '- a b))
(defun ed:TSB:mul (v k) (mapcar '(lambda (x) (* x k)) v))
(defun ed:TSB:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))

;;; 자리맞추기: 가로(72) 0왼쪽 1중심 2오른쪽 3정렬 4중간 5맞춤 / 세로(73) 0기준선 1아래 2중간 3위
(defun ed:TSB:hj (ed) (cond ((cdr (assoc 72 ed))) (0)))
(defun ed:TSB:vj (ed) (cond ((cdr (assoc 73 ed))) (0)))
(defun ed:TSB:fitp (ed) (member (ed:TSB:hj ed) '(3 5)))
(defun ed:TSB:leftp (ed) (and (= (ed:TSB:hj ed) 0) (= (ed:TSB:vj ed) 0)))

;;; 정렬(A)·맞춤(F) 문자는 두 점 사이에 늘여 쓰므로 실제 길이 / 글꼴 길이 비율을 곱한다
(defun ed:TSB:scale (ed full / w)
  (setq w (ed:TSB:width ed full))
  (if (and (ed:TSB:fitp ed) (> w 0))
    (/ (distance (cdr (assoc 10 ed)) (cdr (assoc 11 ed))) w)
    1.0)
)

;;; 문자 자료 ed 를 내용 s, 시작점 st(왼쪽 기준선)에 놓은 자료로 바꾼다. 자리맞추기는 그대로
;;;  sc : 늘임 비율,  poff : 시작점에서 정렬점까지 위아래 거리(원래 문자에서 잰 값)
(defun ed:TSB:place (ed s st sc poff / w hj p11 f)
  (setq w (* sc (ed:TSB:width ed s)) hj (ed:TSB:hj ed))
  (cond
    ((ed:TSB:leftp ed) (setq p11 st))
    ((ed:TSB:fitp ed) (setq p11 (ed:TSB:add st (ed:TSB:mul (ed:TSB:dir ed) w))))
    (T
      (setq f (cond ((member hj '(1 4)) 0.5) ((= hj 2) 1.0) (T 0.0)))
      (setq p11 (ed:TSB:add (ed:TSB:add st (ed:TSB:mul (ed:TSB:dir ed) (* f w)))
                            (ed:TSB:mul (ed:TSB:perp ed) poff)))))
  (setq ed (subst (cons 1 s) (assoc 1 ed) ed)
        ed (subst (cons 10 st) (assoc 10 ed) ed))
  (if (assoc 11 ed)
    (subst (cons 11 p11) (assoc 11 ed) ed)
    (append ed (list (cons 11 p11))))
)

;;; 문자 자료를 '왼쪽(기준선)' 자리맞추기로, 내용 s, 시작점 st 에 놓는다
(defun ed:TSB:as-left (ed s st)
  (setq ed (subst (cons 1 s) (assoc 1 ed) ed)
        ed (subst (cons 10 st) (assoc 10 ed) ed))
  (foreach g '(72 73)
    (if (assoc g ed) (setq ed (subst (cons g 0) (assoc g ed) ed))))
  (if (assoc 11 ed) (subst (cons 11 st) (assoc 11 ed) ed) ed)
)

;;; 원래 자리맞추기 → JUSTIFYTEXT 옵션. 왼쪽(기준선)이면 nil
(defun ed:TSB:jopt (ed / hj vj)
  (setq hj (ed:TSB:hj ed) vj (ed:TSB:vj ed))
  (cond
    ((ed:TSB:leftp ed) nil)
    ((= hj 4) "_Middle")
    ((> hj 2) nil)
    ((= vj 0) (nth hj '("_Left" "_Center" "_Right")))
    (T (strcat "_" (nth vj '("" "B" "M" "T")) (nth hj '("L" "C" "R")))))
)

;;; ---------- 자르기 ----------

(defun ed:TSB:mul-val (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "mul")))
  (if (and v (> v 0)) v 1.5)
)

;;; ---------- [블록 JT] JUSTIFYTEXT 가 없는 CAD 용 자리맞추기 (TAL·TAB·TSB 같은 내용, 2026-12-09) ----------
;;; BricsCAD·ZWCAD 에는 JUSTIFYTEXT 명령이 없음 (ZWCAD 는 부르면 말없이 아무 일 안 함) → 객체 특성으로 바꿈. AutoCAD·LT 는 JUSTIFYTEXT 그대로
(defun ed:TSB:nojt-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*,ZWCAD*"))
;;; 외곽 왼쪽 아래 점 / nil
(defun ed:TSB:jbox (o / a b r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'a 'b)))
  (if (not (vl-catch-all-error-p r)) (vlax-safearray->list a))
)
;;; 문자 하나(TEXT·MTEXT) 자리맞추기를 opt 로 — 화면 위치 그대로 (바꾸기 전·뒤 외곽 왼쪽 아래가 같도록 다시 옮김)
;;;  opt = JUSTIFYTEXT 옵션 ("_TL" … "_BR" "_Left" "_Center" "_Right" "_Middle") → T / nil
(defun ed:TSB:just1 (en opt / k o mt a b0 b1 p r)
  (setq k (strcase (vl-string-left-trim "_" opt))
        o (vlax-ename->vla-object en)
        mt (= (cdr (assoc 0 (entget en))) "MTEXT")
        a (cdr (assoc k (if mt
                          '(("TL" . 1) ("TC" . 2) ("TR" . 3) ("ML" . 4) ("MC" . 5) ("MR" . 6) ("BL" . 7) ("BC" . 8) ("BR" . 9)
                            ("LEFT" . 7) ("CENTER" . 8) ("RIGHT" . 9) ("MIDDLE" . 5))
                          '(("LEFT" . 0) ("CENTER" . 1) ("RIGHT" . 2) ("MIDDLE" . 4) ("TL" . 6) ("TC" . 7) ("TR" . 8)
                            ("ML" . 9) ("MC" . 10) ("MR" . 11) ("BL" . 12) ("BC" . 13) ("BR" . 14))))))
  (if (and a (setq b0 (ed:TSB:jbox o)))
    (progn
      (setq r (vl-catch-all-apply
                '(lambda ()
                   (if mt
                     (vla-put-AttachmentPoint o a)
                     (progn
                       (setq p (vla-get-InsertionPoint o))
                       (vla-put-Alignment o a)
                       (if (/= a 0) (vla-put-TextAlignmentPoint o p))))
                   (if (setq b1 (ed:TSB:jbox o)) (vla-Move o (vlax-3d-point b1) (vlax-3d-point b0))))))
      (not (vl-catch-all-error-p r))))
)
;;; 선택 묶음 모두 (JUSTIFYTEXT ss "" opt 와 같은 일)
(defun ed:TSB:just-ss (ss opt / i)
  (setq i 0)
  (repeat (sslength ss) (ed:TSB:just1 (ssname ss i) opt) (setq i (1+ i)))
)
;;; ---------- [블록 JT 끝] ----------
;;; 문자 e 를 점 pt(OCS)에서 자른다 → 'done / 'fail / 'nocut
(defun ed:TSB:cut (e pt cfg / ed full toks n p10 dir sc x k best bd d front back lead tr
                              h line poff down stb edb edf rejust en2 ss2 opt)
  (setq ed (entget e) full (cdr (assoc 1 ed)) toks (ed:TSB:tokens full) n (length toks))
  (if (< n 2)
    'nocut
    (progn
      (setq p10 (cdr (assoc 10 ed)) dir (ed:TSB:dir ed) sc (ed:TSB:scale ed full)
            x (/ (ed:TSB:dot (ed:TSB:sub pt p10) dir) sc))
      ;; 클릭한 곳에서 가장 가까운 글자 사이 (1 ~ n-1번째 글자 뒤)
      (setq k 1 best 1 bd nil)
      (while (< k n)
        (setq d (abs (- (ed:TSB:width ed (ed:TSB:join (ed:TSB:take toks k))) x)))
        (if (or (null bd) (< d bd)) (setq best k bd d))
        (setq k (1+ k)))
      ;; 앞·뒤 나누고 자른 곳 양쪽 공백 지우기
      (setq front (ed:TSB:take toks best) back (ed:TSB:drop toks best)
            lead (ed:TSB:lead-sp back) tr (ed:TSB:lead-sp (reverse front))
            back (ed:TSB:drop back lead)
            front (reverse (ed:TSB:drop (reverse front) tr)))
      (if (or (null front) (null back))
        'nocut
        (progn
          (setq h (cdr (assoc 40 ed))
                line (= (ed:c1:cfg-get cfg "mode") "line")
                poff (if (or (ed:TSB:leftp ed) (ed:TSB:fitp ed))
                       0.0
                       (ed:TSB:dot (ed:TSB:sub (cdr (assoc 11 ed)) p10) (ed:TSB:perp ed)))
                down (ed:TSB:mul (ed:TSB:perp ed) (- (* h (ed:TSB:mul-val cfg))))
                edb (vl-remove-if '(lambda (p) (member (car p) '(-1 5))) ed))
          (if (and line (not (ed:TSB:fitp ed)))
            ;; 아래 줄: 두 문자 모두 원래 정렬점 기준. 뒤 문자는 정렬점을 아래로 옮긴다
            (progn
              (setq edb (subst (cons 1 (ed:TSB:join back)) (assoc 1 edb) edb)
                    edb (subst (cons 10 (ed:TSB:add p10 down)) (assoc 10 edb) edb))
              (if (assoc 11 edb)
                (setq edb (subst (cons 11 (ed:TSB:add (cdr (assoc 11 edb)) down)) (assoc 11 edb) edb)))
              (setq edf (subst (cons 1 (ed:TSB:join front)) (assoc 1 ed) ed)))
            ;; 제자리(또는 정렬·맞춤 문자의 아래 줄): 보이는 시작 위치를 계산해 놓는다
            (progn
              (setq stb (if line
                          (ed:TSB:add p10 down)
                          (ed:TSB:add p10 (ed:TSB:mul dir (* sc (ed:TSB:width ed (ed:TSB:join (ed:TSB:take toks (+ best lead))))))))
                    rejust nil)
              (if (ed:TSB:fitp ed)
                ;; 정렬(A)·맞춤(F): 두 점 사이에 늘여 쓰므로 두 점을 직접 계산
                (setq edb (ed:TSB:place edb (ed:TSB:join back) stb sc poff)
                      edf (ed:TSB:place ed (ed:TSB:join front) p10 sc poff))
                ;; 그 밖: 일단 왼쪽(기준선)으로 시작점에 놓고, 뒤에 원래 자리맞추기로 되돌린다
                ;; (JUSTIFYTEXT는 화면 위치를 그대로 두고 자리맞추기만 바꿈 — ED_TAL에서 확인)
                (setq edb (ed:TSB:as-left edb (ed:TSB:join back) stb)
                      edf (ed:TSB:as-left ed (ed:TSB:join front) p10)
                      rejust T))))
          ;; 뒤 문자를 먼저 만들고, 만들어졌을 때만 원래 문자를 고친다
          (cond
            ((not (entmake edb)) 'fail)
            ((not (entmod edf)) (entdel (entlast)) 'fail)
            (T
              (setq en2 (entlast))
              (entupd e)
              ;; [호환 구역] 원래 자리맞추기로 되돌리기 — LT 기본 명령 JUSTIFYTEXT
              (if (and rejust (setq opt (ed:TSB:jopt ed)))
                (progn
                  (setq ss2 (ssadd e (ssadd en2)))
                  (if (ed:TSB:nojt-p) (ed:TSB:just-ss ss2 opt) (command "_.JUSTIFYTEXT" ss2 "" opt))))
              'done))))))
)

;;; ---------- 표시·설정 ----------

;;; 점선 표시(mode 3) / 지우기(mode 4). 항상 nil
(defun ed:TSB:hl (e mode)
  (if (and e (entget e)) (redraw e mode))
  nil
)

(defun ed:TSB:mode-label (cfg)
  (if (= (ed:c1:cfg-get cfg "mode") "line")
    (strcat "아래 줄 (문자 높이 × " (rtos (ed:TSB:mul-val cfg) 2 2) ")")
    "제자리")
)

(defun ed:TSB:settings (cfg / kw v)
  (initget "P L")
  (setq kw (getkword (strcat "\n자른 뒤 위치 [제자리(P)/아래 줄(L)] <"
                             (if (= (ed:c1:cfg-get cfg "mode") "line") "아래 줄" "제자리") ">: ")))
  (if kw (setq cfg (ed:c1:cfg-set cfg "mode" (if (= kw "L") "line" "place"))))
  (if (= (ed:c1:cfg-get cfg "mode") "line")
    (progn
      (initget 6)
      (setq v (getreal (strcat "\n아래 줄 간격 = 문자 높이 × <" (rtos (ed:TSB:mul-val cfg) 2 2) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "mul" (rtos v 2 4))))))
  (ed:c1:cfg-save "ED_TSB" cfg)
  (ed:c1:say (strcat "  자른 뒤: " (ed:TSB:mode-label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TSB (/ *error* st cfg run sel e ed pt r done skip fail hl kw)
  (defun *error* (msg)
    (setq hl (ed:TSB:hl hl 4))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TSB] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TSB" ed:TSB:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO" "OSMODE")))
  (setvar "CMDECHO" 0)
  ;; 자를 곳을 찍을 때 객체 스냅이 문자 삽입점으로 끌려가지 않게 잠시 끈다 (끝나면 원래대로)
  (setvar "OSMODE" (logior (getvar "OSMODE") 16384))
  (setq done 0 skip 0 fail 0 run T hl nil)
  (ed:c1:say (strcat "[ED_TSB] 문자 자르기 — 자른 뒤: " (ed:TSB:mode-label cfg)))
  (while run
    (setvar "ERRNO" 0)
    (setq sel (entsel (strcat "\n[ED_TSB] 자를 문자 선택 (자른 뒤: " (ed:TSB:mode-label cfg) ") (빈 상태 Enter = "
                              (if (> done 0) "끝내기" "설정·종료 메뉴") "): ")))
    (cond
      ((null sel)
        (cond
          ((/= (getvar "ERRNO") 52) (ed:c1:say "  선택된 객체가 없습니다. 다시 선택하세요."))
          ((> done 0) (setq run nil))
          (T
            (initget "S X")
            (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
            (if (= kw "S") (setq cfg (ed:TSB:settings cfg)) (setq run nil)))))
      ((/= (cdr (assoc 0 (setq ed (entget (setq e (car sel)))))) "TEXT")
        (ed:c1:say "  한 줄 문자(TEXT)만 자를 수 있습니다. (MTEXT는 EXPLODE 뒤에 사용)"))
      ((ed:c1:locked-p e)
        (setq skip (1+ skip))
        (ed:c1:say "  잠긴 레이어의 문자입니다. 건너뜁니다."))
      (T
        (setq hl e)
        (ed:TSB:hl hl 3)
        (setq pt (getpoint "\n[ED_TSB] 자를 곳 클릭 (글자 사이): "))
        (setq hl (ed:TSB:hl hl 4))
        (if pt
          (progn
            (setq r (ed:TSB:cut e (trans pt 1 e) cfg))
            (cond
              ((eq r 'done) (setq done (1+ done)))
              ((eq r 'fail) (setq fail (1+ fail)) (ed:c1:say "  자르지 못했습니다 (문자를 만들 수 없음)."))
              (T (ed:c1:say "  자를 수 없는 곳입니다 (글자가 하나뿐이거나 한쪽이 공백뿐)."))))))))
  (ed:c1:report "ED_TSB" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 자르기 로드 완료 — 명령: ED_TSB")
(princ)
