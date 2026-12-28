;;;@ID        ED_TRT
;;;@이름      문자 방향 회전
;;;@분류      Text
;;;@명령      ED_TRT
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 선에 맞추기(L) 더함 - 선·폴리선·호를 클릭하면 그 기울기를 지정 각도로 씀, 글자가 뒤집히지 않는 쪽으로 (블록 안의 선·폴리선도 됨) (관리자 요청 2026-12-24) / 0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.2 설정 재분류(지침 4.4) — 방식·각도·회전 기준 모두 이번 실행에만(실행마다 180도 더하기·문자 가운데), 선택 질문에 현재 설정 표시
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 문자들을 제자리에서 회전합니다.
;;; 사용법 : ED_TRT → 문자 선택 (미리 골라 두어도 됨) → 바로 회전 → 계속 선택 …
;;;          회전한 뒤 빈 상태 Enter = 끝. 아무것도 회전하지 않고 Enter → [선에 맞추기(L)/설정 변경(S)/종료(X)] 메뉴
;;; 선에 맞추기: 빈 Enter → L → 선 클릭 → 문자 선택 = 문자가 그 선의 기울기로. 글자가 뒤집히지 않는 쪽으로 맞춤
;;;          선·폴리선(클릭한 변)·호·스플라인(클릭한 자리의 접선)·블록 안의 선과 폴리선
;;; 방식   : 더할 각도 — 지금 각도에 더함 (기본 180 = 뒤집힌 문자 바로 세우기)
;;;          지정 각도 — 모든 문자를 그 각도로 맞춤
;;;          각도는 시계 반대 방향이 + (CAD 기본과 같음). 두 점 지정(P)·문자에서(T)·선에서(L) 가져오기 가능
;;; 회전 기준: 문자 가운데(기본) / 정렬점 / 삽입점(왼쪽 아래). MTEXT는 정렬점 = 삽입점
;;; 대상   : TEXT, MTEXT (블록 안 문자는 제외 — 같은 이름 블록 전체가 바뀌기 때문)
;;; 기억   : 기억하지 않음 — 실행마다 180도 더하기·문자 가운데로 시작 (바꾼 설정은 그 실행 동안만)
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TRT: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TRT — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  mode  : add = 더할 각도 / set = 지정 각도
;;;  angle : 각도(도, 시계 반대 방향 +)
;;;  base  : center = 문자 가운데 / just = 정렬점 / ins = 삽입점
(setq ed:TRT:*defaults* '(("mode" . "add") ("angle" . "180") ("base" . "center")))

;;; 각도가 이 값(라디안)보다 작게 바뀌면 회전하지 않은 것으로 본다
(setq ed:TRT:*tol* 1e-8)

;;; 대상 선택 필터
(setq ed:TRT:*filter* '((0 . "TEXT,MTEXT")))

;;; ---------- 보조 ----------

(defun ed:TRT:d2r (d) (* pi (/ d 180.0)))
(defun ed:TRT:r2d (r) (* 180.0 (/ r pi)))

(defun ed:TRT:ang (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "angle")))
  (if v v 180.0)
)

(defun ed:TRT:label (cfg / b)
  (setq b (ed:c1:cfg-get cfg "base"))
  (strcat (if (= (ed:c1:cfg-get cfg "mode") "set") "지정 각도 " "더할 각도 ")
          (rtos (ed:TRT:ang cfg) 2 2) "°, 기준: "
          (cond ((= b "just") "정렬점") ((= b "ins") "삽입점") (T "문자 가운데")))
)

;;; 회전 기준점 (WCS)
(defun ed:TRT:pivot (e obj base / ed mn mx r a b)
  (setq ed (entget e))
  (cond
    ((= base "center")
      (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list obj 'mn 'mx)))
      (if (vl-catch-all-error-p r)
        (ed:TRT:pivot e obj "ins")
        (progn
          (setq a (vlax-safearray->list mn) b (vlax-safearray->list mx))
          (mapcar '(lambda (p q) (/ (+ p q) 2.0)) a b))))
    ((= (cdr (assoc 0 ed)) "MTEXT") (cdr (assoc 10 ed)))
    ((and (= base "just")
          (not (and (= (cond ((cdr (assoc 72 ed))) (0)) 0) (= (cond ((cdr (assoc 73 ed))) (0)) 0))))
      (trans (cdr (assoc 11 ed)) e 0))
    (T (trans (cdr (assoc 10 ed)) e 0)))
)

;;; 문자 1개: 'done / 'same / 'skip / 'fail
(defun ed:TRT:apply-one (e cfg / obj cur d r)
  (setq obj (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (cond
    ((ed:c1:locked-p e) 'skip)
    ((vl-catch-all-error-p obj) 'fail)
    (T
      (setq cur (vla-get-Rotation obj)
            d (if (= (ed:c1:cfg-get cfg "mode") "set")
                (- (ed:TRT:d2r (ed:TRT:ang cfg)) cur)
                (ed:TRT:d2r (ed:TRT:ang cfg))))
      ;; 한 바퀴의 배수는 회전 없음
      (setq d (- d (* 2 pi (fix (/ d (* 2 pi))))))
      (cond
        ((or (< (abs d) ed:TRT:*tol*) (< (abs (- (abs d) (* 2 pi))) ed:TRT:*tol*)) 'same)
        ((vl-catch-all-error-p
           (setq r (vl-catch-all-apply 'vla-Rotate
                     (list obj (vlax-3d-point (ed:TRT:pivot e obj (ed:c1:cfg-get cfg "base"))) d))))
          'fail)
        (T 'done))))
)

;;; ---------- 선에 맞추기 (0.1.10) ----------
;;; 사용자 좌표에서 글자가 뒤집히지 않게: 각도(라디안, 월드) → 같은 기울기의 읽기 좋은 쪽 (-90 초과 90 이하)
(defun ed:TRT:readable (a / u k)
  (setq u (ed:TRT:r2d (angle '(0.0 0.0 0.0) (trans (list (cos a) (sin a) 0.0) 0 1 T))))
  (if (and (> u 90.0001) (<= u 270.0001)) (+ a pi) a)
)
;;; 점 p(월드) 와 선분 a-b 의 거리 (2차원)
(defun ed:TRT:seg-dist (p a b / l k)
  (setq l (+ (expt (- (car b) (car a)) 2) (expt (- (cadr b) (cadr a)) 2)))
  (setq k (if (> l 0.0) (/ (+ (* (- (car p) (car a)) (- (car b) (car a))) (* (- (cadr p) (cadr a)) (- (cadr b) (cadr a)))) l) 0.0)
        k (max 0.0 (min 1.0 k)))
  (distance (list (car p) (cadr p)) (list (+ (car a) (* k (- (car b) (car a)))) (+ (cadr a) (* k (- (cadr b) (cadr a))))))
)
;;; 블록 안의 선·폴리선: nentselp 결과 r (객체 점 4x4행렬 블록들) → 기울기(월드) / nil
(defun ed:TRT:nest-ang (r p / d m pts q best k)
  (setq d (entget (car r)) m (caddr r))
  (cond
    ((= (cdr (assoc 0 d)) "LINE") (setq pts (list (cdr (assoc 10 d)) (cdr (assoc 11 d)))))
    ((= (cdr (assoc 0 d)) "LWPOLYLINE")
      (foreach g d (if (= (car g) 10) (setq pts (cons (list (cadr g) (caddr g) 0.0) pts))))
      (if (= 1 (logand 1 (cdr (assoc 70 d)))) (setq pts (append pts (list (car pts)))))))
  (setq pts (mapcar '(lambda (v) (mapcar '(lambda (row) (+ (* (car row) (car v)) (* (cadr row) (cadr v)) (* (caddr row) (caddr v)) (cadddr row)))
                                         (list (car m) (cadr m) (caddr m)))) pts))
  (while (cdr pts)
    (setq k (ed:TRT:seg-dist p (car pts) (cadr pts)))
    (if (and (> (distance (car pts) (cadr pts)) 1e-9) (or (null best) (< k (car best)))) (setq best (list k (car pts) (cadr pts))))
    (setq pts (cdr pts)))
  (if best (angle (cadr best) (caddr best)))
)
;;; 객체 e 의 점 p(월드) 자리 기울기(월드 라디안) / nil
(defun ed:TRT:curve-ang (e p / q d)
  (setq q (vl-catch-all-apply 'vlax-curve-getClosestPointTo (list e p)))
  (if (and q (not (vl-catch-all-error-p q)))
    (progn
      (setq d (vl-catch-all-apply 'vlax-curve-getFirstDeriv (list e (vlax-curve-getParamAtPoint e q))))
      (if (and d (not (vl-catch-all-error-p d)) (> (distance '(0.0 0.0) (list (car d) (cadr d))) 1e-12))
        (angle '(0.0 0.0 0.0) d))))
)
;;; 선 하나 클릭 → 맞출 각도(도) / nil
(defun ed:TRT:line-angle (/ sel p a r go)
  (setq go T)
  (while go
    (setvar "ERRNO" 0)
    (setq sel (entsel "\n기울기를 맞출 선 선택 (선·폴리선·호 등, Enter = 그만): ") a nil)
    (cond
      (sel
        (setq p (trans (cadr sel) 1 0))
        (if (= (cdr (assoc 0 (entget (car sel)))) "INSERT")
          (if (and (setq r (nentselp (cadr sel))) (= (length r) 4)) (setq a (ed:TRT:nest-ang r p)))
          (setq a (ed:TRT:curve-ang (car sel) p)))
        (if a (setq go nil) (ed:c1:say "  → 기울기를 읽을 수 없는 객체입니다. 선이나 폴리선을 클릭하세요.")))
      ((= (getvar "ERRNO") 7) (ed:c1:say "  → 빈 곳입니다. 다시 클릭하세요."))
      (T (setq go nil))))
  (if a (ed:TRT:r2d (ed:TRT:readable a)))
)
;;; ---------- 설정 ----------

;;; 각도 입력: 숫자 / 두 점(P) / 문자에서(T) / 선에서(L). 돌려주는 값: 도 단위 숫자 또는 nil
(defun ed:TRT:ask-angle (cur / v p1 p2 sel ed)
  (initget "P T L")
  (setq v (getreal (strcat "\n각도(도) 입력 또는 [두 점 지정(P)/문자에서 가져오기(T)/선에서 가져오기(L)] <" (rtos cur 2 2) ">: ")))
  (cond
    ((= v "L") (ed:TRT:line-angle))
    ((= v "P")
      (if (and (setq p1 (getpoint "\n첫 번째 점: "))
               (setq p2 (getpoint p1 "\n두 번째 점: ")))
        (ed:TRT:r2d (angle (trans p1 1 0) (trans p2 1 0)))))
    ((= v "T")
      (if (and (setq sel (entsel "\n각도를 가져올 문자 선택: "))
               (member (cdr (assoc 0 (setq ed (entget (car sel))))) '("TEXT" "MTEXT")))
        (ed:TRT:r2d (vla-get-Rotation (vlax-ename->vla-object (car sel))))
        (progn (ed:c1:say "  문자가 아닙니다.") nil)))
    ((numberp v) v))
)

(defun ed:TRT:base-label (cfg / b)
  (setq b (ed:c1:cfg-get cfg "base"))
  (cond ((= b "just") "정렬점") ((= b "ins") "삽입점") (T "문자 가운데"))
)

;;; Enter(값 없음)는 언제나 지금 설정 유지 (0.1.0은 Enter가 '더할 각도'·'문자 가운데'로 되돌리는 결함)
(defun ed:TRT:settings (cfg / kw v)
  (initget "A G B")
  (setq kw (getkword (strcat "\n설정 [더할 각도(A)/지정 각도(G)/회전 기준(B)] <"
                             (if (= (ed:c1:cfg-get cfg "mode") "set") "지정 각도" "더할 각도") ">: ")))
  (if (null kw) (setq kw (if (= (ed:c1:cfg-get cfg "mode") "set") "G" "A")))
  (cond
    ((= kw "B")
      (initget "C J I")
      (setq v (getkword (strcat "\n회전 기준 [문자 가운데(C)/정렬점(J)/삽입점(I)] <" (ed:TRT:base-label cfg) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "base" (cond ((= v "J") "just") ((= v "I") "ins") (T "center"))))))
    (T
      (setq cfg (ed:c1:cfg-set cfg "mode" (if (= kw "G") "set" "add")))
      (if (setq v (ed:TRT:ask-angle (ed:TRT:ang cfg)))
        (setq cfg (ed:c1:cfg-set cfg "angle" (rtos v 2 6))))))
  ;; 설정은 저장하지 않음 (이번 실행에만)
  (ed:c1:say (strcat "  " (ed:TRT:label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TRT (/ *error* st cfg run ss first kw i r done same skip fail n)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TRT] 오류: " msg)))
    (princ))
  (setq cfg ed:TRT:*defaults*)   ; 모든 설정은 이번 실행에만 — 실행마다 180도 더하기·문자 가운데 (지침 4.4)
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 same 0 skip 0 fail 0 run T first T)
  (ed:c1:say (strcat "[ED_TRT] 문자 방향 회전 — " (ed:TRT:label cfg)))
  (while run
    (setq ss (if first (ssget "_I" ed:TRT:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TRT] 회전할 문자 선택 (" (ed:TRT:label cfg) ") (빈 상태 Enter = "
                           (if (> done 0) "끝내기" "선에 맞추기·설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TRT:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq i 0 n done)
        (repeat (sslength ss)
          (setq r (ed:TRT:apply-one (ssname ss i) cfg) i (1+ i))
          (cond ((eq r 'done) (setq done (1+ done)))
                ((eq r 'same) (setq same (1+ same)))
                ((eq r 'skip) (setq skip (1+ skip)))
                (T (setq fail (1+ fail)))))
        (ed:c1:say (strcat "  → 회전 " (itoa (- done n)))))
      ((> done 0) (setq run nil))
      (T
        (initget "L S X")
        (setq kw (getkword "\n[선에 맞추기(L)/설정 변경(S)/종료(X)] <종료>: "))
        (cond
          ((= kw "S") (setq cfg (ed:TRT:settings cfg)))
          ((= kw "L")
            (if (setq r (ed:TRT:line-angle))
              (progn
                (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "mode" "set") "angle" (rtos r 2 8)))
                (ed:c1:say (strcat "  " (ed:TRT:label cfg) " — 이 기울기로 맞출 문자를 선택하세요")))))
          (T (setq run nil))))))
  (if (> same 0) (ed:c1:say (strcat "[ED_TRT] 이미 그 각도인 문자 " (itoa same) "개는 그대로 두었습니다.")))
  (ed:c1:report "ED_TRT" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 방향 회전 로드 완료 — 명령: ED_TRT")
(princ)
