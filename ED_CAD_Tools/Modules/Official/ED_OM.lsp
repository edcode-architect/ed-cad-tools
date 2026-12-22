;;;@ID        ED_OM
;;;@이름      반복 Offset
;;;@분류      Modify
;;;@명령      ED_OM
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.5 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 화면 확인 '모두 확인함. 올린다.') / 0.1.4 기능 이름만 바꿈 - 'Offset 여러 개' → '반복 Offset' (명령·동작 같음, 관리자 2026-11-18) / 0.1.3 기능 이름만 바꿈 - '여러 번 Offset' → 'Offset 여러 개' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 객체 하나 고르기를 entsel+ERRNO 로 — 빈 곳 클릭은 다시 묻고 Enter 만 메뉴·끝 (관리자 CAD 시험 2026-11-01)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체 하나를 같은 간격으로 여러 개 띄웁니다 (CAD OFFSET은 한 번씩).
;;; 사용법 : ED_OM → 객체 하나 선택 → 띄울 쪽 점 → 간격(두 점 또는 입력) → 개수 → 계속 …  빈 상태 Enter = 끝
;;; 동작   : 원본에서 간격의 1·2·…·n 배로 띄움. 안쪽으로 더 띄울 수 없으면 거기서 멈춤
;;; 방향   : 거리 부호가 아니라 찍은 점 쪽 (닫힌 폴리선은 그린 방향에 따라 부호가 바뀜 — LT 2027 사전 시험 P3)
;;; 대상   : 선·호·원·폴리선·스플라인·타원·X선·광선 (3D 폴리선 제외). 결과는 원본과 같은 레이어
;;; 기억   : 간격, 개수, 원본 삭제(기본 끔)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [간격 띄우기 공통 OF]은 ED_OM·OB·OL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:OM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_OM — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 간격 띄우기 공통 (OF — 그룹 4 묶음 2, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_OM·OB·OL)을 함께 고칩니다.
;;; 방향은 거리의 부호로 정하지 않습니다. LT 2027 사전 시험 P3: 선은 + = 진행 방향 왼쪽,
;;; 호는 + = 바깥, 닫힌 폴리선은 그린 방향(시계/반시계)에 따라 + 가 바깥이 되기도 안쪽이 되기도 함
;;; → 한 번 띄워 보고 결과가 방향점 쪽이 아니면 지우고 반대 부호로 다시 띄움

;;; 간격 띄울 수 있는 객체 (3D 폴리선·메시는 ok-p 에서 뺌)
(setq ed:OM:*filter* '((0 . "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE,XLINE,RAY")))

(defun ed:OM:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:OM:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:OM:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:OM:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e ss)))
  ss
)

(defun ed:OM:wcs (p) (if p (trans p 1 0)))
(defun ed:OM:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:OM:onoff (cfg key) (if (ed:OM:yes-p cfg key) "켬" "끔"))
(defun ed:OM:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:OM:yes-p cfg key) "0" "1")))

;;; 설정 값(문자열) → 숫자, 읽지 못하거나 0 이하면 def
(defun ed:OM:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:OM:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 띄울 수 있는 객체인가 (3D 폴리선·폴리면 메시 제외)
(defun ed:OM:ok-p (e / ed)
  (setq ed (entget e))
  (not (and (= (cdr (assoc 0 ed)) "POLYLINE") (/= 0 (logand 88 (cdr (assoc 70 ed))))))
)

;;; 선택 집합 → (띄울 객체 목록 잠긴수 못다루는수)
(defun ed:OM:pick-list (ss / i e lst lk bad)
  (setq i 0 lk 0 bad 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq lk (1+ lk)))
            ((not (ed:OM:ok-p e)) (setq bad (1+ bad)))
            (T (setq lst (cons e lst))))))
  (list (reverse lst) lk bad)
)

(defun ed:OM:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

;;; vla-Offset → 새 객체 목록 / nil (안쪽으로 너무 크게 띄워 사라지는 경우 등은 nil)
(defun ed:OM:offset (e d / o r)
  (if (setq o (ed:OM:obj e))
    (progn
      (setq r (vl-catch-all-apply 'vla-Offset (list o d)))
      (if (not (vl-catch-all-error-p r))
        (progn
          (setq r (vl-catch-all-apply
                    '(lambda (v) (mapcar 'vlax-vla-object->ename (vlax-safearray->list (vlax-variant-value v))))
                    (list r)))
          (if (not (vl-catch-all-error-p r)) r)))))
)

;;; 결과가 방향점 s(월드) 쪽에 있는가
;;;  원본에서 s 에 가장 가까운 자리 q, 결과에서 q 에 가장 가까운 자리 r → (r - q) 와 (s - q) 가 같은 쪽이면 T
(defun ed:OM:side-ok (e res s / q r best x d)
  (setq q (vlax-curve-getClosestPointTo e s) best nil)
  (foreach x res
    (setq r (vl-catch-all-apply 'vlax-curve-getClosestPointTo (list x q)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq d (distance (list (car q) (cadr q)) (list (car r) (cadr r))))
        (if (or (null best) (< d (car best))) (setq best (cons d r))))))
  (and best
       (> (+ (* (- (car (cdr best)) (car q)) (- (car s) (car q)))
             (* (- (cadr (cdr best)) (cadr q)) (- (cadr s) (cadr q))))
          0.0))
)

;;; 방향점 s 쪽으로 d 만큼 → (부호 . 새 객체 목록) / nil
(defun ed:OM:toward (e d s / r)
  (setq r (ed:OM:offset e d))
  (if (and r (ed:OM:side-ok e r s))
    (cons 1.0 r)
    (progn
      (ed:OM:kill r)
      (setq r (ed:OM:offset e (- d)))
      (if (and r (ed:OM:side-ok e r s))
        (cons -1.0 r)
        (ed:OM:kill r))))
)

;;; 방향점 쪽으로 d 간격 n 개 → 새 객체 목록 (원본에서 d, 2d, … nd. 안쪽으로 사라지면 거기서 멈춤)
(defun ed:OM:multi (e d n s / r sg out k)
  (if (setq r (ed:OM:toward e d s))
    (progn
      (setq sg (car r) out (cdr r) k 2)
      (while (<= k n)
        (if (setq r (ed:OM:offset e (* sg k d)))
          (setq out (append out r) k (1+ k))
          (setq k (1+ n))))
      out))
)

;;; 양쪽으로 d → 새 객체 목록
(defun ed:OM:both (e d)
  (append (ed:OM:offset e d) (ed:OM:offset e (- d)))
)

;;; 선·호·폴리선을 복사해 PEDIT 다중 결합(틈 0) → 임시 객체 목록
;;;  (원본은 그대로. 다 쓰면 ed:OM:kill 로 지움. LT 2027 사전 시험 P4: PEDIT M J 동작 확인, PEDITACCEPT 1)
;;;  이어진 선끼리 하나의 폴리선이 되므로 띄운 결과의 모서리가 끊기지 않음
(defun ed:OM:joined-copies (lst / cp e o c e0 new)
  (foreach e lst
    (if (and (wcmatch (cdr (assoc 0 (entget e))) "LINE,ARC,LWPOLYLINE") (setq o (ed:OM:obj e)))
      (if (not (vl-catch-all-error-p (setq c (vl-catch-all-apply 'vla-Copy (list o)))))
        (setq cp (cons (vlax-vla-object->ename c) cp)))))
  (if cp
    (progn
      (setq e0 (entlast))
      (ed:OM:cmd (list "_.PEDIT" "_M" (ed:OM:ss cp) "" "_J" "0" ""))
      (setq new (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "LWPOLYLINE")) (ed:OM:after e0)))
      ;; 결합되며 지워진 복사본은 빼고, 그대로 남은 복사본(닫힌 폴리선 등)은 씀
      (append new (vl-remove-if-not '(lambda (x) (entget x)) cp))))
)

;;; 객체 목록의 레이어·색·선종류 바꾸기 (lay nil = 그대로, col nil = 그대로, lt T = ByLayer)
(defun ed:OM:restyle (lst lay col lt / e o)
  (foreach e lst
    (if (setq o (ed:OM:obj e))
      (progn
        (if lay (vl-catch-all-apply 'vla-put-Layer (list o lay)))
        (if col (vl-catch-all-apply 'vla-put-Color (list o col)))
        (if lt (vl-catch-all-apply 'vla-put-Linetype (list o "ByLayer"))))))
)

;;; 거리 묻기 (두 점 또는 입력, Enter = 기본값) → 거리 / nil(ESC)
(defun ed:OM:ask-dist (msg def / v)
  (initget 6)
  (setq v (getdist (strcat msg " <" (ed:OM:str def) ">: ")))
  (if v v def)
)
;;; ---------- 간격 띄우기 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   dist : 간격 (도면 단위) — 기억
;;;   cnt  : 개수 — 기억
;;;   del  : 1 = 띄운 뒤 원본 지움 / 0 = 그대로 (기본)
(setq ed:OM:*defaults* '(("dist" . "100") ("cnt" . "3") ("del" . "0")))

;;; 설정 메뉴
(defun ed:OM:settings (cfg / run kw)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_OM 설정] 띄운 뒤 원본 삭제: " (ed:OM:onoff cfg "del")))
    (initget "D X")
    (setq kw (getkword "\n바꿀 항목 [원본 삭제(D)/돌아가기(X)] <돌아가기>: "))
    (if (= kw "D")
      (setq cfg (ed:OM:flip cfg "del"))
      (setq run nil))
    (if run (ed:c1:cfg-save "ED_OM" cfg)))
  cfg
)

;;; ---------- 객체 하나 고르기 공통 (PK — 그룹 4, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BDE·BDC·OM·OL)을 함께 고칩니다.
;;; 객체 하나 고르기 → 객체 / nil (Enter)
;;;  빈 곳 클릭(ERRNO 7)이나 이 명령이 다루지 않는 종류의 객체는 다시 묻고, Enter 일 때만 nil
;;;  (ssget "_:S") 는 빈 곳 클릭과 Enter 를 구분하지 못해, 헛클릭에 설정 메뉴로 넘어가거나 명령이
;;;  끝났음 (관리자 CAD 시험 2026-11-01). ERRNO 방식은 ED_LCX 에서 LT 2027 동작 확인
(defun ed:OM:pick1 (msg types / s e done)
  (while (not done)
    (setvar "ERRNO" 0)
    (setq s (entsel msg))
    (cond
      (s
        (setq e (car s))
        (if (wcmatch (cdr (assoc 0 (entget e))) types)
          (setq done T)
          (progn (setq e nil) (ed:c1:say "  → 이 명령에서 다룰 수 없는 종류의 객체입니다. 다시 선택하세요."))))
      ((= (getvar "ERRNO") 7) nil)
      (T (setq done T e nil))))
  e
)
;;; ---------- 객체 하나 고르기 공통 끝 ----------

;;; ---------- 명령 ----------
(defun c:ED_OM (/ *error* st cfg run worked s e side d n v new done skip fail kw made)
  (defun *error* (msg)
    (if e (vl-catch-all-apply 'redraw (list e 4)))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_OM] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_OM" ed:OM:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 made 0 run T worked nil)
  (ed:c1:say "[ED_OM] 반복 Offset — 한 객체를 같은 간격으로 여러 개 띄웁니다")
  (while run
    (setq d (ed:OM:num cfg "dist" 100.0) n (atoi (ed:c1:cfg-get cfg "cnt")) e nil)
    (if (< n 1) (setq n 1))
    (ed:c1:say (strcat "[ED_OM] 간격 " (ed:OM:str d) " · 개수 " (itoa n) " · 원본 삭제 " (ed:OM:onoff cfg "del")
                       " — 띄울 객체 하나 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq s (ed:OM:pick1 "\n띄울 객체 선택: " (cdr (assoc 0 ed:OM:*filter*))))
    (cond
      ((null s)
        (if worked
          (setq run nil)
          (progn
            (initget "S X")
            (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
            (if (= kw "S") (setq cfg (ed:OM:settings cfg)) (setq run nil)))))
      ((ed:c1:locked-p s) (setq skip (1+ skip)) (ed:c1:say "  → 잠긴 레이어 객체입니다."))
      ((not (ed:OM:ok-p s)) (ed:c1:say "  → 3D 폴리선·메시는 띄울 수 없습니다."))
      (T
        (setq e s)
        (vl-catch-all-apply 'redraw (list e 3))
        (setq side (ed:OM:wcs (getpoint "\n띄울 쪽 점 지정 (Enter = 취소): ")))
        (if side
          (progn
            (setq d (ed:OM:ask-dist "\n간격 지정 (두 점 또는 입력)" d))
            (initget 6)
            (if (setq v (getint (strcat "\n개수 <" (itoa n) ">: "))) (setq n v))
            (setq cfg (ed:c1:cfg-set cfg "dist" (ed:OM:str d))
                  cfg (ed:c1:cfg-set cfg "cnt" (itoa n)))
            (ed:c1:cfg-save "ED_OM" cfg)
            (vl-catch-all-apply 'redraw (list e 4))
            (setq new (ed:OM:multi e d n side) worked T)
            (if new
              (progn
                (setq done (1+ done) made (+ made (length new)))
                (ed:c1:say (strcat "  → 새 객체 " (itoa (length new))
                                   (if (< (length new) n) " (안쪽으로 더 띄울 수 없어 거기서 멈춤)" "")))
                (if (ed:OM:yes-p cfg "del") (entdel e)))
              (progn
                (setq fail (1+ fail))
                (ed:c1:say "  → 띄우지 못했습니다 (방향점이 객체 위에 있거나, 안쪽으로 간격이 너무 큼)"))))
          (vl-catch-all-apply 'redraw (list e 4)))
        (setq e nil))))
  (if worked
    (progn
      (ed:c1:report "ED_OM" done skip fail)
      (ed:c1:say (strcat "  새로 만든 객체 " (itoa made)))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 반복 Offset 로드 완료 — 명령: ED_OM")
(princ)
