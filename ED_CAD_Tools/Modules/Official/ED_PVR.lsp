;;;@ID        ED_PVR
;;;@이름      정점 정리 (폴리선·해치)
;;;@분류      Modify
;;;@명령      ED_PVR
;;;@유형      A
;;;@버전      0.1.6
;;;@기준버전  0.1.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.5 해치 호 경계 - GstarCAD 는 시계 방향 호 조각을 시계 반대 호로 적어 시작·끝이 뒤바뀌어 호가 든 해치 정점 정리가 되지 않았음 → GstarCAD 일 때만 거꾸로 도는 후보도 봄 · 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.0 최초 작성 — 폴리선의 불필요한 정점(꺾이지 않은 정점·겹친 정점·같은 호를 나눈 정점)을 지움, 꺾이지 않은 한 직선 폴리선은 양 끝과 가운데 정점만 남김. 해치는 경계 정점을 같은 규칙으로 정리하고, 걸침 윈도우로 선택하면 윈도우 안 경계 정점을 모두 지워 해치 경계가 바뀜 (관리자 2026-11-18)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 폴리선·해치의 불필요한 정점을 지웁니다.
;;; 사용법 : ED_PVR → 폴리선·해치 선택(윈도우 등, 미리 선택 가능) → 바로 정리 → 계속 선택 …  작업 전 빈 Enter = 설정·종료
;;; 폴리선 : 꺾이지 않은 정점(앞뒤 선과 한 직선 위)·같은 자리에 겹친 정점·한 호를 나눈 정점을 지움 — 모양은 그대로
;;;          꺾이지 않은 한 직선 폴리선(열린 것)은 양 끝과 가운데 정점만 남김 (설정에서 가운데 정점 안 남김 가능)
;;; 해치   : 경계 정점을 폴리선과 같은 규칙으로 정리 (모양 그대로)
;;;          걸침 윈도우(오른쪽 → 왼쪽)로 해치 일부를 선택하면 윈도우 안에 든 경계 정점을 모두 지우고,
;;;          남은 정점끼리 곧게 이어 해치 경계가 바뀜. 경계 객체와 연관된 해치는 연관을 풂 (경계 객체는 그대로)
;;; 대상   : 폴리선(LWPOLYLINE)·해치. 잠긴 레이어는 건너뜀. 타원·스플라인이 든 해치 경계는 그대로
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PVR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PVR — 이 아래만 수정합니다
;;; ==========================================================================

;;; 정점 기록 = (점 볼록 시작폭 끝폭 흡수점목록)  — 볼록·폭은 그 정점에서 다음 정점까지 구간의 값
;;;  흡수점목록: 이 구간 안으로 지운 정점들 (곧은 구간만). 곧게 합칠 때 지운 점이 모두 새 선에서 ed:PVR:*tol* 안인지 다시 봄
;;;  → 아주 조금씩 휘는 선이 한꺼번에 곧게 펴지지 않음
;;; 지우는 정점: 같은 자리에 겹친 정점 / 앞뒤 곧은 구간이 한 직선(방향 같음, 되돌아가는 점은 남김) / 앞뒤 호가 같은 원·같은 방향
;;;  폭이 있는 폴리선은 앞뒤 구간 폭이 모두 같을 때만 지움
;;; 해치: entget 의 경계(고리)마다 정점 목록으로 바꿔 정리한 뒤 폴리선 꼴 경계로 다시 써서 entmod
;;;  선·호로 된 경계(점으로 고른 해치)도 정점 목록으로 바꿈. 타원·스플라인이 든 경계는 그대로
;;;  선택 윈도우(ssnamex 의 다각형) 안 경계 정점은 모두 지우고 남은 정점끼리 곧게 이음

;;; 기본 설정 (키 . 문자열 값)
;;;   mid : 꺾이지 않은 한 직선 폴리선에 가운데 정점을 남김 Y / 안 남김 N
(setq ed:PVR:*defaults* '(("mid" . "Y")))
(setq ed:PVR:*filter* '((0 . "LWPOLYLINE,HATCH")))
;;; 한 직선으로 보는 거리 (정점이 앞뒤 정점을 이은 선에서 이만큼 안이면 꺾이지 않음, 겹친 정점·같은 원 판단에도 씀)
(setq ed:PVR:*tol* 0.001)
;;; 해치 선·호 경계에서 앞 조각 끝과 다음 조각 시작이 이만큼 안이면 이어진 것으로 봄
(setq ed:PVR:*ctol* 0.01)
;;; 볼록 값이 이보다 작으면 곧은 구간
(setq ed:PVR:*btol* 1e-9)
;;; 폭이 같다고 보는 차이
(setq ed:PVR:*wtol* 1e-9)

(defun ed:PVR:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)
(defun ed:PVR:mid-p (cfg) (/= (strcase (ed:c1:cfg-get cfg "mid")) "N"))
(defun ed:PVR:mid-text (cfg) (if (ed:PVR:mid-p cfg) "남김" "안 남김"))

(defun ed:PVR:p2 (p) (list (float (car p)) (float (cadr p))))
(defun ed:PVR:tan (x) (/ (sin x) (cos x)))
(defun ed:PVR:straight-p (v) (< (abs (nth 1 v)) ed:PVR:*btol*))
(defun ed:PVR:vtx (p b sw ew ab) (list (ed:PVR:p2 p) (float b) (float sw) (float ew) ab))

;;; 두 구간 a(정점 a → b) · b(정점 b → 다음) 의 폭이 모두 같은가
(defun ed:PVR:wsame (a b)
  (and (equal (nth 2 a) (nth 3 a) ed:PVR:*wtol*) (equal (nth 3 a) (nth 2 b) ed:PVR:*wtol*)
       (equal (nth 2 b) (nth 3 b) ed:PVR:*wtol*))
)

;;; 점 목록 pts 가 모두 a → c 선에서 ed:PVR:*tol* 안이고 a 와 c 사이(양 끝 밖이 아님)에 있는가
(defun ed:PVR:between (a c pts / dx dy L ux uy ok q tt d)
  (setq dx (- (car c) (car a)) dy (- (cadr c) (cadr a)) L (sqrt (+ (* dx dx) (* dy dy))))
  (if (> L ed:PVR:*tol*)
    (progn
      (setq ux (/ dx L) uy (/ dy L) ok T)
      (foreach q pts
        (if ok
          (progn
            (setq tt (+ (* ux (- (car q) (car a))) (* uy (- (cadr q) (cadr a))))
                  d (abs (- (* ux (- (cadr q) (cadr a))) (* uy (- (car q) (car a))))))
            (if (or (> d ed:PVR:*tol*) (<= tt 0.0) (>= tt L)) (setq ok nil)))))
      ok))
)

;;; 볼록 bl 인 a → b 호의 중심
(defun ed:PVR:arc-c (a b bl / k)
  (setq k (/ (- 1.0 (* bl bl)) (* 4.0 bl)))
  (list (+ (/ (+ (car a) (car b)) 2.0) (* k (- (cadr a) (cadr b))))
        (+ (/ (+ (cadr a) (cadr b)) 2.0) (* k (- (car b) (car a)))))
)

;;; 정점 b 를 지우고 a 구간을 다음 정점(점 c)까지 늘일 수 있으면 → 새 a, 아니면 nil
(defun ed:PVR:try-merge (a b c / pts ca cb s)
  (cond
    ((not (ed:PVR:wsame a b)) nil)
    ((and (ed:PVR:straight-p a) (ed:PVR:straight-p b))
     (setq pts (append (nth 4 a) (list (car b)) (nth 4 b)))
     (if (ed:PVR:between (car a) c pts)
       (list (car a) 0.0 (nth 2 a) (nth 3 b) pts)))
    ((or (ed:PVR:straight-p a) (ed:PVR:straight-p b)) nil)
    ((/= (minusp (nth 1 a)) (minusp (nth 1 b))) nil)
    (T
     (setq ca (ed:PVR:arc-c (car a) (car b) (nth 1 a))
           cb (ed:PVR:arc-c (car b) c (nth 1 b))
           s (+ (* 4.0 (atan (nth 1 a))) (* 4.0 (atan (nth 1 b)))))
     (if (and (<= (distance ca cb) ed:PVR:*tol*)
              (<= (abs (- (distance ca (car a)) (distance cb c))) ed:PVR:*tol*)
              (< (abs s) (- (* 2.0 pi) 0.001)))
       (list (car a) (ed:PVR:tan (/ s 4.0)) (nth 2 a) (nth 3 b) nil))))
)

;;; 열린 정점 목록 한 번 훑기 (쌓아 가며 바로 앞 정점을 지울 수 있으면 지움)
(defun ed:PVR:pass (vs / st v m)
  (setq st (list (car vs)))
  (foreach v (cdr vs)
    (if (< (distance (car (car st)) (car v)) ed:PVR:*tol*)
      ;; 겹친 정점: 앞 정점이 이 정점의 구간을 이어받음
      (setq st (cons (list (car (car st)) (nth 1 v) (nth 2 v) (nth 3 v) (nth 4 v)) (cdr st)))
      (progn
        (while (and (cdr st) (setq m (ed:PVR:try-merge (cadr st) (car st) (car v))))
          (setq st (cons m (cddr st))))
        (setq st (cons v st)))))
  (reverse st)
)
(defun ed:PVR:fix (vs / n)
  (setq n -1)
  (while (/= n (length vs)) (setq n (length vs) vs (ed:PVR:pass vs)))
  vs
)
;;; 정점 목록 정리 → 새 목록. 닫힌 것은 꺾인 정점 하나에서 시작해 한 바퀴 (처음 정점도 지울 수 있게)
(defun ed:PVR:simplify (vs closed / n i k a b c x rot out)
  (if (not closed)
    (ed:PVR:fix vs)
    (progn
      (setq n (length vs) i 0)
      (while (and (null k) (< i n))
        (setq a (nth (rem (+ i n -1) n) vs) b (nth i vs) c (car (nth (rem (1+ i) n) vs)))
        (if (and (>= (distance (car a) (car b)) ed:PVR:*tol*) (not (ed:PVR:try-merge a b c))) (setq k i))
        (setq i (1+ i)))
      (if (null k) (setq k 0))
      (setq i 0)
      (foreach x vs (if (>= i k) (setq rot (cons x rot))) (setq i (1+ i)))
      (setq i 0)
      (foreach x vs (if (< i k) (setq rot (cons x rot))) (setq i (1+ i)))
      (setq rot (reverse rot))
      (setq out (ed:PVR:fix (append rot (list (car rot)))))
      (reverse (cdr (reverse out)))))
)
;;; 닫힌 정점 목록으로 쓸 수 있나 (3개 이상, 또는 호가 있는 2개)
(defun ed:PVR:closed-ok (vs)
  (or (>= (length vs) 3)
      (and (= (length vs) 2) (not (and (ed:PVR:straight-p (car vs)) (ed:PVR:straight-p (cadr vs))))))
)

;;; ---------- 폴리선 ----------
;;; entget → (머리 정점목록 꼬리 폭있음)
(defun ed:PVR:pl-read (ed / head tail vs cur inv hasw x c)
  (foreach x ed
    (setq c (car x))
    (cond
      ((= c 10)
       (if cur (setq vs (cons cur vs)))
       (setq cur (ed:PVR:vtx (cdr x) 0.0 0.0 0.0 nil) inv T))
      ((and inv (= c 40)) (setq hasw T cur (list (nth 0 cur) (nth 1 cur) (float (cdr x)) (nth 3 cur) nil)))
      ((and inv (= c 41)) (setq hasw T cur (list (nth 0 cur) (nth 1 cur) (nth 2 cur) (float (cdr x)) nil)))
      ((and inv (= c 42)) (setq cur (list (nth 0 cur) (float (cdr x)) (nth 2 cur) (nth 3 cur) nil)))
      ((and inv (= c 91)) nil)
      (inv (setq tail (cons x tail)))
      (T (setq head (cons x head)))))
  (if cur (setq vs (cons cur vs)))
  (list (reverse head) (reverse vs) (reverse tail) hasw)
)
(defun ed:PVR:pl-write (head vs tail hasw / out v)
  (setq head (subst (cons 90 (length vs)) (assoc 90 head) head))
  (foreach v vs
    (setq out (append out (list (cons 10 (car v)))
                      (if hasw (list (cons 40 (nth 2 v)) (cons 41 (nth 3 v))))
                      (list (cons 42 (nth 1 v))))))
  (append head out tail)
)
;;; 두 정점 목록의 점이 모두 같은가
(defun ed:PVR:same-pts (a b)
  (and (= (length a) (length b))
       (vl-every '(lambda (x y) (< (distance (car x) (car y)) 1e-9)) a b))
)
;;; 폴리선 하나 정리 → (전 정점 수  뒤 정점 수) / 바뀐 것 없으면 nil / 고치지 못하면 'fail
(defun ed:PVR:do-pl (e mid / ed r vs closed out v1 v2)
  (setq ed (entget e) r (ed:PVR:pl-read ed) vs (cadr r)
        closed (= 1 (logand 1 (cdr (assoc 70 ed)))))
  (setq out (if (>= (length vs) 2) (ed:PVR:simplify vs closed) vs))
  (if (if closed (not (ed:PVR:closed-ok out)) (< (length out) 2)) (setq out vs))
  ;; 꺾이지 않은 한 직선 (열린 폴리선, 정점 3개 이상이었음) → 양 끝 + 가운데
  (if (and mid (not closed) (= 2 (length out)) (>= (length vs) 3) (ed:PVR:straight-p (car out)))
    (setq v1 (car out) v2 (cadr out)
          out (list v1
                    (list (mapcar '(lambda (p q) (/ (+ p q) 2.0)) (car v1) (car v2)) 0.0 (nth 2 v1) (nth 3 v1) nil)
                    v2)))
  (cond
    ((ed:PVR:same-pts vs out) nil)
    ((entmod (ed:PVR:pl-write (car r) out (caddr r) (cadddr r))) (entupd e) (list (length vs) (length out)))
    (T 'fail))
)

;;; ---------- 해치 ----------
;;; entget → (머리 경계목록 꼬리). 머리 = (91 . 경계 수)까지, 꼬리 = 그 뒤 첫 (75 . 해치 스타일)부터, 경계 = (92 . 종류)마다
(defun ed:PVR:h-split (ed / head loops cur tail st x)
  (setq st 0)
  (foreach x ed
    (cond
      ((= st 0) (setq head (cons x head)) (if (= (car x) 91) (setq st 1)))
      ((and (= st 1) (= (car x) 75)) (if cur (setq loops (cons (reverse cur) loops))) (setq cur nil st 2 tail (list x)))
      ((= st 1)
       (if (= (car x) 92) (progn (if cur (setq loops (cons (reverse cur) loops))) (setq cur (list x))) (setq cur (cons x cur))))
      (T (setq tail (cons x tail)))))
  (if (and cur (= st 1)) (setq loops (cons (reverse cur) loops)))
  (list (reverse head) (reverse loops) (reverse tail))
)
;;; 경계 하나 → (모양 . 연관) — 연관 = 끝의 (97 . k) 와 (330 . 경계 객체) k 개
(defun ed:PVR:h-src (chunk / rv k n src i x)
  (setq rv (reverse chunk) k 0)
  (while (and rv (= (car (car rv)) 330)) (setq k (1+ k) rv (cdr rv)))
  (if (and rv (equal (car rv) (cons 97 k)))
    (progn
      (setq n (- (length chunk) k 1) i 0)
      (foreach x chunk (if (>= i n) (setq src (cons x src))) (setq i (1+ i)))
      (cons (reverse (cdr rv)) (reverse src)))
    (cons chunk nil))
)
;;; 해치 호 조각 → 후보 목록 ((시작 끝 휜각 중심) …)
;;;  LT entget 은 각도를 라디안으로 줌(시험 확인), DXF 파일 쪽은 도 — 둘 다 후보로 두고 앞뒤 조각과 이어지는 것을 고름
;;;  시계 방향 호(73 = 0)는 각도를 거꾸로(-각) 적음 (시험 확인: (0,500)→(500,1000) 시계 방향 호가 π~3π/2 로 적힘)
;;;  같은 점수면 라디안 쪽
(defun ed:PVR:arc-cands (c r a1 a2 ccw / pt sw out f b1 b2)
  (defun pt (a) (list (+ (car c) (* r (cos a))) (+ (cadr c) (* r (sin a)))))
  (defun sw (x / y) (setq y (rem x (* 2.0 pi))) (if (< y 0.0) (setq y (+ y (* 2.0 pi)))) (if (< y 1e-9) (* 2.0 pi) y))
  (foreach f (list 1.0 (/ pi 180.0))
    (setq b1 (* a1 f) b2 (* a2 f))
    (if ccw
      (setq out (cons (list (pt b1) (pt b2) (sw (- b2 b1)) c) out))
      (setq out (cons (list (pt (- b1)) (pt (- b2)) (- (sw (- b2 b1))) c) out))))
  ;; GstarCAD 는 시계 방향 호 조각을 시계 반대(73 = 1) 호로 바꿔 적어 시작·끝이 뒤바뀜 (12-10 확인)
  ;;   → GstarCAD 일 때만 거꾸로 도는 후보를 뒤에 더함, 같은 점수면 라디안 쪽 (그 밖 CAD 후보 그대로)
  (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*")
    (setq out (append (mapcar '(lambda (e) (list (cadr e) (car e) (- (caddr e)) (cadddr e))) out) out)))
  (reverse out)
)
;;; 선·호 경계 조각들 → 정점 목록 / 타원·스플라인이 있거나 이어지지 않으면 nil
(defun ed:PVR:edges-verts (items / edges cur ok x d n i pv nx best sc e out c s)
  (setq ok T)
  (foreach x items
    (if (= (car x) 72)
      (progn (if cur (setq edges (cons (reverse cur) edges))) (setq cur (list x)))
      (if cur (setq cur (cons x cur)))))
  (if cur (setq edges (cons (reverse cur) edges)))
  (setq edges (reverse edges))
  (setq edges
    (mapcar '(lambda (g / t1)
               (setq t1 (cdr (assoc 72 g)))
               (cond
                 ((= t1 1) (list (list (ed:PVR:p2 (cdr (assoc 10 g))) (ed:PVR:p2 (cdr (assoc 11 g))) 0.0 nil)))
                 ((= t1 2) (ed:PVR:arc-cands (ed:PVR:p2 (cdr (assoc 10 g))) (cdr (assoc 40 g))
                                             (cdr (assoc 50 g)) (cdr (assoc 51 g)) (= 1 (cdr (assoc 73 g)))))
                 (T (setq ok nil) nil)))
            edges))
  (if (and ok edges)
    (progn
      ;; 후보가 둘인 호: 앞 조각 끝·다음 조각 시작과 가장 잘 맞는 것
      (setq n (length edges) i 0)
      (setq edges
        (mapcar '(lambda (cs)
                   (setq pv (nth (rem (+ i n -1) n) edges) nx (nth (rem (1+ i) n) edges) i (1+ i))
                   (if (cdr cs)
                     (progn
                       (setq best nil)
                       (foreach e cs
                         (setq sc (+ (apply 'min (mapcar '(lambda (q) (distance (car e) (cadr q))) pv))
                                     (apply 'min (mapcar '(lambda (q) (distance (cadr e) (car q))) nx))))
                         (if (or (null best) (< sc (car best))) (setq best (cons sc e))))
                       (cdr best))
                     (car cs)))
                edges))
      ;; 이어짐 확인
      (setq i 0)
      (while (and ok (< i n))
        (if (> (distance (cadr (nth i edges)) (car (nth (rem (1+ i) n) edges))) ed:PVR:*ctol*) (setq ok nil))
        (setq i (1+ i)))
      (if ok
        (progn
          (foreach e edges
            (setq s (nth 2 e))
            (if (> (abs s) (- (* 2.0 pi) 1e-6))
              ;; 온 원: 반원 둘
              (progn
                (setq c (nth 3 e))
                (setq out (cons (ed:PVR:vtx (car e) (if (minusp s) -1.0 1.0) 0.0 0.0 nil) out))
                (setq out (cons (ed:PVR:vtx (mapcar '(lambda (p q) (- (* 2.0 q) p)) (car e) c)
                                            (if (minusp s) -1.0 1.0) 0.0 0.0 nil) out)))
              (setq out (cons (ed:PVR:vtx (car e) (ed:PVR:tan (/ s 4.0)) 0.0 0.0 nil) out))))
          (reverse out)))))
)
;;; 경계 모양 → (종류 정점목록 선·호였음) / 고칠 수 없으면 nil
(defun ed:PVR:loop-verts (geom / fl items vs cur x)
  (setq fl (cdr (car geom)) items (cdr geom))
  (if (= 2 (logand 2 fl))
    (progn
      (foreach x (cdr (member (assoc 93 items) items))
        (cond ((= (car x) 10) (if cur (setq vs (cons cur vs))) (setq cur (ed:PVR:vtx (cdr x) 0.0 0.0 0.0 nil)))
              ((and cur (= (car x) 42)) (setq cur (list (car cur) (float (cdr x)) 0.0 0.0 nil)))))
      (if cur (setq vs (cons cur vs)))
      (if vs (list fl (reverse vs) nil)))
    (progn
      (setq vs (ed:PVR:edges-verts (cdr (member (assoc 93 items) items))))
      (if vs (list fl vs T))))
)
;;; 정점 목록 → 폴리선 꼴 경계 모양
(defun ed:PVR:loop-geom (fl vs / hb out v)
  (setq hb (vl-some '(lambda (v) (not (ed:PVR:straight-p v))) vs))
  (foreach v vs
    (setq out (append out (list (cons 10 (car v))) (if hb (list (cons 42 (nth 1 v)))))))
  (append (list (cons 92 (logior 2 fl)) (cons 72 (if hb 1 0)) '(73 . 1) (cons 93 (length vs))) out)
)
;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:PVR:in-poly (p pts / n i j a b x y in)
  (setq x (car p) y (cadr p) n (length pts) i 0 j (1- n) in nil)
  (while (< i n)
    (setq a (nth i pts) b (nth j pts))
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq j i i (1+ i)))
  in
)
;;; 다각형 안 정점을 모두 지움, 지운 자리 앞 정점은 다음 남은 정점까지 곧게 → (새 목록 지운 수)
(defun ed:PVR:cut (vs poly / out k v)
  (setq k 0)
  (foreach v vs
    (if (ed:PVR:in-poly (car v) poly)
      (setq k (1+ k))
      (setq out (cons v out))))
  (cond
    ((= k 0) (list vs 0))
    ((null out) (list nil k))
    (T
    (progn
      ;; 닫힌 목록: 지운 정점 바로 앞에 있던 남은 정점의 구간을 곧게
      (setq out (reverse out))
      (setq out (mapcar '(lambda (v / nx)
                           (setq nx (cadr (member v vs)))
                           (if (null nx) (setq nx (car vs)))
                           (if (ed:PVR:in-poly (car nx) poly) (list (car v) 0.0 0.0 0.0 nil) v))
                        out))
      (list out k))))
)

;;; 해치 하나 정리. poly = 선택 윈도우 다각형(월드 점 목록) 또는 nil
;;;  → (바뀜 전정점 뒤정점 윈도우로지움 정점부족경계 못고친경계 연관풂) / 실패 'fail
(defun ed:PVR:do-h (e poly / ed nrm parts loops pocs new n0 n1 kw small bad chg disc lv vs r k i ch ed2 out obj)
  (setq ed (entget e) nrm (cond ((cdr (assoc 210 ed))) ('(0.0 0.0 1.0)))
        parts (ed:PVR:h-split ed) loops (cadr parts)
        n0 0 n1 0 kw 0 small 0 bad 0)
  (if poly (setq pocs (mapcar '(lambda (p) (ed:PVR:p2 (trans p 0 nrm))) poly)))
  (foreach ch loops
    (setq lv (ed:PVR:loop-verts (car (ed:PVR:h-src ch))))
    (if (null lv)
      (setq bad (1+ bad) new (cons nil new))
      (progn
        (setq vs (cadr lv) n0 (+ n0 (length vs)) k 0)
        (if pocs
          (progn
            (setq r (ed:PVR:cut vs pocs))
            (if (> (cadr r) 0)
              (if (ed:PVR:closed-ok (car r))
                (setq vs (car r) k (cadr r))
                (setq small (1+ small))))))
        (setq out (ed:PVR:simplify vs T))
        (if (not (ed:PVR:closed-ok out)) (setq out vs))
        (setq n1 (+ n1 (length out)) kw (+ kw k))
        (if (and (= k 0) (ed:PVR:same-pts (cadr lv) out))
          (setq new (cons nil new))
          (setq chg T new (cons (list (car lv) out (> k 0)) new))))))
  (setq new (reverse new))
  (cond
    ((not chg) (list nil n0 n1 kw small bad nil))
    (T
     ;; 모양을 바꾼(윈도우로 지운) 경계가 있고 연관 해치면 연관을 풂 (경계 객체는 그대로)
     (if (and (= 1 (cdr (assoc 71 ed))) (vl-some '(lambda (x) (and x (caddr x))) new))
       (progn
         (setq obj (vlax-ename->vla-object e) disc T)
         (vl-catch-all-apply 'vla-put-AssociativeHatch (list obj :vlax-false))
         (setq ed (entget e) parts (ed:PVR:h-split ed))))
     (setq i 0 out nil)
     (foreach ch (cadr parts)
       (setq r (nth i new) i (1+ i))
       (setq out (append out
                   (if r
                     (append (ed:PVR:loop-geom (car r) (cadr r))
                             (if disc '((97 . 0)) (cond ((cdr (ed:PVR:h-src ch))) ('((97 . 0))))))
                     (if disc (append (car (ed:PVR:h-src ch)) '((97 . 0))) ch)))))
     (setq ed2 (append (car parts) out (caddr parts)))
     (if disc (setq ed2 (subst '(71 . 0) (assoc 71 ed2) ed2)))
     (if (entmod ed2)
       (progn (entupd e) (list T n0 n1 kw small bad disc))
       'fail)))
)

;;; 선택 세트에서 윈도우·걸침으로 선택한 객체마다 그 다각형 (월드 점 목록) → ((객체 . 점목록) …)
(defun ed:PVR:sel-polys (ss / info polys out x)
  (setq info (vl-catch-all-apply 'ssnamex (list ss)))
  (if (not (vl-catch-all-error-p info))
    (progn
      (foreach x info
        (if (and (listp x) (numberp (car x)) (minusp (car x)))
          (setq polys (cons (cons (car x) (mapcar 'cadr (vl-remove-if-not '(lambda (y) (and (listp y) (eq 0 (car y)))) (cdr x)))) polys))))
      (foreach x info
        (if (and (listp x) (member (car x) '(2 3)) (= 'ENAME (type (cadr x))) (numberp (nth 3 x)) (minusp (nth 3 x))
                 (assoc (nth 3 x) polys) (>= (length (cdr (assoc (nth 3 x) polys))) 3))
          (setq out (cons (cons (cadr x) (cdr (assoc (nth 3 x) polys))) out))))))
  out
)

;;; 선택 세트 정리 → 결과 목록 (아래 키)
;;;  pl 정리한 폴리선 수, pl0·pl1 그 정점 수 전·뒤, h 정리한 해치 수, h0·h1, hw 윈도우로 지운 정점, hs 정점이 모자라 윈도우를 안 쓴 경계
;;;  hb 고치지 못한 경계(타원·스플라인), hd 연관 푼 해치, same 바뀐 것 없음, lk 잠긴 레이어, fail 실패
(defun ed:PVR:run (ss mid / add polys i e typ r st)
  (setq st '((pl . 0) (pl0 . 0) (pl1 . 0) (h . 0) (h0 . 0) (h1 . 0) (hw . 0) (hs . 0) (hb . 0) (hd . 0) (same . 0) (lk . 0) (fail . 0) (hwin . 0)))
  (defun add (k n) (setq st (subst (cons k (+ n (cdr (assoc k st)))) (assoc k st) st)))
  (setq polys (ed:PVR:sel-polys ss))
  ;; 해치 먼저 (그 뒤 경계 폴리선을 고쳐도 연관 푼 해치는 따라가지 않음)
  (foreach typ '("HATCH" "LWPOLYLINE")
    (setq i 0)
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (= typ (cdr (assoc 0 (entget e))))
        (cond
          ((ed:c1:locked-p e) (add 'lk 1))
          ((= typ "HATCH")
           (if (assoc e polys) (add 'hwin 1))
           (setq r (ed:PVR:do-h e (cdr (assoc e polys))))
           (cond ((eq r 'fail) (add 'fail 1))
                 (T (if (car r) (progn (add 'h 1) (add 'h0 (nth 1 r)) (add 'h1 (nth 2 r))) (add 'same 1))
                    (add 'hw (nth 3 r)) (add 'hs (nth 4 r)) (add 'hb (nth 5 r)) (if (nth 6 r) (add 'hd 1)))))
          (T
           (setq r (ed:PVR:do-pl e mid))
           (cond ((eq r 'fail) (add 'fail 1))
                 (r (add 'pl 1) (add 'pl0 (car r)) (add 'pl1 (cadr r)))
                 (T (add 'same 1))))))))
  st
)

;;; 설정 메뉴
(defun ed:PVR:settings (cfg / run kw)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_PVR 설정] 꺾이지 않은 한 직선 폴리선의 가운데 정점: " (ed:PVR:mid-text cfg)))
    (initget "Y N X")
    (setq kw (getkword "\n가운데 정점 [남김(Y)/안 남김(N)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "Y") (setq cfg (ed:c1:cfg-set cfg "mid" "Y")))
      ((= kw "N") (setq cfg (ed:c1:cfg-set cfg "mid" "N")))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_PVR" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_PVR (/ *error* st cfg run worked ss r kw tot g)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PVR] 오류: " msg)))
    (princ))
  (defun g (k) (cdr (assoc k r)))
  (setq cfg (ed:c1:cfg-load "ED_PVR" ed:PVR:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil tot 0)
  (ed:c1:say "[ED_PVR] 정점 정리 — 폴리선·해치의 꺾이지 않은 정점을 지웁니다. 해치 일부를 걸침 윈도우(오른쪽 → 왼쪽)로 선택하면 윈도우 안 경계 정점을 모두 지웁니다")
  (while run
    (ed:c1:say (strcat "[ED_PVR] 한 직선 폴리선 가운데 정점 " (ed:PVR:mid-text cfg)
                       " — 정리할 폴리선·해치 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget ed:PVR:*filter*))
    (if ss
      (progn
        (setq r (ed:PVR:run ss (ed:PVR:mid-p cfg)))
        (if (> (+ (g 'pl) (g 'h)) 0) (setq worked T tot (+ tot (g 'pl) (g 'h))))
        (if (> (g 'pl) 0)
          (ed:c1:say (strcat "  → 폴리선 " (itoa (g 'pl)) "개 정점 " (itoa (g 'pl0)) " → " (itoa (g 'pl1)))))
        (if (> (g 'h) 0)
          (ed:c1:say (strcat "  → 해치 " (itoa (g 'h)) "개 경계 정점 " (itoa (g 'h0)) " → " (itoa (g 'h1))
                             (if (> (g 'hw) 0) (strcat " (윈도우 안 정점 " (itoa (g 'hw)) "개 지움)") ""))))
        (if (> (g 'same) 0)
          (ed:c1:say (strcat "  → 지울 정점이 없는 객체 " (itoa (g 'same)) "개는 그대로"
                             (if (and (> (g 'same) 0) (= 0 (g 'hwin)) (= 0 (g 'h)))
                               " (해치 경계 정점을 지우려면 해치 일부를 걸침 윈도우로 선택)" ""))))
        (if (> (g 'hs) 0)
          (ed:c1:say (strcat "  → 정점이 거의 다 윈도우 안이라 경계 " (itoa (g 'hs)) "개는 윈도우 안 정점을 지우지 않음 (불필요한 정점만 정리)")))
        (if (> (g 'hb) 0)
          (ed:c1:say (strcat "  → 타원·스플라인이 들었거나 이어지지 않은 해치 경계 " (itoa (g 'hb)) "개는 그대로")))
        (if (> (g 'hd) 0)
          (ed:c1:say (strcat "  → 해치 " (itoa (g 'hd)) "개는 경계가 바뀌어 경계 객체와의 연관을 풀었습니다 (경계 객체는 그대로)")))
        (if (> (g 'lk) 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa (g 'lk)))))
        (if (> (g 'fail) 0) (ed:c1:say (strcat "  → 고치지 못한 객체 " (itoa (g 'fail))))))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:PVR:settings cfg)) (setq run nil))))))
  (if worked (ed:c1:say (strcat "[ED_PVR] 정점을 정리한 객체 " (itoa tot) "개")))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 정점 정리 (폴리선·해치) 로드 완료 — 명령: ED_PVR")
(princ)
