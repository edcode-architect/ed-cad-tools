;;;@ID        ED_DSS
;;;@이름      치수 스타일 가져오기
;;;@분류      Dimension
;;;@명령      ED_DSS
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-29)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 기능 이름만 바꿈 - '현재 치수 스타일로 설정' → '치수 스타일 가져오기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 스타일 + 객체별 재지정까지 현재로
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 치수의 치수 스타일을 현재 치수 스타일로 만들고, 그 치수의 객체별 재지정(축척·문자 높이·화살표 등)도
;;; 현재 재지정으로 가져옵니다. 그 뒤 그리는 치수가 고른 치수와 같은 모양이 됩니다.
;;; 사용법 : ED_DSS → 치수 하나 선택 (미리 골라 두어도 됨) → 끝
;;; 대상   : 모든 종류의 치수
;;; 되돌리기: U 한 번
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:DSS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_DSS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 치수 공통 (DIM2 — 묶음 1 DIM + 위치·작성 함수, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 치수 파일을 함께 고칩니다.

(defun ed:DSS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 선형(회전)·정렬 치수인가 — 70 하위 3비트 0(회전·수평·수직) 1(정렬)
(defun ed:DSS:lin-p (e)
  (member (logand (cdr (assoc 70 (entget e))) 7) '(0 1))
)

;;; 치수 방향 각도 (0 ~ π): 회전 치수 = 그룹 50, 정렬 치수 = 원점1→원점2
;;; 원점 순서·180° 회전과 관계없이 같은 줄의 치수는 같은 각도가 됨
(defun ed:DSS:dir (d / a)
  (setq a (if (= (logand (cdr (assoc 70 d)) 7) 0)
            (cond ((cdr (assoc 50 d))) (0.0))
            (angle (cdr (assoc 13 d)) (cdr (assoc 14 d)))))
  (while (< a 0.0) (setq a (+ a pi)))
  (while (>= a (- pi 1e-9)) (setq a (- a pi)))
  a
)

;;; 점 p를 방향 a 로 잰 값(진행 방향) / 수직 방향 값
(defun ed:DSS:along (p a) (+ (* (car p) (cos a)) (* (cadr p) (sin a))))
(defun ed:DSS:across (p a) (- (* (cadr p) (cos a)) (* (car p) (sin a))))

;;; vla 속성 읽기 (실패하면 nil) / 쓰기 (성공하면 T)
(defun ed:DSS:vget (o prop / r)
  (setq r (vl-catch-all-apply 'vlax-get-property (list o prop)))
  (if (vl-catch-all-error-p r) nil r)
)
(defun ed:DSS:vput (o prop v / r)
  (setq r (vl-catch-all-apply 'vlax-put-property (list o prop v)))
  (vl-catch-all-apply 'vla-Update (list o))
  (not (vl-catch-all-error-p r))
)

;;; 문자 중심(11)이 두 보조선 사이에 있는가
(defun ed:DSS:text-in-p (e / d a t1 t2 t0)
  (setq d  (entget e)
        a  (ed:DSS:dir d)
        t1 (ed:DSS:along (cdr (assoc 13 d)) a)
        t2 (ed:DSS:along (cdr (assoc 14 d)) a)
        t0 (ed:DSS:along (cdr (assoc 11 d)) a))
  (and (>= t0 (- (min t1 t2) 1e-6)) (<= t0 (+ (max t1 t2) 1e-6)))
)

;;; 문자를 손으로 옮긴 치수인가 (70 의 128)
(defun ed:DSS:moved-p (e)
  (= 128 (logand 128 (cdr (assoc 70 (entget e)))))
)

;;; 옮긴 문자를 원래 자리로 — DIMEDIT 원래대로(H). 목록이 비면 아무것도 안 함
;;; (LT 2027 사전 확인 시험 P5에서 여러 치수 한 번에 동작 확인)
(defun ed:DSS:home (lst / ss e)
  (if lst
    (progn
      (setq ss (ssadd))
      (foreach e lst (ssadd e ss))
      (command "_.DIMEDIT" "_H" ss "")
      (if (> (getvar "CMDACTIVE") 0) (command))
      T))
)

;;; 치수 블록 안 문자(MTEXT)의 (폭 높이) — 못 찾으면 nil (사전 확인 시험 P8)
(defun ed:DSS:text-size (e / x d r)
  (setq x (tblobjname "BLOCK" (cdr (assoc 2 (entget e)))))
  (while (and x
              (setq x (entnext x))
              (/= (cdr (assoc 0 (setq d (entget x)))) "ENDBLK"))
    (if (and (null r) (= (cdr (assoc 0 d)) "MTEXT") (cdr (assoc 42 d)))
      (setq r (list (cdr (assoc 42 d)) (cdr (assoc 40 d))))))
  r
)

;;; 건수 더하기: (처리 잠김 실패 해당없음 종류제외 주석)
(defun ed:DSS:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0 0))
          ((eq r 'none) '(0 0 0 1 0 0))
          ((eq r 'anno) '(0 0 0 0 0 1))
          (T '(0 0 0 0 1 0))))
)

;;; 결과 한 줄: 처리 이름, 해당없음 이름
(defun ed:DSS:msg (cnt done-label none-label)
  (strcat "  → " done-label " " (itoa (car cnt))
          (if (> (nth 3 cnt) 0) (strcat ", " none-label " " (itoa (nth 3 cnt))) "")
          (if (> (nth 4 cnt) 0) (strcat ", 선형·정렬 아님 " (itoa (nth 4 cnt))) "")
          (if (> (nth 5 cnt) 0) (strcat ", 주석 치수 " (itoa (nth 5 cnt))) "")
          (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
          (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) ""))
)

;;; 주석(Annotative) 치수인가 — 사무소 미사용, 위치·작성 기능은 건너뜀
(defun ed:DSS:anno-p (e / xd)
  (setq xd (cdr (assoc 360 (entget e))))
  (or (and (assoc -3 (entget e '("AcadAnnotative"))) T)
      (and xd (dictsearch xd "AcDbContextDataManager") T))
)

;;; 위치·작성 기능 대상 판별: nil = 대상 / 'skip 잠김 / 'kind 선형·정렬 아님 / 'anno 주석
(defun ed:DSS:check (e)
  (cond ((ed:c1:locked-p e) 'skip)
        ((not (ed:DSS:lin-p e)) 'kind)
        ((ed:DSS:anno-p e) 'anno))
)

;;; 선택 집합 → (대상 목록 . 건수)
(defun ed:DSS:valid (ss / i e r lst cnt)
  (setq i 0 cnt (list 0 0 0 0 0 0))
  (repeat (sslength ss)
    (setq e (ssname ss i) r (ed:DSS:check e))
    (if r (setq cnt (ed:DSS:count cnt r)) (setq lst (cons e lst)))
    (setq i (1+ i)))
  (cons (reverse lst) cnt)
)

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:DSS:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 치수 객체의 축척 (ScaleFactor — 사전 확인 시험: 도면 DIMSCALE과 다를 수 있음)
(defun ed:DSS:scale (e / s)
  (setq s (ed:DSS:vget (ed:DSS:obj e) 'ScaleFactor))
  (if (and (numberp s) (> s 0.0)) s 1.0)
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:DSS:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 방향 a 에서 진행값 s, 수직값 c 인 점
(defun ed:DSS:pt (s c a)
  (list (- (* s (cos a)) (* c (sin a))) (+ (* s (sin a)) (* c (cos a))) 0.0)
)

;;; 각도 열쇠 (같은 방향 묶기)
(defun ed:DSS:akey (a) (fix (+ 0.5 (* a 100000.0))))

;;; 치수선이 원점 쪽보다 수직값이 크면 +1, 작으면 -1 (바깥 방향)
(defun ed:DSS:side (d a / c10 c13 c14)
  (setq c10 (ed:DSS:across (cdr (assoc 10 d)) a)
        c13 (ed:DSS:across (cdr (assoc 13 d)) a)
        c14 (ed:DSS:across (cdr (assoc 14 d)) a))
  (if (>= c10 (/ (+ c13 c14) 2.0)) 1.0 -1.0)
)

;;; 정의점 바꾸기 — pairs = ((13 . 점) (14 . 점) (10 . 점)) 를 한 번에 entmod
;;; (사전 확인 시험 P1: 원점 entmod 후 치수 모양 다시 그려짐)
(defun ed:DSS:setpts (e pairs / d p)
  (setq d (entget e))
  (foreach p pairs (setq d (subst (cons (car p) (cdr p)) (assoc (car p) d) d)))
  (if (entmod d) (progn (entupd e) T))
)

;;; 연관 치수만 골라 연관을 풂 (DIMDISASSOCIATE) → 푼 개수
;;; 사전 확인 시험 P2: 연관을 두면 고친 원점이 선을 움직일 때 되돌아감
(defun ed:DSS:unassoc (lst / ss n xd e)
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
(defun ed:DSS:copy (e / r)
  (setq r (vl-catch-all-apply 'vla-Copy (list (ed:DSS:obj e))))
  (if (vl-catch-all-error-p r) nil (vlax-vla-object->ename r))
)

;;; 문자 재지정 규칙 (그룹 3 공통): "<>" 가 들어 있으면 유지, 숫자 등 강제 입력은 지움
(defun ed:DSS:ovr-fix (e / s)
  (setq s (cdr (assoc 1 (entget e))))
  (if (and s (/= s "") (not (vl-string-search "<>" s)))
    (ed:DSS:vput (ed:DSS:obj e) 'TextOverride ""))
)

;;; 새로 만든 치수 마무리: 껍데기 연관 제거(사전 시험 P3) · 재지정 규칙 · 옮긴 문자 원위치
(defun ed:DSS:finish (news / e)
  (ed:DSS:unassoc news)
  (foreach e news (ed:DSS:ovr-fix e))
  (ed:DSS:home (vl-remove-if-not 'ed:DSS:moved-p news))
)

;;; 같은 방향끼리 묶음 (고른 순서 유지) → ((e e …) (e …))
(defun ed:DSS:groups (lst / out k g e)
  (foreach e lst
    (setq k (ed:DSS:akey (ed:DSS:dir (entget e))))
    (if (setq g (assoc k out))
      (setq out (subst (append g (list e)) g out))
      (setq out (cons (list k e) out))))
  (mapcar 'cdr (reverse out))
)

;;; 출력 mm 묻기 — Enter = 지금 값 그대로 (문자열로 돌려줌)
(defun ed:DSS:ask-mm (msg cur / v)
  (initget 4)
  (setq v (getdist (strcat "\n" msg " <" cur ">: ")))
  (if v (vl-princ-to-string v) cur)
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:DSS:wcs (p) (if p (trans p 1 0)))

;;; 단일 선택에서 클릭한 점 (창 선택이면 nil)
(defun ed:DSS:pickpt (ss / info)
  (setq info (car (ssnamex ss 0)))
  (if (and info (= (car info) 1) (listp (nth 3 info))) (cadr (nth 3 info)))
)
;;; ---------- 치수 공통 끝 ----------

;;; 선택 필터: 치수 (모든 종류)
(setq ed:DSS:*filter* '((0 . "DIMENSION")))

;;; 객체별 재지정 그룹 코드 → 치수 시스템 변수 (DXF DIMSTYLE 그룹 코드)
(setq ed:DSS:*map*
  '((3 . "DIMPOST") (4 . "DIMAPOST") (40 . "DIMSCALE") (41 . "DIMASZ") (42 . "DIMEXO")
    (43 . "DIMDLI") (44 . "DIMEXE") (45 . "DIMRND") (46 . "DIMDLE") (47 . "DIMTP") (48 . "DIMTM")
    (49 . "DIMFXL") (50 . "DIMJOGANG") (69 . "DIMTFILL") (70 . "DIMTFILLCLR")
    (71 . "DIMTOL") (72 . "DIMLIM") (73 . "DIMTIH") (74 . "DIMTOH") (75 . "DIMSE1") (76 . "DIMSE2")
    (77 . "DIMTAD") (78 . "DIMZIN") (79 . "DIMAZIN") (90 . "DIMARCSYM")
    (140 . "DIMTXT") (141 . "DIMCEN") (142 . "DIMTSZ") (143 . "DIMALTF") (144 . "DIMLFAC")
    (145 . "DIMTVP") (146 . "DIMTFAC") (147 . "DIMGAP") (148 . "DIMALTRND")
    (170 . "DIMALT") (171 . "DIMALTD") (172 . "DIMTOFL") (173 . "DIMSAH") (174 . "DIMTIX")
    (175 . "DIMSOXD") (176 . "DIMCLRD") (177 . "DIMCLRE") (178 . "DIMCLRT") (179 . "DIMADEC")
    (271 . "DIMDEC") (272 . "DIMTDEC") (273 . "DIMALTU") (274 . "DIMALTTD") (275 . "DIMAUNIT")
    (276 . "DIMFRAC") (277 . "DIMLUNIT") (278 . "DIMDSEP") (279 . "DIMTMOVE") (280 . "DIMJUST")
    (281 . "DIMSD1") (282 . "DIMSD2") (283 . "DIMTOLJ") (284 . "DIMTZIN") (285 . "DIMALTZ")
    (286 . "DIMALTTZ") (288 . "DIMUPT") (289 . "DIMATFIT") (290 . "DIMFXLON") (294 . "DIMTXTDIRECTION")
    (340 . "DIMTXSTY") (341 . "DIMLDRBLK") (342 . "DIMBLK") (343 . "DIMBLK1") (344 . "DIMBLK2")
    (345 . "DIMLTYPE") (346 . "DIMLTEX1") (347 . "DIMLTEX2") (371 . "DIMLWD") (372 . "DIMLWE")))

;;; 값이 핸들(이름 대신 객체 번호)인 코드: 문자 스타일·화살표 블록·선 종류
(setq ed:DSS:*hcodes* '(340 341 342 343 344 345 346 347))

;;; 확장 데이터 ACAD DSTYLE { 코드 값 … } → ((코드 . 값) …)
(defun ed:DSS:overrides (e / app out mode code tag k)
  (setq app (assoc "ACAD" (cdr (assoc -3 (entget e '("ACAD"))))))
  (foreach k (cdr app)
    (cond
      ((= (car k) 1000) (setq tag (cdr k)))
      ((and (= (car k) 1002) (= (cdr k) "{")) (setq mode (if (= tag "DSTYLE") 'C nil)))
      ((and (= (car k) 1002) (= (cdr k) "}")) (setq mode nil))
      ((eq mode 'C) (setq code (cdr k) mode 'V))
      ((eq mode 'V) (setq out (cons (cons code (cdr k)) out) mode 'C))))
  (reverse out)
)

;;; 핸들 → 이름 (스타일·블록·선 종류 공통으로 그룹 2)
(defun ed:DSS:hname (h / e)
  (if (and (= (type h) 'STR) (setq e (handent h))) (cdr (assoc 2 (entget e))))
)

;;; 재지정 하나를 현재 시스템 변수로 → 변수 이름(성공) / (이름) 목록 형태 실패 / nil 모르는 코드
(defun ed:DSS:put (code val / name r)
  (setq name (cdr (assoc code ed:DSS:*map*)))
  (if (member code ed:DSS:*hcodes*) (setq val (ed:DSS:hname val)))
  (cond
    ((null name) nil)
    ((null val) (list name))
    ((vl-catch-all-error-p (vl-catch-all-apply 'setvar (list name val))) (list name))
    (T name))
)

(defun ed:DSS:apply (e / name ovr ok bad r p)
  (setq name (cdr (assoc 3 (entget e))))
  (command "_.-DIMSTYLE" "_R" name)
  (if (> (getvar "CMDACTIVE") 0) (command))
  (if (/= (strcase (getvar "DIMSTYLE")) (strcase name))
    (ed:c1:say (strcat "  → 치수 스타일 " name " 을(를) 현재로 만들지 못했습니다"))
    (progn
      (setq ovr (ed:DSS:overrides e))
      (foreach p ovr
        (setq r (ed:DSS:put (car p) (cdr p)))
        (cond ((= (type r) 'STR) (setq ok (cons r ok)))
              ((listp r) (if r (setq bad (cons (car r) bad))))))
      (ed:c1:say (strcat "  → 현재 치수 스타일: " name
                         (if ok (strcat " + 재지정 " (itoa (length ok)) "개 (" (ed:DSS:join (reverse ok)) ")") " (재지정 없음)")))
      (if bad (ed:c1:say (strcat "  → 가져오지 못한 재지정: " (ed:DSS:join (reverse bad)))))
      T))
)

(defun ed:DSS:join (lst / s x)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; ---------- 명령 ----------
(defun c:ED_DSS (/ *error* st ss e)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_DSS] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (ed:c1:say "[ED_DSS] 치수 스타일 가져오기 — 선택한 치수의 스타일과 객체별 재지정(축척·문자 높이 등)까지")
  (setq ss (ssget "_I" ed:DSS:*filter*))
  (if ss
    (sssetfirst nil nil)
    (progn
      (ed:c1:say "[ED_DSS] 스타일을 가져올 치수 하나 선택 (빈 Enter = 끝)")
      (setq ss (ssget "_:S" ed:DSS:*filter*))))
  (if ss
    (progn
      (setq e (ssname ss 0))
      (ed:DSS:apply e)
      (ed:c1:report "ED_DSS" 1 0 0))
    (ed:c1:report "ED_DSS" 0 0 0))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 치수 스타일 가져오기 로드 완료 — 명령: ED_DSS")
(princ)
