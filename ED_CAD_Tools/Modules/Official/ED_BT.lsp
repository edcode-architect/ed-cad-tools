;;;@ID        ED_BT
;;;@이름      선 묶음 구간 끊기
;;;@분류      Modify
;;;@명령      ED_BT
;;;@유형      A
;;;@버전      0.1.14
;;;@기준버전  0.1.13
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.14 기준선으로 끊기(B) 더함 - 시작점 질문에서 B → 기준선을 선택하면 선택한 선을 기준선과 만나는 자리마다 한 점에서 끊음 (기준선은 여러 개, 끊지 않음) (관리자 요청 2026-12-24) / 0.1.13 화면 글자 정리 ('고름' → '선택') (2026-12-24) / 0.1.12 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.11 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.10 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.8 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.7 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.6 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.5 기능 이름만 바꿈 - '여러 선 두 점 사이 끊기' → '선 묶음 구간 끊기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.4 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.3 명령 실행 공통(CMD) 블록 갱신 — ED_BP 0.1.4와 같은 수정 (이 명령의 동작은 바뀌지 않음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 선들을 두 점 사이에서 한꺼번에 끊습니다. 같은 선택으로 여러 자리를 계속 끊을 수 있습니다.
;;; 사용법 : ED_BT → 선 선택 → 시작점 → 끝점 → (계속 두 점) … Enter = 다음 선택. 작업 전 빈 Enter = 설정
;;; 동작   : 두 점에서 각 선에 가장 가까운 점(선은 수선의 발) 사이를 BREAK. 끊어 생긴 조각도 다음 끊기 대상
;;; 기준선 : 시작점 질문에서 B → 기준선 선택(여러 개) = 선택한 선을 기준선과 만나는 자리마다 한 점에서 끊음 (틈 없음)
;;;          기준선은 그대로. 끝이 기준선에 닿기만 한 선은 끊지 않음
;;; 연결선 : 켜면 끊은 자리 양쪽을 연결 레이어(예: 벽선)의 가장 바깥 두 선끼리 이음 (기본 끔).
;;;          연결 레이어는 처음 이을 때 선 하나를 찍어 정하고 기억 (설정 W로 다시 고름). 끊긴 선이 한 레이어뿐이면 그 레이어
;;; 기억   : 연결선, 제외 레이어 (기본 *CEN*,*CNTL*)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [선 공통 LN]은 ED_EA·EI·EB·EN·PD·FM·BP·BT가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:BT: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_BT — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝을 옮긴 뒤 남아야 하는 최소 길이 (도면 단위)
(setq ed:BT:*min-len* 1e-6)

;;; ---------- 선 공통 (LN — 그룹 4 묶음 1, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_EA·EI·EB·EN·PD·FM·BP·BT)을 함께 고칩니다.

(defun ed:BT:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:BT:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 2차원 벡터 계산 (z 는 버림)
(defun ed:BT:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:BT:addv (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:BT:scl (v k) (list (* (car v) k) (* (cadr v) k)))
(defun ed:BT:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:BT:vlen (v) (sqrt (ed:BT:dot v v)))
(defun ed:BT:unit (v / l)
  (setq l (ed:BT:vlen v))
  (if (> l 1e-9) (ed:BT:scl v (/ 1.0 l)))
)
(defun ed:BT:p2 (p) (list (car p) (cadr p)))

;;; 점 p 에서 무한 직선 a-b 에 내린 수선의 발 (2차원)
(defun ed:BT:proj (p a b / d u)
  (setq d (ed:BT:sub b a) u (ed:BT:unit d))
  (if u (ed:BT:addv (ed:BT:p2 a) (ed:BT:scl u (ed:BT:dot (ed:BT:sub p a) u))))
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:BT:wcs (p) (if p (trans p 1 0)))

;;; 폴리선의 정점 목록 ((x y) …)과 볼록 값 목록
(defun ed:BT:pl-data (ed / pts bs x)
  (foreach x ed
    (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (list (reverse pts) (reverse bs))
)

;;; 평면(돌출 방향 0,0,1)에 놓인 객체인가
(defun ed:BT:flat-p (ed / z)
  (setq z (cdr (assoc 210 ed)))
  (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
)

;;; 선 정보: (list 시작점 끝점 시작쪽이웃점 끝쪽이웃점 시작가능 끝가능)
;;;  선(LINE)은 두 끝, 열린 폴리선은 첫·마지막 구간이 곧은 선일 때 그 끝만
;;;  다룰 수 없으면 nil (닫힌 폴리선, 기울어진 평면, 정점 1개)
(defun ed:BT:info (e / ed tp d pts bs n z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)) T T))
    ((and (= tp "LWPOLYLINE") (ed:BT:flat-p ed)
          (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq d (ed:BT:pl-data ed) pts (car d) bs (cadr d) n (length pts)
            z (cond ((cdr (assoc 38 ed))) (0.0)))
      (if (>= n 2)
        (list (append (car pts) (list z)) (append (last pts) (list z))
              (append (cadr pts) (list z)) (append (nth (- n 2) pts) (list z))
              (equal (car bs) 0.0 1e-9) (equal (nth (- n 2) bs) 0.0 1e-9)))))
)

;;; 끝점 바꾸기: which 0 = 시작, 1 = 끝. 성공하면 T
(defun ed:BT:set-end (e which p / ed tp old new k cnt idx x)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (setq k (if (= which 0) 10 11)
            old (cdr (assoc k ed))
            new (list (car p) (cadr p) (caddr old)))
      (if (entmod (subst (cons k new) (assoc k ed) ed)) T))
    ((= tp "LWPOLYLINE")
      ;; 몇 번째 10 을 바꿀지: 시작 = 첫째, 끝 = 마지막
      (setq cnt 0)
      (foreach x ed (if (= (car x) 10) (setq cnt (1+ cnt))))
      (setq idx (if (= which 0) 1 cnt) cnt 0)
      (setq new (mapcar '(lambda (x)
                           (if (= (car x) 10)
                             (progn (setq cnt (1+ cnt))
                                    (if (= cnt idx) (list 10 (car p) (cadr p)) x))
                             x))
                        ed))
      (if (entmod new) (progn (entupd e) T))))
)

;;; 선의 끝 which 가 있는 구간 (끝점 . 이웃점)
(defun ed:BT:end-seg (inf which)
  (if (= which 0) (cons (car inf) (caddr inf)) (cons (cadr inf) (nth 3 inf)))
)
(defun ed:BT:end-ok (inf which) (if (= which 0) (nth 4 inf) (nth 5 inf)))

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:BT:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:BT:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:BT:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 선택 집합 → 객체 목록과 잠긴 레이어 개수: (목록 . 잠김수)
(defun ed:BT:unlocked (ss / i e lst n)
  (setq i 0 n 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (ed:c1:locked-p e) (setq n (1+ n)) (setq lst (cons e lst)))))
  (cons (reverse lst) n)
)

;;; 결과 안내 한 줄
(defun ed:BT:msg (done label skip fail kind / s)
  (setq s (strcat "  → " label " " (itoa done)))
  (if (> kind 0) (setq s (strcat s ", 다룰 수 없는 객체 " (itoa kind))))
  (if (> skip 0) (setq s (strcat s ", 잠긴 레이어 " (itoa skip))))
  (if (> fail 0) (setq s (strcat s ", 실패 " (itoa fail))))
  (ed:c1:say s)
)
;;; ---------- 선 공통 끝 ----------

;;; ---------- 명령 실행 공통 (CMD — 그룹 4 묶음 1b, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(BP·BT·HB)을 함께 고칩니다.

;;; CAD 명령 실행 → T / nil. command-s 를 vl-catch-all-apply 로 감싸 오류가 나도 멈추지 않음
;;; (LT 2027 사전 확인 시험 ED_MODPROBE 0.1.1: BREAK·BREAKATPOINT·DRAWORDER 동작 확인)
(defun ed:BT:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; BREAK: 객체 e 를 월드 좌표 점 p1 ~ p2 사이에서 끊음 (p2 가 nil 이면 한 점) → T / nil
;;;  0.1.0~0.1.1 은 (BREAK e "_F" "_non" p1 "_non" p2) 로 넘겨 객체마다 "유효하지 않은 점"이
;;;  한 번씩 나왔음 (끊기는 됨, 관리자 CAD 시험 2026-10-31). 원인 토큰은 확정 못함
;;;  → AutoLISP 표준 방식: 객체를 (객체 첫점) 으로 넘기면 그 점이 첫 끊기점이 됨. "_F"·"_non" 을 쓰지 않음
;;;  → 점이 오스냅에 끌려가지 않게 명령 동안만 OSMODE 0, 끝나면 바로 되돌림
;;;  2026-11-01: 둘째 점이 없을 때 "@"(= LASTPOINT) 대신 첫 점을 다시 넘김 — getpoint 는 LASTPOINT 를
;;;  바꾸지 않아, 직전 명령의 마지막 점까지 엉뚱한 범위가 잘렸음 (자동 시험 LP-X1·BP-X2)
(defun ed:BT:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:BT:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans (if p2 p2 p1) 0 1))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:BT:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; 끊을 수 있는 곡선인가: 선·호·열린 폴리선·스플라인·타원호 (원·닫힌 객체는 closed 로 따로)
;;;  → 'open / 'closed / nil
(defun ed:BT:curve-kind (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((wcmatch tp "LINE,ARC") 'open)
    ((= tp "CIRCLE") 'closed)
    ((wcmatch tp "LWPOLYLINE,POLYLINE,SPLINE")
      (if (= 1 (logand 1 (cdr (assoc 70 ed)))) 'closed 'open))
    ((= tp "ELLIPSE")
      (if (equal (rem (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2.0 pi)) 0.0 1e-9) 'closed 'open)))
)

;;; 곡선 위 점 p 에서 앞뒤로 d 만큼 떨어진 두 점 (곡선 길이 기준) → (p1 p2) / nil
;;;  열린 곡선은 끝을 넘지 않게 자름. 닫힌 곡선은 시작점을 넘으면 한 바퀴 돌려 이어감
;;;  (2026-11-01: 닫힌 곡선도 끝에서 잘라 시작점 근처의 틈이 한쪽만 생겼음 — 자동 시험 BP-X1)
(defun ed:BT:around (e p d / q dist len a b)
  (setq q (vlax-curve-getClosestPointTo e p)
        dist (vlax-curve-getDistAtPoint e q)
        len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))
  (if (and dist len)
    (progn
      (setq a (- dist d) b (+ dist d))
      (if (and (vlax-curve-isClosed e) (< (* 2.0 d) len))
        (progn
          (if (< a 0.0) (setq a (+ a len)))
          (if (> b len) (setq b (- b len))))
        (setq a (max 0.0 a) b (min len b)))
      (if (> (abs (- b a)) 1e-9)
        (list (vlax-curve-getPointAtDist e a) (vlax-curve-getPointAtDist e b)))))
)
;;; ---------- 명령 실행 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   join : 1 = 끊은 자리 양쪽 끝을 바깥 두 선 사이 연결선으로 닫음 (벽 개구부) / 0 = 안 함
;;;   excl : 제외할 레이어 (와일드카드, 쉼표로 여러 개)
;;;   jlay : 연결선을 그을 선의 레이어 (처음 한 번 골라 기억, 설정 W 로 다시 고름)
(setq ed:BT:*defaults* '(("join" . "0") ("excl" . "*CEN*,*CNTL*") ("jlay" . "")))
(setq ed:BT:*filter* '((0 . "LINE,ARC,LWPOLYLINE,SPLINE")))
;;; 기준선으로 쓰는 객체 · 만난 점이 선의 끝에서 이보다 가까우면 끊지 않음 (도면 단위)
(setq ed:BT:*base-filter* '((0 . "LINE,ARC,CIRCLE,ELLIPSE,LWPOLYLINE,POLYLINE,SPLINE,XLINE,RAY")))
(setq ed:BT:*on-tol* 1e-4)
(setq ed:BT:*hl* nil)

(defun ed:BT:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:BT:onoff (cfg key) (if (ed:BT:yes-p cfg key) "켬" "끔"))

(defun ed:BT:excl-p (e pat)
  (and pat (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) (strcase pat)))
)

;;; 객체 e 위에서 두 점 p1 p2 에 가장 가까운 점 → (q1 q2) / nil (둘이 같으면 nil)
;;;  선은 수선의 발(선 밖이면 끝점), 호는 중심 방향 투영
(defun ed:BT:feet (e p1 p2 / q1 q2)
  (setq q1 (vlax-curve-getClosestPointTo e p1) q2 (vlax-curve-getClosestPointTo e p2))
  (if (and q1 q2 (> (distance q1 q2) 1e-6)) (list q1 q2))
)

;;; 목록의 객체를 두 점 사이에서 끊기 → (끊은목록 새목록 실패수)
;;;  끊은 뒤 새로 생긴 조각도 다음 끊기 대상에 넣음 (같은 선택으로 계속 끊을 수 있게)
(defun ed:BT:cut (lst p1 p2 / e q e0 done new fail)
  (setq fail 0)
  (foreach e lst
    (if (and (entget e) (setq q (ed:BT:feet e p1 p2)))
      (progn
        (setq e0 (entlast))
        (if (ed:BT:brk e (car q) (cadr q))
          (setq done (cons (list e (car q) (cadr q)) done)
                new (append new (ed:BT:after e0)))
          (setq fail (1+ fail))))))
  (list (reverse done) new fail)
)

;;; ---------- 기준선으로 끊기 (0.1.14) ----------
;;; 객체 a·b 가 만나는 점 목록 (월드, 늘리지 않음)
(defun ed:BT:meets (a b / r out)
  (setq r (vl-catch-all-apply 'vlax-invoke (list (ed:BT:obj a) 'IntersectWith (ed:BT:obj b) acExtendNone)))
  (if (and (not (vl-catch-all-error-p r)) (listp r))
    (while (cddr r) (setq out (cons (list (car r) (cadr r) (caddr r)) out) r (cdddr r))))
  (reverse out)
)
;;; 점 p 가 곡선 e 위에 있고 두 끝이 아닌가
(defun ed:BT:inside-p (e p / q)
  (and (setq q (vlax-curve-getClosestPointTo e p))
       (< (distance p q) ed:BT:*on-tol*)
       (> (distance p (vlax-curve-getStartPoint e)) ed:BT:*on-tol*)
       (> (distance p (vlax-curve-getEndPoint e)) ed:BT:*on-tol*))
)
;;; 선택 세트 → 객체 목록 (잠긴 레이어도 기준선으로 씀 — 바꾸지 않으므로)
(defun ed:BT:base-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
;;; 목록의 선을 기준선들과 만나는 점마다 끊기 → (끊은자리수 새목록 실패수 만난선수)
(defun ed:BT:cut-base (lst bases / ps pts hit e0 n fail new met)
  (setq n 0 fail 0 met 0)
  (foreach e lst
    (if (and (entget e) (not (member e bases)))
      (progn
        (setq pts nil ps (list e))
        (foreach b bases (setq pts (append pts (ed:BT:meets e b))))
        (setq pts (vl-remove-if-not '(lambda (p) (ed:BT:inside-p e p)) pts))
        (if pts (setq met (1+ met)))
        (foreach p pts
          ;; 앞에서 끊어 생긴 조각 가운데 이 점이 든 것 (이미 끊긴 자리면 없음)
          (setq hit (vl-some '(lambda (x) (if (ed:BT:inside-p x p) x)) ps))
          (if hit
            (progn
              (setq e0 (entlast))
              (if (and (ed:BT:brk hit p nil) (setq hit (ed:BT:after e0)))
                (setq ps (append ps hit) new (append new hit) n (1+ n))
                (setq fail (1+ fail)))))))))
  (list n new fail met)
)
;;; 연결선 — 끊긴 선 가운데 '연결 레이어'의 선들만 골라, 벽 두께 방향으로 가장 바깥 두 선의
;;; 끊은 점끼리 잇습니다 (양쪽 2개).
;;;  0.1.0: 시작점에서의 거리로 바깥 선을 골라 비대칭 (관리자 CAD 시험)
;;;  0.1.1: 모든 선 중 가장 바깥(마감선)끼리 이음 → 관리자: 벽선(노란 선)끼리만 이어야 함
;;;  0.1.2: 레이어로 고름. 끊긴 선이 한 레이어뿐이면 그 레이어, 여러 레이어면 기억한 연결 레이어,
;;;         기억이 없거나 이번에 없으면 선 하나를 찍어 레이어를 정하고 기억
;;;  → (cfg . 이었으면 T) 를 돌려줌
(defun ed:BT:joins (done cfg / lays jl pick s u n srt a b x)
  (foreach x done
    (if (not (member (strcase (cdr (assoc 8 (entget (car x))))) lays))
      (setq lays (cons (strcase (cdr (assoc 8 (entget (car x))))) lays))))
  (setq jl (strcase (ed:c1:cfg-get cfg "jlay")))
  (cond
    ((= (length lays) 1) (setq jl (car lays)))
    ((not (member jl lays))
      (ed:c1:say "  연결선을 그을 선(예: 벽선)을 하나 찍으세요. 그 레이어의 가장 바깥 두 선을 잇고, 다음부터 기억합니다.")
      (setq s (entsel "\n연결할 레이어의 선 선택 (Enter = 이번에는 잇지 않음): "))
      (setq jl (if s (strcase (cdr (assoc 8 (entget (car s)))))))
      (if jl (progn (setq cfg (ed:c1:cfg-set cfg "jlay" jl)) (ed:c1:cfg-save "ED_BT" cfg)))))
  (setq pick (vl-remove-if-not '(lambda (x) (= (strcase (cdr (assoc 8 (entget (car x))))) jl)) done))
  (if (>= (length pick) 2)
    (progn
      ;; 끊은 구간 방향(q1→q2)의 법선 방향 위치로 정렬해 양쪽 가장 바깥 선을 고름
      (setq u (ed:BT:unit (ed:BT:sub (caddr (car pick)) (cadr (car pick)))))
      (if (null u) (setq u '(1.0 0.0)))
      (setq n (list (- (cadr u)) (car u))
            srt (vl-sort pick '(lambda (x y) (< (ed:BT:dot (cadr x) n) (ed:BT:dot (cadr y) n))))
            a (car srt) b (last srt))
      (foreach k '(1 2)
        (entmakex (list '(0 . "LINE") (cons 8 (cdr (assoc 8 (entget (car a))))) (cons 10 (nth k a)) (cons 11 (nth k b)))))
      (cons cfg T))
    (progn
      (if jl (ed:c1:say (strcat "  → 연결 레이어 [" jl "] 의 끊긴 선이 2개가 안 되어 잇지 않음")))
      (cons cfg nil)))
)

(defun ed:BT:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_BT 설정] 끊은 자리 연결선 " (ed:BT:onoff cfg "join")
                       " / 연결 레이어 " (if (= (ed:c1:cfg-get cfg "jlay") "") "(처음 이을 때 선택)" (ed:c1:cfg-get cfg "jlay"))
                       " / 제외 레이어 " (ed:c1:cfg-get cfg "excl")))
    (initget "J W L X")
    (setq kw (getkword "\n바꿀 항목 [연결선(J)/연결 레이어 다시 선택(W)/제외 레이어(L)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "J") (setq cfg (ed:c1:cfg-set cfg "join" (if (ed:BT:yes-p cfg "join") "0" "1"))))
      ((= kw "W") (setq cfg (ed:c1:cfg-set cfg "jlay" "")) (ed:c1:say "  → 다음에 이을 때 선을 찍어 고릅니다."))
      ((= kw "L")
        (setq v (getstring T (strcat "\n제외 레이어 (쉼표로 여러 개, * 사용, . 하나 = 없음) <" (ed:c1:cfg-get cfg "excl") ">: ")))
        (cond ((= v ".") (setq cfg (ed:c1:cfg-set cfg "excl" "")))
              ((/= v "") (setq cfg (ed:c1:cfg-set cfg "excl" v)))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_BT" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_BT (/ *error* st cfg run ss i e lst skip excl n p1 p2 res done fail worked kw jr)
  (defun *error* (msg)
    (ed:BT:hl ed:BT:*hl* nil)
    (setq ed:BT:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_BT] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_BT" ed:BT:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T worked nil)
  (while run
    (ed:c1:say (strcat "[ED_BT] 선 묶음 구간 끊기 — 연결선 " (ed:BT:onoff cfg "join")
                       " · 제외 레이어 " (ed:c1:cfg-get cfg "excl")
                       " — 끊을 선 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget ed:BT:*filter*))
    (if ss
      (progn
        (setq lst nil i 0 excl (ed:c1:cfg-get cfg "excl") n 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
                ((ed:BT:excl-p e excl) (setq n (1+ n)))
                ((eq (ed:BT:curve-kind e) 'open) (setq lst (cons e lst)))
                (T (setq n (1+ n)))))
        (if (> n 0) (ed:c1:say (strcat "  → 제외 레이어·닫힌 객체 " (itoa n) "개는 끊지 않음")))
        (if lst
          (progn
            (ed:BT:hl lst T)
            (setq ed:BT:*hl* lst)
            ;; 같은 선택으로 여러 자리를 계속 끊음 — Enter 면 다음 선택
            (while (progn (initget "B") (setq p1 (getpoint "\n끊기 시작점 지정 또는 [기준선으로 끊기(B)] (Enter = 다음 선택): ")))
              (if (= p1 "B")
                (progn
                  ;; 0.1.14 기준선과 만나는 자리마다 한 점에서 끊음
                  (ed:c1:say "  기준선 선택 (여러 개 가능, Enter = 선택 끝)")
                  (setq p2 nil res (ed:BT:base-list (ssget ed:BT:*base-filter*)))
                  (if res
                    (progn
                      (ed:BT:hl lst nil)
                      (setq res (ed:BT:cut-base lst res)
                            done (+ done (car res)) fail (+ fail (caddr res))
                            lst (append (vl-remove-if-not 'entget lst) (cadr res)))
                      (if (> (car res) 0) (setq worked T))
                      (ed:c1:say (if (> (cadddr res) 0)
                                   (strcat "  → 선 " (itoa (cadddr res)) "개를 기준선과 만나는 " (itoa (car res)) "자리에서 끊음")
                                   "  → 기준선과 만나는 선이 없습니다."))
                      (setq ed:BT:*hl* lst)
                      (ed:BT:hl lst T))))
                (setq p2 (getpoint p1 "\n끊기 끝점 지정: ")))
              (if p2
                (progn
                  (ed:BT:hl lst nil)
                  (setq res (ed:BT:cut lst (trans p1 1 0) (trans p2 1 0))
                        done (+ done (length (car res))) fail (+ fail (caddr res)) worked T
                        lst (append (vl-remove-if-not 'entget lst) (cadr res)))
                  (if (ed:BT:yes-p cfg "join")
                    (progn
                      (setq jr (ed:BT:joins (car res) cfg) cfg (car jr))
                      (if (cdr jr) (ed:c1:say (strcat "  → 끊은 자리 양쪽을 연결선으로 닫음 (레이어 " (ed:c1:cfg-get cfg "jlay") ")")))))
                  (ed:c1:say (strcat "  → 끊음 " (itoa (length (car res)))))
                  (setq ed:BT:*hl* lst)
                  (ed:BT:hl lst T))))
            (ed:BT:hl lst nil)
            (setq ed:BT:*hl* nil))))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:BT:settings cfg)) (setq run nil))))))
  (if worked (ed:c1:report "ED_BT" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 선 묶음 구간 끊기 로드 완료 — 명령: ED_BT")
(princ)
