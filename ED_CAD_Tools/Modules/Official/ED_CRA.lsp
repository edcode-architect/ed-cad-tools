;;;@ID        ED_CRA
;;;@이름      십자선 객체 방향 맞춤
;;;@분류      Utility
;;;@명령      ED_CRA
;;;@유형      A
;;;@버전      0.1.7
;;;@기준버전  0.1.6
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-19)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 블록 안 객체 방향 - GstarCAD 의 nentsel 변환 행렬은 회전 부분의 행·열이 AutoCAD 와 바뀌어 있어 회전한 블록 안 객체의 방향이 반대로 나왔음 → GstarCAD 일 때만 행렬을 AutoCAD 꼴로 바로잡음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-19, 동작 같음) / 0.1.0 최초 작성 - 기울어진 객체를 선택하면 십자선(SNAPANG)만 그 방향으로 돌림, UCS·좌표는 그대로, 원래대로(R) = 0도 (관리자 2026-11-19)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 기울어진 객체를 선택하면 십자선만 그 객체 방향으로 돌립니다.
;;; UCS(좌표계)는 바꾸지 않으므로 좌표·문자 방향·치수는 그대로입니다.
;;; (십자선과 함께 직교(F8)·스냅·그리드 방향도 같이 돕니다 — CAD 의 SNAPANG)
;;; 사용법 : ED_CRA → 객체 선택 (한 번 선택하면 끝)
;;;   선·폴리선·호·원·스플라인 : 선택한 곳의 방향
;;;   문자·여러 줄 문자·속성   : 문자 방향
;;;   블록·치수 안의 선·문자   : 그 선·문자의 방향 (블록 회전·축척 반영)
;;;   원래대로(R) : 십자선을 0도로 되돌림
;;;   빈 Enter    : 그대로 끝
;;; 되돌리기: U 한 번으로 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CRA: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CRA — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (고정값)
(setq ed:CRA:*tol* 1e-9)     ; 0도·180도로 볼 각도 차이(라디안), 방향 벡터 길이 0 판정

;;; 벡터 계산
(defun ed:CRA:p3 (p) (list (car p) (cadr p) (if (caddr p) (caddr p) 0.0)))
(defun ed:CRA:vs (v s) (mapcar '(lambda (x) (* x s)) v))
(defun ed:CRA:v+ (a b) (mapcar '+ a b))

;;; 블록 좌표의 방향 → 도면 좌표의 방향
;;;  m = nentsel 행렬 (행 1~3 = 블록의 X·Y·Z 축, 행 4 = 삽입 원점)
(defun ed:CRA:mvec (m v)
  (ed:CRA:v+ (ed:CRA:v+ (ed:CRA:vs (car m) (car v)) (ed:CRA:vs (cadr m) (cadr v)))
             (ed:CRA:vs (caddr m) (caddr v)))
)

;;; 세 행 a b c 의 행렬식
(defun ed:CRA:det (a b c)
  (- (+ (* (car a) (cadr b) (caddr c)) (* (cadr a) (caddr b) (car c)) (* (caddr a) (car b) (cadr c)))
     (+ (* (caddr a) (cadr b) (car c)) (* (cadr a) (car b) (caddr c)) (* (car a) (caddr b) (cadr c))))
)

;;; 도면 좌표의 점 → 블록 좌표의 점 (행렬을 거꾸로 풀기). 풀 수 없으면 nil
(defun ed:CRA:mpt-inv (m p / d0 d)
  (setq d0 (ed:CRA:det (car m) (cadr m) (caddr m)))
  (if (> (abs d0) ed:CRA:*tol*)
    (progn
      (setq d (mapcar '- p (nth 3 m)))
      (list (/ (ed:CRA:det d (cadr m) (caddr m)) d0)
            (/ (ed:CRA:det (car m) d (caddr m)) d0)
            (/ (ed:CRA:det (car m) (cadr m) d) d0))))
)

;;; 객체 자기 좌표에서의 방향 벡터. 방향을 알 수 없으면 nil
;;;  p = 선택한 점 (객체 자기 좌표)
(defun ed:CRA:edir (e p / ed tp a v q par)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  ;; 옛 폴리선은 꼭짓점(VERTEX)이 집히므로 폴리선 본체로
  (if (= tp "VERTEX")
    (setq e (cdr (assoc 330 ed)) ed (entget e) tp (cdr (assoc 0 ed))))
  (cond
    ;; 여러 줄 문자: 11 = 글자 방향 (도면 좌표)
    ((and (= tp "MTEXT") (setq v (cdr (assoc 11 ed)))
          (> (distance '(0.0 0.0 0.0) (ed:CRA:p3 v)) ed:CRA:*tol*))
      (ed:CRA:p3 v))
    ;; 문자·속성·블록·여러 줄 문자(11 없음): 50 = 회전 각도 (객체 OCS)
    ((wcmatch tp "TEXT,ATTRIB,ATTDEF,INSERT,MTEXT,SHAPE")
      (setq a (cdr (assoc 50 ed)))
      (if (null a) (setq a 0.0))
      (trans (list (cos a) (sin a) 0.0) e 0 T))
    ;; 선·폴리선·호·원·스플라인·타원 등: 선택한 곳의 접선
    (T
      (setq q (vl-catch-all-apply 'vlax-curve-getClosestPointTo (list e p)))
      (if (and q (not (vl-catch-all-error-p q)))
        (setq par (vl-catch-all-apply 'vlax-curve-getParamAtPoint (list e q))))
      (if (and par (not (vl-catch-all-error-p par)))
        (setq v (vl-catch-all-apply 'vlax-curve-getFirstDeriv (list e par))))
      (if (and v (not (vl-catch-all-error-p v))
               (> (distance '(0.0 0.0 0.0) (ed:CRA:p3 v)) ed:CRA:*tol*))
        (ed:CRA:p3 v))))
)

;;; 각도를 0 ~ 180도 미만으로 (십자선은 180도 돌려도 같음)
(defun ed:CRA:norm (a)
  (setq a (rem a pi))
  (if (< a 0.0) (setq a (+ a pi)))
  (if (or (< a ed:CRA:*tol*) (> a (- pi ed:CRA:*tol*))) 0.0 a)
)

;;; nentsel 결과 → 지금 UCS 기준 십자선 각도(라디안). 알 수 없으면 nil
;;; nentsel 결과의 변환 행렬을 AutoCAD 꼴(X축 Y축 Z축 원점)로 (2026-12-10)
;;;  GstarCAD 는 회전 3x3 의 행·열이 바뀌어 나옴 (원점 행은 같음) → GstarCAD 일 때만 바꿈, 그 밖 CAD 는 그대로 돌려줌
(defun ed:CRA:nent-fix (s / m)
  (if (and (= (type s) 'LIST) (setq m (caddr s)) (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
    (append (list (car s) (cadr s)
                  (list (mapcar 'car (list (car m) (cadr m) (caddr m)))
                        (mapcar 'cadr (list (car m) (cadr m) (caddr m)))
                        (mapcar 'caddr (list (car m) (cadr m) (caddr m)))
                        (cadddr m)))
            (cdddr s))
    s)
)

(defun ed:CRA:pick-angle (sel / e pw m pb v)
  (setq sel (ed:CRA:nent-fix sel))
  (setq e (car sel)
        pw (trans (ed:CRA:p3 (cadr sel)) 1 0)          ; 선택한 점 (도면 좌표)
        m (if (= (length sel) 4) (caddr sel)))         ; 블록 안 객체면 행렬
  (setq pb (if m (ed:CRA:mpt-inv m pw) pw))
  (if pb (setq v (ed:CRA:edir e pb)))
  (if (and v m) (setq v (ed:CRA:mvec m v)))
  (if v (setq v (trans v 0 1 T)))                       ; 지금 UCS 기준 방향
  (if (and v (> (distance '(0.0 0.0) (list (car v) (cadr v))) ed:CRA:*tol*))
    (ed:CRA:norm (atan (cadr v) (car v))))
)

;;; 라디안 → "30.5°" (끝의 0 은 뺌)
(defun ed:CRA:deg (a / s)
  (setq s (rtos (* 180.0 (/ a pi)) 2 2))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (strcat s "°")
)

;;; ==========================================================================
;;; [기능별 처리부] — CRA: 십자선 객체 방향 맞춤
;;; ==========================================================================

;;; 명령 (한 번 선택하면 끝)
;;;  SNAPANG 은 결과로 남겨야 하므로 ed:c1:begin 목록에 넣지 않음 (끝날 때 되돌리지 않게)
(defun c:ED_CRA (/ *error* st run p a)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CRA] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq run T)
  (while run
    (setvar "ERRNO" 0)
    (initget "R")
    (setq p (nentsel (strcat "\n현재 십자선 " (ed:CRA:deg (getvar "SNAPANG"))
                             " — 십자선을 맞출 객체 선택 또는 [원래대로(R)] <끝>: ")))
    (cond
      ((= p "R") (setq a 0.0 run nil))
      ((= (type p) 'LIST)
        (if (setq a (ed:CRA:pick-angle p))
          (setq run nil)
          (ed:c1:say "[ED_CRA] 방향을 알 수 없는 객체입니다. 선·폴리선·호·문자 등을 선택하세요.")))
      ;; ERRNO 7 = 빈 곳을 찍음 → 다시 선택
      ((= (getvar "ERRNO") 7) (ed:c1:say "[ED_CRA] 선택된 객체가 없습니다. 다시 선택하세요."))
      (T (setq run nil))))
  (if a
    (progn
      (setvar "SNAPANG" a)
      (ed:c1:say (strcat "[ED_CRA] 십자선 " (ed:CRA:deg a)
                         (if (= a 0.0) " (원래대로)" " (원래대로: ED_CRA → R)")))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 십자선 객체 방향 맞춤 로드 완료 — 명령: ED_CRA")
(princ)
