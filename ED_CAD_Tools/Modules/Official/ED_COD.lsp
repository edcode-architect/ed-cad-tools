;;;@ID        ED_COD
;;;@이름      기둥 그리기
;;;@분류      Architecture
;;;@명령      ED_COD
;;;@유형      B
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.3 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) / 0.1.2 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.1.1 철골 기둥은 겹친 선을 자르지 않음 (자르기는 콘크리트만, 대화창 자르기 칸은 철골이면 흐리게), 머리말 설명 줄 끝에 마침표 (관리자 2026-12-08) / 0.1.0 최초 작성 — 견본 기둥.dxf 기준: 중심선 교차점을 클릭하면 콘크리트 기둥(가로·세로)을 그림, 교차점에 대한 기둥 유형 9가지(그림에서 선택, 명령창 T 로 번호), 바깥면 거리(중심선 ~ 기둥 바깥면, 기본 100), 교차점 스냅, 레이어 COL, 겹친 벽체·마감선의 기둥 안쪽·기둥 변 위 자르기(자르지 않는 레이어 기본 CEN*), 기둥 종류 콘크리트·철골 — 철골은 H형강 규격 48가지(관리자 표, * 규격 뺌)에서 선택해 필렛까지 닫힌 폴리선으로, 교차점 = 기둥 중심, 각도(기본 0 = 철골 플랜지 위아래, 명령창 A) (관리자 2026-12-06)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 중심선 교차점을 클릭해 콘크리트 기둥(닫힌 폴리선 사각형) 또는 철골 기둥(H형강 단면 닫힌 폴리선)을 그립니다.
;;; 사용법 : ED_COD → 대화창(종류·각도·크기 또는 규격·유형·바깥면 거리·스냅·레이어) [확인] → 중심선 교차점 클릭 → 반복.
;;;          명령창에서 T = 유형 번호 바꾸기(콘크리트), A = 각도, U = 방금 그린 기둥 지우기, S = 대화창, Enter = 끝.
;;; 종류   : 콘크리트 / 철골 (H형강). 철골은 목록에서 규격(H-춤×너비×웨브×플랜지)을 선택하고, 교차점이 기둥 중심 하나뿐.
;;;          필렛(r)까지 그림. 각도 0 = 플랜지가 위아래(工 모양, 춤이 UCS 세로 방향), 90 = 플랜지가 좌우(H 모양).
;;; 각도   : 콘크리트·철골 함께, 도 단위로 UCS 가로에서 시계 반대 방향, 교차점을 중심으로 기둥을 돌림 (기본 0)
;;; 크기   : (콘크리트) 가로(UCS X 방향) × 세로(UCS Y 방향), 기본 400 × 500
;;; 유형   : 교차점이 기둥의 어디에 오는지 9가지 — 번호는 읽는 순서 (1 왼쪽 위 · 2 위 가운데 · 3 오른쪽 위 /
;;;          4 왼쪽 가운데 · 5 가운데 · 6 오른쪽 가운데 / 7 왼쪽 아래 · 8 아래 가운데 · 9 오른쪽 아래).
;;;          예) 1 왼쪽 위 = 건물 왼쪽 위 모서리 기둥: 기둥 왼쪽 면·윗면이 중심선 바깥으로 '바깥면 거리'만큼 나오고
;;;              나머지는 오른쪽·아래로 뻗음. 가운데 줄·칸은 그 방향으로 중심선이 기둥 가운데를 지남
;;; 바깥면 거리: 중심선 ~ 기둥 바깥면 (기본 100 = 벽 두께 200 의 반). 5 가운데는 쓰지 않음
;;; 자르기 : (콘크리트, 켬일 때) 기둥과 겹친 선·호·폴리선(벽체·마감선 등)의 기둥 안쪽 부분을 잘라 냄. 기둥 안에 다 들어간 것은 지움.
;;;          기둥 변 위에 겹쳐 놓인 부분도 잘라 냄 (기둥 선과 겹치지 않게). '자르지 않는 레이어'(기본 CEN*)·잠긴 레이어는 건드리지 않음.
;;;          남길 부분을 원래 객체의 특성(레이어·색·선종류 등)으로 새로 만든 뒤 원래 객체를 지움. 해치·원·블록·문자는 자르지 않음.
;;;          폭이 점마다 다른 폴리선, 평면(XY)에 놓이지 않은 호·폴리선은 자르지 못하고 그대로 둠 (안내).
;;;          기둥이 화면에 보일 때 그 범위를 걸치기 선택으로 찾음. 철골 기둥은 자르지 않음 (콘크리트만 자름).
;;; 스냅   : (켬일 때) 교차점을 클릭하는 동안 객체 스냅을 교차점으로만 둠, 끝나면 원래대로
;;; 레이어 : 기본 COL (없으면 사무소 색 2번으로 만듦), 대화창에서 바꿈. 객체 ByLayer
;;; 기억   : 대화창 값 모두 (설정 파일 ED_COD.txt)
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 각도 0 이면 기둥 변은 UCS 가로·세로 방향
;;; 되돌리기: U 한 번으로 이번 실행 전체 (명령 중 U 는 방금 그린 기둥 하나 — 그 기둥이 자른 선도 되살림)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:COD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_COD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 견본 도면 기둥.dxf (12-06) 기준 — 기둥 400 × 500 (COL), 중심선(CEN) 교차점에서 바깥면까지 100, 유형 9가지
;;;   w 가로(UCS X), h 세로(UCS Y), off 바깥면 거리 (중심선 ~ 기둥 바깥면)
;;;   pos 유형 번호 1~9 (읽는 순서), snap 교차점 스냅 (1 켬), ly 레이어 (빈 값 = 현재 레이어)
;;;   trim 겹친 선의 기둥 안쪽 자르기 (1 켬), nt 자르지 않는 레이어 (쉼표로 여러 개, * ? 사용, 빈 값 = 모두 자름)
;;;   kind 기둥 종류 (C 콘크리트, S 철골 H형강), hs H형강 규격 이름 (아래 목록)
;;;   ang 각도 (도, UCS 가로에서 시계 반대 방향, 교차점을 중심으로 돌림) — 철골 0 = 플랜지가 위아래(工 모양), 90 = 플랜지가 좌우(H 모양)
(setq ed:COD:*def* '(("w" . "400") ("h" . "500") ("off" . "100") ("pos" . "5") ("snap" . "1") ("ly" . "COL")
                     ("trim" . "1") ("nt" . "CEN*") ("kind" . "C") ("hs" . "H-300×300×10×15") ("ang" . "0")))
(setq ed:COD:*kinds* '(("pos" "5" "1" "2" "3" "4" "6" "7" "8" "9") ("snap" "1" "0") ("trim" "1" "0")
                       ("kind" "C" "S")))
;;; 철골 H형강 규격 (H B t1 t2 r) — 관리자가 준 표(12-06) 그대로, * 표시 규격은 뺌. 48가지
;;;   H 춤, B 플랜지 너비, t1 웨브 두께, t2 플랜지 두께, r 필렛 반지름. 이름은 H-H×B×t1×t2
(setq ed:COD:*hlist*
  '((100 50 5 7 8) (100 100 6 8 10) (125 60 6 8 9) (125 125 6.5 9 10) (150 75 5 7 8) (148 100 6 9 11)
    (150 150 7 10 11) (175 90 5 8 9) (175 175 7.5 11 12) (198 99 4.5 7 11) (200 100 5.5 8 11) (194 150 6 9 13)
    (200 200 8 12 13) (200 204 12 12 13) (248 124 5 8 12) (250 125 6 9 12) (244 175 7 11 16) (250 250 9 14 16)
    (298 149 5.5 8 13) (300 150 6.5 9 13) (294 200 8 12 18) (294 302 12 12 18) (300 300 10 15 18)
    (300 305 15 15 18) (346 174 6 9 14) (350 175 7 11 14) (340 250 9 14 20) (344 348 10 16 20)
    (344 354 16 16 20) (350 350 12 19 20) (396 199 7 11 16) (400 200 8 13 16) (390 300 10 16 22)
    (400 400 13 21 22) (446 199 8 12 18) (450 200 9 14 18) (440 300 11 18 24) (496 199 9 14 20)
    (500 200 10 16 20) (482 300 11 15 26) (488 300 11 18 26) (596 199 10 15 22) (600 200 11 17 22)
    (582 300 12 17 28) (588 300 12 20 28) (700 300 13 24 28) (800 300 14 26 28) (900 300 16 28 28)))
;;; 자르는 객체 종류
(setq ed:COD:*cut-types* "LINE,ARC,LWPOLYLINE")
;;; 변 판정 여유 (도면 단위) — 기둥 변에서 이만큼 떨어진 곳까지 '변 위'로 봄
(setq ed:COD:*eps* 1e-4)
(setq ed:COD:*num* '("w" "h" "off" "ang"))
;;; 유형 이름 (번호 순) — 교차점이 기둥의 어느 쪽에 오는지
(setq ed:COD:*pos-name* '("왼쪽 위" "위 가운데" "오른쪽 위" "왼쪽 가운데" "가운데" "오른쪽 가운데" "왼쪽 아래" "아래 가운데" "오른쪽 아래"))
;;; 사무소 레이어 색 (없을 때 만듦)
(setq ed:COD:*std* '(("COL" . 2)))
;;; 교차점을 클릭하는 동안의 객체 스냅: 교차점 (OSMODE 32)
(setq ed:COD:*osnap* 32)
;;; 대화창 그림 색 (AutoCAD 색 번호): 칸 나눔, 중심선, 기둥 테두리, 선택한 기둥 채움, 선택한 칸 테두리
(setq ed:COD:*colors* '((GRID . 8) (CEN . 1) (COL . 250) (SEL . 5) (FRAME . 1)))
;;; 그림 비율 (칸의 짧은 변에 곱함): 기둥 긴 변, 중심선 반 길이
(setq ed:COD:*fig* '((COL . 0.36) (CEN . 0.44)))
;;; 대화창 아래 안내
(setq ed:COD:*how* "[확인] 뒤 교차점 클릭. 명령창 T = 유형 번호(콘크리트), A = 각도, U = 방금 그린 기둥 지우기, S = 이 대화창")

;;; ---------- 숫자·설정 ----------
(defun ed:COD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 consp nil 오류
(defun ed:COD:at (lst i) (if lst (nth i lst)))
(defun ed:COD:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:COD:pos-p (cfg key / v) (and (setq v (ed:COD:val cfg key)) (> v 0)))
(defun ed:COD:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:COD:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:COD:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; 정해진 값 목록 + H형강 규격 (목록에 없는 규격 → 기본 규격)
(defun ed:COD:rules ()
  (append ed:COD:*kinds* (list (cons "hs" (cons (cdr (assoc "hs" ed:COD:*def*)) (ed:COD:hnames)))))
)
(defun ed:COD:script-p ()(= 4 (logand 4 (getvar "CMDACTIVE"))))
(defun ed:COD:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))

;;; ---------- 유형 ----------
;;; 유형 번호 → (칸 줄): 칸 0 왼쪽·1 가운데·2 오른쪽, 줄 0 위·1 가운데·2 아래
(defun ed:COD:cr (n) (list (rem (1- n) 3) (/ (1- n) 3)))
;;; 철골이면 교차점이 기둥 중심 하나뿐 → 유형 5
(defun ed:COD:pn (cfg) (if (ed:COD:steel-p cfg) 5 (atoi (ed:c1:cfg-get cfg "pos"))))
(defun ed:COD:steel-p (cfg) (= (ed:c1:cfg-get cfg "kind") "S"))
;;; 각도 (라디안), 숫자가 아니면 0
(defun ed:COD:rad (cfg / v) (if (setq v (ed:COD:val cfg "ang")) (* pi (/ v 180.0)) 0.0))
(defun ed:COD:pname (n) (strcat (itoa n) " " (nth (1- n) ed:COD:*pos-name*)))
;;; 가운데(5)는 바깥면 거리를 쓰지 않음
(defun ed:COD:mid-p (n) (= n 5))
;;; 교차점 기준 기둥 범위 (x1 y1 x2 y2) — 지역 좌표: 원점 = 교차점, x = UCS 가로, y = UCS 세로
;;;   왼쪽 칸: 왼쪽 면이 중심선 밖으로 off, 가운데 칸: 중심선이 가운데, 오른쪽 칸: 오른쪽 면이 밖으로 off (줄도 같게)
(defun ed:COD:range (n bw bh off / c r)
  (setq c (car (ed:COD:cr n)) r (cadr (ed:COD:cr n)))
  (list (cond ((= c 0) (- off)) ((= c 1) (* -0.5 bw)) (T (- off bw)))
        (cond ((= r 0) (- off bh)) ((= r 1) (* -0.5 bh)) (T (- off)))
        (cond ((= c 0) (- bw off)) ((= c 1) (* 0.5 bw)) (T off))
        (cond ((= r 0) off) ((= r 1) (* 0.5 bh)) (T (- bh off))))
)

;;; ---------- 철골 H형강 ----------
;;; 숫자 → 글자 (정수면 소수점 없이)
;;; 숫자 → 글자 (정수면 소수점 없이, 아니면 소수 넷째 자리까지 뒤 0 뺌)
(defun ed:COD:num (v / s)
  (if (equal v (fix v) 1e-9)
    (itoa (fix v))
    (progn (setq s (vl-string-right-trim "0" (rtos v 2 4))) (vl-string-right-trim "." s)))
)
;;; 규격 (H B t1 t2 r) → 이름 H-H×B×t1×t2
(defun ed:COD:hname (s)
  (strcat "H-" (ed:COD:num (car s)) "×" (ed:COD:num (cadr s)) "×" (ed:COD:num (caddr s)) "×" (ed:COD:num (cadddr s)))
)
(defun ed:COD:hnames () (mapcar 'ed:COD:hname ed:COD:*hlist*))
;;; 설정의 규격 → (H B t1 t2 r) / nil(목록에 없음)
(defun ed:COD:hs (cfg / i) (if (setq i (ed:COD:lpos (ed:c1:cfg-get cfg "hs") (ed:COD:hnames))) (nth i ed:COD:*hlist*)))
;;; 규격 한 줄 안내
(defun ed:COD:hdesc (s)
  (strcat "H " (ed:COD:num (car s)) " · B " (ed:COD:num (cadr s)) " · t1 " (ed:COD:num (caddr s))
          " · t2 " (ed:COD:num (cadddr s)) " · r " (ed:COD:num (nth 4 s)))
)
;;; 각도 안내 — 철골 0·180 = 플랜지 위아래, 90·270 = 플랜지 좌우
(defun ed:COD:aname (cfg / v r)
  (setq v (ed:COD:val cfg "ang") r (if v (rem (abs v) 180.0)))
  (strcat "각도 " (ed:COD:cs cfg "ang") "°"
          (cond ((not (ed:COD:steel-p cfg)) "")
                ((null r) "")
                ((equal r 0.0 1e-9) " (플랜지 위아래)")
                ((equal r 90.0 1e-9) " (플랜지 좌우)")
                (T "")))
)
;;; H형강 단면 16점 (x y 볼록) 지역 좌표, 중심 = 원점, 시계 반대 방향
;;;   rot 없음 = H 모양: 춤 H 는 가로(x), 플랜지 너비 B 는 세로(y) — 플랜지가 좌우에 세로로 섬
;;;   rot = 工 모양 (90° 돌림, 플랜지가 위아래) — 각도 0 의 모양. 각도는 틀(frame)에서 돌림
;;;   웨브와 플랜지 안쪽이 만나는 네 곳은 반지름 r 필렛(시계 방향 1/4 호, 볼록 −tan(π/8))
(defun ed:COD:hshape (s rot / hx hy xi xo yw r g)
  (setq hx (* 0.5 (car s)) hy (* 0.5 (cadr s)) xi (- (cadddr s) hx) xo (- hx (cadddr s))
        yw (* 0.5 (caddr s)) r (float (nth 4 s)) g (- (ed:COD:tan (/ pi 8.0))))
  (mapcar '(lambda (q) (if rot (list (- (cadr q)) (car q) (caddr q)) q))
          (list (list (- hx) (- hy) 0.0) (list xi (- hy) 0.0) (list xi (- (+ yw r)) g) (list (+ xi r) (- yw) 0.0)
                (list (- xo r) (- yw) g) (list xo (- (+ yw r)) 0.0) (list xo (- hy) 0.0) (list hx (- hy) 0.0)
                (list hx hy 0.0) (list xo hy 0.0) (list xo (+ yw r) g) (list (- xo r) yw 0.0)
                (list (+ xi r) yw g) (list xi (+ yw r) 0.0) (list xi hy 0.0) (list (- hx) hy 0.0)))
)

;;; 설정 값 검사 → nil(맞음) / 안내 문자열
(defun ed:COD:chk (cfg / cr v)
  (setq cr (ed:COD:cr (ed:COD:pn cfg)))
  (cond
    ((null (ed:COD:val cfg "ang")) "각도는 숫자 (도, 0 = 기본)")
    ((ed:COD:steel-p cfg) (if (null (ed:COD:hs cfg)) "H형강 규격을 목록에서 선택하세요"))
    ((not (ed:COD:pos-p cfg "w")) "가로는 0보다 큰 숫자")
    ((not (ed:COD:pos-p cfg "h")) "세로는 0보다 큰 숫자")
    ((ed:COD:mid-p (ed:COD:pn cfg)) nil)
    ((not (and (setq v (ed:COD:val cfg "off")) (>= v 0))) "바깥면 거리는 0 이상 (중심선 ~ 기둥 바깥면)")
    ((and (/= (car cr) 1) (>= v (ed:COD:val cfg "w"))) "바깥면 거리는 가로보다 작아야 합니다")
    ((and (/= (cadr cr) 1) (>= v (ed:COD:val cfg "h"))) "바깥면 거리는 세로보다 작아야 합니다"))
)
;;; 설정 → 기둥 바깥 사각형 (x1 y1 x2 y2) 지역 좌표 / 안내 문자열 — 철골은 단면을 둘러싼 사각형 (각도 0 = 工 모양: 가로 B × 세로 H)
(defun ed:COD:rc (cfg / bad n s)
  (cond
    ((setq bad (ed:COD:chk cfg)) bad)
    ((ed:COD:steel-p cfg)
     (setq s (ed:COD:hs cfg))
     (list (* -0.5 (cadr s)) (* -0.5 (car s)) (* 0.5 (cadr s)) (* 0.5 (car s))))
    (T
     (setq n (ed:COD:pn cfg))
     (ed:COD:range n (ed:COD:val cfg "w") (ed:COD:val cfg "h") (if (ed:COD:mid-p n) 0.0 (ed:COD:val cfg "off")))))
)
;;; 사각형 → 네 꼭짓점 (왼쪽 아래부터 시계 반대 방향)
(defun ed:COD:corners (r)
  (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))
)
;;; 설정 → 기둥 점들 (x y 볼록) 지역 좌표, 시계 반대 방향 / 안내 문자열 — 콘크리트 사각형 4점, 철골 H형강 16점
(defun ed:COD:calc (cfg / r)
  (setq r (ed:COD:rc cfg))
  (cond
    ((= (type r) 'STR) r)
    ((ed:COD:steel-p cfg) (ed:COD:hshape (ed:COD:hs cfg) T))
    (T (mapcar '(lambda (q) (append q '(0.0))) (ed:COD:corners r))))
)
;;; 설정 한 줄
(defun ed:COD:info (cfg / n)
  (setq n (ed:COD:pn cfg))
  (if (ed:COD:steel-p cfg)
    (strcat "철골 기둥 " (ed:c1:cfg-get cfg "hs") " · " (ed:COD:aname cfg) " · 교차점 = 기둥 중심")
    (strcat "기둥 " (ed:COD:cs cfg "w") "×" (ed:COD:cs cfg "h") " · 유형 " (ed:COD:pname n)
            (if (ed:COD:mid-p n) "" (strcat " · 바깥면 거리 " (ed:COD:cs cfg "off")))
            ;; 각도 0 은 줄에 쓰지 않음
            (if (equal (ed:COD:rad cfg) 0.0 1e-12) "" (strcat " · " (ed:COD:aname cfg)))))
)
;;; 겹친 선을 자르는가 — 콘크리트이고 자르기 켬 (철골은 자르지 않음)
(defun ed:COD:trim-p (cfg) (and (not (ed:COD:steel-p cfg)) (ed:COD:yes-p cfg "trim")))
(defun ed:COD:brief (cfg / bad)
  (if (setq bad (ed:COD:chk cfg))
    (strcat "설정 확인 필요: " bad " — S 로 고치세요")
    (strcat (ed:COD:info cfg) " · 레이어 " (ed:COD:lname cfg) " · 교차점 스냅 " (if (ed:COD:yes-p cfg "snap") "켬" "끔")
            " · 겹친 선 자르기 " (cond ((ed:COD:steel-p cfg) "안 함 (철골)")
                                      ((not (ed:COD:yes-p cfg "trim")) "끔")
                                      ((= (ed:COD:cs cfg "nt") "") "켬")
                                      (T (strcat "켬 (" (ed:COD:cs cfg "nt") " 빼고)")))))
)

;;; ---------- 레이어 ----------
;;; 설정이 쓰는 레이어 이름 (도면에 없어도 이름 그대로, 빈 값 = 현재 레이어)
(defun ed:COD:lname (cfg / v) (setq v (ed:c1:cfg-get cfg "ly")) (if (and v (/= v "")) v (getvar "CLAYER")))
;;; 레이어 (빈 값 = 현재 레이어). 없으면 만듦 — COL 은 사무소 색 2번, 그 밖은 7번. 있으면 그대로
(defun ed:COD:lay (nm / d ly)
  (if (or (null nm) (= nm ""))
    (getvar "CLAYER")
    (progn
      (if (not (tblsearch "LAYER" nm))
        (progn
          (setq d (assoc (strcase nm) ed:COD:*std*)
                ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:COD:doc)) nm)))
          (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly (if d (cdr d) 7))))))
      (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))))
)
;;; 설정 레이어가 잠겼는가
(defun ed:COD:ly-lock-p (cfg / r)
  (setq r (tblsearch "LAYER" (ed:COD:lname cfg)))
  (and r (= 4 (logand 4 (cdr (assoc 70 r)))))
)
;;; 대화창 레이어 목록: 도면 레이어(외부참조 뺌) + COL + 설정 값, 이름 순
(defun ed:COD:dwg-lays (cfg / d out nm)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (foreach nm (append (mapcar 'car ed:COD:*std*) (list (ed:c1:cfg-get cfg "ly")))
    (if (and nm (/= nm "") (not (member (strcase nm) (mapcar 'strcase out)))) (setq out (cons nm out))))
  (acad_strlsort out)
)
;;; 목록에서 이름 자리 (대소문자 무시) / nil
(defun ed:COD:lpos (nm lst / i r)
  (setq i 0)
  (foreach x lst
    (if (and (null r) nm (= (strcase x) (strcase nm))) (setq r i))
    (setq i (1+ i)))
  r
)

;;; ---------- 대화창 ----------
(defun ed:COD:dcl ()
  (list "ed_cod : dialog {"
        "  label = \"기둥 그리기 (ED_COD)\";"
        "  : row {"
        "    : boxed_column {"
        "      label = \"유형 - 그림에서 클릭 (빨간 선 = 중심선)\";"
        "      : image_button { key = \"img\"; width = 42; height = 16; color = -15; fixed_width = true; fixed_height = true; }"
        "      : text { key = \"pname\"; width = 42; }"
        "    }"
        "    : column {"
        "      : boxed_radio_row {"
        "        key = \"kind\"; label = \"기둥 종류\";"
        "        : radio_button { key = \"kc\"; label = \"콘크리트\"; }"
        "        : radio_button { key = \"ks\"; label = \"철골 (H형강)\"; }"
        "      }"
        "      : edit_box { key = \"ang\"; label = \"각도 (도, UCS 가로에서 시계 반대)\"; edit_width = 8; }"
        "      : boxed_column {"
        "        label = \"콘크리트 기둥 크기\";"
        "        : edit_box { key = \"w\"; label = \"가로\"; edit_width = 8; }"
        "        : edit_box { key = \"h\"; label = \"세로\"; edit_width = 8; }"
        "        : edit_box { key = \"off\"; label = \"바깥면 거리 (중심선 ~ 기둥 바깥면)\"; edit_width = 8; }"
        "      }"
        "      : boxed_column {"
        "        label = \"철골 기둥 (H형강) - 교차점이 기둥 중심\";"
        "        : popup_list { key = \"hs\"; label = \"규격\"; edit_width = 20; }"
        "        : text { key = \"hinfo\"; width = 36; }"
        "      }"
        "      : boxed_column {"
        "        label = \"겹친 선 (벽체·마감선 등) - 콘크리트만\";"
        "        : toggle { key = \"trim\"; label = \"기둥 안쪽 자르기\"; }"
        "        : edit_box { key = \"nt\"; label = \"자르지 않는 레이어\"; edit_width = 12; }"
        "      }"
        "      : toggle { key = \"snap\"; label = \"교차점에만 스냅\"; }"
        "      : popup_list { key = \"ly\"; label = \"레이어\"; edit_width = 20; }"
        "    }"
        "  }"
        "  : text { key = \"msg\"; width = 76; }"
        "  : text { key = \"how\"; width = 76; }"
        "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
        "}")
)
(defun ed:COD:color (k) (cdr (assoc k ed:COD:*colors*)))
(defun ed:COD:fig (k) (cdr (assoc k ed:COD:*fig*)))
;;; 그림 사각형 테두리
(defun ed:COD:img-box (x1 y1 x2 y2 c)
  (vector_image x1 y1 x2 y1 c)
  (vector_image x2 y1 x2 y2 c)
  (vector_image x2 y2 x1 y2 c)
  (vector_image x1 y2 x1 y1 c)
)
;;; 유형 그림 9칸 (sel = 선택한 번호). 크기·바깥면 거리는 맞는 값이면 그 비율, 아니면 기본값 비율
(defun ed:COD:img-draw (cfg sel / dc bw bh off iw ih cw ch m s hl n cr cx cy r x1 y1 x2 y2)
  (setq dc (if (and (ed:COD:pos-p cfg "w") (ed:COD:pos-p cfg "h")) cfg ed:COD:*def*)
        bw (ed:COD:val dc "w") bh (ed:COD:val dc "h") off (ed:COD:val cfg "off"))
  (if (not (and off (>= off 0) (< off bw) (< off bh))) (setq off (* 0.25 (min bw bh))))
  (setq iw (dimx_tile "img") ih (dimy_tile "img")
        cw (/ iw 3.0) ch (/ ih 3.0) m (min cw ch)
        s (/ (* m (ed:COD:fig 'COL)) (max bw bh)) hl (* m (ed:COD:fig 'CEN)))
  (start_image "img")
  (fill_image 0 0 iw ih -15)
  ;; 칸 나눔
  (foreach k '(1 2)
    (vector_image (fix (* k cw)) 0 (fix (* k cw)) (1- ih) (ed:COD:color 'GRID))
    (vector_image 0 (fix (* k ch)) (1- iw) (fix (* k ch)) (ed:COD:color 'GRID)))
  (setq n 1)
  (while (<= n 9)
    ;; 그림 좌표는 y 가 아래로
    (setq cr (ed:COD:cr n) cx (* cw (+ (car cr) 0.5)) cy (* ch (+ (cadr cr) 0.5))
          r (ed:COD:range n bw bh off)
          x1 (fix (+ cx (* s (car r)))) x2 (fix (+ cx (* s (caddr r))))
          y1 (fix (- cy (* s (cadddr r)))) y2 (fix (- cy (* s (cadr r)))))
    (if (= n sel)
      (progn
        (fill_image x1 y1 (1+ (- x2 x1)) (1+ (- y2 y1)) (ed:COD:color 'SEL))
        (ed:COD:img-box (+ (fix (* cw (car cr))) 2) (+ (fix (* ch (cadr cr))) 2)
                        (- (fix (* cw (1+ (car cr)))) 3) (- (fix (* ch (1+ (cadr cr)))) 3) (ed:COD:color 'FRAME))))
    (ed:COD:img-box x1 y1 x2 y2 (ed:COD:color 'COL))
    (vector_image (fix (- cx hl)) (fix cy) (fix (+ cx hl)) (fix cy) (ed:COD:color 'CEN))
    (vector_image (fix cx) (fix (- cy hl)) (fix cx) (fix (+ cy hl)) (ed:COD:color 'CEN))
    (setq n (1+ n)))
  (end_image)
  nil
)
;;; 철골 그림: 그림 가운데에 H형강 단면(필렛은 곧은 선으로, 각도만큼 돌림)과 중심선. 규격·각도가 잘못되면 중심선만
(defun ed:COD:img-steel (cfg / iw ih cx cy hl r s pts k a q c sn)
  (setq iw (dimx_tile "img") ih (dimy_tile "img") cx (* 0.5 iw) cy (* 0.5 ih) hl (* 0.45 (min iw ih))
        r (ed:COD:rc cfg))
  (start_image "img")
  (fill_image 0 0 iw ih -15)
  (vector_image (fix (- cx hl)) (fix cy) (fix (+ cx hl)) (fix cy) (ed:COD:color 'CEN))
  (vector_image (fix cx) (fix (- cy hl)) (fix cx) (fix (+ cy hl)) (ed:COD:color 'CEN))
  (if (/= (type r) 'STR)
    (progn
      (setq c (cos (ed:COD:rad cfg)) sn (sin (ed:COD:rad cfg))
            pts (mapcar '(lambda (p) (list (- (* c (car p)) (* sn (cadr p))) (+ (* sn (car p)) (* c (cadr p))))) (ed:COD:calc cfg))
            s (/ (* 0.35 (min iw ih)) (apply 'max (mapcar '(lambda (p) (max (abs (car p)) (abs (cadr p)))) pts)))
            k 0)
      (while (< k (length pts))
        (setq a (nth k pts) q (nth (rem (1+ k) (length pts)) pts) k (1+ k))
        (vector_image (fix (+ cx (* s (car a)))) (fix (- cy (* s (cadr a))))
                      (fix (+ cx (* s (car q)))) (fix (- cy (* s (cadr q)))) (ed:COD:color 'SEL)))))
  (end_image)
  nil
)
;;; 그림에서 클릭한 칸 → 유형 번호 문자열
(defun ed:COD:img-pick (x y / c r)
  (setq c (min 2 (max 0 (fix (/ x (/ (dimx_tile "img") 3.0)))))
        r (min 2 (max 0 (fix (/ y (/ (dimy_tile "img") 3.0))))))
  (itoa (+ (* r 3) c 1))
)
;;; 대화창 칸 → 설정 (유형은 그림 클릭으로 따로 넣음)
(defun ed:COD:d-read (cfg / i)
  (foreach k ed:COD:*num* (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "snap" (if (= (get_tile "snap") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "trim" (if (= (get_tile "trim") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "nt" (vl-string-trim " " (get_tile "nt")))
        i (atoi (get_tile "ly"))
        cfg (ed:c1:cfg-set cfg "ly" (if (> i 0) (ed:COD:at ed:COD:*dl* (1- i)) ""))
        cfg (ed:c1:cfg-set cfg "kind" (if (= (get_tile "kind") "ks") "S" "C"))
        i (ed:COD:at (ed:COD:hnames) (atoi (get_tile "hs"))))
  (if i (setq cfg (ed:c1:cfg-set cfg "hs" i)))
  (if (null (ed:c1:cfg-get cfg "ly")) (setq cfg (ed:c1:cfg-set cfg "ly" "")))
  cfg
)
;;; 그림·유형 이름·종류에 맞지 않는 칸 흐리게·안내 → nil(맞음) / 안내 문자열
(defun ed:COD:d-show (cfg / bad n st s)
  (setq n (ed:COD:pn cfg) bad (ed:COD:chk cfg) st (ed:COD:steel-p cfg))
  (if st (ed:COD:img-steel cfg) (ed:COD:img-draw cfg n))
  (set_tile "pname" (cond (st (strcat "철골 — 교차점이 기둥 중심 · " (ed:COD:aname cfg)))
                          (T (strcat "유형 " (ed:COD:pname n)
                                     (if (ed:COD:mid-p n) " — 중심선이 기둥 가운데" " — 바깥면이 중심선 밖으로")
                                     ;; 콘크리트 그림은 각도 0 으로 그림
                                     (if (equal (ed:COD:rad cfg) 0.0 1e-12) "" " (그림은 각도 0)")))))
  (foreach k '("w" "h") (mode_tile k (if st 1 0)))
  (mode_tile "off" (if (or st (ed:COD:mid-p n)) 1 0))
  (mode_tile "hs" (if st 0 1))
  (set_tile "hinfo" (if (setq s (ed:COD:hs cfg)) (ed:COD:hdesc s) ""))
  (mode_tile "trim" (if st 1 0))
  (mode_tile "nt" (if (ed:COD:trim-p cfg) 0 1))
  (set_tile "msg" (if bad (strcat "확인 필요: " bad) (ed:COD:info cfg)))
  bad
)
;;; 창을 처음 그림 (new_dialog 뒤)
(defun ed:COD:d-init (cfg / i)
  (foreach k ed:COD:*num* (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "snap" (ed:c1:cfg-get cfg "snap"))
  (set_tile "trim" (ed:c1:cfg-get cfg "trim"))
  (set_tile "nt" (ed:c1:cfg-get cfg "nt"))
  (start_list "ly")
  (add_list "(현재 레이어)")
  (mapcar 'add_list ed:COD:*dl*)
  (end_list)
  (setq i (ed:COD:lpos (ed:c1:cfg-get cfg "ly") ed:COD:*dl*))
  (set_tile "ly" (itoa (if i (1+ i) 0)))
  (set_tile "kind" (if (ed:COD:steel-p cfg) "ks" "kc"))
  (start_list "hs")
  (mapcar 'add_list (ed:COD:hnames))
  (end_list)
  (setq i (ed:COD:lpos (ed:c1:cfg-get cfg "hs") (ed:COD:hnames)))
  (set_tile "hs" (itoa (if i i 0)))
  (set_tile "how" ed:COD:*how*)
  (ed:COD:d-show cfg)
)
;;; 대화창 → 새 설정 / nil(취소)
(defun ed:COD:dialog (cfg / id st)
  (setq st 0 id -1 ed:COD:*dl* (ed:COD:dwg-lays cfg) ed:COD:*tmp* (ed:c1:dcl-write (ed:COD:dcl)))
  (cond
    ((null ed:COD:*tmp*) (ed:c1:say "[ED_COD] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:COD:*tmp*)) 0) (not (new_dialog "ed_cod" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED_COD] 대화창을 열 수 없습니다."))
    (T
     (ed:COD:d-init cfg)
     (foreach k (append ed:COD:*num* '("snap" "ly" "trim" "nt" "kind" "hs"))
       (action_tile k "(setq cfg (ed:COD:d-read cfg)) (ed:COD:d-show cfg)"))
     ;; 철골일 때 그림 클릭은 유형을 바꾸지 않음
     (action_tile "img" "(setq cfg (ed:COD:d-read cfg)) (if (not (ed:COD:steel-p cfg)) (setq cfg (ed:c1:cfg-set cfg \"pos\" (ed:COD:img-pick $x $y)))) (ed:COD:d-show cfg)")
     (action_tile "accept" "(setq cfg (ed:COD:d-read cfg)) (if (null (ed:COD:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:COD:*tmp* (ed:c1:dcl-delete ed:COD:*tmp*))
  (if (= st 1) cfg)
)
;;; 대화창 → 확인이면 저장하고 새 설정, 취소면 nil
(defun ed:COD:ask (cfg / r)
  (if (setq r (ed:COD:dialog cfg)) (progn (ed:c1:cfg-save "ED_COD" r) r))
)
;;; 명령창에서 유형 번호 → 새 설정 (Enter = 그대로, 바꾸면 기억)
(defun ed:COD:ask-pos (cfg / n)
  (initget 6)
  (setq n (getint (strcat "\n[ED_COD] 유형 번호 1~9 (1 왼쪽 위 · 2 위 가운데 · 3 오른쪽 위 / 4 왼쪽 · 5 가운데 · 6 오른쪽 / 7 왼쪽 아래 · 8 아래 가운데 · 9 오른쪽 아래) <"
                          (ed:c1:cfg-get cfg "pos") ">: ")))
  (cond
    ((null n) cfg)
    ((> n 9) (ed:c1:say "[ED_COD] 1~9 사이 번호를 넣으세요.") cfg)
    (T (setq cfg (ed:c1:cfg-set cfg "pos" (itoa n)))
       (ed:c1:cfg-save "ED_COD" cfg)
       cfg))
)

;;; 명령창에서 각도 → 새 설정 (Enter = 그대로, 바꾸면 기억)
(defun ed:COD:ask-ang (cfg / v)
  (setq v (getreal (strcat "
[ED_COD] 각도 (도, UCS 가로에서 시계 반대"
                           (if (ed:COD:steel-p cfg) " · 철골 0 = 플랜지 위아래, 90 = 플랜지 좌우" "")
                           ") <" (ed:COD:cs cfg "ang") ">: ")))
  (if v
    (progn (setq cfg (ed:c1:cfg-set cfg "ang" (ed:COD:num v)))
           (ed:c1:cfg-save "ED_COD" cfg)))
  cfg
)

;;; ---------- 그리기 ----------
;;; 교차점 p (UCS)·각도 a (라디안, UCS 가로에서 시계 반대) → 틀 (원점 x방향 y방향) WCS
(defun ed:COD:frame (p a)
  (list (trans (list (car p) (cadr p) (if (caddr p) (caddr p) 0.0)) 1 0)
        (trans (list (cos a) (sin a) 0.0) 1 0 T)
        (trans (list (- (sin a)) (cos a) 0.0) 1 0 T))
)
;;; 지역 (x, y) → 도면 좌표
(defun ed:COD:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
;;; 교차점 p (UCS) 에 기둥 그림 → 폴리선 / 안내 문자열 / nil(만들지 못함) — 대화창·점 묻기 없음
(defun ed:COD:make (cfg p / c fr lay)
  (setq c (ed:COD:calc cfg))
  (if (= (type c) 'STR)
    c
    (progn
      (setq fr (ed:COD:frame p (ed:COD:rad cfg)) lay (ed:COD:lay (ed:c1:cfg-get cfg "ly")))
      (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                              (cons 90 (length c)) '(70 . 1) '(43 . 0.0) (cons 38 (float (caddr (car fr)))))
                        (apply 'append
                               (mapcar '(lambda (q / pt) (setq pt (ed:COD:lp fr (car q) (cadr q)))
                                          (list (list 10 (car pt) (cadr pt)) (cons 42 (caddr q))))
                                       c))))))
)

;;; ---------- 겹친 선 자르기 ----------
;;; 조각 = 지역 좌표의 선 ("L" 시작점 끝점) 또는 호 ("A" 중심 반지름 시작각 회전각) — 회전각 + 시계 반대, − 시계
;;; 매개 u = 0(시작) ~ 1(끝). 기둥 범위 rc = (x1 y1 x2 y2) 지역 좌표
;;; 도면 점 → 지역 (x, y)
(defun ed:COD:loc (fr p / d)
  (setq d (list (- (car p) (car (car fr))) (- (cadr p) (cadr (car fr)))))
  (list (+ (* (car d) (car (cadr fr))) (* (cadr d) (cadr (cadr fr))))
        (+ (* (car d) (car (caddr fr))) (* (cadr d) (cadr (caddr fr)))))
)
;;; 지역 (x, y) → 도면 (x, y)
(defun ed:COD:wxy (fr q / w) (setq w (ed:COD:lp fr (car q) (cadr q))) (list (car w) (cadr w)))
(defun ed:COD:tan (a) (/ (sin a) (cos a)))
;;; 조각의 u 자리 점
(defun ed:COD:pt-u (pc u / p q)
  (if (= (car pc) "L")
    (progn
      (setq p (cadr pc) q (caddr pc))
      (list (+ (car p) (* u (- (car q) (car p)))) (+ (cadr p) (* u (- (cadr q) (cadr p))))))
    (polar (cadr pc) (+ (cadddr pc) (* u (nth 4 pc))) (caddr pc)))
)
;;; 호(시작각 a, 회전각 s)에서 각 f 의 매개 u (0 ~ 1 밖이면 호 밖)
(defun ed:COD:arc-u (a s f / d)
  (setq d (rem (if (> s 0) (- f a) (- a f)) (* 2.0 pi)))
  (if (< d 0) (setq d (+ d (* 2.0 pi))))
  (/ d (abs s))
)
;;; 조각이 직선 (ax 0 → x = k, ax 1 → y = k) 과 만나는 매개들
(defun ed:COD:hits (pc ax k / p q d c r v w out)
  (if (= (car pc) "L")
    (progn
      (setq p (cadr pc) q (caddr pc) d (- (nth ax q) (nth ax p)))
      (if (> (abs d) 1e-12) (list (/ (- k (nth ax p)) d))))
    (progn
      (setq c (cadr pc) r (caddr pc) v (/ (- k (nth ax c)) r))
      (if (<= (abs v) 1.0)
        (progn
          (setq w (sqrt (max 0.0 (- 1.0 (* v v)))))
          ;; x = k : cos f = v → f = ±atan(w, v) / y = k : sin f = v → f = atan(v, w), π − atan(v, w)
          (foreach f (if (= ax 0) (list (atan w v) (- (atan w v))) (list (atan v w) (- pi (atan v w))))
            (setq out (cons (ed:COD:arc-u (cadddr pc) (nth 4 pc) f) out)))))
      out))
)
;;; 점이 기둥 안쪽 또는 변 위인가 (변에서 여유 *eps* 안쪽까지 변 위로 봄)
(defun ed:COD:in-p (p rc / e)
  (setq e ed:COD:*eps*)
  (and (>= (car p) (- (car rc) e)) (<= (car p) (+ (caddr rc) e))
       (>= (cadr p) (- (cadr rc) e)) (<= (cadr p) (+ (cadddr rc) e)))
)
;;; 조각 → (잘림 남길구간목록), 구간 = (u1 u2)
;;;   기둥 변 네 직선과 만나는 곳에서 나누면 각 토막은 안쪽·변 위·바깥쪽 중 하나 — 가운데 점이 안쪽이거나 변 위인 토막을 뺌
;;;   (변 위 토막 = 기둥 변과 겹쳐 놓인 부분. 기둥 밖에서 변에 닿기만 하는 선은 가운데 점이 밖이라 그대로)
(defun ed:COD:clip (pc rc / us ua ub out cut)
  (foreach h (append (ed:COD:hits pc 0 (car rc)) (ed:COD:hits pc 0 (caddr rc))
                     (ed:COD:hits pc 1 (cadr rc)) (ed:COD:hits pc 1 (cadddr rc)))
    (if (and (> h 1e-9) (< h (- 1.0 1e-9))) (setq us (cons h us))))
  (setq us (append '(0.0) (vl-sort us '<) '(1.0)))
  (while (cdr us)
    (setq ua (car us) ub (cadr us) us (cdr us))
    (cond
      ((<= (- ub ua) 1e-12))
      ((ed:COD:in-p (ed:COD:pt-u pc (* 0.5 (+ ua ub))) rc) (setq cut T))
      ((and out (equal (cadr (car out)) ua 1e-12)) (setq out (cons (list (car (car out)) ub) (cdr out))))
      (T (setq out (cons (list ua ub) out)))))
  (list cut (reverse out))
)
;;; 조각의 u1 ~ u2 부분
(defun ed:COD:sub (pc ua ub)
  (if (= (car pc) "L")
    (list "L" (ed:COD:pt-u pc ua) (ed:COD:pt-u pc ub))
    (list "A" (cadr pc) (caddr pc) (+ (cadddr pc) (* ua (nth 4 pc))) (* (- ub ua) (nth 4 pc))))
)
;;; 폴리선 한 구간 p → q (볼록 정도 b) → 조각. 회전각 = 4·atan(b), 중심은 시계 반대면 현의 왼쪽
(defun ed:COD:seg (p q b / sw r c)
  (if (or (< (abs b) 1e-12) (equal p q 1e-12))
    (list "L" p q)
    (progn
      (setq sw (* 4.0 (atan b)) r (/ (distance p q) (* 2.0 (sin (abs (* 0.5 sw)))))
            c (polar p (+ (angle p q) (- (if (> sw 0) (* 0.5 pi) (* -0.5 pi)) (* 0.5 sw))) r))
      (list "A" c r (angle c p) sw)))
)
;;; 원래 객체 특성 (codes 중 있는 것) — 레이어 8·선종류 6·색 62·선가중치 370·선종류 축척 48·트루컬러 420·투명도 440·두께 39
(defun ed:COD:props (ed codes) (vl-remove-if-not '(lambda (x) (member (car x) codes)) ed))
(setq ed:COD:*props* '(8 6 62 370 48 420 440 39))
(defun ed:COD:plan-p (ed / x) (setq x (cdr (assoc 210 ed))) (or (null x) (equal x '(0.0 0.0 1.0) 1e-9)))
;;; 폴리선 남길 줄 ((구간번호 u1 u2 조각) …) → 열린 폴리선 데이터 (원래 특성·고른 폭·높이)
(defun ed:COD:pl-data (ed fr rn / sp vl)
  (foreach s rn
    (setq sp (ed:COD:sub (nth 3 s) (cadr s) (caddr s))
          vl (append vl (list (cons 10 (ed:COD:wxy fr (ed:COD:pt-u sp 0.0)))
                              (cons 42 (if (= (car sp) "A") (ed:COD:tan (* 0.25 (nth 4 sp))) 0.0))))))
  (setq sp (ed:COD:sub (nth 3 (last rn)) (cadr (last rn)) (caddr (last rn)))
        vl (append vl (list (cons 10 (ed:COD:wxy fr (ed:COD:pt-u sp 1.0))) '(42 . 0.0))))
  (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity")) (ed:COD:props ed '(8 6 62 370 48 420 440))
          (list '(100 . "AcDbPolyline") (cons 90 (/ (length vl) 2)) (cons 70 (logand 128 (cdr (assoc 70 ed)))))
          (vl-remove nil (list (assoc 43 ed) (assoc 38 ed) (assoc 39 ed) (assoc 210 ed)))
          vl)
)
;;; 객체 하나 → nil(겹치지 않음) / BAD(자르지 못함) / (CUT 새로 만들 객체 데이터 …) — 데이터가 없으면 다 안쪽(지움)
(defun ed:COD:cut1 (e fr th rc / ed ty p q z0 z1 pc r a0 sw vs bs fl n i spans cut runs run prev)
  (setq ed (entget e) ty (cdr (assoc 0 ed)))
  (cond
    ((= ty "LINE")
     (setq p (cdr (assoc 10 ed)) q (cdr (assoc 11 ed)) z0 (caddr p) z1 (caddr q)
           pc (list "L" (ed:COD:loc fr p) (ed:COD:loc fr q)) r (ed:COD:clip pc rc))
     (if (car r)
       (cons 'CUT
             (mapcar '(lambda (s)
                        (append (list '(0 . "LINE")) (ed:COD:props ed ed:COD:*props*)
                                (list (cons 10 (append (ed:COD:wxy fr (ed:COD:pt-u pc (car s))) (list (+ z0 (* (car s) (- z1 z0))))))
                                      (cons 11 (append (ed:COD:wxy fr (ed:COD:pt-u pc (cadr s))) (list (+ z0 (* (cadr s) (- z1 z0)))))))))
                     (cadr r)))))
    ((not (ed:COD:plan-p ed)) 'BAD)
    ((= ty "ARC")
     (setq a0 (cdr (assoc 50 ed)) sw (- (cdr (assoc 51 ed)) a0))
     (if (<= sw 0) (setq sw (+ sw (* 2.0 pi))))
     (setq pc (list "A" (ed:COD:loc fr (cdr (assoc 10 ed))) (cdr (assoc 40 ed)) (- a0 th) sw) r (ed:COD:clip pc rc))
     (if (car r)
       (cons 'CUT
             (mapcar '(lambda (s / sp)
                        (setq sp (ed:COD:sub pc (car s) (cadr s)))
                        (append (list '(0 . "ARC")) (ed:COD:props ed ed:COD:*props*)
                                (list (assoc 10 ed) (assoc 40 ed)
                                      (cons 50 (+ (cadddr sp) th)) (cons 51 (+ (cadddr sp) (nth 4 sp) th)))))
                     (cadr r)))))
    ;; 폴리선: 점마다 폭이 다르면 자르지 못함
    ((vl-some '(lambda (x) (and (member (car x) '(40 41)) (/= (cdr x) 0.0))) ed) 'BAD)
    (T
     (setq vs (mapcar '(lambda (x) (ed:COD:loc fr (cdr x))) (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed))
           bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed))
           fl (cdr (assoc 70 ed)) n (length vs) i 0)
     ;; 구간마다 남길 부분 (구간번호 u1 u2 조각)
     (while (< i (if (= 1 (logand 1 fl)) n (1- n)))
       (setq pc (ed:COD:seg (nth i vs) (nth (rem (1+ i) n) vs) (if (nth i bs) (float (nth i bs)) 0.0))
             r (ed:COD:clip pc rc))
       (if (car r) (setq cut T))
       (foreach s (cadr r) (setq spans (cons (list i (car s) (cadr s) pc) spans)))
       (setq i (1+ i)))
     (if cut
       (progn
         ;; 이어진 부분끼리 한 줄로 (앞 구간 끝 u = 1 → 다음 구간 시작 u = 0)
         (foreach s (reverse spans)
           (if (and run (= (car s) (1+ (car prev))) (< (cadr s) 1e-9) (> (caddr prev) (- 1.0 1e-9)))
             (setq run (append run (list s)))
             (progn (if run (setq runs (cons run runs))) (setq run (list s))))
           (setq prev s))
         (if run (setq runs (cons run runs)))
         (setq runs (reverse runs))
         ;; 닫힌 폴리선: 마지막 줄이 끝점까지, 첫 줄이 시작점부터면 이어 붙임
         (if (and (= 1 (logand 1 fl)) (cdr runs)
                  (= (car (car (car runs))) 0) (< (cadr (car (car runs))) 1e-9)
                  (= (car (last (last runs))) (1- n)) (> (caddr (last (last runs))) (- 1.0 1e-9)))
           (setq runs (cons (append (last runs) (car runs)) (cdr (reverse (cdr (reverse runs)))))))
         (cons 'CUT (mapcar '(lambda (rn) (ed:COD:pl-data ed fr rn)) runs))))))
)
;;; 기둥 col (교차점 p, UCS) 과 겹친 선 자르기 → (새객체목록 자른원래목록 잠김수 못함수)
;;;   기둥 범위를 다각형 걸치기 선택(화면에 보여야 함). 자르지 않는 레이어·기둥 자신은 뺌
;;;   남길 부분을 먼저 모두 만들고, 다 만들어졌을 때만 원래 객체를 지움
;;;   철골 기둥은 부르지 않음 (ed:COD:trim-p, 0.1.1)
(defun ed:COD:trim (cfg p col / rc fr th ss i e r news olds nl nb pat mk)
  (setq rc (ed:COD:rc cfg)
        fr (ed:COD:frame p (ed:COD:rad cfg)) th (angle '(0.0 0.0) (cadr fr)) nl 0 nb 0 i 0
        pat (strcase (ed:COD:cs cfg "nt"))
        ;; 기둥 네 꼭짓점(UCS) 다각형 걸치기 — UCS·각도를 돌려도 기둥 모양 그대로 찾음
        ss (ssget "_CP" (mapcar '(lambda (q / w) (setq w (trans (ed:COD:lp fr (car q) (cadr q)) 0 1)) (list (car w) (cadr w)))
                                (ed:COD:corners rc))
                  (list (cons 0 ed:COD:*cut-types*))))
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i))
    (cond
      ((eq e col))
      ((and (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) pat)))
      ((null (setq r (ed:COD:cut1 e fr th rc))))
      ((ed:c1:locked-p e) (setq nl (1+ nl)))
      ((= r 'BAD) (setq nb (1+ nb)))
      (T
       (setq mk (mapcar 'entmakex (cdr r)))
       (if (member nil mk)
         (progn (foreach x mk (if x (entdel x))) (setq nb (1+ nb)))
         (progn (entdel e) (setq news (append news mk) olds (cons e olds)))))))
  (list news olds nl nb)
)
;;; 기둥 그리기 + (콘크리트이고 켬이면) 겹친 선 자르기 — 철골은 자르지 않음 → (기둥 새객체목록 자른원래목록 잠김수 못함수) / 안내 문자열 / nil(만들지 못함)
(defun ed:COD:draw (cfg p / col)
  (setq col (ed:COD:make cfg p))
  (cond
    ((/= (type col) 'ENAME) col)
    ((ed:COD:trim-p cfg) (cons col (ed:COD:trim cfg p col)))
    (T (list col nil nil 0 0)))
)
;;; 그린 기둥 하나 되돌리기: 기둥·새로 만든 조각을 지우고 자른 원래 객체를 되살림 (entdel 은 지운 객체를 되살림)
(defun ed:COD:undo1 (d)
  (foreach x (cons (car d) (cadr d)) (if (entget x) (entdel x)))
  (foreach x (caddr d) (if (not (entget x)) (entdel x)))
)
;;; 자르기 결과 안내
(defun ed:COD:cut-msg (d)
  (strcat (if (caddr d) (strcat " — 겹친 선 " (itoa (length (caddr d))) "개 자름") "")
          (if (> (cadddr d) 0) (strcat " / 잠긴 레이어라 그대로 " (itoa (cadddr d)) "개") "")
          (if (> (nth 4 d) 0) (strcat " / 자르지 못해 그대로 " (itoa (nth 4 d)) "개 (점마다 폭이 다른 폴리선 등)") ""))
)

;;; ---------- ED_COD 명령 ----------
;;; 교차점을 받아 기둥 그리기를 반복 (T = 유형 번호, U = 방금 그린 기둥 지우기, S = 대화창, Enter = 끝)
;;;   → (그린 수 건너뜀(잠긴 레이어) 실패). 객체 스냅은 점을 받는 동안만 바꾸고 바로 되돌림
(defun ed:COD:loop (cfg / run sh p res n k f done os)
  (setq run T sh T n 0 k 0 f 0 os (getvar "OSMODE"))
  (while run
    (if sh (ed:c1:say (strcat "[ED_COD] " (ed:COD:brief cfg))))
    (setq sh nil)
    (setvar "OSMODE" (if (ed:COD:yes-p cfg "snap") ed:COD:*osnap* os))
    ;; 철골은 유형이 없어 T 를 받지 않음
    (initget (strcat (if (ed:COD:steel-p cfg) "" "T ") "A " (if done "U " "") "S"))
    (setq p (getpoint (strcat "\n[ED_COD] 중심선 교차점 ("
                              (if (ed:COD:steel-p cfg) (strcat "철골 " (ed:c1:cfg-get cfg "hs")) (strcat "유형 " (ed:COD:pname (ed:COD:pn cfg))))
                              " · " (ed:COD:cs cfg "ang") "°"
                              ") [" (if (ed:COD:steel-p cfg) "" "유형(T)/") "각도(A)/" (if done "되돌리기(U)/" "") "설정(S)] <끝>: ")))
    (setvar "OSMODE" os)
    (cond
      ((null p) (setq run nil))
      ((= p "T") (setq cfg (ed:COD:ask-pos cfg) sh T))
      ((= p "A") (setq cfg (ed:COD:ask-ang cfg) sh T))
      ((= p "S") (if (setq res (ed:COD:ask cfg)) (setq cfg res)) (setq sh T))
      ((= p "U")
       (ed:COD:undo1 (car done))
       (setq done (cdr done) n (1- n))
       (ed:c1:say (strcat "[ED_COD] 방금 그린 기둥을 지우고 자른 선을 되살렸습니다 (남은 기둥 " (itoa n) "개).")))
      ((setq res (ed:COD:chk cfg))
       (ed:c1:say (strcat "[ED_COD] 그리지 않았습니다: " res " — S 로 고치세요")))
      ((ed:COD:ly-lock-p cfg)
       (setq k (1+ k))
       (ed:c1:say (strcat "[ED_COD] 레이어 " (ed:COD:lname cfg) " 이(가) 잠겨 있어 그리지 않습니다.")))
      (T
       (setq res (ed:COD:draw cfg p))
       (cond
         ((= (type res) 'LIST)
          (setq n (1+ n) done (cons res done))
          (ed:c1:say (strcat "[ED_COD] 기둥 " (itoa n) "개째 그림" (ed:COD:cut-msg res))))
         ((= (type res) 'STR) (ed:c1:say (strcat "[ED_COD] 그리지 않았습니다: " res)))
         (T (setq f (1+ f)) (ed:c1:say "[ED_COD] 기둥을 만들지 못했습니다."))))))
  (setvar "OSMODE" os)
  (list n k f)
)

(defun c:ED_COD (/ *error* st cfg r)
  (defun *error* (msg)
    (setq ed:COD:*tmp* (ed:c1:dcl-delete ed:COD:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_COD] 오류: " msg)))
    (princ))
  (if (not (ed:COD:ucs-ok))
    (ed:c1:say "[ED_COD] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
      (setvar "CMDECHO" 0)
      (setq cfg (ed:COD:fix (ed:c1:cfg-load "ED_COD" ed:COD:*def*) (ed:COD:rules)))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:COD:script-p)) (setq cfg (ed:COD:ask cfg)))
      (if cfg (setq r (ed:COD:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_COD" (car r) (cadr r) (caddr r)))))
  (princ)
)

(prompt "\n[ED] 기둥 그리기 로드 완료 — 명령: ED_COD")
(princ)
