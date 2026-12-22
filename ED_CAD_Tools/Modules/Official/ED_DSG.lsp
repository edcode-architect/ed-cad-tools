;;;@ID        ED_DSG
;;;@이름      치수 간격 조정
;;;@분류      Dimension
;;;@명령      ED_DSG
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 묶음 2 시험 — 2026-10-29)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.4 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.2 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.0 최초 작성 — 자동 단 정리(기본)·등간격
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 기준 치수에서 치수선 사이 간격을 맞춥니다.
;;; 사용법 : ED_DSG → 기준 치수 하나 → 맞출 치수들 → 간격(출력 mm, Enter = 그대로) → 반복 …
;;; 방식   : 자동 단 정리(기본) — 기준(바깥 전체 치수)에서 안쪽으로, 서로 겹치지 않는 치수는 같은 단,
;;;          겹치는 치수만 다음 단으로
;;;          등간격 — 기준에서 가까운 순서대로 같은 간격으로 쌓음. 간격 0 = 모두 같은 줄
;;;          방식은 처음 Enter → 설정(S)에서 바꾸며 기억함. 간격도 기억함
;;; 간격   : 출력 mm × 기준 치수의 축척 (예: 8 → 축척 40 치수면 320)
;;; 대상   : 기준과 같은 방향의 선형·정렬 치수. 다른 방향·종류·주석·잠긴 레이어는 개수 안내
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:DSG: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_DSG — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 치수 공통 (DIM2 — 묶음 1 DIM + 위치·작성 함수, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 치수 파일을 함께 고칩니다.

(defun ed:DSG:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 선형(회전)·정렬 치수인가 — 70 하위 3비트 0(회전·수평·수직) 1(정렬)
(defun ed:DSG:lin-p (e)
  (member (logand (cdr (assoc 70 (entget e))) 7) '(0 1))
)

;;; 치수 방향 각도 (0 ~ π): 회전 치수 = 그룹 50, 정렬 치수 = 원점1→원점2
;;; 원점 순서·180° 회전과 관계없이 같은 줄의 치수는 같은 각도가 됨
(defun ed:DSG:dir (d / a)
  (setq a (if (= (logand (cdr (assoc 70 d)) 7) 0)
            (cond ((cdr (assoc 50 d))) (0.0))
            (angle (cdr (assoc 13 d)) (cdr (assoc 14 d)))))
  (while (< a 0.0) (setq a (+ a pi)))
  (while (>= a (- pi 1e-9)) (setq a (- a pi)))
  a
)

;;; 점 p를 방향 a 로 잰 값(진행 방향) / 수직 방향 값
(defun ed:DSG:along (p a) (+ (* (car p) (cos a)) (* (cadr p) (sin a))))
(defun ed:DSG:across (p a) (- (* (cadr p) (cos a)) (* (car p) (sin a))))

;;; vla 속성 읽기 (실패하면 nil) / 쓰기 (성공하면 T)
(defun ed:DSG:vget (o prop / r)
  (setq r (vl-catch-all-apply 'vlax-get-property (list o prop)))
  (if (vl-catch-all-error-p r) nil r)
)
(defun ed:DSG:vput (o prop v / r)
  (setq r (vl-catch-all-apply 'vlax-put-property (list o prop v)))
  (vl-catch-all-apply 'vla-Update (list o))
  (not (vl-catch-all-error-p r))
)

;;; 문자 중심(11)이 두 보조선 사이에 있는가
(defun ed:DSG:text-in-p (e / d a t1 t2 t0)
  (setq d  (entget e)
        a  (ed:DSG:dir d)
        t1 (ed:DSG:along (cdr (assoc 13 d)) a)
        t2 (ed:DSG:along (cdr (assoc 14 d)) a)
        t0 (ed:DSG:along (cdr (assoc 11 d)) a))
  (and (>= t0 (- (min t1 t2) 1e-6)) (<= t0 (+ (max t1 t2) 1e-6)))
)

;;; 문자를 손으로 옮긴 치수인가 (70 의 128)
(defun ed:DSG:moved-p (e)
  (= 128 (logand 128 (cdr (assoc 70 (entget e)))))
)

;;; 옮긴 문자를 원래 자리로 — DIMEDIT 원래대로(H). 목록이 비면 아무것도 안 함
;;; (LT 2027 사전 확인 시험 P5에서 여러 치수 한 번에 동작 확인)
(defun ed:DSG:home (lst / ss e)
  (if lst
    (progn
      (setq ss (ssadd))
      (foreach e lst (ssadd e ss))
      (command "_.DIMEDIT" "_H" ss "")
      (if (> (getvar "CMDACTIVE") 0) (command))
      T))
)

;;; 치수 블록 안 문자(MTEXT)의 (폭 높이) — 못 찾으면 nil (사전 확인 시험 P8)
(defun ed:DSG:text-size (e / x d r)
  (setq x (tblobjname "BLOCK" (cdr (assoc 2 (entget e)))))
  (while (and x
              (setq x (entnext x))
              (/= (cdr (assoc 0 (setq d (entget x)))) "ENDBLK"))
    (if (and (null r) (= (cdr (assoc 0 d)) "MTEXT") (cdr (assoc 42 d)))
      (setq r (list (cdr (assoc 42 d)) (cdr (assoc 40 d))))))
  r
)

;;; 건수 더하기: (처리 잠김 실패 해당없음 종류제외 주석)
(defun ed:DSG:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0 0))
          ((eq r 'none) '(0 0 0 1 0 0))
          ((eq r 'anno) '(0 0 0 0 0 1))
          (T '(0 0 0 0 1 0))))
)

;;; 결과 한 줄: 처리 이름, 해당없음 이름
(defun ed:DSG:msg (cnt done-label none-label)
  (strcat "  → " done-label " " (itoa (car cnt))
          (if (> (nth 3 cnt) 0) (strcat ", " none-label " " (itoa (nth 3 cnt))) "")
          (if (> (nth 4 cnt) 0) (strcat ", 선형·정렬 아님 " (itoa (nth 4 cnt))) "")
          (if (> (nth 5 cnt) 0) (strcat ", 주석 치수 " (itoa (nth 5 cnt))) "")
          (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
          (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) ""))
)

;;; 주석(Annotative) 치수인가 — 사무소 미사용, 위치·작성 기능은 건너뜀
(defun ed:DSG:anno-p (e / xd)
  (setq xd (cdr (assoc 360 (entget e))))
  (or (and (assoc -3 (entget e '("AcadAnnotative"))) T)
      (and xd (dictsearch xd "AcDbContextDataManager") T))
)

;;; 위치·작성 기능 대상 판별: nil = 대상 / 'skip 잠김 / 'kind 선형·정렬 아님 / 'anno 주석
(defun ed:DSG:check (e)
  (cond ((ed:c1:locked-p e) 'skip)
        ((not (ed:DSG:lin-p e)) 'kind)
        ((ed:DSG:anno-p e) 'anno))
)

;;; 선택 집합 → (대상 목록 . 건수)
(defun ed:DSG:valid (ss / i e r lst cnt)
  (setq i 0 cnt (list 0 0 0 0 0 0))
  (repeat (sslength ss)
    (setq e (ssname ss i) r (ed:DSG:check e))
    (if r (setq cnt (ed:DSG:count cnt r)) (setq lst (cons e lst)))
    (setq i (1+ i)))
  (cons (reverse lst) cnt)
)

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:DSG:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 치수 객체의 축척 (ScaleFactor — 사전 확인 시험: 도면 DIMSCALE과 다를 수 있음)
(defun ed:DSG:scale (e / s)
  (setq s (ed:DSG:vget (ed:DSG:obj e) 'ScaleFactor))
  (if (and (numberp s) (> s 0.0)) s 1.0)
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:DSG:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 방향 a 에서 진행값 s, 수직값 c 인 점
(defun ed:DSG:pt (s c a)
  (list (- (* s (cos a)) (* c (sin a))) (+ (* s (sin a)) (* c (cos a))) 0.0)
)

;;; 각도 열쇠 (같은 방향 묶기)
(defun ed:DSG:akey (a) (fix (+ 0.5 (* a 100000.0))))

;;; 치수선이 원점 쪽보다 수직값이 크면 +1, 작으면 -1 (바깥 방향)
(defun ed:DSG:side (d a / c10 c13 c14)
  (setq c10 (ed:DSG:across (cdr (assoc 10 d)) a)
        c13 (ed:DSG:across (cdr (assoc 13 d)) a)
        c14 (ed:DSG:across (cdr (assoc 14 d)) a))
  (if (>= c10 (/ (+ c13 c14) 2.0)) 1.0 -1.0)
)

;;; 정의점 바꾸기 — pairs = ((13 . 점) (14 . 점) (10 . 점)) 를 한 번에 entmod
;;; (사전 확인 시험 P1: 원점 entmod 후 치수 모양 다시 그려짐)
(defun ed:DSG:setpts (e pairs / d p)
  (setq d (entget e))
  (foreach p pairs (setq d (subst (cons (car p) (cdr p)) (assoc (car p) d) d)))
  (if (entmod d) (progn (entupd e) T))
)

;;; 연관 치수만 골라 연관을 풂 (DIMDISASSOCIATE) → 푼 개수
;;; 사전 확인 시험 P2: 연관을 두면 고친 원점이 선을 움직일 때 되돌아감
(defun ed:DSG:unassoc (lst / ss n xd e)
  (setq ss (ssadd) n 0)
  (foreach e lst
    (setq xd (cdr (assoc 360 (entget e))))
    (if (and xd (dictsearch xd "ACAD_DIMASSOC"))
      (progn (ssadd e ss) (setq n (1+ n)))))
  (if (> n 0)
    (progn
      (command "_.DIMDISASSOCIATE" ss "")
      (if (> (getvar "CMDACTIVE") 0) (command))))
  n
)

;;; 치수 복사 (스타일·레이어·객체별 재지정 그대로) → 새 객체 또는 nil
(defun ed:DSG:copy (e / r)
  (setq r (vl-catch-all-apply 'vla-Copy (list (ed:DSG:obj e))))
  (if (vl-catch-all-error-p r) nil (vlax-vla-object->ename r))
)

;;; 문자 재지정 규칙 (그룹 3 공통): "<>" 가 들어 있으면 유지, 숫자 등 강제 입력은 지움
(defun ed:DSG:ovr-fix (e / s)
  (setq s (cdr (assoc 1 (entget e))))
  (if (and s (/= s "") (not (vl-string-search "<>" s)))
    (ed:DSG:vput (ed:DSG:obj e) 'TextOverride ""))
)

;;; 새로 만든 치수 마무리: 껍데기 연관 제거(사전 시험 P3) · 재지정 규칙 · 옮긴 문자 원위치
(defun ed:DSG:finish (news / e)
  (ed:DSG:unassoc news)
  (foreach e news (ed:DSG:ovr-fix e))
  (ed:DSG:home (vl-remove-if-not 'ed:DSG:moved-p news))
)

;;; 같은 방향끼리 묶음 (고른 순서 유지) → ((e e …) (e …))
(defun ed:DSG:groups (lst / out k g e)
  (foreach e lst
    (setq k (ed:DSG:akey (ed:DSG:dir (entget e))))
    (if (setq g (assoc k out))
      (setq out (subst (append g (list e)) g out))
      (setq out (cons (list k e) out))))
  (mapcar 'cdr (reverse out))
)

;;; 출력 mm 묻기 — Enter = 지금 값 그대로 (문자열로 돌려줌)
(defun ed:DSG:ask-mm (msg cur / v)
  (initget 4)
  (setq v (getdist (strcat "\n" msg " <" cur ">: ")))
  (if v (vl-princ-to-string v) cur)
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:DSG:wcs (p) (if p (trans p 1 0)))

;;; 단일 선택에서 클릭한 점 (창 선택이면 nil)
(defun ed:DSG:pickpt (ss / info)
  (setq info (car (ssnamex ss 0)))
  (if (and info (= (car info) 1) (listp (nth 3 info))) (cadr (nth 3 info)))
)
;;; ---------- 치수 공통 끝 ----------

;;; 기본 설정 — 기억함
;;;  mode : tier = 자동 단 정리(기준에서 안쪽으로, 겹치는 치수만 다음 단) / equal = 등간격
;;;  gap  : 치수선 사이 간격, 출력 mm (× 기준 치수 축척)
(setq ed:DSG:*defaults* '(("mode" . "tier") ("gap" . "8")))

;;; 선택 필터: 치수
(setq ed:DSG:*filter* '((0 . "DIMENSION")))
(setq ed:DSG:*hl* nil)

;;; 겹침 판단 여유 (도면 단위) — 끝이 맞닿은 치수는 같은 단
(setq ed:DSG:*tol* 0.01)

;;; ---------- 설정 ----------
(defun ed:DSG:load () (ed:c1:cfg-load "ED_DSG" ed:DSG:*defaults*))

(defun ed:DSG:mode-name (cfg)
  (if (= (ed:c1:cfg-get cfg "mode") "equal") "등간격" "자동 단 정리")
)

(defun ed:DSG:label (cfg)
  (strcat (ed:DSG:mode-name cfg) ", 간격 " (ed:c1:cfg-get cfg "gap") "mm")
)

(defun ed:DSG:settings (cfg / v)
  (initget "T E")
  (setq v (getkword (strcat "\n방식 [자동 단 정리(T)/등간격(E)] <" (ed:DSG:mode-name cfg) ">: ")))
  (if v (setq cfg (ed:c1:cfg-set cfg "mode" (if (= v "E") "equal" "tier"))))
  (ed:c1:cfg-save "ED_DSG" cfg)
  (ed:c1:say (strcat "  " (ed:DSG:label cfg)))
  cfg
)

;;; ---------- 계산 ----------
;;; 치수 → (e 치수선수직값 시작 끝)
(defun ed:DSG:rec (e a / d s1 s2)
  (setq d (entget e)
        s1 (ed:DSG:along (cdr (assoc 13 d)) a)
        s2 (ed:DSG:along (cdr (assoc 14 d)) a))
  (list e (ed:DSG:across (cdr (assoc 10 d)) a) (min s1 s2) (max s1 s2))
)

(defun ed:DSG:ovl (p q)
  (and (< (car p) (- (cadr q) ed:DSG:*tol*)) (> (cadr p) (+ (car q) ed:DSG:*tol*)))
)

;;; 구간 iv 가 들어갈 첫 단 번호 (모두 겹치면 새 단 = 단 개수)
(defun ed:DSG:tier-of (iv tiers / k found)
  (setq k 0 found nil)
  (while (and (not found) (< k (length tiers)))
    (if (vl-some '(lambda (q) (ed:DSG:ovl iv q)) (nth k tiers))
      (setq k (1+ k))
      (setq found T)))
  k
)

(defun ed:DSG:put (lst k v / i out x)
  (setq i 0)
  (foreach x lst (setq out (cons (if (= i k) v x) out) i (1+ i)))
  (reverse out)
)

(defun ed:DSG:move (r c a / d)
  (setq d (entget (car r)))
  (if (ed:DSG:setpts (car r) (list (cons 10 (ed:DSG:pt (ed:DSG:along (cdr (assoc 10 d)) a) c a))))
    'done 'fail)
)

;;; 결과 목록: (처리 잠김 실패 방향다름 종류 주석 단수)
(defun ed:DSG:apply (base lst cfg / d0 a0 c0 out g recs pos neg tiers k r cnt ntier e)
  (setq d0 (entget base) a0 (ed:DSG:dir d0)
        c0 (ed:DSG:across (cdr (assoc 10 d0)) a0)
        out (ed:DSG:side d0 a0)
        g (* (ed:DSG:num cfg "gap" 8.0) (ed:DSG:scale base))
        cnt (list 0 0 0 0 0 0) ntier 0)
  ;; 기준과 같은 방향만
  (foreach e lst
    (if (= (ed:DSG:akey (ed:DSG:dir (entget e))) (ed:DSG:akey a0))
      (setq recs (cons (ed:DSG:rec e a0) recs))
      (setq cnt (ed:DSG:count cnt 'none))))
  (if (= (ed:c1:cfg-get cfg "mode") "equal")
    (progn
      ;; 등간격: 기준보다 바깥 / 안쪽으로 나눠, 기준에서 가까운 순서대로 간격 g 씩
      (foreach r recs
        (if (> (* out (- (cadr r) c0)) 1e-6) (setq pos (cons r pos)) (setq neg (cons r neg))))
      (setq pos (vl-sort pos '(lambda (p q) (< (abs (- (cadr p) c0)) (abs (- (cadr q) c0)))))
            neg (vl-sort neg '(lambda (p q) (< (abs (- (cadr p) c0)) (abs (- (cadr q) c0))))))
      (setq k 1)
      (foreach r pos (setq cnt (ed:DSG:count cnt (ed:DSG:move r (+ c0 (* out k g)) a0)) k (1+ k)))
      (setq k 1)
      (foreach r neg (setq cnt (ed:DSG:count cnt (ed:DSG:move r (- c0 (* out k g)) a0)) k (1+ k))))
    (progn
      ;; 자동 단 정리: 시작 위치 순서로, 겹치지 않는 가장 바깥 단에 넣고
      ;; 단 k 는 기준에서 안쪽(원점 쪽)으로 g × (k+1)
      (foreach r (vl-sort recs '(lambda (p q) (< (caddr p) (caddr q))))
        (setq k (ed:DSG:tier-of (cddr r) tiers))
        (setq tiers (if (< k (length tiers))
                      (ed:DSG:put tiers k (cons (cddr r) (nth k tiers)))
                      (append tiers (list (list (cddr r))))))
        (setq cnt (ed:DSG:count cnt (ed:DSG:move r (- c0 (* out (1+ k) g)) a0))))
      (setq ntier (length tiers))))
  (append cnt (list ntier))
)

;;; ---------- 명령 ----------
(defun c:ED_DSG (/ *error* st cfg run ss base r lst cnt tot kw v)
  (defun *error* (msg)
    (ed:DSG:hl ed:DSG:*hl* nil)
    (setq ed:DSG:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_DSG] 오류: " msg)))
    (princ))
  (setq cfg (ed:DSG:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0 0 0 0) run T)
  (ed:c1:say (strcat "[ED_DSG] 치수 간격 조정 — " (ed:DSG:label cfg)))
  (while run
    (ed:c1:say (strcat "[ED_DSG] 기준 치수 하나 선택 (" (ed:DSG:mode-name cfg)
                       (if (= (ed:c1:cfg-get cfg "mode") "equal") "" ": 기준 = 바깥 전체 치수")
                       ", 빈 Enter = " (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
    (setq ss (ssget "_:S" ed:DSG:*filter*))
    (cond
      (ss
        (setq base (ssname ss 0))
        (cond
          ((setq r (ed:DSG:check base))
            (ed:c1:say (strcat "  기준으로 쓸 수 없는 치수입니다 ("
                               (cond ((eq r 'skip) "잠긴 레이어") ((eq r 'anno) "주석 치수") (T "선형·정렬 아님")) ")")))
          (T
            (ed:DSG:hl (list base) T)
            (setq ed:DSG:*hl* (list base))
            (ed:c1:say "[ED_DSG] 간격을 맞출 치수들 선택")
            (setq ss (ssget ed:DSG:*filter*))
            (if ss
              (progn
                (ssdel base ss)
                (setq r (ed:DSG:valid ss) lst (car r) cnt (cdr r))
                (setq v (ed:DSG:ask-mm "치수선 사이 간격 (출력 mm, 0 = 같은 줄)" (ed:c1:cfg-get cfg "gap")))
                (if (/= v (ed:c1:cfg-get cfg "gap"))
                  (progn (setq cfg (ed:c1:cfg-set cfg "gap" v)) (ed:c1:cfg-save "ED_DSG" cfg)))
                (ed:DSG:hl (list base) nil)
                (setq ed:DSG:*hl* nil)
                (setq cnt (append cnt (list 0)))
                (if lst (setq cnt (mapcar '+ cnt (ed:DSG:apply base lst cfg))))
                (setq tot (mapcar '+ tot cnt))
                (ed:c1:say (strcat (ed:DSG:msg cnt "간격 맞춤" "방향 다름")
                                   (if (> (nth 6 cnt) 0) (strcat ", " (itoa (nth 6 cnt)) "단") ""))))
              (progn (ed:DSG:hl (list base) nil) (setq ed:DSG:*hl* nil))))))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:DSG:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_DSG" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 치수 간격 조정 로드 완료 — 명령: ED_DSG")
(princ)
