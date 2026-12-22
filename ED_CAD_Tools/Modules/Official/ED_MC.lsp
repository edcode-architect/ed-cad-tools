;;;@ID        ED_MC
;;;@이름      증분 복사
;;;@분류      Modify
;;;@명령      ED_MC
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-06)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 객체를 정한 방향으로 같은 간격씩 하나씩 더 복사합니다 (거리 증분 - 숫자를 늘리는 복사가 아님).
;;; 사용법 : ED_MC → 객체 선택 → 기준점 → 복사 방향 → 복사 거리 <지난 거리>
;;;          → 첫 복사본이 바로 생기고, Enter · Space · 마우스 왼쪽 클릭 = 하나 더
;;;          U = 마지막 하나 되돌리기, 마우스 오른쪽 클릭 · ESC = 끝 (만든 복사본은 남음)
;;; ★ 다른 ED 명령과 달리 Enter 는 '끝'이 아니라 '하나 더' 입니다.
;;; 기억   : 복사 거리 (처음 실행이면 기준점~방향점 거리가 기본값)
;;; 잠긴 레이어 객체는 복사하지 않습니다. 끝난 뒤 U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:MC: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_MC — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_MC 증분 복사 ----------
;;; 근거: 관리자 기록 ED_인수인계_그룹8_8A_2026-11-06.md 2장 (확정 동작), ED_8A_사전시험결과_2026-11-06.md 1·5장
;;;  · 객체 선택 → 기준점 → 복사 방향 → 복사 거리 → 첫 복사본을 바로 만듦
;;;  · 그 뒤 Enter · Space · 마우스 왼쪽 클릭 = 하나 더 (n번째 = 원본 + n × 거리 × 방향, 매번 원본에서 계산)
;;;  · U = 마지막 하나 되돌리기 · 마우스 오른쪽 클릭 · ESC = 끝 (만든 복사본은 남김 - 취소 아님)
;;;  · ★ ED 공통 '빈 Enter = 끝' 과 다름: MC 에서 Enter 는 '하나 더'
;;;  · 키 구분은 grread (getpoint 는 Enter·Space·클릭을 가르지 못함). LT 2027 확인값:
;;;      Enter (2 13) · Space (2 32) · 왼쪽 클릭 (3 점) · 오른쪽 클릭 (11 0) 다음 (12 점) · U (2 85)/(2 117)
;;;      바로 가기 메뉴 설정에 따라 오른쪽 클릭이 (25 …) 로 올 수 있어 둘 다 '끝'으로 받음
;;;  · 잠긴 레이어 객체는 복사하지 않고 개수 안내 · 복사는 vla-Copy + vla-Move (속성·치수가 함께 따라옴)
;;;  · 방향은 현재 UCS 에서 찍은 두 점을 WCS 로 바꿔 계산 (UCS 를 돌려 두어도 찍은 방향 그대로)
;;;  설정 (ED_MC.txt): d = 지난 복사 거리 (처음 실행이면 비어 있음 → 기준점~방향점 거리가 기본값)
(setq ed:MC:*defaults* '(("d" . "")))
(setq ed:MC:*tol* 1e-9)

(defun ed:MC:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없음)
(defun ed:MC:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
;;; 표시용: 정수 부분에 천 단위 쉼표 (15000 → "15,000")
(defun ed:MC:show (v / s p ip fp out)
  (setq s (ed:MC:str (abs v)) p (vl-string-search "." s))
  (if p (setq ip (substr s 1 p) fp (substr s (1+ p))) (setq ip s fp ""))
  (setq out "")
  (while (> (strlen ip) 3)
    (setq out (strcat "," (substr ip (- (strlen ip) 2)) out) ip (substr ip 1 (- (strlen ip) 3))))
  (strcat (if (< v 0) "-" "") ip out fp)
)
;;; 지난 거리 (없거나 잘못된 값이면 nil)
(defun ed:MC:last-d (cfg / v)
  (setq v (distof (cond ((ed:c1:cfg-get cfg "d")) ("")) 2))
  (if (and v (> v 0)) v)
)

;;; ---------- 계산 ----------
;;; 선택 세트 → (복사할 vla 객체 목록 . 잠긴 레이어라 뺀 개수)
(defun ed:MC:objs (ss / i e o out skip)
  (setq skip 0 i 0)
  (if ss
    (while (< i (sslength ss))
      (setq e (ssname ss i) i (1+ i))
      (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
            ((setq o (ed:MC:obj e)) (setq out (cons o out))))))
  (cons (reverse out) skip)
)
;;; 기준점 b → 방향점 d (둘 다 현재 UCS) → WCS 단위 방향 벡터 / 두 점이 같으면 nil
(defun ed:MC:unit (b d / p q len)
  (setq p (trans b 1 0) q (trans d 1 0) len (distance p q))
  (if (> len ed:MC:*tol*) (mapcar '(lambda (x) (/ x len)) (mapcar '- q p)))
)
;;; n번째 복사본 만들기: 객체마다 vla-Copy 뒤 n × 거리 × 방향 만큼 vla-Move → 만든 복사본 목록
;;;  옮기기에 실패한 복사본은 지움 (제자리 겹친 사본을 남기지 않음)
(defun ed:MC:copy (objs n dist u / mv c r out)
  (setq mv (mapcar '(lambda (x) (* x n dist)) u))
  (foreach o objs
    (setq c (vl-catch-all-apply 'vla-Copy (list o)))
    (if (not (vl-catch-all-error-p c))
      (progn
        (setq r (vl-catch-all-apply 'vla-Move (list c (vlax-3d-point '(0.0 0.0 0.0)) (vlax-3d-point mv))))
        (if (vl-catch-all-error-p r)
          (vl-catch-all-apply 'vla-Delete (list c))
          (setq out (cons c out))))))
  (reverse out)
)
;;; 복사본 묶음 하나 지우기 (U)
(defun ed:MC:drop (lst)
  (foreach c lst (vl-catch-all-apply 'vla-Delete (list c)))
  nil
)
;;; grread 결과 → 'more(하나 더) / 'undo / 'end2(오른쪽 클릭 11 - 뒤따르는 12 를 버림) / 'end / nil(무시)
(defun ed:MC:key (g / k v)
  (setq k (car g) v (cadr g))
  (cond ((= k 3) 'more)
        ((= k 2) (cond ((member v '(13 32)) 'more) ((member v '(85 117)) 'undo)))
        ((= k 11) 'end2)
        ((= k 25) 'end))
)
;;; 끝 보고 (명령 끝과 *error* 에서 같이 씀)
(defun ed:MC:report (lst dist nobj)
  (if lst
    (ed:c1:say (strcat "[ED_MC] 복사 " (itoa (length lst)) "번 (한 번에 객체 " (itoa nobj) "개, 간격 "
                       (ed:MC:show dist) ", 총 거리 " (ed:MC:show (* dist (length lst))) ") - 만든 복사본은 남겼습니다"))
    (ed:c1:say "[ED_MC] 복사한 것이 없습니다."))
)

;;; ---------- 명령 ----------
(defun c:ED_MC (/ *error* ust cfg ss r objs skip b d u dd dist lst run g a)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_MC] 오류: " msg)))
    (if dist (ed:MC:report lst dist (length objs)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_MC" ed:MC:*defaults*))
  ;; ① 객체 선택 (미리 선택한 객체가 있으면 그것)
  (setq ss (ssget "_I"))
  (if ss
    (sssetfirst nil nil)
    (progn
      (ed:c1:say "[ED_MC 증분 복사] 복사할 객체를 선택하세요 (오른쪽 클릭 또는 Space = 선택 끝)")
      (setq ss (ssget))))
  (setq r (ed:MC:objs ss) objs (car r) skip (cdr r))
  (if (> skip 0) (ed:c1:say (strcat "  → 잠긴 레이어 객체 " (itoa skip) "개는 복사하지 않습니다.")))
  (cond
    ((null objs) (ed:c1:say "[ED_MC] 복사할 객체가 없습니다."))
    ;; ② 기준점
    ((null (setq b (getpoint "\n[ED_MC] 기준점: "))) nil)
    (T
      ;; ③ 복사 방향 (기준점에서 고무줄 선 - 직교·극좌표 추적·객체 스냅 사용)
      (while (and (setq d (getpoint b "\n[ED_MC] 복사 방향 (점): ")) (null (setq u (ed:MC:unit b d))))
        (ed:c1:say "  → 기준점과 다른 점을 지정하세요."))
      (if u
        (progn
          ;; ④ 복사 거리 <지난 거리, 처음이면 기준점~방향점 거리>
          (setq dd (cond ((ed:MC:last-d cfg)) ((distance b d))))
          (initget 6)
          (setq dist (getdist b (strcat "\n[ED_MC] 복사 거리 <" (ed:MC:str dd) ">: ")))
          (if (null dist) (setq dist dd))
          (ed:c1:cfg-save "ED_MC" (ed:c1:cfg-set cfg "d" (ed:MC:str dist)))
          (setq ust (ed:c1:begin '("CMDECHO")))
          (setvar "CMDECHO" 0)
          ;; ⑤ 첫 복사본, 그 뒤 Enter·Space·클릭마다 하나 더 / ⑥ 오른쪽 클릭·ESC = 끝
          (setq lst (list (ed:MC:copy objs 1 dist u)) run T)
          (while run
            (prompt (strcat "\n[ED_MC] " (itoa (length lst)) "개째 (총 거리 " (ed:MC:show (* dist (length lst)))
                            ") - Enter·Space·클릭 = 하나 더, U = 되돌리기, 오른쪽 클릭·ESC = 끝"))
            (setq g (grread nil 2 0) a (ed:MC:key g))
            (cond
              ((= a 'more) (setq lst (cons (ed:MC:copy objs (1+ (length lst)) dist u) lst)))
              ((= a 'undo)
                (if lst (progn (ed:MC:drop (car lst)) (setq lst (cdr lst)))))
              ((= a 'end2) (grread nil 2 0) (setq run nil))
              ((= a 'end) (setq run nil))))
          (setq ust (ed:c1:end ust))
          (ed:MC:report lst dist (length objs))))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 증분 복사 로드 완료 - 명령: ED_MC")
(princ)
