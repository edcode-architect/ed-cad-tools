;;;@ID        ED_RR
;;;@이름      객체 참조 회전
;;;@분류      Modify
;;;@명령      ED_RR
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-11)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 블록 안 객체 방향 - GstarCAD 의 nentsel 변환 행렬은 회전 부분의 행·열이 AutoCAD 와 바뀌어 있어 회전한 블록 안 객체의 방향이 반대로 나왔음 → GstarCAD 일 때만 행렬을 AutoCAD 꼴로 바로잡음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 어떤 객체든 객체 두 점 → 참조할 각도 두 점으로 회전 - 블록·문자 하나의 자체 각도(설정 A)는 기본 끔(설정에는 남김, 기억 키 self → self2), 안내 문구 다시 씀 (관리자 2026-11-11) / 0.1.2 안내 문구만 바꿈 - 기준점·두 번째 점 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 돌릴 객체의 기준 방향을, 다른 두 점 또는 다른 객체의 방향에 맞춰 회전합니다.
;;; 사용법 : ED_RR → 객체 선택 → 객체의 첫 점(회전 중심) → 객체의 두 번째 점(지금 방향)
;;;          → 참조할 각도의 첫 점(또는 E 객체 선택, Enter 객체 첫 점) → 참조할 각도의 두 번째 점
;;;          어떤 객체든 같은 순서. 설정 A 를 켜면 블록·문자 하나는 그 삽입점·자체 각도를 씀 (기본 끔)
;;; 참조 객체: 선·폴리선 구간·호·문자·블록·치수 (블록 안 객체도). 선은 그린 방향 때문에 180° 거꾸로
;;;          도는 일이 없도록, 지금 각도에 더 가까운 방향을 고름
;;; 기억   : 자체 각도 사용, 회전 뒤 이동
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:RR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_RR — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   self2 : 1 = 블록·문자 하나만 고르면 그 객체의 삽입점·자체 각도를 기준으로 / 0 = 늘 두 점 지정 (기본)
;;;           0.1.3 에서 기본을 끔으로 바꾸며 키 이름을 self → self2 로 (전에 기억된 켬이 남지 않게)
;;;   move  : 1 = 회전 뒤 이동 / 0 = 안 함
(setq ed:RR:*defaults* '(("self2" . "0") ("move" . "0")))
(setq ed:RR:*hl* nil)

(defun ed:RR:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:RR:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))
(defun ed:RR:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:RR:onoff (cfg key) (if (ed:RR:yes-p cfg key) "켬" "끔"))
(defun ed:RR:wcs (p) (if p (trans p 1 0)))
(defun ed:RR:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 각도를 0 ~ 2π 로
(defun ed:RR:norm (a)
  (while (< a 0.0) (setq a (+ a (* 2.0 pi))))
  (while (>= a (* 2.0 pi)) (setq a (- a (* 2.0 pi))))
  a
)
;;; 두 각도의 차이 (0 ~ π)
(defun ed:RR:adiff (a b / d)
  (setq d (ed:RR:norm (- a b)))
  (if (> d pi) (- (* 2.0 pi) d) d)
)

;;; 블록·문자 하나: (삽입점 각도) / nil
(defun ed:RR:self-ref (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "INSERT") (list (cdr (assoc 10 ed)) (cond ((cdr (assoc 50 ed))) (0.0))))
    ((= tp "MTEXT")
      (list (cdr (assoc 10 ed))
            (if (assoc 11 ed) (angle '(0.0 0.0 0.0) (cdr (assoc 11 ed))) (cond ((cdr (assoc 50 ed))) (0.0)))))
    ((wcmatch tp "TEXT,ATTRIB")
      (list (if (and (assoc 11 ed) (or (/= 0 (cdr (assoc 72 ed))) (/= 0 (cdr (assoc 73 ed)))))
              (cdr (assoc 11 ed)) (cdr (assoc 10 ed)))
            (cond ((cdr (assoc 50 ed))) (0.0)))))
)

;;; 블록 안 객체를 고른 경우 월드 좌표 점 p 를 블록 정의 좌표로 (nentsel 변환 행렬 m)
;;;  m = (X축 Y축 Z축 원점). 회전·같은 비율 축척만 있는 블록 기준
(defun ed:RR:local (p m / o x y v)
  (if (null m)
    p
    (progn
      (setq x (car m) y (cadr m) o (cadddr m)
            v (mapcar '- p o))
      (list (/ (+ (* (car v) (car x)) (* (cadr v) (cadr x))) (+ (* (car x) (car x)) (* (cadr x) (cadr x))))
            (/ (+ (* (car v) (car y)) (* (cadr v) (cadr y))) (+ (* (car y) (car y)) (* (cadr y) (cadr y))))
            0.0)))
)

;;; nentsel 결과의 변환 행렬을 AutoCAD 꼴(X축 Y축 Z축 원점)로 (2026-12-10)
;;;  GstarCAD 는 회전 3x3 의 행·열이 바뀌어 나옴 (원점 행은 같음) → GstarCAD 일 때만 바꿈, 그 밖 CAD 는 그대로 돌려줌
(defun ed:RR:nent-fix (s / m)
  (if (and (= (type s) 'LIST) (setq m (caddr s)) (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
    (append (list (car s) (cadr s)
                  (list (mapcar 'car (list (car m) (cadr m) (caddr m)))
                        (mapcar 'cadr (list (car m) (cadr m) (caddr m)))
                        (mapcar 'caddr (list (car m) (cadr m) (caddr m)))
                        (cadddr m)))
            (cdddr s))
    s)
)

;;; 참조 객체를 골라 그 방향 각도 → 각도 / nil
;;;  선·폴리선 구간·문자·블록·치수선. 선은 그린 방향에 따라 180° 다를 수 있으므로
;;;  돌릴 객체의 지금 각도 a1 에 더 가까운 쪽(a 또는 a+π)을 고름
(defun ed:RR:pick-angle (a1 / s e ed tp pt prm d a)
  (setq s (ed:RR:nent-fix (nentsel "\n참조 객체 선택 (선·폴리선·문자·블록·치수, 블록 안 객체도 됨): ")))
  (if s
    (progn
      (setq e (car s) ed (entget e) tp (cdr (assoc 0 ed)))
      (cond
        ((= tp "LINE") (setq a (angle (cdr (assoc 10 ed)) (cdr (assoc 11 ed)))))
        ((wcmatch tp "LWPOLYLINE,POLYLINE,ARC,SPLINE,ELLIPSE,CIRCLE")
          (setq pt (ed:RR:local (trans (cadr s) 1 0) (caddr s))
                pt (vlax-curve-getClosestPointTo e pt)
                prm (vlax-curve-getParamAtPoint e pt)
                d (vlax-curve-getFirstDeriv e prm)
                a (angle '(0.0 0.0 0.0) d)))
        ((wcmatch tp "TEXT,ATTRIB,INSERT,MTEXT") (setq a (cadr (ed:RR:self-ref e))))
        ((= tp "DIMENSION")
          (setq a (if (= (logand (cdr (assoc 70 ed)) 7) 0)
                    (cond ((cdr (assoc 50 ed))) (0.0))
                    (angle (cdr (assoc 13 ed)) (cdr (assoc 14 ed)))))))
      ;; 블록 안 객체면 블록의 회전을 더함 (nentsel 의 변환 행렬)
      (if (and a (caddr s))
        (setq a (+ a (angle '(0.0 0.0 0.0) (car (caddr s))))))
      (if (null a) (ed:c1:say "[ED_RR] 방향을 읽을 수 없는 객체입니다."))
      (if a
        (if (< (ed:RR:adiff (+ a pi) a1) (ed:RR:adiff a a1)) (ed:RR:norm (+ a pi)) (ed:RR:norm a)))))
)

;;; 객체 목록을 base 를 중심으로 da 만큼 회전 → (성공 실패)
(defun ed:RR:rotate (lst base da / n f o e)
  (setq n 0 f 0)
  (foreach e lst
    (if (and (setq o (ed:RR:obj e))
             (ed:RR:try 'vla-Rotate (list o (vlax-3d-point base) da)))
      (setq n (1+ n)) (setq f (1+ f))))
  (list n f)
)

(defun ed:RR:move (lst from to / o e)
  (foreach e lst
    (if (setq o (ed:RR:obj e))
      (ed:RR:try 'vla-Move (list o (vlax-3d-point from) (vlax-3d-point to)))))
)

;;; 설정 메뉴
(defun ed:RR:settings (cfg / run kw)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_RR 설정] 블록·문자 하나는 자체 각도: " (ed:RR:onoff cfg "self2")
                       " / 회전 뒤 이동: " (ed:RR:onoff cfg "move")))
    (initget "A M X")
    (setq kw (getkword "\n바꿀 항목 [자체 각도(A)/회전 뒤 이동(M)/돌아가기(X)] <돌아가기>: "))
    (cond ((= kw "A") (setq cfg (ed:c1:cfg-set cfg "self2" (if (ed:RR:yes-p cfg "self2") "0" "1"))))
          ((= kw "M") (setq cfg (ed:c1:cfg-set cfg "move" (if (ed:RR:yes-p cfg "move") "0" "1"))))
          (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_RR" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_RR (/ *error* st cfg run ss r lst skip base p2 a1 a2 r1 r2 kw sr res done fail to worked i e)
  (defun *error* (msg)
    (ed:RR:hl ed:RR:*hl* nil)
    (setq ed:RR:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_RR] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_RR" ed:RR:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T worked nil)
  (ed:c1:say "[ED_RR] 객체 참조 회전 — 객체의 두 점 방향을 참조할 각도의 두 점(또는 객체) 방향에 맞춰 회전")
  (while run
    (ed:c1:say (strcat "[ED_RR] 블록·문자 하나는 자체 각도 " (ed:RR:onoff cfg "self2")
                       " · 회전 뒤 이동 " (ed:RR:onoff cfg "move")
                       " — 회전할 객체 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget))
    (if ss
      (progn
        (setq lst nil i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (if (ed:c1:locked-p e) (setq skip (1+ skip)) (setq lst (cons e lst))))
        (setq base nil a1 nil)
        (if lst
          (progn
            (ed:RR:hl lst T)
            (setq ed:RR:*hl* lst)
            ;; 2) 돌릴 객체의 두 점 (첫 점 = 회전 중심, 두 번째 점 = 지금 방향) — 어떤 객체든 같음
            ;;    설정 A(자체 각도)를 켠 경우에만 블록·문자 하나는 삽입점·자체 각도를 씀
            (if (and (= (length lst) 1) (ed:RR:yes-p cfg "self2")
                     (setq sr (ed:RR:self-ref (car lst))))
              (setq base (car sr) a1 (cadr sr))
              (if (setq base (ed:RR:wcs (getpoint "\n객체의 첫 점 지정 (회전 중심): ")))
                (if (setq p2 (ed:RR:wcs (getpoint (trans base 0 1) "\n객체의 두 번째 점 지정 (지금 방향): ")))
                  (setq a1 (angle base p2)))))
            ;; 3) 참조 방향
            (if a1
              (progn
                (initget "E P")
                (setq r1 (getpoint "\n참조할 각도의 첫 점 지정 또는 [객체 선택(E)/객체 첫 점 사용(P)] <객체 첫 점 사용>: "))
                (cond
                  ((= r1 "E") (setq a2 (ed:RR:pick-angle a1) r1 nil))
                  (T
                    (setq r1 (if (listp r1) (if r1 (ed:RR:wcs r1)) nil))
                    (if (null r1) (setq r1 base))
                    (if (setq r2 (ed:RR:wcs (getpoint (trans r1 0 1) "\n참조할 각도의 두 번째 점 지정: ")))
                      (setq a2 (angle r1 r2))
                      (setq a2 nil))))))
            (ed:RR:hl lst nil)
            (setq ed:RR:*hl* nil)
            ;; 4) 회전 (+ 이동)
            (if (and a1 a2)
              (progn
                (setq res (ed:RR:rotate lst base (- a2 a1))
                      done (+ done (car res)) fail (+ fail (cadr res)) worked T)
                (if (ed:RR:yes-p cfg "move")
                  (progn
                    (setq to (if (and r1 (not (equal r1 base 1e-9))) r1
                               (ed:RR:wcs (getpoint (trans base 0 1) "\n옮길 위치 지정 (Enter = 이동 안 함): "))))
                    (if to (ed:RR:move lst base to))))
                (ed:c1:say (strcat "  → " (rtos (* 180.0 (/ (ed:RR:norm (- a2 a1)) pi)) 2 2)
                                   "° 회전, 객체 " (itoa (car res)))))
              (ed:c1:say "  → 취소 (이번 선택은 그대로)")))))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:RR:settings cfg)) (setq run nil))))))
  (if worked (ed:c1:report "ED_RR" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 객체 참조 회전 로드 완료 — 명령: ED_RR")
(princ)
