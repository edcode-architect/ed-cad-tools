;;;@ID        ED_EI
;;;@이름      교차점 밖 길이 맞춤
;;;@분류      Modify
;;;@명령      ED_EI
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-31)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 기능 이름만 바꿈 - '교차점에서 선 길이 맞춤' → '교차점 밖 길이 맞춤' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 안내 문구만 바꿈 - 선 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 선들이 서로 만나는 교차점에서 끝까지의 길이를 모두 같게 맞춥니다 (중심선 정리).
;;; 사용법 : ED_EI → 선들 선택 → 끝마다 가장 가까운 교차점에서 길이만큼 남김. 작업 전 빈 Enter = 길이 변경
;;; 동작   : 원본 좌표를 먼저 모두 읽은 뒤 한꺼번에 고침 (고르는 순서와 관계없이 같은 결과)
;;;          상대 선의 몸통 위에서 만나는 교차점만 씀. 다른 선과 만나지 않는 끝은 그대로
;;; 기억   : 길이 (도면 단위)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [선 공통 LN]은 ED_EA·EI·EB·EN·PD·FM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:EI: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_EI — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝을 옮긴 뒤 남아야 하는 최소 길이 (도면 단위)
(setq ed:EI:*min-len* 1e-6)

;;; ---------- 선 공통 (LN — 그룹 4 묶음 1, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_EA·EI·EB·EN·PD·FM)을 함께 고칩니다.

(defun ed:EI:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:EI:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 2차원 벡터 계산 (z 는 버림)
(defun ed:EI:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:EI:addv (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:EI:scl (v k) (list (* (car v) k) (* (cadr v) k)))
(defun ed:EI:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:EI:vlen (v) (sqrt (ed:EI:dot v v)))
(defun ed:EI:unit (v / l)
  (setq l (ed:EI:vlen v))
  (if (> l 1e-9) (ed:EI:scl v (/ 1.0 l)))
)
(defun ed:EI:p2 (p) (list (car p) (cadr p)))

;;; 점 p 에서 무한 직선 a-b 에 내린 수선의 발 (2차원)
(defun ed:EI:proj (p a b / d u)
  (setq d (ed:EI:sub b a) u (ed:EI:unit d))
  (if u (ed:EI:addv (ed:EI:p2 a) (ed:EI:scl u (ed:EI:dot (ed:EI:sub p a) u))))
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:EI:wcs (p) (if p (trans p 1 0)))

;;; 폴리선의 정점 목록 ((x y) …)과 볼록 값 목록
(defun ed:EI:pl-data (ed / pts bs x)
  (foreach x ed
    (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (list (reverse pts) (reverse bs))
)

;;; 평면(돌출 방향 0,0,1)에 놓인 객체인가
(defun ed:EI:flat-p (ed / z)
  (setq z (cdr (assoc 210 ed)))
  (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
)

;;; 선 정보: (list 시작점 끝점 시작쪽이웃점 끝쪽이웃점 시작가능 끝가능)
;;;  선(LINE)은 두 끝, 열린 폴리선은 첫·마지막 구간이 곧은 선일 때 그 끝만
;;;  다룰 수 없으면 nil (닫힌 폴리선, 기울어진 평면, 정점 1개)
(defun ed:EI:info (e / ed tp d pts bs n z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)) T T))
    ((and (= tp "LWPOLYLINE") (ed:EI:flat-p ed)
          (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq d (ed:EI:pl-data ed) pts (car d) bs (cadr d) n (length pts)
            z (cond ((cdr (assoc 38 ed))) (0.0)))
      (if (>= n 2)
        (list (append (car pts) (list z)) (append (last pts) (list z))
              (append (cadr pts) (list z)) (append (nth (- n 2) pts) (list z))
              (equal (car bs) 0.0 1e-9) (equal (nth (- n 2) bs) 0.0 1e-9)))))
)

;;; 끝점 바꾸기: which 0 = 시작, 1 = 끝. 성공하면 T
(defun ed:EI:set-end (e which p / ed tp old new k cnt idx x)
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
(defun ed:EI:end-seg (inf which)
  (if (= which 0) (cons (car inf) (caddr inf)) (cons (cadr inf) (nth 3 inf)))
)
(defun ed:EI:end-ok (inf which) (if (= which 0) (nth 4 inf) (nth 5 inf)))

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:EI:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:EI:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:EI:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 선택 집합 → 객체 목록과 잠긴 레이어 개수: (목록 . 잠김수)
(defun ed:EI:unlocked (ss / i e lst n)
  (setq i 0 n 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (ed:c1:locked-p e) (setq n (1+ n)) (setq lst (cons e lst)))))
  (cons (reverse lst) n)
)

;;; 결과 안내 한 줄
(defun ed:EI:msg (done label skip fail kind / s)
  (setq s (strcat "  → " label " " (itoa done)))
  (if (> kind 0) (setq s (strcat s ", 다룰 수 없는 객체 " (itoa kind))))
  (if (> skip 0) (setq s (strcat s ", 잠긴 레이어 " (itoa skip))))
  (if (> fail 0) (setq s (strcat s ", 실패 " (itoa fail))))
  (ed:c1:say s)
)
;;; ---------- 선 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   len : 교차점에서 튀어나올 길이 (도면 단위) — 기억함
(setq ed:EI:*defaults* '(("len" . "150")))
(setq ed:EI:*filter* '((0 . "LINE,LWPOLYLINE")))
;;; 교차점이 선 끝에서 이보다 멀면(선 밖으로) 쓰지 않음 — 거의 평행한 선이 멀리 튀는 것 방지
(setq ed:EI:*max-reach* 100000.0)
;;; 교차점이 상대 선 몸통 위에 있는지 볼 때의 허용오차 (도면 단위)
(setq ed:EI:*tol* 0.01)

;;; 객체의 곧은 구간 목록 ((a . b) …) — 상대 선의 몸통으로 씀. 폴리선은 볼록 구간 제외
(defun ed:EI:segs (e / ed tp d pts bs i out z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (cons (ed:EI:p2 (cdr (assoc 10 ed))) (ed:EI:p2 (cdr (assoc 11 ed))))))
    ((and (= tp "LWPOLYLINE") (ed:EI:flat-p ed))
      (setq d (ed:EI:pl-data ed) pts (car d) bs (cadr d) i 0)
      (if (= 1 (logand 1 (cdr (assoc 70 ed))))
        (setq pts (append pts (list (car pts)))))
      (while (< (1+ i) (length pts))
        (if (equal (nth i bs) 0.0 1e-9)
          (setq out (cons (cons (nth i pts) (nth (1+ i) pts)) out)))
        (setq i (1+ i)))
      out))
)

;;; 점 x 가 선분 a-b 위에 있는가 (끝 포함, 허용오차 tol)
(defun ed:EI:on-seg (x a b tol)
  (equal (+ (distance a x) (distance x b)) (distance a b) tol)
)

;;; 선 하나의 새 끝점 계산 (원본 좌표만 사용) → ((which . 점) …) / nil
;;;  끝마다: 내 무한 직선과 다른 선 몸통의 교차점 중, 그 끝에 더 가까운 것 가운데 가장 가까운 것
(defun ed:EI:plan (e inf others len / p0 p1 a b best0 best1 d0 d1 o s x out dir)
  (setq p0 (ed:EI:p2 (car inf)) p1 (ed:EI:p2 (cadr inf)) best0 nil best1 nil)
  (foreach o others
    (foreach s (cdr o)
      (foreach which '(0 1)
        (setq a (ed:EI:p2 (car (ed:EI:end-seg inf which)))
              b (ed:EI:p2 (cdr (ed:EI:end-seg inf which)))
              x (inters a b (car s) (cdr s) nil))
        (if (and x (ed:EI:on-seg (ed:EI:p2 x) (car s) (cdr s) ed:EI:*tol*))
          (progn
            (setq x (ed:EI:p2 x) d0 (distance p0 x) d1 (distance p1 x))
            (cond
              ((and (= which 0) (< d0 d1) (< d0 ed:EI:*max-reach*)
                    (or (null best0) (< d0 (car best0))))
                (setq best0 (cons d0 x)))
              ((and (= which 1) (< d1 d0) (< d1 ed:EI:*max-reach*)
                    (or (null best1) (< d1 (car best1))))
                (setq best1 (cons d1 x)))))))))
  ;; 교차점에서 끝 쪽(바깥)으로 len 만큼
  (foreach which '(0 1)
    (setq x (if (= which 0) best0 best1))
    (if (and x (ed:EI:end-ok inf which))
      (progn
        (setq a (ed:EI:end-seg inf which)
              dir (ed:EI:unit (ed:EI:sub (car a) (cdr a))))
        (if dir
          (setq out (cons (cons which (ed:EI:addv (cdr x) (ed:EI:scl dir len))) out))))))
  out
)

;;; ---------- 명령 ----------
(defun c:ED_EI (/ *error* st cfg run ss first r lst len worked infos others plans e inf pl q
                  done skip fail kind none n0 n1 n2 n3 kw)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_EI] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_EI" ed:EI:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 kind 0 none 0 run T first T worked nil)
  (ed:c1:say "[ED_EI] 교차점 밖 길이 맞춤 — 선들을 선택하면 서로 만나는 교차점에서 끝까지 길이를 같게 맞춤")
  (while run
    (setq len (ed:EI:num cfg "len" 150.0))
    (setq ss (if first (ssget "_I" ed:EI:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_EI] 튀어나온 길이 " (ed:EI:str len)
                           " — 정리할 선을 한꺼번에 선택 (빈 상태 Enter = 길이 변경·종료, 작업 뒤에는 끝)"))
        (setq ss (ssget ed:EI:*filter*))))
    (setq first nil)
    (if ss
      (progn
        (setq r (ed:EI:unlocked ss) lst (car r) n0 0 n1 0 n2 0 n3 0)
        (setq skip (+ skip (cdr r)))
        ;; 1) 원본 좌표를 먼저 모두 읽음 (고친 선이 다음 계산에 끼어들지 않게)
        (setq infos nil others nil plans nil)
        (foreach e lst
          (setq infos (cons (cons e (ed:EI:info e)) infos)
                others (cons (cons e (ed:EI:segs e)) others)))
        ;; 상대 선은 잠긴 레이어 선도 포함 (고치지는 않음)
        (if (> (cdr r) 0)
          (progn
            (setq q 0)
            (repeat (sslength ss)
              (setq e (ssname ss q) q (1+ q))
              (if (ed:c1:locked-p e) (setq others (cons (cons e (ed:EI:segs e)) others))))))
        ;; 2) 계산
        (foreach inf infos
          (if (null (cdr inf))
            (setq n1 (1+ n1))
            (progn
              (setq pl (ed:EI:plan (car inf) (cdr inf)
                                    (vl-remove-if '(lambda (o) (equal (car o) (car inf))) others)
                                    len))
              (if pl (setq plans (cons (cons (car inf) pl) plans)) (setq n3 (1+ n3))))))
        ;; 3) 한꺼번에 고침
        (foreach pl plans
          (if (vl-every '(lambda (x) (ed:EI:set-end (car pl) (car x) (cdr x))) (cdr pl))
            (setq n0 (1+ n0))
            (setq n2 (1+ n2))))
        (setq done (+ done n0) kind (+ kind n1) fail (+ fail n2) none (+ none n3) worked T)
        (ed:EI:msg n0 "맞춤" (cdr r) n2 n1)
        (if (> n3 0) (ed:c1:say (strcat "  → 다른 선과 만나지 않아 그대로 둔 선 " (itoa n3)))))
      (if worked
        (setq run nil)
        (progn
          (initget 4 "X")
          (setq kw (getdist (strcat "\n튀어나온 길이 입력 또는 [종료(X)] <종료>: ")))
          (cond
            ((numberp kw) (setq cfg (ed:c1:cfg-set cfg "len" (ed:EI:str kw)))
                          (ed:c1:cfg-save "ED_EI" cfg))
            (T (setq run nil)))))))
  (ed:c1:report "ED_EI" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 교차점 밖 길이 맞춤 로드 완료 — 명령: ED_EI")
(princ)
