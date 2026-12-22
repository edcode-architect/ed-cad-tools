;;;@ID        ED_BP
;;;@이름      점에서 끊기
;;;@분류      Modify
;;;@명령      ED_BP
;;;@유형      A
;;;@버전      0.1.15
;;;@기준버전  0.1.14
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.15 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.14 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.13 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.12 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.11 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.10 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.9 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.8 기능 이름만 바꿈 - '한 점에서 객체 끊기' → '점에서 끊기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.7 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.6 닫힌 폴리선의 시작 꼭짓점 근처 틈 끊기에서 긴 쪽이 지워지던 문제 — 시작점을 반대편 정점으로 옮긴 뒤 끊음 (관리자 CAD 시험·자동 시험 BP-T10, 2026-11-01)
;;;            0.1.5 객체 하나 고르기를 entsel+ERRNO 로 — 빈 곳 클릭은 다시 묻고 Enter 만 메뉴·끝 (관리자 CAD 시험 2026-11-01)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 객체를 지정한 점에서 끊습니다. 여유 간격을 정하면 그 점을 가운데로 그만큼 틈을 냅니다.
;;; 사용법 : ED_BP → 객체 하나 선택 → 끊을 점 → 계속 …  작업 전 빈 Enter = 설정·종료, 작업 뒤 = 끝
;;; 대상   : 선·호·열린 폴리선·스플라인·타원호. 원·닫힌 객체는 여유 간격이 있을 때만 (한 점 끊기는 CAD에서 불가)
;;; 동작   : 틈 0 = BREAK 한 점(@), 틈 > 0 = 곡선 길이로 앞뒤 절반씩 두 점 BREAK (LT 2027 사전 시험 P1·P2)
;;; 끊을 점: 객체 밖의 점이면 객체 위의 가장 가까운 자리 (CAD BREAK와 같음). 오스냅은 사용자 설정 그대로
;;; 기억   : 여유 간격, 고정/끊을 때마다 묻기
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [선 공통 LN]은 ED_EA·EI·EB·EN·PD·FM·BP·BT가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:BP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_BP — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝을 옮긴 뒤 남아야 하는 최소 길이 (도면 단위)
(setq ed:BP:*min-len* 1e-6)

;;; ---------- 선 공통 (LN — 그룹 4 묶음 1, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_EA·EI·EB·EN·PD·FM·BP·BT)을 함께 고칩니다.

(defun ed:BP:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:BP:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 2차원 벡터 계산 (z 는 버림)
(defun ed:BP:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:BP:addv (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:BP:scl (v k) (list (* (car v) k) (* (cadr v) k)))
(defun ed:BP:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:BP:vlen (v) (sqrt (ed:BP:dot v v)))
(defun ed:BP:unit (v / l)
  (setq l (ed:BP:vlen v))
  (if (> l 1e-9) (ed:BP:scl v (/ 1.0 l)))
)
(defun ed:BP:p2 (p) (list (car p) (cadr p)))

;;; 점 p 에서 무한 직선 a-b 에 내린 수선의 발 (2차원)
(defun ed:BP:proj (p a b / d u)
  (setq d (ed:BP:sub b a) u (ed:BP:unit d))
  (if u (ed:BP:addv (ed:BP:p2 a) (ed:BP:scl u (ed:BP:dot (ed:BP:sub p a) u))))
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:BP:wcs (p) (if p (trans p 1 0)))

;;; 폴리선의 정점 목록 ((x y) …)과 볼록 값 목록
(defun ed:BP:pl-data (ed / pts bs x)
  (foreach x ed
    (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (list (reverse pts) (reverse bs))
)

;;; 평면(돌출 방향 0,0,1)에 놓인 객체인가
(defun ed:BP:flat-p (ed / z)
  (setq z (cdr (assoc 210 ed)))
  (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
)

;;; 선 정보: (list 시작점 끝점 시작쪽이웃점 끝쪽이웃점 시작가능 끝가능)
;;;  선(LINE)은 두 끝, 열린 폴리선은 첫·마지막 구간이 곧은 선일 때 그 끝만
;;;  다룰 수 없으면 nil (닫힌 폴리선, 기울어진 평면, 정점 1개)
(defun ed:BP:info (e / ed tp d pts bs n z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)) T T))
    ((and (= tp "LWPOLYLINE") (ed:BP:flat-p ed)
          (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq d (ed:BP:pl-data ed) pts (car d) bs (cadr d) n (length pts)
            z (cond ((cdr (assoc 38 ed))) (0.0)))
      (if (>= n 2)
        (list (append (car pts) (list z)) (append (last pts) (list z))
              (append (cadr pts) (list z)) (append (nth (- n 2) pts) (list z))
              (equal (car bs) 0.0 1e-9) (equal (nth (- n 2) bs) 0.0 1e-9)))))
)

;;; 끝점 바꾸기: which 0 = 시작, 1 = 끝. 성공하면 T
(defun ed:BP:set-end (e which p / ed tp old new k cnt idx x)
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
(defun ed:BP:end-seg (inf which)
  (if (= which 0) (cons (car inf) (caddr inf)) (cons (cadr inf) (nth 3 inf)))
)
(defun ed:BP:end-ok (inf which) (if (= which 0) (nth 4 inf) (nth 5 inf)))

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:BP:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:BP:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:BP:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 선택 집합 → 객체 목록과 잠긴 레이어 개수: (목록 . 잠김수)
(defun ed:BP:unlocked (ss / i e lst n)
  (setq i 0 n 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (ed:c1:locked-p e) (setq n (1+ n)) (setq lst (cons e lst)))))
  (cons (reverse lst) n)
)

;;; 결과 안내 한 줄
(defun ed:BP:msg (done label skip fail kind / s)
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
(defun ed:BP:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; BREAK: 객체 e 를 월드 좌표 점 p1 ~ p2 사이에서 끊음 (p2 가 nil 이면 한 점) → T / nil
;;;  0.1.0~0.1.1 은 (BREAK e "_F" "_non" p1 "_non" p2) 로 넘겨 객체마다 "유효하지 않은 점"이
;;;  한 번씩 나왔음 (끊기는 됨, 관리자 CAD 시험 2026-10-31). 원인 토큰은 확정 못함
;;;  → AutoLISP 표준 방식: 객체를 (객체 첫점) 으로 넘기면 그 점이 첫 끊기점이 됨. "_F"·"_non" 을 쓰지 않음
;;;  → 점이 오스냅에 끌려가지 않게 명령 동안만 OSMODE 0, 끝나면 바로 되돌림
;;;  2026-11-01: 둘째 점이 없을 때 "@"(= LASTPOINT) 대신 첫 점을 다시 넘김 — getpoint 는 LASTPOINT 를
;;;  바꾸지 않아, 직전 명령의 마지막 점까지 엉뚱한 범위가 잘렸음 (자동 시험 LP-X1·BP-X2)
(defun ed:BP:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:BP:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans (if p2 p2 p1) 0 1))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:BP:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; 끊을 수 있는 곡선인가: 선·호·열린 폴리선·스플라인·타원호 (원·닫힌 객체는 closed 로 따로)
;;;  → 'open / 'closed / nil
(defun ed:BP:curve-kind (e / ed tp)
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
(defun ed:BP:around (e p d / q dist len a b)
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
;;;   gap  : 여유 간격 = 끊는 점을 가운데로 한 전체 틈 폭 (0 = 틈 없이 한 점에서 끊기)
;;;   mode : fix = 정한 간격으로 바로 끊음 / ask = 끊을 때마다 간격을 물음
(setq ed:BP:*defaults* '(("gap" . "0") ("mode" . "fix")))

(defun ed:BP:mode-name (m) (if (= m "ask") "끊을 때마다 묻기" "고정"))

;;; 목록 앞 n 개 / 앞 n 개를 뺀 나머지
(defun ed:BP:take (l n / out) (repeat n (setq out (cons (car l) out) l (cdr l))) (reverse out))
(defun ed:BP:drop (l n) (repeat n (setq l (cdr l))) l)

;;; 틈의 두 점이 곡선의 시작점을 사이에 두는가 (첫 점의 매개변수가 둘째 점보다 큼)
(defun ed:BP:wrap-p (e pts)
  (> (vlax-curve-getParamAtPoint e (car pts)) (vlax-curve-getParamAtPoint e (cadr pts)))
)

;;; 경량 폴리선의 정점 순서를 k 칸 돌림 → T / nil (닫힌 폴리선의 시작점만 옮기고 모양은 그대로)
;;;  정점마다 10(점) 40·41(폭) 42(볼록) 91(정점 번호)을 한 묶음으로 옮김
(defun ed:BP:lw-rotate (e k / ed head vs tail cur st x n)
  (setq ed (entget e) st 'head)
  (foreach x ed
    (cond
      ((= (car x) 10)
        (if cur (setq vs (cons (reverse cur) vs)))
        (setq cur (list x) st 'v))
      ((and (eq st 'v) (member (car x) '(40 41 42 91))) (setq cur (cons x cur)))
      ((eq st 'head) (setq head (cons x head)))
      (T
        (if cur (setq vs (cons (reverse cur) vs) cur nil))
        (setq st 'tail tail (cons x tail)))))
  (if cur (setq vs (cons (reverse cur) vs)))
  (setq vs (reverse vs) n (length vs))
  (if (and (> n 2) (> (setq k (rem k n)) 0)
           (entmod (append (reverse head)
                           (apply 'append (append (ed:BP:drop vs k) (ed:BP:take vs k)))
                           (reverse tail))))
    (progn (entupd e) T))
)

;;; 한 객체를 점 p 에서 끊기 → 'done / 'closed / 'fail
;;;  틈 0: BREAK 첫 점 = 둘째 점 — 원본은 남고 나머지 조각이 새 객체 (사전 시험 P1)
;;;  틈 > 0: 곡선 길이로 앞뒤 gap/2 점을 구해 BREAK 두 점 (사전 시험 P2, 호도 순서 무관)
;;;  0.1.6: 닫힌 폴리선에서 틈이 시작 꼭짓점을 사이에 두면, CAD BREAK 는 시작점을 넘지 않고 두 점 사이의
;;;   긴 쪽을 지움 (자동 시험 BP-T10, 관리자 CAD 시험 2026-11-01 — 사각 시작 꼭짓점에서 모서리만 남음)
;;;   → 시작점을 반대편 정점으로 옮긴 뒤 다시 계산 (BP-T10·T15~T18). 원은 그대로 됨 (BP-T14)
;;;   타원은 원과 같은 방식으로 다룸 (자동 시험 없음). 옛 폴리선·스플라인은 시작점을 옮기지 못하므로
;;;   '시작점 근처' 안내 후 끊지 않음
(defun ed:BP:one (e p gap / kind pts tp)
  (setq kind (ed:BP:curve-kind e) tp (cdr (assoc 0 (entget e))))
  (cond
    ((null kind) 'fail)
    ;; 원·닫힌 객체는 한 점에서 끊을 수 없음 (CAD에 360° 호가 없음). 틈이 있으면 두 점으로
    ((and (eq kind 'closed) (<= gap 0.0)) 'closed)
    ((<= gap 0.0)
      (if (ed:BP:brk e (vlax-curve-getClosestPointTo e p) nil) 'done 'fail))
    ((setq pts (ed:BP:around e p (/ gap 2.0)))
      (if (and (eq kind 'closed) (not (wcmatch tp "CIRCLE,ELLIPSE")) (ed:BP:wrap-p e pts))
        (if (and (= tp "LWPOLYLINE")
                 (ed:BP:lw-rotate e (/ (fix (+ 0.5 (vlax-curve-getEndParam e))) 2)))
          (setq pts (ed:BP:around e p (/ gap 2.0)))
          (progn (setq pts nil) (ed:c1:say "  → 닫힌 객체의 시작점 근처라 끊지 못했습니다. 조금 옆을 찍으세요."))))
      (if (and pts (ed:BP:brk e (car pts) (cadr pts))) 'done 'fail))
    (T 'fail))
)

(defun ed:BP:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_BP 설정] 여유 간격 " (ed:BP:str (ed:BP:num cfg "gap" 0.0))
                       " / " (ed:BP:mode-name (ed:c1:cfg-get cfg "mode"))))
    (initget "G M X")
    (setq kw (getkword "\n바꿀 항목 [여유 간격(G)/고정·묻기(M)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "G")
        (initget 4)
        (if (setq v (getdist (strcat "\n여유 간격 (끊는 점 중심 전체 틈, 0 = 한 점) <"
                                     (ed:BP:str (ed:BP:num cfg "gap" 0.0)) ">: ")))
          (setq cfg (ed:c1:cfg-set cfg "gap" (ed:BP:str v)))))
      ((= kw "M") (setq cfg (ed:c1:cfg-set cfg "mode" (if (= (ed:c1:cfg-get cfg "mode") "ask") "fix" "ask"))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_BP" cfg)))
  cfg
)

;;; ---------- 객체 하나 고르기 공통 (PK — 그룹 4, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BDE·BDC·OM·OL)을 함께 고칩니다.
;;; 객체 하나 고르기 → 객체 / nil (Enter)
;;;  빈 곳 클릭(ERRNO 7)이나 이 명령이 다루지 않는 종류의 객체는 다시 묻고, Enter 일 때만 nil
;;;  (ssget "_:S") 는 빈 곳 클릭과 Enter 를 구분하지 못해, 헛클릭에 설정 메뉴로 넘어가거나 명령이
;;;  끝났음 (관리자 CAD 시험 2026-11-01). ERRNO 방식은 ED_LCX 에서 LT 2027 동작 확인
(defun ed:BP:pick1 (msg types / s e done)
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
(setq ed:BP:*filter* '((0 . "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE,SPLINE,ELLIPSE")))

(defun c:ED_BP (/ *error* st cfg run s e p gap r v kw done skip fail worked)
  (defun *error* (msg)
    (if e (vl-catch-all-apply 'redraw (list e 4)))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_BP] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_BP" ed:BP:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T worked nil)
  (ed:c1:say "[ED_BP] 점에서 끊기 — 객체 선택 → 끊을 점 (선·호·폴리선·스플라인·타원호)")
  (while run
    (setq gap (ed:BP:num cfg "gap" 0.0) e nil)
    ;; 객체 하나 고르기 — ed:BP:pick1 (빈 곳 클릭은 다시 묻고 Enter 만 메뉴·끝)
    ;; 0.1.3 의 (ssget "_:S") 는 빈 곳 클릭도 Enter 로 받아 메뉴로 넘어가거나 명령이 끝났음 (0.1.5)
    (ed:c1:say (strcat "[ED_BP] 여유 간격 " (ed:BP:str gap) " (" (ed:BP:mode-name (ed:c1:cfg-get cfg "mode"))
                       ") — 끊을 객체 하나 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq s (ed:BP:pick1 "\n끊을 객체 선택: " (cdr (assoc 0 ed:BP:*filter*))))
    (cond
      ((null s)
        (if worked
          (setq run nil)
          (progn
            (initget "S X")
            (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
            (if (= kw "S") (setq cfg (ed:BP:settings cfg)) (setq run nil)))))
      ((ed:c1:locked-p s) (setq skip (1+ skip)) (ed:c1:say "  → 잠긴 레이어 객체입니다."))
      (T
        (setq e s)
        (vl-catch-all-apply 'redraw (list e 3))
        ;; 끊을 점은 어디든 받음: 객체 밖의 점이면 객체 위의 가장 가까운 자리에서 끊음
        ;; (CAD 기본 BREAK 와 같음 — 다른 객체의 끝점 등을 오스냅으로 찍어 그 위치에 맞춰 끊는 용도)
        ;; 오스냅은 사용자 설정 그대로 (끄려면 F3 또는 Shift+우클릭 '없음')
        ;; 0.1.1 의 '객체 위의 점만' 제한은 이 쓰임을 막아 0.1.2 에서 되돌림 (관리자 결정 2026-10-31)
        (setq p (getpoint "\n끊을 점 지정 (객체 밖의 점이면 가장 가까운 자리에서 끊음, Enter = 취소): "))
        (vl-catch-all-apply 'redraw (list e 4))
        (if p
          (progn
            (setq p (trans p 1 0))
            (if (= (ed:c1:cfg-get cfg "mode") "ask")
              (progn
                (initget 4)
                (if (setq v (getdist (strcat "\n여유 간격 <" (ed:BP:str gap) ">: ")))
                  (setq gap v cfg (ed:c1:cfg-set cfg "gap" (ed:BP:str v))))
                (ed:c1:cfg-save "ED_BP" cfg)))
            (setq r (ed:BP:one e p gap) worked T)
            (cond ((eq r 'done) (setq done (1+ done)))
                  ((eq r 'closed) (ed:c1:say "  → 원·닫힌 객체는 한 점에서 끊을 수 없습니다. 여유 간격을 넣으세요 (S)."))
                  (T (setq fail (1+ fail)) (ed:c1:say "  → 끊지 못했습니다 (지원하지 않는 객체이거나 점이 끝에 있음)."))))))))
  (if worked (ed:c1:report "ED_BP" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 점에서 끊기 로드 완료 — 명령: ED_BP")
(princ)
