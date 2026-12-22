;;;@ID        ED_OB
;;;@이름      Offset 양쪽 동시
;;;@분류      Modify
;;;@명령      ED_OB
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-31)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 기능 이름만 바꿈 - '양쪽 Offset' → 'Offset 양쪽 동시' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 객체들을 양쪽으로 같은 간격만큼 띄웁니다 (중심선에서 벽 두 선 등).
;;; 사용법 : ED_OB → 객체 선택 → 간격 → 계속 선택 …  작업 전 빈 Enter = 설정·종료
;;; 반으로 : 켜면 입력값을 전체 폭으로 보고 반씩 양쪽 (예: 200 → 100씩)
;;; 결합   : 켜면 끝이 맞닿은 선·호·폴리선을 먼저 하나로 이어(복사본으로) 띄움 → 모서리가 이어진 폴리선 결과
;;; 대상   : 선·호·원·폴리선·스플라인·타원·X선·광선 (3D 폴리선 제외). 결과는 원본과 같은 레이어
;;; 기억   : 간격, 반으로·결합·원본 삭제 (모두 기본 끔)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [간격 띄우기 공통 OF]은 ED_OM·OB·OL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:OB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_OB — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 간격 띄우기 공통 (OF — 그룹 4 묶음 2, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_OM·OB·OL)을 함께 고칩니다.
;;; 방향은 거리의 부호로 정하지 않습니다. LT 2027 사전 시험 P3: 선은 + = 진행 방향 왼쪽,
;;; 호는 + = 바깥, 닫힌 폴리선은 그린 방향(시계/반시계)에 따라 + 가 바깥이 되기도 안쪽이 되기도 함
;;; → 한 번 띄워 보고 결과가 방향점 쪽이 아니면 지우고 반대 부호로 다시 띄움

;;; 간격 띄울 수 있는 객체 (3D 폴리선·메시는 ok-p 에서 뺌)
(setq ed:OB:*filter* '((0 . "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE,XLINE,RAY")))

(defun ed:OB:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:OB:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:OB:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:OB:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e ss)))
  ss
)

(defun ed:OB:wcs (p) (if p (trans p 1 0)))
(defun ed:OB:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:OB:onoff (cfg key) (if (ed:OB:yes-p cfg key) "켬" "끔"))
(defun ed:OB:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:OB:yes-p cfg key) "0" "1")))

;;; 설정 값(문자열) → 숫자, 읽지 못하거나 0 이하면 def
(defun ed:OB:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:OB:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 띄울 수 있는 객체인가 (3D 폴리선·폴리면 메시 제외)
(defun ed:OB:ok-p (e / ed)
  (setq ed (entget e))
  (not (and (= (cdr (assoc 0 ed)) "POLYLINE") (/= 0 (logand 88 (cdr (assoc 70 ed))))))
)

;;; 선택 집합 → (띄울 객체 목록 잠긴수 못다루는수)
(defun ed:OB:pick-list (ss / i e lst lk bad)
  (setq i 0 lk 0 bad 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq lk (1+ lk)))
            ((not (ed:OB:ok-p e)) (setq bad (1+ bad)))
            (T (setq lst (cons e lst))))))
  (list (reverse lst) lk bad)
)

(defun ed:OB:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

;;; vla-Offset → 새 객체 목록 / nil (안쪽으로 너무 크게 띄워 사라지는 경우 등은 nil)
(defun ed:OB:offset (e d / o r)
  (if (setq o (ed:OB:obj e))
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
(defun ed:OB:side-ok (e res s / q r best x d)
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
(defun ed:OB:toward (e d s / r)
  (setq r (ed:OB:offset e d))
  (if (and r (ed:OB:side-ok e r s))
    (cons 1.0 r)
    (progn
      (ed:OB:kill r)
      (setq r (ed:OB:offset e (- d)))
      (if (and r (ed:OB:side-ok e r s))
        (cons -1.0 r)
        (ed:OB:kill r))))
)

;;; 방향점 쪽으로 d 간격 n 개 → 새 객체 목록 (원본에서 d, 2d, … nd. 안쪽으로 사라지면 거기서 멈춤)
(defun ed:OB:multi (e d n s / r sg out k)
  (if (setq r (ed:OB:toward e d s))
    (progn
      (setq sg (car r) out (cdr r) k 2)
      (while (<= k n)
        (if (setq r (ed:OB:offset e (* sg k d)))
          (setq out (append out r) k (1+ k))
          (setq k (1+ n))))
      out))
)

;;; 양쪽으로 d → 새 객체 목록
(defun ed:OB:both (e d)
  (append (ed:OB:offset e d) (ed:OB:offset e (- d)))
)

;;; 선·호·폴리선을 복사해 PEDIT 다중 결합(틈 0) → 임시 객체 목록
;;;  (원본은 그대로. 다 쓰면 ed:OB:kill 로 지움. LT 2027 사전 시험 P4: PEDIT M J 동작 확인, PEDITACCEPT 1)
;;;  이어진 선끼리 하나의 폴리선이 되므로 띄운 결과의 모서리가 끊기지 않음
(defun ed:OB:joined-copies (lst / cp e o c e0 new)
  (foreach e lst
    (if (and (wcmatch (cdr (assoc 0 (entget e))) "LINE,ARC,LWPOLYLINE") (setq o (ed:OB:obj e)))
      (if (not (vl-catch-all-error-p (setq c (vl-catch-all-apply 'vla-Copy (list o)))))
        (setq cp (cons (vlax-vla-object->ename c) cp)))))
  (if cp
    (progn
      (setq e0 (entlast))
      (ed:OB:cmd (list "_.PEDIT" "_M" (ed:OB:ss cp) "" "_J" "0" ""))
      (setq new (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "LWPOLYLINE")) (ed:OB:after e0)))
      ;; 결합되며 지워진 복사본은 빼고, 그대로 남은 복사본(닫힌 폴리선 등)은 씀
      (append new (vl-remove-if-not '(lambda (x) (entget x)) cp))))
)

;;; 객체 목록의 레이어·색·선종류 바꾸기 (lay nil = 그대로, col nil = 그대로, lt T = ByLayer)
(defun ed:OB:restyle (lst lay col lt / e o)
  (foreach e lst
    (if (setq o (ed:OB:obj e))
      (progn
        (if lay (vl-catch-all-apply 'vla-put-Layer (list o lay)))
        (if col (vl-catch-all-apply 'vla-put-Color (list o col)))
        (if lt (vl-catch-all-apply 'vla-put-Linetype (list o "ByLayer"))))))
)

;;; 거리 묻기 (두 점 또는 입력, Enter = 기본값) → 거리 / nil(ESC)
(defun ed:OB:ask-dist (msg def / v)
  (initget 6)
  (setq v (getdist (strcat msg " <" (ed:OB:str def) ">: ")))
  (if v v def)
)
;;; ---------- 간격 띄우기 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   dist : 간격 (도면 단위) — 기억
;;;   half : 1 = 입력값의 반씩 양쪽 (전체 폭 입력) / 0 = 입력값 그대로 양쪽 (기본)
;;;   join : 1 = 이어진 선·호·폴리선을 하나로 이은 뒤 띄움 (결과가 이어진 폴리선) / 0 = 객체마다 (기본)
;;;   del  : 1 = 띄운 뒤 원본 지움 / 0 = 그대로 (기본)
(setq ed:OB:*defaults* '(("dist" . "100") ("half" . "0") ("join" . "0") ("del" . "0")))

;;; 설정 메뉴
(defun ed:OB:settings (cfg / run kw)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_OB 설정] 반으로 나누기: " (ed:OB:onoff cfg "half")
                       " / 이어서 띄우기(결합): " (ed:OB:onoff cfg "join")
                       " / 원본 삭제: " (ed:OB:onoff cfg "del")))
    (initget "H J D X")
    (setq kw (getkword "\n바꿀 항목 [반으로 나누기(H)/결합(J)/원본 삭제(D)/돌아가기(X)] <돌아가기>: "))
    (cond ((= kw "H") (setq cfg (ed:OB:flip cfg "half")))
          ((= kw "J") (setq cfg (ed:OB:flip cfg "join")))
          ((= kw "D") (setq cfg (ed:OB:flip cfg "del")))
          (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_OB" cfg)))
  cfg
)

;;; 객체 목록을 양쪽으로 띄움 → (원본처리수 실패수 새객체수 처리한원본목록)
;;;  join 이면 선·호·폴리선은 복사본을 이어 붙여 띄우고 복사본은 지움
(defun ed:OB:run (lst d join / grp tmp rest new ok fail made e x done-l)
  (setq ok 0 fail 0 made 0 done-l nil)
  (if join
    (progn
      (setq grp (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LINE,ARC,LWPOLYLINE")) lst)
            rest (vl-remove-if '(lambda (x) (member x grp)) lst))
      (if grp
        (progn
          (setq tmp (ed:OB:joined-copies grp) new nil)
          (foreach x tmp (setq new (append new (ed:OB:both x d))))
          (ed:OB:kill tmp)
          (if new
            (setq ok (+ ok (length grp)) made (+ made (length new)) done-l grp)
            (setq fail (+ fail (length grp))))))
      (setq lst rest)))
  (foreach e lst
    (setq new (ed:OB:both e d))
    (if new
      (setq ok (1+ ok) made (+ made (length new)) done-l (cons e done-l))
      (setq fail (1+ fail))))
  (list ok fail made done-l)
)

;;; ---------- 명령 ----------
(defun c:ED_OB (/ *error* st cfg run worked ss pk lst d eff r done skip fail bad made kw)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_OB] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_OB" ed:OB:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "PEDITACCEPT")))
  (setvar "CMDECHO" 0)
  (setvar "PEDITACCEPT" 1)
  (setq done 0 skip 0 fail 0 bad 0 made 0 run T worked nil)
  (ed:c1:say "[ED_OB] Offset 양쪽 동시 — 선택한 객체들을 양쪽으로 같은 간격만큼 띄웁니다")
  (while run
    (setq d (ed:OB:num cfg "dist" 100.0))
    (ed:c1:say (strcat "[ED_OB] 간격 " (ed:OB:str d) (if (ed:OB:yes-p cfg "half") " (반씩)" "")
                       " · 결합 " (ed:OB:onoff cfg "join") " · 원본 삭제 " (ed:OB:onoff cfg "del")
                       " — 띄울 객체 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget ed:OB:*filter*))
    (if ss
      (progn
        (setq pk (ed:OB:pick-list ss) lst (car pk)
              skip (+ skip (cadr pk)) bad (+ bad (caddr pk)))
        (if lst
          (progn
            (setq d (ed:OB:ask-dist (if (ed:OB:yes-p cfg "half") "\n전체 폭 지정 (양쪽 합, 두 점 또는 입력)" "\n한쪽 간격 지정 (두 점 또는 입력)") d)
                  cfg (ed:c1:cfg-set cfg "dist" (ed:OB:str d)))
            (ed:c1:cfg-save "ED_OB" cfg)
            (setq eff (if (ed:OB:yes-p cfg "half") (/ d 2.0) d)
                  r (ed:OB:run lst eff (ed:OB:yes-p cfg "join"))
                  worked T
                  done (+ done (car r)) fail (+ fail (cadr r)) made (+ made (caddr r)))
            (if (ed:OB:yes-p cfg "del") (ed:OB:kill (cadddr r)))
            (ed:c1:say (strcat "  → 원본 " (itoa (car r)) "개를 양쪽 " (ed:OB:str eff) "씩, 새 객체 " (itoa (caddr r))
                               (if (> (cadr r) 0) (strcat ", 띄우지 못한 객체 " (itoa (cadr r))) ""))))
          (ed:c1:say "  → 띄울 수 있는 객체가 없습니다 (잠긴 레이어·3D 폴리선 제외)")))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:OB:settings cfg)) (setq run nil))))))
  (if worked
    (progn
      (ed:c1:report "ED_OB" done skip fail)
      (ed:c1:say (strcat "  새로 만든 객체 " (itoa made) (if (> bad 0) (strcat " / 3D 폴리선 등 제외 " (itoa bad)) "")))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] Offset 양쪽 동시 로드 완료 — 명령: ED_OB")
(princ)
