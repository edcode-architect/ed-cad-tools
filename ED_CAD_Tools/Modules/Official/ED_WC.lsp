;;;@ID        ED_WC
;;;@이름      벽 모서리 정리
;;;@분류      Architecture
;;;@명령      ED_WC
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-17)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 마감선 2겹 이상(같은 레이어 평행선이 50 이하로 붙음)이면 겹 순번별로 따로 정리 — 벽 속 쪽 겹끼리, 바깥 겹끼리 만남 (0.1.3 은 안쪽 겹이 팔이 없어 T·L 이 엉킴, 관리자 2026-11-17) / 0.1.3 머리말만 바꿈 - @분류 Modify → Architecture (메뉴 건축 그리기로 옮김, 동작 같음, 관리자 2026-11-07) / 0.1.2 사각 안에 완전히 든 선이라도 벽 두께 한도보다 길면 지우지 않음 — 모서리 사이 벽 보호 (2026-11-01 결정)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 사각 영역 안의 벽 모서리(L·T·십자)를 같은 레이어 선끼리 늘이고 잘라 정리합니다.
;;; 사용법 : ED_WC → 첫 구석 → 반대 구석 (계속 …)  첫 구석에서 S = 설정, Enter = 끝
;;; 동작   : 영역 안 교차점에서 조각내어 튀어나온 꼬리·벽 속 선을 지우고, 같은 선 위 조각은 다시 한 선으로
;;;          한쪽 벽 끝까지 영역 안에 넣으면 T, 넣지 않으면 십자. 영역 안에 완전히 든 짧은 선은 지움 (한도보다 긴 선은 남김)
;;;          한 사각에 모서리가 여럿이어도 됨 — 벽 두께 한도(기본 1000)보다 긴 교차점 사이 선은 모서리를 잇는 벽으로 남김
;;; 대상   : 선(LINE). 원래 선의 색·선종류 등 특성은 그대로 (끝점만 고치고, 더 생기는 선은 원래 선을 본뜸)
;;; 기억   : 제외 레이어 (기본 *CEN*,*CNTL*), 벽 두께 한도
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:WC: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_WC — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값) — 기억함
;;;   excl : 제외 레이어 (와일드카드, 쉼표로 여러 개)
;;;   lim  : 벽 두께 한도 (기본 1000) — 교차점 사이 조각이 이보다 길면 '벽 구간'(두 모서리 사이를 잇는 벽)으로 보고 남김
(setq ed:WC:*defaults* '(("excl" . "*CEN*,*CNTL*") ("lim" . "1000")))
;;; 같은 점으로 보는 거리 (도면 단위)
(setq ed:WC:*tol* 1e-3)
;;; 마감 겹으로 보는 간격 (0.1.4) — 같은 레이어 평행선이 이 거리 이하로 붙어 있으면 한 면의 여러 겹(마감 2겹 등)
(setq ed:WC:*ply* 50.0)

;;; 정리 방식 (사각 영역 R 안에서, 같은 레이어 선끼리)
;;;  1) 양 끝이 모두 영역 안인 선은 지움 (영역 안에 완전히 든 벽 — 문틀선, 짧은 토막 등)
;;;     단, 벽 두께 한도보다 긴 선은 지우지 않고 정리 대상으로 남김 (0.1.2 — 두 모서리 사이 벽 보호)
;;;  2) 한 끝이 영역 안인 선은 그 끝을 영역 경계까지 늘여 봄 (만나는 선을 찾기 위해)
;;;  3) 영역 안의 교차점에서 선을 조각냄
;;;     - 교차점 ~ 영역 안쪽 끝 : 꼬리 → 지움 (튀어나온 부분)
;;;     - 교차점 ~ 영역 밖 끝   : 팔   → 남김 (벽이 이어지는 쪽)
;;;     - 교차점 ~ 교차점       : 속   → 두 교차점의 팔 수 합이 2 이하면 남김 (L·T 의 바깥 면), 넘으면 지움 (벽 속)
;;;       단, 벽 두께 한도보다 긴 속 조각은 '벽 구간' → 남기고 양 끝 교차점의 팔로 셈
;;;       (0.1.0 은 한 사각에 모서리가 둘 이상이면 모서리 사이 벽을 팔로 세지 않아 벽 속 선이 남았음 — CAD 시험 WC-4)
;;;  4) 교차점이 없는 선은 그대로. 같은 선 위에 이어진 조각은 다시 한 선으로 합침
;;;  5) 마감 겹 (0.1.4): 같은 방향 평행선이 *ply* 이하로 붙어 있으면 한 면의 여러 겹으로 보고,
;;;     벽 속(두 면 사이) 쪽부터 1·2… 겹 순번을 매겨 같은 순번 선끼리만 1)~4) 로 정리
;;;     (안쪽 겹끼리, 바깥 겹끼리 만남). 겹이 없으면 0.1.3 과 똑같이 한 번에 정리
;;;     한쪽 면에만 겹이 있으면 만나는 선이 뻗어 가는 쪽을 벽 바깥으로 봄
;;;  결과: L·T·십자 모양이 자동으로 정리됨. 한쪽 벽 끝을 영역 안에 넣으면 T, 넣지 않으면 십자

;;; ---------- 계산 (순수 함수 — 모의 시험 대상) ----------
(defun ed:WC:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:WC:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:WC:unit (v / l)
  (setq l (sqrt (ed:WC:dot v v)))
  (if (> l 1e-12) (list (/ (car v) l) (/ (cadr v) l)))
)
(defun ed:WC:at (a d k) (list (+ (car a) (* (car d) k)) (+ (cadr a) (* (cadr d) k))))
(defun ed:WC:in-box (p rg)
  (and (<= (- (car rg) ed:WC:*tol*) (car p) (+ (caddr rg) ed:WC:*tol*))
       (<= (- (cadr rg) ed:WC:*tol*) (cadr p) (+ (cadddr rg) ed:WC:*tol*)))
)

;;; 영역 안의 점 p 에서 방향 d(단위)로 나아가 영역 R 을 벗어나는 점
(defun ed:WC:exit (p d rg / tx ty)
  (setq tx (cond ((> (car d) 1e-12) (/ (- (caddr rg) (car p)) (car d)))
                 ((< (car d) -1e-12) (/ (- (car rg) (car p)) (car d)))
                 (T 1e99))
        ty (cond ((> (cadr d) 1e-12) (/ (- (cadddr rg) (cadr p)) (cadr d)))
                 ((< (cadr d) -1e-12) (/ (- (cadr rg) (cadr p)) (cadr d)))
                 (T 1e99)))
  (ed:WC:at p d (max 0.0 (min tx ty)))
)

;;; 선 ln = (객체 a b 레이어) → 늘인 선 (객체 A B a안 b안 레이어) / 'del (영역 안에 완전히 든 짧은 선)
(defun ed:WC:prep (ln rg lim / a b ia ib d)
  (setq a (cadr ln) b (caddr ln) ia (ed:WC:in-box a rg) ib (ed:WC:in-box b rg) d (ed:WC:unit (ed:WC:sub b a)))
  (cond
    ((null d) 'del)
    ;; 0.1.2: 영역 안에 완전히 든 선이라도 벽 두께 한도보다 길면 지우지 않음 (모서리 사이 벽 보호)
    ((and ia ib (<= (distance a b) lim)) 'del)
    (T (list (car ln) (if ia (ed:WC:exit a (list (- (car d)) (- (cadr d))) rg) a)
                      (if ib (ed:WC:exit b d rg) b) ia ib (cadddr ln))))
)

;;; 점 목록에 넣기 (가까운 점이 있으면 그 번호) → (번호 . 새목록)
(defun ed:WC:node-id (p nodes / i k)
  (setq i 0)
  (foreach q nodes (if (and (null k) (< (distance p q) ed:WC:*tol*)) (setq k i)) (setq i (1+ i)))
  (if k (cons k nodes) (cons (length nodes) (append nodes (list p))))
)

;;; 같은 레이어 선들의 영역 안 교차점 → 점 목록
(defun ed:WC:nodes (pl rg / rest x y p nodes)
  (setq rest pl)
  (while rest
    (setq x (car rest) rest (cdr rest))
    (foreach y rest
      (setq p (inters (cadr x) (caddr x) (cadr y) (caddr y) T))
      (if (and p (ed:WC:in-box p rg))
        (setq nodes (cdr (ed:WC:node-id (list (car p) (cadr p)) nodes))))))
  nodes
)

;;; 선 위의 교차점 → ((t . 번호) …) t 순 (t = A 에서의 거리)
(defun ed:WC:on-line (x nodes / pa d len i out p k)
  (setq pa (cadr x) d (ed:WC:unit (ed:WC:sub (caddr x) pa)) len (distance pa (caddr x)) i 0)
  (foreach p nodes
    (setq k (ed:WC:dot (ed:WC:sub p pa) d))
    (if (and (>= k (- ed:WC:*tol*)) (<= k (+ len ed:WC:*tol*))
             (< (distance p (ed:WC:at pa d k)) ed:WC:*tol*))
      (setq out (cons (cons k i) out)))
    (setq i (1+ i)))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)

;;; 한 레이어 묶음 정리 → ((객체 . 구간목록) …) 구간 = (p q). 바뀌지 않는 선은 (객체 . 'same)
;;;  0.1.4: 마감 겹이 있으면 겹 순번별로 따로 정리 (ed:WC:ranks)
(defun ed:WC:solve-group (lns rg lim / pl x k res rk out)
  (foreach x lns
    (setq k (ed:WC:prep x rg lim))
    (if (eq k 'del) (setq res (cons (cons (car x) nil) res)) (setq pl (cons k pl))))
  (setq pl (reverse pl) rk (ed:WC:ranks pl lim))
  (if rk
    (progn
      (foreach k (ed:WC:uniq (mapcar 'cdr rk))
        (setq out (append out (ed:WC:solve-set
                                (vl-remove-if-not '(lambda (x) (= (cdr (assoc (car x) rk)) k)) pl) rg lim))))
      ;; 고른 순서대로 되돌림 (합칠 때 앞 선이 구간을 가짐)
      (foreach x pl (setq res (cons (assoc (car x) out) res))))
    (foreach x (ed:WC:solve-set pl rg lim) (setq res (cons x res))))
  (reverse res)
)
(defun ed:WC:uniq (lst / out)
  (foreach v lst (if (not (member v out)) (setq out (cons v out))))
  (reverse out)
)

;;; ---------- 마감 겹 순번 (0.1.4) ----------
;;; 선의 방향 (단위, 반대 방향은 같은 것으로 맞춤)
(defun ed:WC:dir (x / d)
  (setq d (ed:WC:unit (ed:WC:sub (caddr x) (cadr x))))
  (if (or (< (car d) -1e-9) (and (< (abs (car d)) 1e-9) (< (cadr d) 0.0)))
    (list (- (car d)) (- (cadr d)))
    d)
)
(defun ed:WC:sgn (v) (cond ((> v ed:WC:*tol*) 1) ((< v (- ed:WC:*tol*)) -1) (T 0)))

;;; 면(겹 묶음, ((거리 . 선) …) 거리 순)의 서로 다른 거리 목록 (한 직선 위 선은 하나로)
(defun ed:WC:levels (face / out p)
  (foreach p face
    (if (or (null out) (> (- (car p) (car out)) ed:WC:*tol*)) (setq out (cons (car p) out))))
  (reverse out)
)

;;; 면의 선마다 순번 → ((객체 . 순번) …)  low = 벽 속이 거리 작은 쪽
(defun ed:WC:face-rank (face low / lv out p i k best v)
  (setq lv (ed:WC:levels face))
  (if (not low) (setq lv (reverse lv)))
  (foreach p face
    (setq i 0 k 0 best nil)
    (foreach v lv
      (if (or (null best) (< (abs (- v (car p))) best)) (setq best (abs (- v (car p))) k i))
      (setq i (1+ i)))
    (setq out (cons (cons (cadr p) (1+ k)) out)))
  (reverse out)
)

;;; 짝 없는 면의 벽 속 쪽: 이 면을 가로지르는 선이 원래 뻗어 가는 쪽(영역 밖 끝)을 벽 바깥으로 봄
;;;  → T = 벽 속이 거리 작은 쪽 (알 수 없으면 T)
(defun ed:WC:core-low (face nv pl / f m s y own)
  (setq f (cdr (car face)) m (car (car face)) s 0 own (mapcar 'cdr face))
  (foreach y pl
    (if (and (not (member y own)) (inters (cadr f) (caddr f) (cadr y) (caddr y) T))
      (progn
        (if (not (cadddr y)) (setq s (+ s (ed:WC:sgn (- (ed:WC:dot (cadr y) nv) m)))))
        (if (not (nth 4 y)) (setq s (+ s (ed:WC:sgn (- (ed:WC:dot (caddr y) nv) m))))))))
  (>= s 0)
)

;;; 겹 순번: 같은 방향 평행선을 거리 순으로 놓고 *ply* 이하로 붙은 선을 한 면으로 묶음.
;;;  이웃한 두 면이 벽 두께 한도 안이면 한 벽(두 면 사이가 벽 속), 아니면 짝 없는 면.
;;;  벽 속 쪽 겹부터 1, 2, … → ((객체 . 순번) …). 겹이 있는 면이 하나도 없으면 nil (0.1.3 과 같게 한 번에)
(defun ed:WC:ranks (pl lim / grps x d g q p f nv srt faces cur prev gf all ply i f1 f2 out)
  ;; 방향 묶음 ((방향 선 …) …)
  (foreach x pl
    (if (setq d (ed:WC:dir x))
      (progn
        (setq g nil)
        (foreach q grps
          (if (and (null g) (< (abs (- (* (car d) (cadr (car q))) (* (cadr d) (car (car q))))) 1e-4)) (setq g q)))
        (if g
          (setq grps (subst (append g (list x)) g grps))
          (setq grps (append grps (list (list d x))))))))
  ;; 묶음마다 거리 순 → 면 목록
  (foreach g grps
    (setq nv (list (- (cadr (car g))) (car (car g)))
          srt (vl-sort (mapcar '(lambda (x) (cons (ed:WC:dot (cadr x) nv) x)) (cdr g))
                       '(lambda (a b) (< (car a) (car b))))
          faces nil cur nil prev nil)
    (foreach p srt
      (if (and prev (> (- (car p) prev) ed:WC:*ply*))
        (setq faces (cons (reverse cur) faces) cur nil))
      (setq cur (cons p cur) prev (car p)))
    (if cur (setq faces (cons (reverse cur) faces)))
    (setq faces (reverse faces))
    (foreach f faces (if (> (length (ed:WC:levels f)) 1) (setq ply T)))
    (setq all (cons (cons nv faces) all)))
  (if ply
    (progn
      (foreach gf (reverse all)
        (setq nv (car gf) faces (cdr gf) i 0)
        (while (< i (length faces))
          (setq f1 (nth i faces) f2 (nth (1+ i) faces))
          (if (and f2 (<= (- (car (last f2)) (car (car f1))) lim))
            (setq out (append out (ed:WC:face-rank f1 nil) (ed:WC:face-rank f2 T)) i (+ i 2))
            (setq out (append out (ed:WC:face-rank f1 (ed:WC:core-low f1 nv pl))) i (1+ i)))))
      out))
)

;;; 한 묶음(같은 레이어·같은 겹 순번) 정리 → ((객체 . 구간목록) | (객체 . 'same) …) pl 순서대로
(defun ed:WC:solve-set (pl rg lim / x nodes on arms pcs res k n0 keep runs cur pa d len)
  (setq nodes (ed:WC:nodes pl rg))
  ;; 선마다 조각: (t0 t1 종류 n0 n1)
  (foreach x pl
    (setq on (ed:WC:on-line x nodes) len (distance (cadr x) (caddr x)) k nil)
    (if on
      (progn
        (setq k (list (list 0.0 (car (car on)) (if (cadddr x) 'tail 'arm) nil (cdr (car on)))))
        (setq n0 on)
        (while (cdr n0)
          (setq k (cons (list (car (car n0)) (car (cadr n0))
                              (if (> (- (car (cadr n0)) (car (car n0))) lim) 'span 'core)
                              (cdr (car n0)) (cdr (cadr n0))) k)
                n0 (cdr n0)))
        (setq k (cons (list (car (last on)) len (if (nth 4 x) 'tail 'arm) (cdr (last on)) nil) k))))
    (setq pcs (cons (cons x (reverse k)) pcs)))
  ;; 교차점마다 팔 수
  (setq arms (mapcar '(lambda (q) 0) nodes))
  (foreach x pcs
    (foreach k (cdr x)
      (cond ((eq (caddr k) 'arm)
              (setq n0 (cond ((cadddr k)) ((nth 4 k)))
                    arms (ed:WC:inc arms n0)))
            ((eq (caddr k) 'span)
              (setq arms (ed:WC:inc (ed:WC:inc arms (cadddr k)) (nth 4 k)))))))
  ;; 남길 조각 → 이어진 구간 (고른 순서대로 — 합칠 때 앞 선이 구간을 가짐)
  (foreach x (reverse pcs)
    (if (null (cdr x))
      (setq res (cons (cons (car (car x)) 'same) res))
      (progn
        (setq pa (cadr (car x)) d (ed:WC:unit (ed:WC:sub (caddr (car x)) pa)) runs nil cur nil)
        (foreach k (cdr x)
          (setq keep (cond ((member (caddr k) '(arm span)) T)
                           ((eq (caddr k) 'tail) nil)
                           (T (<= (+ (nth (cadddr k) arms) (nth (nth 4 k) arms)) 2))))
          (if (> (- (cadr k) (car k)) ed:WC:*tol*)
            (cond ((and keep cur (< (abs (- (car k) (cadr cur))) ed:WC:*tol*)) (setq cur (list (car cur) (cadr k))))
                  (keep (if cur (setq runs (cons cur runs))) (setq cur (list (car k) (cadr k))))
                  (T (if cur (setq runs (cons cur runs))) (setq cur nil)))))
        (if cur (setq runs (cons cur runs)))
        (setq res (cons (cons (car (car x))
                              (mapcar '(lambda (r) (list (ed:WC:at pa d (car r)) (ed:WC:at pa d (cadr r)))) (reverse runs)))
                        res)))))
  (reverse res)
)
(defun ed:WC:inc (lst i / k out)
  (setq k 0)
  (foreach v lst (setq out (cons (if (= k i) (1+ v) v) out) k (1+ k)))
  (reverse out)
)

;;; 같은 선 위에서 맞닿거나 겹친 구간을 하나로 (다른 선에서 온 구간도) → ((객체 . 구간목록) …)
;;;  runs = ((객체 p q) …) 순서대로. 합쳐진 구간은 앞 객체가 가짐
(defun ed:WC:merge (runs / out r s d p q a b k changed x)
  (setq changed T)
  (while changed
    (setq changed nil out nil)
    (foreach r runs
      (setq k nil)
      (foreach s out
        (if (and (null k) (ed:WC:same-line s r)) (setq k s)))
      (if k
        (progn
          (setq d (ed:WC:unit (ed:WC:sub (caddr k) (cadr k))) p (cadr k)
                a (list 0.0 (ed:WC:dot (ed:WC:sub (caddr k) p) d))
                b (list (ed:WC:dot (ed:WC:sub (cadr r) p) d) (ed:WC:dot (ed:WC:sub (caddr r) p) d)))
          (setq out (subst (list (car k) (ed:WC:at p d (min (car a) (apply 'min b))) (ed:WC:at p d (max (cadr a) (apply 'max b)))) k out)
                changed T))
        (setq out (append out (list r)))))
    (setq runs out))
  runs
)
;;; 두 구간이 한 직선 위에서 맞닿거나 겹치는가
(defun ed:WC:same-line (s r / p d l a b)
  (setq p (cadr s) d (ed:WC:unit (ed:WC:sub (caddr s) p)) l (distance p (caddr s)))
  (if d
    (progn
      (setq a (ed:WC:dot (ed:WC:sub (cadr r) p) d) b (ed:WC:dot (ed:WC:sub (caddr r) p) d))
      (and (< (distance (cadr r) (ed:WC:at p d a)) ed:WC:*tol*)
           (< (distance (caddr r) (ed:WC:at p d b)) ed:WC:*tol*)
           (<= (max 0.0 (min a b)) (+ (min l (max a b)) ed:WC:*tol*)))))
)

;;; 전체 정리: lines = ((객체 a b 레이어) …), R = (minx miny maxx maxy)
;;;  → ((객체 . 구간목록) …) 바뀌는 선만. 구간목록이 비면 지움
(defun ed:WC:solve (lines rg lim / keys x grp res runs all old new o)
  (foreach x lines (if (not (member (cadddr x) keys)) (setq keys (cons (cadddr x) keys))))
  (foreach k (reverse keys)
    (setq grp (vl-remove-if-not '(lambda (x) (= (cadddr x) k)) lines)
          res (ed:WC:solve-group grp rg lim)
          runs nil)
    ;; 합치기 후보: 바뀐 선의 구간 + 바뀌지 않은 선 전체
    (foreach x res
      (if (eq (cdr x) 'same)
        (setq o (assoc (car x) grp) runs (append runs (list (list (car x) (cadr o) (caddr o)))))
        (foreach r (cdr x) (setq runs (append runs (list (cons (car x) r)))))))
    (setq runs (ed:WC:merge runs))
    ;; 객체별 결과로 되돌림 — 처음과 같으면 뺌
    (foreach x grp
      (setq new (mapcar 'cdr (vl-remove-if-not '(lambda (r) (equal (car r) (car x))) runs))
            old (list (list (cadr x) (caddr x))))
      (if (not (or (equal new old ed:WC:*tol*)
                   (equal new (list (list (caddr x) (cadr x))) ed:WC:*tol*)))
        (setq all (cons (cons (car x) new) all)))))
  (reverse all)
)

;;; ---------- 도면 다루기 ----------
(defun ed:WC:excl-p (e pat)
  (and pat (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) (strcase pat)))
)

;;; 결과 적용: 첫 구간은 원래 선의 끝점만 고침(특성 그대로), 나머지 구간은 원래 선을 본떠 새로 만듦.
;;;  새 선을 모두 만든 뒤에 지울 선을 지움 (지침 2장 5항) → (고친수 새선수 지운수 실패수)
(defun ed:WC:apply (res / x ed z e r mod new del fail kill base)
  (setq mod 0 new 0 del 0 fail 0)
  (foreach x res
    (setq e (car x) ed (entget e) z (cadddr (assoc 10 ed)))
    (if (null (cdr x))
      (setq kill (cons e kill))
      (progn
        (if (entmod (subst (cons 11 (list (car (cadr (cadr x))) (cadr (cadr (cadr x))) (cadddr (assoc 11 ed)))) (assoc 11 ed)
                           (subst (cons 10 (list (car (car (cadr x))) (cadr (car (cadr x))) z)) (assoc 10 ed) ed)))
          (setq mod (1+ mod))
          (setq fail (1+ fail)))
        (setq base (vl-remove-if '(lambda (p) (member (car p) '(-1 5 102 330 360))) ed))
        (foreach r (cddr x)
          (if (entmakex (subst (cons 11 (list (car (cadr r)) (cadr (cadr r)) z)) (assoc 11 base)
                               (subst (cons 10 (list (car (car r)) (cadr (car r)) z)) (assoc 10 base) base)))
            (setq new (1+ new))
            (setq fail (1+ fail)))))))
  (foreach e kill (entdel e) (setq del (1+ del)))
  (list mod new del fail)
)

(defun ed:WC:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)
(defun ed:WC:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (setq s (vl-string-right-trim "." s))))
  s
)

(defun ed:WC:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_WC 설정] 제외 레이어 " (ed:c1:cfg-get cfg "excl")
                       " / 벽 두께 한도 " (ed:WC:str (ed:WC:num cfg "lim" 1000.0))))
    (initget "L G X")
    (setq kw (getkword "\n바꿀 항목 [제외 레이어(L)/벽 두께 한도(G)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "L")
        (setq v (getstring T (strcat "\n제외 레이어 (쉼표로 여러 개, * 사용, . 하나 = 없음) <" (ed:c1:cfg-get cfg "excl") ">: ")))
        (cond ((= v ".") (setq cfg (ed:c1:cfg-set cfg "excl" "")))
              ((/= v "") (setq cfg (ed:c1:cfg-set cfg "excl" v)))))
      ((= kw "G")
        (initget 6)
        (if (setq v (getdist (strcat "\n벽 두께 한도 (가장 두꺼운 벽보다 크게, 모서리 사이 거리보다 작게) <"
                                     (ed:WC:str (ed:WC:num cfg "lim" 1000.0)) ">: ")))
          (setq cfg (ed:c1:cfg-set cfg "lim" (ed:WC:str v)))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_WC" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_WC (/ *error* st cfg run p1 p2 a b rg ss i e ed lines skip n res r done fail worked)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_WC] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_WC" ed:WC:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil done 0 skip 0 fail 0)
  (ed:c1:say "[ED_WC] 벽 모서리 정리 — 모서리를 사각으로 감싸면 같은 레이어 선끼리 늘이고 자릅니다")
  (ed:c1:say "  (한쪽 벽 끝까지 사각 안에 넣으면 T, 넣지 않으면 십자. 사각 안에 완전히 든 선은 지움)")
  (while run
    (ed:c1:say (strcat "[ED_WC] 제외 레이어 " (ed:c1:cfg-get cfg "excl") " · 벽 두께 한도 " (ed:WC:str (ed:WC:num cfg "lim" 1000.0))))
    (initget "S")
    (setq p1 (getpoint (strcat "\n모서리 첫 구석 지정 또는 [설정 변경(S)] <" (if worked "끝" "종료") ">: ")))
    (cond
      ((null p1) (setq run nil))
      ((= p1 "S") (setq cfg (ed:WC:settings cfg)))
      ((setq p2 (getcorner p1 "\n반대 구석 지정: "))
        (setq a (trans p1 1 0) b (trans p2 1 0)
              rg (list (min (car a) (car b)) (min (cadr a) (cadr b)) (max (car a) (car b)) (max (cadr a) (cadr b))))
        (setq ss (ssget "_C" p1 p2 '((0 . "LINE"))) lines nil i 0 n 0)
        (if ss
          (repeat (sslength ss)
            (setq e (ssname ss i) i (1+ i) ed (entget e))
            (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
                  ((ed:WC:excl-p e (ed:c1:cfg-get cfg "excl")) (setq n (1+ n)))
                  (T (setq lines (cons (list e (list (car (cdr (assoc 10 ed))) (cadr (cdr (assoc 10 ed))))
                                             (list (car (cdr (assoc 11 ed))) (cadr (cdr (assoc 11 ed))))
                                             (strcase (cdr (assoc 8 ed))))
                                       lines))))))
        (setq res (if lines (ed:WC:solve (reverse lines) rg (ed:WC:num cfg "lim" 1000.0))))
        (if res
          (progn
            (setq r (ed:WC:apply res) worked T
                  done (+ done (car r) (cadr r) (caddr r)) fail (+ fail (cadddr r)))
            (ed:c1:say (strcat "  → 고친 선 " (itoa (car r)) " · 새 선 " (itoa (cadr r)) " · 지운 선 " (itoa (caddr r))
                               (if (> n 0) (strcat " · 제외 레이어 " (itoa n)) ""))))
          (ed:c1:say "  → 정리할 교차가 없습니다 (같은 레이어 선끼리 사각 안에서 만나야 함)")))
      (T nil)))
  (if worked (ed:c1:report "ED_WC" done skip fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 벽 모서리 정리 로드 완료 — 명령: ED_WC")
(princ)
