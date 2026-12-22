;;;@ID        ED_EB
;;;@이름      기준선 밖 길이 맞춤
;;;@분류      Modify
;;;@명령      ED_EB
;;;@유형      A
;;;@버전      0.2.7
;;;@기준버전  0.2.6
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-19)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-19, 동작 같음) / 0.2.0 명령 시작 때 기억한 튀어나온 길이를 보여주고 바로 입력 받음 (빈 Enter = 그대로), 그 뒤 기준선 선택. 선을 맞춘 뒤 기준선 다시 선택 흐름은 같음 (관리자 2026-11-19) / 0.1.3 선을 맞춘 뒤 빈 Enter·우클릭 = 기준선 다시 선택, 거기서 한 번 더 = 끝 (전에는 바로 끝). 기준선 선택 때 빈 곳 누름·다룰 수 없는 객체는 다시 묻기 (관리자 2026-11-11) / 0.1.2 기능 이름만 바꿈 - '기준선에서 선 길이 맞춤' → '기준선 밖 길이 맞춤' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 기준선과 만나는 선들의 끝을, 교차점에서 같은 길이만큼 튀어나오게 맞춥니다.
;;; 사용법 : ED_EB → 튀어나온 길이 <기억값> (빈 Enter = 그대로) → 기준선 선택 → 선 선택 반복 → 빈 Enter = 다음 기준선 → 빈 Enter = 끝
;;;          기준선을 고른 뒤 선을 맞추기 전 빈 Enter = 길이 변경·기준선 바꾸기 메뉴
;;; 동작   : 기준선(무한 연장)에 가까운 끝을 교차점에서 그 끝 쪽으로 길이만큼 (늘이거나 줄임)
;;; 기억   : 길이 (도면 단위)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [선 공통 LN]은 ED_EA·EI·EB·EN·PD·FM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:EB: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_EB — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝을 옮긴 뒤 남아야 하는 최소 길이 (도면 단위)
(setq ed:EB:*min-len* 1e-6)

;;; ---------- 선 공통 (LN — 그룹 4 묶음 1, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_EA·EI·EB·EN·PD·FM)을 함께 고칩니다.

(defun ed:EB:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:EB:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 2차원 벡터 계산 (z 는 버림)
(defun ed:EB:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:EB:addv (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:EB:scl (v k) (list (* (car v) k) (* (cadr v) k)))
(defun ed:EB:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:EB:vlen (v) (sqrt (ed:EB:dot v v)))
(defun ed:EB:unit (v / l)
  (setq l (ed:EB:vlen v))
  (if (> l 1e-9) (ed:EB:scl v (/ 1.0 l)))
)
(defun ed:EB:p2 (p) (list (car p) (cadr p)))

;;; 점 p 에서 무한 직선 a-b 에 내린 수선의 발 (2차원)
(defun ed:EB:proj (p a b / d u)
  (setq d (ed:EB:sub b a) u (ed:EB:unit d))
  (if u (ed:EB:addv (ed:EB:p2 a) (ed:EB:scl u (ed:EB:dot (ed:EB:sub p a) u))))
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:EB:wcs (p) (if p (trans p 1 0)))

;;; 폴리선의 정점 목록 ((x y) …)과 볼록 값 목록
(defun ed:EB:pl-data (ed / pts bs x)
  (foreach x ed
    (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (list (reverse pts) (reverse bs))
)

;;; 평면(돌출 방향 0,0,1)에 놓인 객체인가
(defun ed:EB:flat-p (ed / z)
  (setq z (cdr (assoc 210 ed)))
  (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
)

;;; 선 정보: (list 시작점 끝점 시작쪽이웃점 끝쪽이웃점 시작가능 끝가능)
;;;  선(LINE)은 두 끝, 열린 폴리선은 첫·마지막 구간이 곧은 선일 때 그 끝만
;;;  다룰 수 없으면 nil (닫힌 폴리선, 기울어진 평면, 정점 1개)
(defun ed:EB:info (e / ed tp d pts bs n z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)) T T))
    ((and (= tp "LWPOLYLINE") (ed:EB:flat-p ed)
          (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq d (ed:EB:pl-data ed) pts (car d) bs (cadr d) n (length pts)
            z (cond ((cdr (assoc 38 ed))) (0.0)))
      (if (>= n 2)
        (list (append (car pts) (list z)) (append (last pts) (list z))
              (append (cadr pts) (list z)) (append (nth (- n 2) pts) (list z))
              (equal (car bs) 0.0 1e-9) (equal (nth (- n 2) bs) 0.0 1e-9)))))
)

;;; 끝점 바꾸기: which 0 = 시작, 1 = 끝. 성공하면 T
(defun ed:EB:set-end (e which p / ed tp old new k cnt idx x)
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
(defun ed:EB:end-seg (inf which)
  (if (= which 0) (cons (car inf) (caddr inf)) (cons (cadr inf) (nth 3 inf)))
)
(defun ed:EB:end-ok (inf which) (if (= which 0) (nth 4 inf) (nth 5 inf)))

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:EB:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:EB:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:EB:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 선택 집합 → 객체 목록과 잠긴 레이어 개수: (목록 . 잠김수)
(defun ed:EB:unlocked (ss / i e lst n)
  (setq i 0 n 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (ed:c1:locked-p e) (setq n (1+ n)) (setq lst (cons e lst)))))
  (cons (reverse lst) n)
)

;;; 결과 안내 한 줄
(defun ed:EB:msg (done label skip fail kind / s)
  (setq s (strcat "  → " label " " (itoa done)))
  (if (> kind 0) (setq s (strcat s ", 다룰 수 없는 객체 " (itoa kind))))
  (if (> skip 0) (setq s (strcat s ", 잠긴 레이어 " (itoa skip))))
  (if (> fail 0) (setq s (strcat s ", 실패 " (itoa fail))))
  (ed:c1:say s)
)
;;; ---------- 선 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   len : 기준선에서 튀어나올 길이 (도면 단위) — 기억함
(setq ed:EB:*defaults* '(("len" . "1000")))
(setq ed:EB:*filter* '((0 . "LINE,LWPOLYLINE")))
;;; 교차점이 선 끝에서 이보다 멀면 쓰지 않음 — 거의 평행한 선이 멀리 튀는 것 방지
(setq ed:EB:*max-reach* 100000.0)
(setq ed:EB:*base* nil)

;;; 기준선 고르기 → (a . b) 곧은 구간 / nil(빈 Enter·우클릭)
;;;  빈 곳을 누르거나 다룰 수 없는 객체를 선택하면 다시 묻는다
(defun ed:EB:pick-base (msg / s r go)
  (setq go T r nil)
  (while go
    (setvar "ERRNO" 0)
    (setq s (entsel msg))
    (cond
      ((null s) (if (/= 7 (getvar "ERRNO")) (setq go nil)))   ; 7 = 빈 곳 누름 → 다시
      ((setq r (ed:EB:base-of s)) (setq go nil))))
  r
)

;;; entsel 결과 → (a . b) 곧은 구간 / nil. 폴리선은 누른 자리의 구간
(defun ed:EB:base-of (s / e ed tp pt prm i d pts bs)
  (if s
    (progn
      (setq e (car s) ed (entget e) tp (cdr (assoc 0 ed)))
      (cond
        ((= tp "LINE")
          (cons (ed:EB:p2 (cdr (assoc 10 ed))) (ed:EB:p2 (cdr (assoc 11 ed)))))
        ((and (= tp "LWPOLYLINE") (ed:EB:flat-p ed))
          (setq pt (vlax-curve-getClosestPointTo e (trans (cadr s) 1 0))
                prm (vlax-curve-getParamAtPoint e pt)
                i (fix prm)
                d (ed:EB:pl-data ed) pts (car d) bs (cadr d))
          (if (= 1 (logand 1 (cdr (assoc 70 ed)))) (setq pts (append pts (list (car pts)))))
          (if (>= i (1- (length pts))) (setq i (- (length pts) 2)))
          (if (equal (nth i bs) 0.0 1e-9)
            (cons (nth i pts) (nth (1+ i) pts))
            (progn (ed:c1:say "[ED_EB] 곡선 구간입니다. 곧은 구간을 선택하세요.") nil)))
        (T (ed:c1:say "[ED_EB] 선·폴리선이 아닙니다.") nil))))
)

;;; 선 하나 계산 → (which . 새점) / 'kind / 'none
;;;  기준선(무한)과의 교차점에 더 가까운 끝을, 교차점에서 그 끝 쪽으로 len 만큼
(defun ed:EB:plan (inf base len / x d0 d1 which seg dir)
  (if (null inf)
    'kind
    (progn
      ;; 선의 몸통 방향(시작 구간)으로 교차점을 구함 — 선(LINE)은 두 구간이 같음
      (setq x (inters (car base) (cdr base)
                      (ed:EB:p2 (car inf)) (ed:EB:p2 (caddr inf)) nil))
      (if (null x)
        'none
        (progn
          (setq x (ed:EB:p2 x)
                d0 (distance (ed:EB:p2 (car inf)) x)
                d1 (distance (ed:EB:p2 (cadr inf)) x)
                which (if (<= d0 d1) 0 1))
          ;; 폴리선에서 끝 구간이 다르면 그 구간으로 다시 구함
          (setq seg (ed:EB:end-seg inf which)
                x (inters (car base) (cdr base) (ed:EB:p2 (car seg)) (ed:EB:p2 (cdr seg)) nil))
          (cond
            ((null x) 'none)
            ((not (ed:EB:end-ok inf which)) 'kind)
            ((> (distance (ed:EB:p2 (car seg)) (ed:EB:p2 x)) ed:EB:*max-reach*) 'none)
            (T
              (setq dir (ed:EB:unit (ed:EB:sub (car seg) (cdr seg))))
              (if dir (cons which (ed:EB:addv (ed:EB:p2 x) (ed:EB:scl dir len))) 'none)))))))
)

;;; ---------- 명령 ----------
(defun c:ED_EB (/ *error* st cfg run ss r lst len plans pl e done skip fail kind none
                  n0 n1 n2 n3 kw worked based)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_EB] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_EB" ed:EB:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 kind 0 none 0 run T worked nil)
  (ed:c1:say "[ED_EB] 기준선 밖 길이 맞춤 — 기준선 → 선들 선택 → 기준선에서 가까운 끝까지 길이를 같게")
  ;; 시작 때 기억한 길이를 보여주고 바로 입력 (빈 Enter = 그대로)
  (initget 4)
  (setq kw (getdist (strcat "\n튀어나온 길이 입력 <" (ed:EB:str (ed:EB:num cfg "len" 1000.0)) ">: ")))
  (if (numberp kw)
    (progn (setq cfg (ed:c1:cfg-set cfg "len" (ed:EB:str kw)))
           (ed:c1:cfg-save "ED_EB" cfg)))
  (setq ed:EB:*base* (ed:EB:pick-base "\n기준선 선택 (선 또는 폴리선의 곧은 구간): "))
  (if (null ed:EB:*base*) (setq run nil))
  (setq based nil)   ; 지금 기준선으로 맞춘 적이 있는가
  (while run
    (setq len (ed:EB:num cfg "len" 1000.0))
    (ed:c1:say (strcat "[ED_EB] 튀어나온 길이 " (ed:EB:str len)
                       (if based
                         " — 길이를 맞출 선 선택 (빈 Enter·우클릭 = 기준선 다시 선택)"
                         " — 길이를 맞출 선 선택 (빈 Enter·우클릭 = 길이·기준선 메뉴)")))
    (setq ss (ssget ed:EB:*filter*))
    (if ss
      (progn
        (setq r (ed:EB:unlocked ss) lst (car r) n0 0 n1 0 n2 0 n3 0 plans nil)
        (setq skip (+ skip (cdr r)))
        ;; 원본 좌표로 모두 계산한 뒤 한꺼번에 고침
        (foreach e lst
          (setq pl (ed:EB:plan (ed:EB:info e) ed:EB:*base* len))
          (cond ((eq pl 'kind) (setq n1 (1+ n1)))
                ((eq pl 'none) (setq n3 (1+ n3)))
                (T (setq plans (cons (cons e pl) plans)))))
        (foreach pl plans
          (if (ed:EB:set-end (car pl) (cadr pl) (cddr pl)) (setq n0 (1+ n0)) (setq n2 (1+ n2))))
        (setq done (+ done n0) kind (+ kind n1) fail (+ fail n2) none (+ none n3)
              worked T based T)
        (ed:EB:msg n0 "맞춤" (cdr r) n2 n1)
        (if (> n3 0) (ed:c1:say (strcat "  → 기준선과 평행하거나 너무 멀어 그대로 둔 선 " (itoa n3)))))
      (if based
        ;; 선을 맞춘 뒤 빈 Enter → 기준선 다시 선택, 거기서 빈 Enter → 끝
        (progn
          (setq r (ed:EB:pick-base "\n다음 기준선 선택 (빈 Enter·우클릭 = 끝): "))
          (if r (setq ed:EB:*base* r based nil) (setq run nil)))
      (progn
        (initget 4 "B X")
        (setq kw (getdist "\n튀어나온 길이 입력 또는 [기준선 바꾸기(B)/종료(X)] <종료>: "))
        (cond
          ((numberp kw) (setq cfg (ed:c1:cfg-set cfg "len" (ed:EB:str kw)))
                        (ed:c1:cfg-save "ED_EB" cfg))
          ((= kw "B") (setq r (ed:EB:pick-base "\n기준선 선택 (선 또는 폴리선의 곧은 구간): "))
                      (if r (setq ed:EB:*base* r)))
          (T (setq run nil)))))))
  (if worked (ed:c1:report "ED_EB" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 기준선 밖 길이 맞춤 로드 완료 — 명령: ED_EB")
(princ)
