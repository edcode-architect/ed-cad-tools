;;;@ID        ED_FM
;;;@이름      선 묶음 Fillet
;;;@분류      Modify
;;;@명령      ED_FM
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 기능 이름만 바꿈 - '다중 선 Fillet' → '선 묶음 Fillet' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 안내 문구만 바꿈 - 설명·폴리선 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 가장 안쪽 반지름 0 이면 방식과 관계없이 모든 모서리를 직각으로 (자동 시험 FM-T1, 2026-11-01 결정)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 두 방향으로 놓인 선 묶음의 모서리를 한꺼번에 Fillet 합니다. 폴리선 하나만 걸리면 꼭짓점마다 Fillet 합니다.
;;; 사용법 : ED_FM → 첫 구석 → 반대 구석 (창의 변에 두 방향 선이 걸리게) → 가장 안쪽 반지름
;;; 반지름 : 바깥쪽으로 커짐(선 간격만큼, 기본 — 같은 간격이면 동심) / 모두 같게. 0 = 모든 모서리 맞붙임(방식과 관계없이)
;;; 짝짓기 : 안쪽 선끼리부터 차례로. 제외 레이어(기본 *CEN*,*CNTL*)의 선은 무시
;;; 대상   : 선(LINE). 폴리선은 하나만 걸렸을 때 CAD 기본 FILLET 폴리선 옵션 사용
;;; 기억   : 반지름, 방식, 제외 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [선 공통 LN]은 ED_EA·EI·EB·EN·PD·FM이 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:FM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_FM — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝을 옮긴 뒤 남아야 하는 최소 길이 (도면 단위)
(setq ed:FM:*min-len* 1e-6)

;;; ---------- 선 공통 (LN — 그룹 4 묶음 1, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_EA·EI·EB·EN·PD·FM)을 함께 고칩니다.

(defun ed:FM:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:FM:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 2차원 벡터 계산 (z 는 버림)
(defun ed:FM:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:FM:addv (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:FM:scl (v k) (list (* (car v) k) (* (cadr v) k)))
(defun ed:FM:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:FM:vlen (v) (sqrt (ed:FM:dot v v)))
(defun ed:FM:unit (v / l)
  (setq l (ed:FM:vlen v))
  (if (> l 1e-9) (ed:FM:scl v (/ 1.0 l)))
)
(defun ed:FM:p2 (p) (list (car p) (cadr p)))

;;; 점 p 에서 무한 직선 a-b 에 내린 수선의 발 (2차원)
(defun ed:FM:proj (p a b / d u)
  (setq d (ed:FM:sub b a) u (ed:FM:unit d))
  (if u (ed:FM:addv (ed:FM:p2 a) (ed:FM:scl u (ed:FM:dot (ed:FM:sub p a) u))))
)

;;; 사용자 좌표 점 → 월드 좌표
(defun ed:FM:wcs (p) (if p (trans p 1 0)))

;;; 폴리선의 정점 목록 ((x y) …)과 볼록 값 목록
(defun ed:FM:pl-data (ed / pts bs x)
  (foreach x ed
    (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x)) pts) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (list (reverse pts) (reverse bs))
)

;;; 평면(돌출 방향 0,0,1)에 놓인 객체인가
(defun ed:FM:flat-p (ed / z)
  (setq z (cdr (assoc 210 ed)))
  (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
)

;;; 선 정보: (list 시작점 끝점 시작쪽이웃점 끝쪽이웃점 시작가능 끝가능)
;;;  선(LINE)은 두 끝, 열린 폴리선은 첫·마지막 구간이 곧은 선일 때 그 끝만
;;;  다룰 수 없으면 nil (닫힌 폴리선, 기울어진 평면, 정점 1개)
(defun ed:FM:info (e / ed tp d pts bs n z)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)) (cdr (assoc 11 ed)) (cdr (assoc 10 ed)) T T))
    ((and (= tp "LWPOLYLINE") (ed:FM:flat-p ed)
          (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq d (ed:FM:pl-data ed) pts (car d) bs (cadr d) n (length pts)
            z (cond ((cdr (assoc 38 ed))) (0.0)))
      (if (>= n 2)
        (list (append (car pts) (list z)) (append (last pts) (list z))
              (append (cadr pts) (list z)) (append (nth (- n 2) pts) (list z))
              (equal (car bs) 0.0 1e-9) (equal (nth (- n 2) bs) 0.0 1e-9)))))
)

;;; 끝점 바꾸기: which 0 = 시작, 1 = 끝. 성공하면 T
(defun ed:FM:set-end (e which p / ed tp old new k cnt idx x)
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
(defun ed:FM:end-seg (inf which)
  (if (= which 0) (cons (car inf) (caddr inf)) (cons (cadr inf) (nth 3 inf)))
)
(defun ed:FM:end-ok (inf which) (if (= which 0) (nth 4 inf) (nth 5 inf)))

;;; 고른 객체 점선 표시 켜기·끄기
(defun ed:FM:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:FM:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (>= v 0.0)) v def)
)

;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 소수 6자리 후 끝 0 제거)
(defun ed:FM:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

;;; 선택 집합 → 객체 목록과 잠긴 레이어 개수: (목록 . 잠김수)
(defun ed:FM:unlocked (ss / i e lst n)
  (setq i 0 n 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i))
      (if (ed:c1:locked-p e) (setq n (1+ n)) (setq lst (cons e lst)))))
  (cons (reverse lst) n)
)

;;; 결과 안내 한 줄
(defun ed:FM:msg (done label skip fail kind / s)
  (setq s (strcat "  → " label " " (itoa done)))
  (if (> kind 0) (setq s (strcat s ", 다룰 수 없는 객체 " (itoa kind))))
  (if (> skip 0) (setq s (strcat s ", 잠긴 레이어 " (itoa skip))))
  (if (> fail 0) (setq s (strcat s ", 실패 " (itoa fail))))
  (ed:c1:say s)
)
;;; ---------- 선 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함
;;;   r    : 가장 안쪽 반지름 (0 = 모서리를 맞붙임)
;;;   mode : inc = 바깥쪽으로 선 간격만큼 반지름이 커짐 / fix = 모두 같은 반지름
;;;   excl : 제외할 레이어 이름 (와일드카드, 쉼표로 여러 개)
(setq ed:FM:*defaults* '(("r" . "0") ("mode" . "inc") ("excl" . "*CEN*,*CNTL*")))
;;; 같은 방향으로 볼 각도 차이 (라디안)
(setq ed:FM:*ang-tol* 0.002)
;;; 교차점이 선 끝에서 이보다 멀면 쓰지 않음
(setq ed:FM:*max-reach* 100000.0)

(defun ed:FM:mode-name (m) (if (= m "fix") "반지름 같게" "바깥쪽으로 커짐"))

;;; 방향 각도를 0 ~ π 로
(defun ed:FM:dir (a)
  (while (< a 0.0) (setq a (+ a pi)))
  (while (>= a (- pi 1e-9)) (setq a (- a pi)))
  a
)

;;; 선 목록을 방향별로 묶음 → ((각도 e …) …) 많은 순
(defun ed:FM:groups (lst / out a g hit e)
  (foreach e lst
    (setq a (ed:FM:dir (angle (cdr (assoc 10 (entget e))) (cdr (assoc 11 (entget e))))) hit nil)
    (foreach g out
      (if (and (not hit)
               (or (< (abs (- a (car g))) ed:FM:*ang-tol*)
                   (< (abs (- (abs (- a (car g))) pi)) ed:FM:*ang-tol*)))
        (setq hit g)))
    (if hit
      (setq out (subst (append hit (list e)) hit out))
      (setq out (cons (list a e) out))))
  (vl-sort out '(lambda (x y) (> (length x) (length y))))
)

;;; 선의 두 끝 (2차원)
(defun ed:FM:ends (e / ed)
  (setq ed (entget e))
  (list (ed:FM:p2 (cdr (assoc 10 ed))) (ed:FM:p2 (cdr (assoc 11 ed))))
)

;;; 선 e 의 "몸통 방향" 단위벡터 — 교차점 x 에서 먼 끝 쪽
(defun ed:FM:body (e x / p)
  (setq p (ed:FM:ends e))
  (ed:FM:unit (ed:FM:sub (if (> (distance (car p) x) (distance (cadr p) x)) (car p) (cadr p)) x))
)

;;; 선 e 의 법선 단위벡터 중 벡터 w 쪽을 향한 것
(defun ed:FM:normal (e w / p u n)
  (setq p (ed:FM:ends e) u (ed:FM:unit (ed:FM:sub (cadr p) (car p))) n (list (- (cadr u)) (car u)))
  (if (< (ed:FM:dot n w) 0.0) (ed:FM:scl n -1.0) n)
)
;;; 선의 법선 방향 위치값
(defun ed:FM:key (e n) (ed:FM:dot (car (ed:FM:ends e)) n))

;;; 두 선 무한 교차점
(defun ed:FM:ix (a b / pa pb x)
  (setq pa (ed:FM:ends a) pb (ed:FM:ends b)
        x (inters (car pa) (cadr pa) (car pb) (cadr pb) nil))
  (if x (ed:FM:p2 x))
)

;;; 한 쌍 Fillet 계획 → (list 선1 끝1 점1 선2 끝2 점2 호데이터또는nil) / nil
;;;  호데이터 = (중심 반지름 시작각 끝각 레이어)
(defun ed:FM:plan (a b r / x pa pb ua ub wa wb th t0 c ta tb sa sb s0 s1 la lb)
  (setq x (ed:FM:ix a b))
  (if x
    (progn
      (setq pa (ed:FM:ends a) pb (ed:FM:ends b)
            ;; 고칠 끝 = 교차점에 가까운 끝 (0 = 10, 1 = 11)
            wa (if (< (distance (car pa) x) (distance (cadr pa) x)) 0 1)
            wb (if (< (distance (car pb) x) (distance (cadr pb) x)) 0 1)
            ua (ed:FM:body a x) ub (ed:FM:body b x)
            la (distance x (if (= wa 0) (cadr pa) (car pa)))
            lb (distance x (if (= wb 0) (cadr pb) (car pb))))
      (cond
        ((or (null ua) (null ub)) nil)
        ((> (min (distance (nth wa pa) x) (distance (nth wb pb) x)) ed:FM:*max-reach*) nil)
        ((<= r 1e-9) (list a wa x b wb x nil))
        (T
          (setq th (ed:FM:acos (ed:FM:dot ua ub)))
          (if (or (< th 1e-6) (> th (- pi 1e-6)))
            nil
            (progn
              (setq t0 (/ r (/ (sin (/ th 2.0)) (cos (/ th 2.0))))
                    ta (ed:FM:addv x (ed:FM:scl ua t0))
                    tb (ed:FM:addv x (ed:FM:scl ub t0))
                    c  (ed:FM:addv x (ed:FM:scl (ed:FM:unit (ed:FM:addv ua ub)) (/ r (sin (/ th 2.0))))))
              ;; 호가 선보다 길어지면 안 됨
              (if (or (>= t0 la) (>= t0 lb))
                nil
                (progn
                  (setq sa (angle c ta) sb (angle c tb)
                        s0 (rem (+ (- sb sa) (* 4.0 pi)) (* 2.0 pi)))
                  ;; 반시계로 짧은 쪽이 되게 시작·끝을 고름
                  (if (> s0 pi) (setq s1 sa sa sb sb s1))
                  (list a wa ta b wb tb
                        (list c r sa sb (cdr (assoc 8 (entget a)))))))))))))
)

;;; acos (AutoLISP 에 없음)
(defun ed:FM:acos (v)
  (setq v (max -1.0 (min 1.0 v)))
  (if (< (abs v) 1e-12) (/ pi 2.0) (atan (sqrt (- 1.0 (* v v))) v))
)

;;; 계획 적용 → T / nil
(defun ed:FM:do (pl / ar)
  (and (ed:FM:set-end (nth 0 pl) (nth 1 pl) (nth 2 pl))
       (ed:FM:set-end (nth 3 pl) (nth 4 pl) (nth 5 pl))
       (or (null (setq ar (nth 6 pl)))
           (entmakex (list '(0 . "ARC") (cons 8 (nth 4 ar))
                           (cons 10 (list (car (car ar)) (cadr (car ar)) 0.0))
                           (cons 40 (cadr ar)) (cons 50 (caddr ar)) (cons 51 (nth 3 ar))))))
)

;;; 창 안 선 → 계획 목록·안내 (rmin 가장 안쪽 반지름, mode)
(defun ed:FM:solve (lst rmin mode / gs ga gb a0 b0 x ua ub na0 nb0 ka kb na nb i plans d r pl fail)
  (setq gs (ed:FM:groups lst) fail 0)
  (if (< (length gs) 2)
    (list nil 0 "두 방향의 선이 창에 걸려야 합니다")
    (progn
      (setq ga (cdr (car gs)) gb (cdr (cadr gs))
            x (ed:FM:ix (car ga) (car gb)))
      (if (null x)
        (list nil 0 "교차점을 찾지 못했습니다")
        (progn
          ;; 각 묶음의 몸통 방향: 다른 묶음이 뻗어 나간 쪽이 '안쪽'
          (setq ua (ed:FM:body (car ga) x) ub (ed:FM:body (car gb) x))
          ;; 묶음마다 '안쪽'을 향한 법선: A 의 법선 중 B 몸통 방향(ub) 쪽, B 는 ua 쪽
          ;; 법선 값(선 위 어느 점이든 같음)이 큰 선이 안쪽 → 내림차순
          (setq na0 (ed:FM:normal (car ga) ub) nb0 (ed:FM:normal (car gb) ua))
          (setq ga (vl-sort ga '(lambda (p q) (> (ed:FM:key p na0) (ed:FM:key q na0))))
                gb (vl-sort gb '(lambda (p q) (> (ed:FM:key p nb0) (ed:FM:key q nb0)))))
          (setq ka (ed:FM:key (car ga) na0) kb (ed:FM:key (car gb) nb0)
                na (length ga) nb (length gb) i 0)
          (while (< i (min na nb))
            (setq a0 (nth i ga) b0 (nth i gb)
                  ;; 안쪽 선에서 떨어진 거리 (두 묶음 평균)
                  d (/ (+ (- ka (ed:FM:key a0 na0)) (- kb (ed:FM:key b0 nb0))) 2.0)
                  ;; 가장 안쪽 반지름 0 이면 방식과 관계없이 모두 직각 (0.1.1 — 관리자 결정 2026-11-01)
                  r (if (or (= mode "fix") (<= rmin 1e-9)) rmin (+ rmin d))
                  pl (ed:FM:plan a0 b0 r))
            (if pl (setq plans (cons pl plans)) (setq fail (1+ fail)))
            (setq i (1+ i)))
          (list (reverse plans) fail
                (if (/= na nb) (strcat "짝이 없는 선 " (itoa (abs (- na nb))) "개는 그대로") ""))))))
)

;;; 제외 레이어인가
(defun ed:FM:excl-p (e pat)
  (and pat (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) (strcase pat)))
)

;;; 설정
(defun ed:FM:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_FM 설정] 반지름 " (ed:FM:mode-name (ed:c1:cfg-get cfg "mode"))
                       " / 제외 레이어 " (ed:c1:cfg-get cfg "excl")))
    (initget "M L X")
    (setq kw (getkword "\n바꿀 항목 [반지름 방식(M)/제외 레이어(L)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "M") (setq cfg (ed:c1:cfg-set cfg "mode" (if (= (ed:c1:cfg-get cfg "mode") "fix") "inc" "fix"))))
      ((= kw "L")
        (setq v (getstring T (strcat "\n제외 레이어 (쉼표로 여러 개, * 사용, . 하나 = 없음) <" (ed:c1:cfg-get cfg "excl") ">: ")))
        (cond ((= v ".") (setq cfg (ed:c1:cfg-set cfg "excl" "")))
              ((/= v "") (setq cfg (ed:c1:cfg-set cfg "excl" v)))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_FM" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_FM (/ *error* st cfg run p1 p2 ss i e lst pls skip excl res rmin v pl done fail worked)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_FM] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_FM" ed:FM:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "FILLETRAD")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T worked nil)
  (ed:c1:say "[ED_FM] 선 묶음 Fillet — 창의 두 변에 두 방향 선이 걸리게 두 점 지정 (폴리선 하나면 정점마다)")
  (while run
    (setq rmin (ed:FM:num cfg "r" 0.0))
    (ed:c1:say (strcat "[ED_FM] 반지름 " (ed:FM:str rmin) " · " (ed:FM:mode-name (ed:c1:cfg-get cfg "mode"))
                       " · 제외 레이어 " (ed:c1:cfg-get cfg "excl")))
    (initget "S")
    (setq p1 (getpoint (strcat "\n첫 구석 지정 또는 [설정 변경(S)] <" (if worked "끝" "종료") ">: ")))
    (cond
      ((= p1 "S") (setq cfg (ed:FM:settings cfg)))
      ((null p1) (setq run nil))
      (T
        (setq p2 (getcorner p1 "\n반대 구석 지정: "))
        (setq ss (if p2 (ssget "_C" p1 p2 '((0 . "LINE,LWPOLYLINE")))))
        (setq lst nil pls nil i 0 excl (ed:c1:cfg-get cfg "excl"))
        (if ss
          (repeat (sslength ss)
            (setq e (ssname ss i) i (1+ i))
            (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
                  ((ed:FM:excl-p e excl) nil)
                  ((= (cdr (assoc 0 (entget e))) "LINE") (setq lst (cons e lst)))
                  (T (setq pls (cons e pls))))))
        ;; 반지름 묻기 (Enter = 지금 값)
        (if (or lst pls)
          (progn
            (initget 4)
            (setq v (getdist (strcat "\n가장 안쪽 반지름 <" (ed:FM:str rmin) ">: ")))
            (if v (setq rmin v cfg (ed:c1:cfg-set cfg "r" (ed:FM:str v))))
            (ed:c1:cfg-save "ED_FM" cfg)))
        (cond
          ;; 폴리선 하나만 걸림 → 정점마다 FILLET (CAD 기본 명령의 폴리선 옵션)
          ((and (null lst) (= (length pls) 1))
            (setvar "FILLETRAD" rmin)
            (command "_.FILLET" "_P" (car pls))
            (if (> (getvar "CMDACTIVE") 0) (command))
            (setq done (1+ done) worked T)
            (ed:c1:say "  → 폴리선 꼭짓점 모두 Fillet"))
          ((>= (length lst) 2)
            (setq res (ed:FM:solve lst rmin (ed:c1:cfg-get cfg "mode")))
            ;; 모두 계산한 뒤 고침
            (foreach pl (car res)
              (if (ed:FM:do pl) (setq done (1+ done)) (setq fail (1+ fail))))
            (setq fail (+ fail (cadr res)) worked T)
            (ed:c1:say (strcat "  → Fillet " (itoa (length (car res))) "쌍"
                               (if (> (cadr res) 0) (strcat ", 반지름이 선보다 길어 못 한 쌍 " (itoa (cadr res))) "")
                               (if (/= (caddr res) "") (strcat ", " (caddr res)) ""))))
          ((or lst pls) (ed:c1:say "  → 선(LINE)이 두 방향으로 걸려야 합니다. 폴리선은 하나만 걸리게 하세요."))
          (T (ed:c1:say "  → 걸린 선이 없습니다."))))))
  (if worked (ed:c1:report "ED_FM" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 선 묶음 Fillet 로드 완료 — 명령: ED_FM")
(princ)
