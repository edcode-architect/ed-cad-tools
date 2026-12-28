;;;@ID        ED_OL
;;;@이름      Offset 후 레이어 지정
;;;@분류      Modify
;;;@명령      ED_OL
;;;@유형      A
;;;@버전      0.3.8
;;;@기준버전  0.3.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   (미시험)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.3.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.3.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-19, 동작 같음) / 0.3.0 간격 다시 묻지 않음 - 대화창 [시작] 뒤 바로 객체 선택, 간격·개수는 대화창 값 그대로 (명령창에서 다시 묻지 않음, 대화창은 전처럼 먼저 뜸, 관리자 2026-11-19) / 0.2.0 대화창 - 명령을 치면 대화창(방식·보낼 레이어·간격·개수·선종류 ByLayer·원본 삭제·양쪽의 반으로·결합)이 먼저 뜨고, 띄우기 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (관리자 2026-11-11) / 0.1.4 기능 이름만 바꿈 - '레이어로 Offset' → 'Offset 후 레이어 지정' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.3 안내 문구만 바꿈 - 레이어 객체 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 객체 하나 고르기를 entsel+ERRNO 로 — 빈 곳 클릭은 다시 묻고 Enter 만 메뉴·끝 (관리자 CAD 시험 2026-11-01)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 띄운 객체를 지정한 레이어(또는 현재 레이어)로 보냅니다. 일반·여러 번·양쪽 세 방식.
;;; 사용법 : ED_OL → 대화창에서 방식·레이어·간격 → [시작] → 바로 객체 선택 → 띄울 쪽 점 (양쪽: 여러 객체)
;;;          간격·개수는 대화창 값 그대로 (명령창에서 다시 묻지 않음)
;;; 레이어 : 현재 레이어면 현재 색, 지정 레이어면 색 ByLayer. 없는 레이어는 새로 만듦. 잠김·동결 레이어로는 보내지 않음
;;; 대화창 : 방식, 레이어(이름·목록·현재·객체에서), 간격·개수, 선종류 ByLayer, 원본 삭제, 양쪽의 반으로·결합
;;;          띄우기 전 빈 Enter = 대화창 다시, 띄운 뒤 빈 Enter = 끝 (스크립트 실행 중에는 대화창 없이)
;;; 기억   : 모든 설정과 간격·개수
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [간격 띄우기 공통 OF]은 ED_OM·OB·OL이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:OL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_OL — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 간격 띄우기 공통 (OF — 그룹 4 묶음 2, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_OM·OB·OL)을 함께 고칩니다.
;;; 방향은 거리의 부호로 정하지 않습니다. LT 2027 사전 시험 P3: 선은 + = 진행 방향 왼쪽,
;;; 호는 + = 바깥, 닫힌 폴리선은 그린 방향(시계/반시계)에 따라 + 가 바깥이 되기도 안쪽이 되기도 함
;;; → 한 번 띄워 보고 결과가 방향점 쪽이 아니면 지우고 반대 부호로 다시 띄움

;;; 간격 띄울 수 있는 객체 (3D 폴리선·메시는 ok-p 에서 뺌)
(setq ed:OL:*filter* '((0 . "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE,XLINE,RAY")))

(defun ed:OL:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:OL:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:OL:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:OL:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e ss)))
  ss
)

(defun ed:OL:wcs (p) (if p (trans p 1 0)))
(defun ed:OL:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:OL:onoff (cfg key) (if (ed:OL:yes-p cfg key) "켬" "끔"))
(defun ed:OL:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:OL:yes-p cfg key) "0" "1")))

;;; 설정 값(문자열) → 숫자, 읽지 못하거나 0 이하면 def
(defun ed:OL:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:OL:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 띄울 수 있는 객체인가 (3D 폴리선·폴리면 메시 제외)
(defun ed:OL:ok-p (e / ed)
  (setq ed (entget e))
  (not (and (= (cdr (assoc 0 ed)) "POLYLINE") (/= 0 (logand 88 (cdr (assoc 70 ed))))))
)

;;; 선택 집합 → (띄울 객체 목록 잠긴수 못다루는수)
(defun ed:OL:pick-list (ss / i e lst lk bad)
  (setq i 0 lk 0 bad 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq lk (1+ lk)))
            ((not (ed:OL:ok-p e)) (setq bad (1+ bad)))
            (T (setq lst (cons e lst))))))
  (list (reverse lst) lk bad)
)

(defun ed:OL:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

;;; vla-Offset → 새 객체 목록 / nil (안쪽으로 너무 크게 띄워 사라지는 경우 등은 nil)
(defun ed:OL:offset (e d / o r)
  (if (setq o (ed:OL:obj e))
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
(defun ed:OL:side-ok (e res s / q r best x d)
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
(defun ed:OL:toward (e d s / r)
  (setq r (ed:OL:offset e d))
  (if (and r (ed:OL:side-ok e r s))
    (cons 1.0 r)
    (progn
      (ed:OL:kill r)
      (setq r (ed:OL:offset e (- d)))
      (if (and r (ed:OL:side-ok e r s))
        (cons -1.0 r)
        (ed:OL:kill r))))
)

;;; 방향점 쪽으로 d 간격 n 개 → 새 객체 목록 (원본에서 d, 2d, … nd. 안쪽으로 사라지면 거기서 멈춤)
(defun ed:OL:multi (e d n s / r sg out k)
  (if (setq r (ed:OL:toward e d s))
    (progn
      (setq sg (car r) out (cdr r) k 2)
      (while (<= k n)
        (if (setq r (ed:OL:offset e (* sg k d)))
          (setq out (append out r) k (1+ k))
          (setq k (1+ n))))
      out))
)

;;; 양쪽으로 d → 새 객체 목록
(defun ed:OL:both (e d)
  (append (ed:OL:offset e d) (ed:OL:offset e (- d)))
)

;;; 선·호·폴리선을 복사해 PEDIT 다중 결합(틈 0) → 임시 객체 목록
;;;  (원본은 그대로. 다 쓰면 ed:OL:kill 로 지움. LT 2027 사전 시험 P4: PEDIT M J 동작 확인, PEDITACCEPT 1)
;;;  이어진 선끼리 하나의 폴리선이 되므로 띄운 결과의 모서리가 끊기지 않음
(defun ed:OL:joined-copies (lst / cp e o c e0 new)
  (foreach e lst
    (if (and (wcmatch (cdr (assoc 0 (entget e))) "LINE,ARC,LWPOLYLINE") (setq o (ed:OL:obj e)))
      (if (not (vl-catch-all-error-p (setq c (vl-catch-all-apply 'vla-Copy (list o)))))
        (setq cp (cons (vlax-vla-object->ename c) cp)))))
  (if cp
    (progn
      (setq e0 (entlast))
      (ed:OL:cmd (list "_.PEDIT" "_M" (ed:OL:ss cp) "" "_J" "0" ""))
      (setq new (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "LWPOLYLINE")) (ed:OL:after e0)))
      ;; 결합되며 지워진 복사본은 빼고, 그대로 남은 복사본(닫힌 폴리선 등)은 씀
      (append new (vl-remove-if-not '(lambda (x) (entget x)) cp))))
)

;;; 객체 목록의 레이어·색·선종류 바꾸기 (lay nil = 그대로, col nil = 그대로, lt T = ByLayer)
(defun ed:OL:restyle (lst lay col lt / e o)
  (foreach e lst
    (if (setq o (ed:OL:obj e))
      (progn
        (if lay (vl-catch-all-apply 'vla-put-Layer (list o lay)))
        (if col (vl-catch-all-apply 'vla-put-Color (list o col)))
        (if lt (vl-catch-all-apply 'vla-put-Linetype (list o "ByLayer"))))))
)

;;; 거리 묻기 (두 점 또는 입력, Enter = 기본값) → 거리 / nil(ESC)
(defun ed:OL:ask-dist (msg def / v)
  (initget 6)
  (setq v (getdist (strcat msg " <" (ed:OL:str def) ">: ")))
  (if v v def)
)
;;; ---------- 간격 띄우기 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   mode : N = 일반 (CAD OFFSET처럼 한 객체씩 계속) / M = 여러 번 / B = 양쪽
;;;   lay  : 결과를 보낼 레이어 이름. "" = 현재 레이어 (현재 색도 따름) — 지정 레이어는 색 ByLayer
;;;   dist·cnt : 간격·개수 — 기억
;;;   half : 양쪽 방식에서 입력값 반씩 / join : 양쪽 방식에서 이어진 선을 하나로 이은 뒤 띄움
;;;   lt   : 1 = 결과의 선종류를 ByLayer 로 / 0 = 원본 그대로 (기본)
;;;   del  : 1 = 띄운 뒤 원본 지움 / 0 = 그대로 (기본)
(setq ed:OL:*defaults* '(("mode" . "N") ("lay" . "") ("dist" . "100") ("cnt" . "3")
                         ("half" . "0") ("join" . "0") ("lt" . "0") ("del" . "0")))
;;; 새 레이어를 만들 때의 색 번호
(setq ed:OL:*new-color* 7)
;;; 레이어 이름에 쓸 수 없는 글자
(setq ed:OL:*bad-chars* '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "," "=" "`"))

(defun ed:OL:mode-name (m)
  (cond ((= m "M") "여러 번") ((= m "B") "양쪽") (T "일반"))
)
(defun ed:OL:lay-name (cfg / l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (if (= l "") (strcat "현재 레이어(" (getvar "CLAYER") ")") l)
)

(defun ed:OL:name-ok (s / ok c)
  (setq ok (and s (/= (vl-string-trim " " s) "")))
  (foreach c ed:OL:*bad-chars* (if (and ok (vl-string-search c s)) (setq ok nil)))
  ok
)

;;; 현재 색(CECOLOR) → vla 색 번호 / nil(트루컬러 등은 그대로 둠)
(defun ed:OL:cecolor (/ c)
  (setq c (strcase (getvar "CECOLOR")))
  (cond ((= c "BYLAYER") 256) ((= c "BYBLOCK") 0) ((distof c 2) (atoi c)) (T nil))
)

;;; 보낼 레이어 준비 → (레이어 색) / nil (잠김·동결이면 안내 후 nil)
(defun ed:OL:target (cfg / l tb fl o)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (if (= l "")
    (list (getvar "CLAYER") (ed:OL:cecolor))
    (progn
      (if (null (tblsearch "LAYER" l))
        (progn
          (setq o (vl-catch-all-apply 'vla-Add
                    (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) l)))
          (if (not (vl-catch-all-error-p o))
            (progn
              (vl-catch-all-apply 'vla-put-Color (list o ed:OL:*new-color*))
              (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 새로 만들었습니다 (색 " (itoa ed:OL:*new-color*) ")."))))))
      (setq tb (tblsearch "LAYER" l))
      (cond
        ((null tb) (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 만들 수 없습니다.")) nil)
        ((= 4 (logand 4 (setq fl (cdr (assoc 70 tb)))))
          (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 잠겨 있어 보낼 수 없습니다. 대화창에서 바꾸거나 잠금을 푸세요.")) nil)
        ((= 1 (logand 1 fl))
          (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 동결되어 있어 보낼 수 없습니다.")) nil)
        (T (list l 256)))))
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [시작] → 명령창에서 객체 선택 반복 (0.3.0 간격 다시 묻지 않음), 띄우기 전 빈 Enter = 대화창 다시
(setq ed:OL:*dcl*
  '("ed_ol : dialog {"
    "  label = \"Offset 후 레이어 지정 (ED_OL)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"방식\";"
    "    : radio_button { key = \"mn\"; label = \"일반 - CAD OFFSET 처럼 한 객체씩 계속\"; }"
    "    : radio_button { key = \"mm\"; label = \"여러 번 - 같은 간격으로 여러 개\"; }"
    "    : radio_button { key = \"mb\"; label = \"양쪽 - 여러 객체를 한꺼번에 양쪽으로\"; }"
    "  }"
    "  : boxed_column { label = \"보낼 레이어\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 16; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "      : button { key = \"layo\"; label = \"객체에서...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"칸이 비면 현재 레이어(현재 색). 지정 레이어는 색 ByLayer, 도면에 없으면 새로 만듭니다.\"; }"
    "  }"
    "  : boxed_row { label = \"간격\"; fixed_width = true; alignment = left;"
    "    : edit_box { key = \"dist\"; label = \"간격\"; edit_width = 8; fixed_width = true; }"
    "    : edit_box { key = \"cnt\"; label = \"개수 (여러 번)\"; edit_width = 4; fixed_width = true; }"
    "  }"
    "  : boxed_column { label = \"그 밖에\";"
    "    : toggle { key = \"lt\"; label = \"띄운 객체의 선종류를 ByLayer 로\"; }"
    "    : toggle { key = \"del\"; label = \"띄운 뒤 원본 지우기\"; }"
    "    : toggle { key = \"half\"; label = \"양쪽: 넣은 값을 전체 폭으로 (반씩 띄움)\"; }"
    "    : toggle { key = \"join\"; label = \"양쪽: 이어진 선을 하나로 이은 뒤 띄움 (모서리가 끊기지 않게)\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:OL:*nodlg* 를 켬
(defun ed:OL:no-dlg-p () (or ed:OL:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:OL:lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

;;; 방식에 따라 쓰지 않는 칸은 흐리게
(defun ed:OL:dlg-sync (/ m)
  (setq m (get_tile "mode"))
  (mode_tile "cnt" (if (= m "mm") 0 1))
  (foreach k '("half" "join") (mode_tile k (if (= m "mb") 0 1)))
)

;;; 레이어 목록에서 고르면 칸에 넣고 목록은 첫 줄로
(defun ed:OL:dlg-list (v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:OL:*laylist*))))
  (set_tile "layl" "0")
)

(defun ed:OL:dlg-init (cfg / k)
  (setq ed:OL:*laylist* (ed:OL:lays))
  (start_list "layl")
  (mapcar 'add_list (append '("도면 레이어에서..." "(현재 레이어)") ed:OL:*laylist*))
  (end_list)
  (set_tile "layl" "0")
  (set_tile "mode" (strcat "m" (strcase (ed:c1:cfg-get cfg "mode") T)))
  (foreach k '("lay" "dist" "cnt") (set_tile k (ed:c1:cfg-get cfg k)))
  (foreach k '("lt" "del" "half" "join") (set_tile k (if (ed:OL:yes-p cfg k) "1" "0")))
  (set_tile "msg" "")
  (ed:OL:dlg-sync)
  (action_tile "mode" "(ed:OL:dlg-sync)")
  (action_tile "layl" "(ed:OL:dlg-list $value)")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:OL:dlg-grab (cfg / m k)
  (if (member (setq m (get_tile "mode")) '("mn" "mm" "mb")) (setq cfg (ed:c1:cfg-set cfg "mode" (strcase (substr m 2)))))
  (foreach k '("lay" "dist" "cnt") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (foreach k '("lt" "del" "half" "join") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  cfg
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:OL:dlg-check (cfg / v l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((and (/= l "") (not (ed:OL:name-ok l))) "레이어 이름에 쓸 수 없는 글자가 있습니다.")
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "dist") 2)) (> v 0.0))) "간격은 0보다 큰 숫자로 넣으세요.")
    ((and (= (ed:c1:cfg-get cfg "mode") "M")
          (not (and (setq v (distof (ed:c1:cfg-get cfg "cnt") 2)) (>= v 1.0) (equal v (fix v) 1e-9))))
      "개수는 1 이상의 정수로 넣으세요.")
    (T nil))
)

;;; 대화창 → (번호 . cfg). 1 = 시작 / 0 = 취소 / -1 = 열지 못함 (3 = 객체에서 레이어 고른 뒤 다시)
(defun ed:OL:dialog (cfg / path id st er e)
  (setq st 3)
  (while (= st 3)
    (setq path (ed:c1:dcl-write ed:OL:*dcl*) st -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_ol" id))
      (progn
        (ed:OL:dlg-init cfg)
        (action_tile "accept" "(setq cfg (ed:OL:dlg-grab cfg) er (ed:OL:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "layo" "(setq cfg (ed:OL:dlg-grab cfg)) (done_dialog 3)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog)))
      (ed:c1:say "[ED_OL] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (if (and (= st 3) (setq e (car (entsel "\n쓸 레이어가 있는 객체 선택: "))))
      (setq cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 (entget e)))))))
  (cons st cfg)
)

;;; 대화창을 띄우고 고친 설정을 기억 → cfg / nil (취소)
(defun ed:OL:ask (cfg / r)
  (setq r (ed:OL:dialog cfg))
  (if (= (car r) 1)
    (progn
      (setq cfg (ed:c1:cfg-set (cdr r) "dist" (ed:OL:str (ed:OL:num (cdr r) "dist" 100.0))))
      (setq cfg (ed:c1:cfg-set cfg "cnt" (itoa (max 1 (fix (ed:OL:num cfg "cnt" 1.0))))))
      (ed:c1:cfg-save "ED_OL" cfg)
      cfg))
)

;;; 띄운 결과를 보낼 레이어로
(defun ed:OL:send (new tg cfg)
  (ed:OL:restyle new (car tg) (cadr tg) (ed:OL:yes-p cfg "lt"))
)

;;; 양쪽: 객체 목록 → (원본처리수 실패수 새객체수 처리한원본목록)
(defun ed:OL:both-run (lst d join tg cfg / grp tmp rest new ok fail made e x done-l)
  (setq ok 0 fail 0 made 0 done-l nil)
  (if join
    (progn
      (setq grp (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LINE,ARC,LWPOLYLINE")) lst)
            rest (vl-remove-if '(lambda (x) (member x grp)) lst))
      (if grp
        (progn
          (setq tmp (ed:OL:joined-copies grp) new nil)
          (foreach x tmp (setq new (append new (ed:OL:both x d))))
          (ed:OL:kill tmp)
          (if new
            (progn (ed:OL:send new tg cfg) (setq ok (+ ok (length grp)) made (+ made (length new)) done-l grp))
            (setq fail (+ fail (length grp))))))
      (setq lst rest)))
  (foreach e lst
    (setq new (ed:OL:both e d))
    (if new
      (progn (ed:OL:send new tg cfg) (setq ok (1+ ok) made (+ made (length new)) done-l (cons e done-l)))
      (setq fail (1+ fail))))
  (list ok fail made done-l)
)

;;; ---------- 객체 하나 고르기 공통 (PK — 그룹 4, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BDE·BDC·OM·OL)을 함께 고칩니다.
;;; 객체 하나 고르기 → 객체 / nil (Enter)
;;;  빈 곳 클릭(ERRNO 7)이나 이 명령이 다루지 않는 종류의 객체는 다시 묻고, Enter 일 때만 nil
;;;  (ssget "_:S") 는 빈 곳 클릭과 Enter 를 구분하지 못해, 헛클릭에 설정 메뉴로 넘어가거나 명령이
;;;  끝났음 (관리자 CAD 시험 2026-11-01). ERRNO 방식은 ED_LCX 에서 LT 2027 동작 확인
(defun ed:OL:pick1 (msg types / s e done)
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
(defun c:ED_OL (/ *error* st cfg c2 run worked mode tg s ss pk e side d n new r eff
                  done skip fail made)
  (defun *error* (msg)
    (if e (vl-catch-all-apply 'redraw (list e 4)))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_OL] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_OL" ed:OL:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "PEDITACCEPT")))
  (setvar "CMDECHO" 0)
  (setvar "PEDITACCEPT" 1)
  (setq done 0 skip 0 fail 0 made 0 run T worked nil)
  (ed:c1:say "[ED_OL] Offset 후 레이어 지정 — 띄운 객체를 지정한 레이어(또는 현재 레이어)로 보냅니다")
  ;; 0.2.0 대화창이 먼저 (취소 = 끝). 0.3.0 [시작] 뒤에는 간격을 다시 묻지 않고 바로 객체 선택
  (cond ((ed:OL:no-dlg-p))
        ((setq c2 (ed:OL:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq mode (ed:c1:cfg-get cfg "mode") e nil
          d (ed:OL:num cfg "dist" 100.0) n (atoi (ed:c1:cfg-get cfg "cnt")))
    (if (< n 1) (setq n 1))
    (ed:c1:say (strcat "[ED_OL] " (ed:OL:mode-name mode) " · 레이어 " (ed:OL:lay-name cfg)
                       " · 간격 " (ed:OL:str d) (if (= mode "M") (strcat " · 개수 " (itoa n)) "")
                       (if (and (= mode "B") (ed:OL:yes-p cfg "half")) " (반씩)" "")
                       " — " (if (= mode "B") "띄울 객체 선택" "띄울 객체 하나 선택")
                       " (빈 상태 Enter = " (if worked "끝" "대화창") ")"))
    ;; 양쪽 방식은 여러 객체 선택, 일반·여러 번은 객체 하나 (빈 곳 클릭은 다시 묻기 — 0.1.1)
    (setq ss (if (= mode "B") (ssget ed:OL:*filter*) (ed:OL:pick1 "\n띄울 객체 선택: " (cdr (assoc 0 ed:OL:*filter*)))))
    (cond
      ((null ss)
        ;; 띄우기 전 빈 Enter = 대화창 다시 (취소 = 끝), 띄운 뒤 = 끝
        (cond (worked (setq run nil))
              ((ed:OL:no-dlg-p) (setq run nil))
              ((setq c2 (ed:OL:ask cfg)) (setq cfg c2))
              (T (setq run nil))))
      ((null (setq tg (ed:OL:target cfg))) nil)
      ;; 양쪽
      ((= mode "B")
        (setq pk (ed:OL:pick-list ss) skip (+ skip (cadr pk)))
        (if (car pk)
          (progn
            ;; 0.3.0 간격은 다시 묻지 않음 (대화창 값 그대로)
            (setq eff (if (ed:OL:yes-p cfg "half") (/ d 2.0) d)
                  r (ed:OL:both-run (car pk) eff (ed:OL:yes-p cfg "join") tg cfg)
                  worked T done (+ done (car r)) fail (+ fail (cadr r)) made (+ made (caddr r)))
            (if (ed:OL:yes-p cfg "del") (ed:OL:kill (cadddr r)))
            (ed:c1:say (strcat "  → 원본 " (itoa (car r)) "개를 양쪽 " (ed:OL:str eff) "씩 → " (car tg))))
          (ed:c1:say "  → 띄울 수 있는 객체가 없습니다 (잠긴 레이어·3D 폴리선 제외)")))
      ((ed:c1:locked-p ss) (setq skip (1+ skip)) (ed:c1:say "  → 잠긴 레이어 객체입니다."))
      ((not (ed:OL:ok-p ss)) (ed:c1:say "  → 3D 폴리선·메시는 띄울 수 없습니다."))
      ;; 일반·여러 번
      (T
        (setq e ss)
        (vl-catch-all-apply 'redraw (list e 3))
        (setq side (ed:OL:wcs (getpoint "\n띄울 쪽 점 지정 (Enter = 취소): ")))
        ;; 0.3.0 간격·개수는 다시 묻지 않음 (대화창 값 그대로 — 바꾸려면 띄우기 전 빈 Enter = 대화창)
        (vl-catch-all-apply 'redraw (list e 4))
        (if side
          (progn
            (setq new (if (= mode "M") (ed:OL:multi e d n side) (cdr (ed:OL:toward e d side))) worked T)
            (if new
              (progn
                (ed:OL:send new tg cfg)
                (setq done (1+ done) made (+ made (length new)))
                (ed:c1:say (strcat "  → 새 객체 " (itoa (length new)) " → " (car tg)))
                (if (ed:OL:yes-p cfg "del") (entdel e)))
              (progn
                (setq fail (1+ fail))
                (ed:c1:say "  → 띄우지 못했습니다 (방향점이 객체 위에 있거나, 안쪽으로 간격이 너무 큼)")))))
        (setq e nil))))
  (if worked
    (progn
      (ed:c1:report "ED_OL" done skip fail)
      (ed:c1:say (strcat "  새로 만든 객체 " (itoa made)))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] Offset 후 레이어 지정 로드 완료 — 명령: ED_OL")
(princ)
