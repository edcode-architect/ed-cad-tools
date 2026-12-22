;;;@ID        ED_LU
;;;@이름      레이어 잠금 해제
;;;@분류      Layer
;;;@명령      ED_LU
;;;@유형      A
;;;@버전      0.4.6
;;;@기준버전  0.4.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-12-09 '구현 완료 부분은 실행한 것으로 한다' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.4.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.4.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.4.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.4.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.4.2 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.4.1 사용법 주석만 바꿈 - '선택 줄에서 바로 키워드 입력' → '빈 상태 Enter 메뉴에서' (동작 같음, 관리자 2026-12-07) / 0.4.0 개별 선택도 CAD 기본 선택으로 - 선택 상자가 보이고, 빈 곳에서 끌면 윈도우(왼쪽→오른쪽)·크로싱(오른쪽→왼쪽), 창으로 선택하면 블록 내부 처리 설정을 따름, 설정·이름 조건 등 키워드는 빈 Enter 메뉴에서 (다중 선택과 같음) (관리자 2026-12-07) / 0.3.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.5 모든 레이어(A) 옵션 추가 - 선택 줄·메뉴에서 A = 도면의 잠긴 레이어(외부참조 레이어 포함)를 모두 풂, 이름 조건을 따르고 U로 되돌림, 레이어가 많으면 안내에 10개까지만 적음 (관리자 2026-11-10) / 0.3.4 안내 문구만 바꿈 - 선택 안내·설명 다시 씀, 변경 기록의 다른 도구 이름 빼기 (동작 같음, 관리자 2026-11-09) / 0.3.3 주석만 바꿈 - ED_LX → ED_LFF (기능 ID 변경, 동작 같음, 관리자 2026-11-08) / 0.3.2 주석만 바꿈 - 공통부 안내의 GLI → LIS (기능 ID 변경, 동작 같음, 관리자 2026-11-07) / 0.3.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.3.0 기능 ID 변경 ED_LUL → ED_LU (다른 도구 명령 이름과 겹치지 않게, 동작 동일)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체가 놓인 레이어의 잠금을 풉니다. (레이어 선택 부분은 ED_LFF와 같은 코드)
;;; 사용법 : ED_LU → 객체 선택 → 계속 선택 반복
;;;   ※ 잠긴 레이어의 객체도 선택할 수 있습니다.
;;;   개별 선택  : 블록·외부참조 안의 객체를 하나씩 골라 그 객체의 레이어를 처리합니다.
;;;                빈 상태 Enter 메뉴에서 [모든 레이어(A)/설정(S)/이름 조건(N)/되돌리기(U)/종료(X)] 입력.
;;;                블록 안 객체가 0 레이어이면 그 객체를 감싼 블록의 레이어를 처리합니다.
;;;                찍은 객체는 점선으로 표시됩니다 (블록 안 객체는 도면에 놓인 블록 전체가 표시됨).
;;;                선택 상자로 찍거나 빈 곳에서 끌어 창으로 선택합니다 (CAD 기본 선택과 같음).
;;;                왼쪽→오른쪽 = 윈도우(다 들어온 객체만), 오른쪽→왼쪽 = 크로싱(걸친 객체도).
;;;                창으로 선택하면 "블록 내부 처리" 설정을 따릅니다.
;;;   다중 선택  : 여러 객체를 한 번에 선택 (윈도우·크로싱·여러 번 클릭 후 Enter).
;;;                "블록 내부 처리"를 켜면 블록·외부참조 안의 레이어도 함께 처리합니다.
;;;                빈 상태에서 Enter → 메뉴.
;;;   모든 레이어: A = 도면의 잠긴 레이어(외부참조 레이어 포함)를 모두 풉니다.
;;;                이름 조건이 있으면 그 조건에 맞는 레이어만 풉니다. U로 되돌립니다.
;;;   이름 조건  : 입력한 글자가 이름에 들어 있는 레이어만 처리합니다. (이번 실행에만 적용)
;;; 기억   : 선택 방식·블록 내부 처리 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: 실행 중 U = 방금 푼 레이어 다시 잠그기. 끝난 뒤 U 한 번 = 이번 실행 전체 되돌리기.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LU: 로 시작합니다. (다른 파일과 충돌 방지)
;;;  3. 모든 변수는 함수의 / 뒤에 지역 변수로 적습니다.
;;;  4. 머리말의 @버전을 올리고, @기준버전·@수정자·@변경을 적습니다.
;;;  5. 고정값(거리, 높이 등)은 기능 구역 맨 위 기본 설정에 모읍니다.
;;;  6. 파일은 UTF-8(BOM 없음)로 저장합니다.
;;;  7. AI에게는 이 파일과 AI_개발지침.md를 함께 주고
;;;     "AI_개발지침.md에 따라 고쳐줘"라고 요청하세요.
;;;  8. [레이어 선택 공통부]는 ED_LFF와 같은 코드입니다. 고칠 때는 ED_LFF·LIS·LF·
;;;     LK·LU을 함께 고쳐야 동작이 같아집니다.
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
;;; [기능 구역] ED_LU — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   mode   : single = 개별 선택 / window = 다중 선택
;;;   nested : 1 = 다중 선택 때 블록·외부참조 내부 레이어도 처리 / 0 = 블록 자체 레이어만
(setq ed:LU:*defaults* '(("mode" . "single") ("nested" . "1")))

;;; 블록 안으로 따라 들어가는 최대 깊이 (잘못 만들어진 도면에서 끝없이 도는 것 방지)
(setq ed:LU:*max-depth* 32)

;;; 처리한 레이어 이름을 안내에 몇 개까지 적을지 (모든 레이어(A) 때 줄이 너무 길어지지 않게)
(setq ed:LU:*show-max* 10)

;;; ==========================================================================
;;; [레이어 선택 공통부] — ED_LFF 0.2.0에서 복사
;;;   (함수 이름의 ed:LFF: 를 ed:LU: 로, 안내의 [ED_LFF] 를 [ED_LU] 로만 바꿈)
;;; ==========================================================================

;;; 설정값이 "1"이면 T
(defun ed:LU:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))

;;; 설정값 "1"/"0" → "켬"/"끔" (안내용)
(defun ed:LU:onoff (cfg key) (if (ed:LU:yes-p cfg key) "켬" "끔"))

;;; 다중 선택 방식이면 T
(defun ed:LU:window-p (cfg) (= (ed:c1:cfg-get cfg "mode") "window"))

;;; 선택 방식 이름 (안내용)
(defun ed:LU:mode-name (cfg) (if (ed:LU:window-p cfg) "다중 선택" "개별 선택"))

;;; 객체의 레이어 이름
(defun ed:LU:ent-layer (e) (cdr (assoc 8 (entget e))))

;;; 목록에 레이어 이름 추가 (대소문자 무시, 중복 없이)
(defun ed:LU:add-name (lst name)
  (if (or (null name) (= name "") (member (strcase name) (mapcar 'strcase lst)))
    lst
    (append lst (list name)))
)

;;; 목록을 "A, B, C" 문자열로 (안내용)
(defun ed:LU:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; 개별 선택(nentsel) 결과에서 처리할 레이어 이름을 정합니다.
;;;  - 블록 밖 객체 : 그 객체의 레이어
;;;  - 블록 안 객체 : 그 객체의 레이어. 단 0 레이어이면 화면에서는 감싼 블록의
;;;                   레이어로 보이므로, 바깥쪽으로 올라가며 0 이 아닌 첫 레이어를 씁니다.
;;;  nentsel 결과의 4번째 항목 = 감싼 블록 목록 (안쪽 → 바깥쪽 순서)
(defun ed:LU:pick-layer (p / lay parents)
  (setq lay (ed:LU:ent-layer (car p))
        parents (if (= (length p) 4) (nth 3 p)))
  (while (and (= lay "0") parents)
    (setq lay (ed:LU:ent-layer (car parents))
          parents (cdr parents)))
  lay
)

;;; 개별 선택 표시 — 찍은 객체를 점선(하이라이트)으로 보여 줍니다.
;;;  블록 안 객체는 도면에 놓인 바깥 블록을 표시합니다.
;;;  (블록 정의 안의 객체 하나만 점선으로 표시하는 방법은 확인되지 않아 쓰지 않음)
(defun ed:LU:pick-owner (p)
  (if (and (= (length p) 4) (nth 3 p)) (last (nth 3 p)) (car p))
)

;;; 표시 목록에 추가하고 점선으로 표시
(defun ed:LU:hl-add (lst e)
  (if (and e (not (member e lst))) (setq lst (cons e lst)))
  (ed:LU:hl-show lst)
  lst
)

;;; 목록의 객체를 모두 점선으로 다시 표시 (화면 재생성 뒤에도 표시가 남도록)
(defun ed:LU:hl-show (lst)
  (foreach e lst (if (entget e) (redraw e 3)))
  nil
)

;;; 점선 표시를 모두 지움 (명령 끝·ESC 때 반드시 호출). nil을 돌려줌
(defun ed:LU:hl-clear (lst)
  (foreach e lst (if (entget e) (redraw e 4)))
  nil
)

;;; 블록 정의 안의 레이어를 모읍니다 (중첩 블록·외부참조도 따라 들어감).
;;;  acc  : 지금까지 모은 레이어 목록
;;;  seen : 이미 읽은 블록 이름 (같은 블록을 두 번 읽지 않음)
;;;  돌려주는 값: (list acc seen)
;;;  블록 안의 0 레이어 객체는 바깥 블록 레이어를 따라 보이므로 모으지 않습니다.
(defun ed:LU:block-layers (bname acc seen depth / e ed typ lay res)
  (if (and bname
           (< depth ed:LU:*max-depth*)
           (not (member (strcase bname) seen))
           (setq e (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen)
            e (entnext e))
      (while e
        (setq ed (entget e)
              typ (cdr (assoc 0 ed))
              lay (cdr (assoc 8 ed)))
        (if (= typ "ENDBLK")
          (setq e nil)
          (progn
            (if (and lay
                     (not (member typ '("ATTDEF" "SEQEND")))
                     (/= (strcase lay) "0"))
              (setq acc (ed:LU:add-name acc lay)))
            (if (= typ "INSERT")
              (setq res (ed:LU:block-layers (cdr (assoc 2 ed)) acc seen (1+ depth))
                    acc (car res)
                    seen (cadr res)))
            (setq e (entnext e)))))))
  (list acc seen)
)

;;; 다중 선택 결과에서 레이어 목록을 모읍니다.
;;;  nested 가 T 이면 블록·외부참조 안의 레이어와 블록 속성(ATTRIB) 레이어도 모읍니다.
(defun ed:LU:ss-layers (ss nested / i e ed a acc seen res)
  (setq i 0)
  (repeat (sslength ss)
    (setq e (ssname ss i)
          i (1+ i)
          ed (entget e)
          acc (ed:LU:add-name acc (cdr (assoc 8 ed))))
    (if (and nested (= (cdr (assoc 0 ed)) "INSERT"))
      (progn
        ;; 속성(ATTRIB)은 블록 참조 바로 뒤에 이어져 있습니다
        (if (= (cdr (assoc 66 ed)) 1)
          (progn
            (setq a (entnext e))
            (while (and a (= (cdr (assoc 0 (entget a))) "ATTRIB"))
              (if (/= (strcase (ed:LU:ent-layer a)) "0")
                (setq acc (ed:LU:add-name acc (ed:LU:ent-layer a))))
              (setq a (entnext a)))))
        (setq res (ed:LU:block-layers (cdr (assoc 2 ed)) acc seen 0)
              acc (car res)
              seen (cadr res)))))
  acc
)

;;; 개별 선택 한 번 (2026-12-07) — CAD 기본 선택(선택 상자로 찍기·윈도우·크로싱)을 한 번 받습니다
;;;  찍기   : 찍은 점에서 nentselp 로 블록 안 객체까지 찾아 위 개별 선택 규칙(pick-layer·pick-owner)을 씀
;;;  창 선택: 빈 곳에서 끌면 시작. 왼쪽→오른쪽 = 윈도우(다 들어온 객체만), 오른쪽→왼쪽 = 크로싱(걸친 객체도)
;;;           다중 선택과 같은 규칙 (nested 가 T 이면 블록·외부참조 안 레이어도)
;;;  돌려주는 값: nil (빈 Enter) 또는 (list 레이어목록 점선표시객체목록)
;;;  ssnamex 찍기 기록 = (1 객체 0 (0 찍은점WCS)) — LT 2027 한글판에서 확인 (2026-12-07)
;;;  (nentsel 은 선택 상자는 보이나 빈 곳을 찍은 점을 돌려주지 않아 창 선택을 못 함)
(defun ed:LU:pick-one (nested / ss rec pt p i out)
  (if (setq ss (ssget "_:S"))
    (progn
      (setq rec (car (ssnamex ss 0)))
      (if (and (= (sslength ss) 1) (= (car rec) 1))
        (progn
          (setq pt (nth 3 rec)
                pt (if (and (listp pt) (listp (cadr pt))) (cadr pt))
                p (if pt (nentselp (trans pt 0 1))))
          (if p
            (list (list (ed:LU:pick-layer p)) (list (ed:LU:pick-owner p)))
            (list (list (ed:LU:ent-layer (cadr rec))) (list (cadr rec)))))
        (progn
          (setq i 0)
          (repeat (sslength ss)
            (setq out (cons (ssname ss i) out) i (1+ i)))
          (list (ed:LU:ss-layers ss nested) out)))))
)

;;; 여러 객체를 점선 표시 목록에 추가하고 한 번에 다시 표시
(defun ed:LU:hl-add-all (lst es)
  (foreach e es (if (and e (not (member e lst))) (setq lst (cons e lst))))
  (ed:LU:hl-show lst)
  lst
)

;;; 이름 조건: filt 가 비어 있지 않으면 그 글자가 이름에 들어 있는 레이어만 통과
;;;  (와일드카드가 아닌 단순 포함 검사. 대소문자 무시)
(defun ed:LU:name-ok-p (name filt)
  (or (null filt)
      (= filt "")
      (vl-string-search (strcase filt) (strcase name)))
)

;;; 이름 조건 입력 (이번 실행에만 적용, 저장하지 않음)
(defun ed:LU:ask-name (filt / s)
  (setq s (getstring T (strcat "\n이름에 포함될 글자 (빈 Enter = 조건 해제)"
                               (if (/= filt "") (strcat " <현재: " filt ">") "")
                               ": ")))
  (setq s (vl-string-trim " " s))
  (if (= s "")
    (ed:c1:say "[ED_LU] 이름 조건 해제 — 선택한 레이어를 모두 처리합니다")
    (ed:c1:say (strcat "[ED_LU] 이름 조건: [" s "]가 들어간 레이어만 처리합니다")))
  s
)

;;; [호환 구역] 레이어 객체 얻기 — 없으면 nil
(defun ed:LU:layer-obj (layers name / r)
  (setq r (vl-catch-all-apply 'vla-item (list layers name)))
  (if (vl-catch-all-error-p r) nil r)
)
;;; ==========================================================================
;;; [기능별 처리부] — LU: 레이어 잠금 해제
;;; ==========================================================================

;;; 설정 변경 메뉴
(defun ed:LU:settings (cfg / kw run)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_LU 설정] 선택 방식: " (ed:LU:mode-name cfg)
                       " / 블록 내부 처리(다중·창 선택 때): " (ed:LU:onoff cfg "nested")))
    (initget "M B X")
    (setq kw (getkword "\n바꿀 항목 [선택 방식(M)/블록 내부(B)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "M")
        (setq cfg (ed:c1:cfg-set cfg "mode" (if (ed:LU:window-p cfg) "single" "window"))))
      ((= kw "B")
        (setq cfg (ed:c1:cfg-set cfg "nested" (if (ed:LU:yes-p cfg "nested") "0" "1"))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_LU" cfg)))
  cfg
)

;;; [호환 구역] 레이어 잠금 읽기·쓰기 — entmod 방식
;;;  LT 2027 실측(2026-10-27 진단): vla-put-Lock 으로 바꾸면 같은 실행 안의 재생성에
;;;  반영되지 않아 흐림 표시가 한 박자 늦음. 레이어 정보를 entmod 로 바로 확정한 뒤
;;;  재생성하면 즉시 반영됨 (진단 T1). 그룹 70의 4 = 잠김.
(defun ed:LU:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name))
       (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)

;;; on 이 T 이면 잠금, nil 이면 잠금 해제. 성공하면 T
(defun ed:LU:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e)
            fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 레이어 목록을 처리합니다.
;;;  이름 조건에 맞지 않는 레이어는 건수에 넣지 않고 넘어갑니다.
;;;  돌려주는 값: (list 처리한레이어목록 건너뜀수 실패수)
(defun ed:LU:apply (names layers filt / done skip fail)
  (setq skip 0 fail 0)
  (foreach nm names
    (if (ed:LU:name-ok-p nm filt)
      (cond
        ((null (tblobjname "LAYER" nm)) (setq fail (1+ fail)))
        ;; 잠겨 있지 않은 레이어
        ((eq (ed:LU:locked-p nm) nil) (setq skip (1+ skip)))
        ((ed:LU:lock-set nm nil) (setq done (append done (list nm))))
        (T (setq fail (1+ fail))))))
  (list done skip fail)
)

;;; 실행 중 되돌리기: 마지막으로 처리한 레이어들을 원래대로. 되돌린 개수를 돌려줍니다.
;;;  (layers 인자는 다른 기능과 호출 모양을 맞추기 위해 받기만 함)
(defun ed:LU:undo-last (group layers / n)
  (setq n 0)
  (foreach nm group
    (if (ed:LU:lock-set nm T) (setq n (1+ n))))
  n
)

;;; [호환 구역] 화면 다시 그리기 (REGEN)
;;;  잠금 흐리게 표시(LAYLOCKFADECTL)는 재생성해야 반영됩니다.
(defun ed:LU:refresh ()
  (vl-catch-all-apply 'vla-Regen
    (list (vla-get-ActiveDocument (vlax-get-acad-object)) acActiveViewport))
  nil
)

;;; 모든 레이어(A): 도면의 레이어 이름을 모두 모읍니다 (외부참조 레이어 포함)
(defun ed:LU:all-names (/ l acc)
  (setq l (tblnext "LAYER" T))
  (while l
    (setq acc (cons (cdr (assoc 2 l)) acc)
          l (tblnext "LAYER")))
  (reverse acc)
)

;;; 안내용 이름 목록 — ed:LU:*show-max* 개가 넘으면 "A, B, … 외 n개"
(defun ed:LU:join-short (lst / n head i)
  (setq n (length lst))
  (if (<= n ed:LU:*show-max*)
    (ed:LU:join lst)
    (progn
      (setq i 0)
      (while (< i ed:LU:*show-max*)
        (setq head (cons (nth i lst) head) i (1+ i)))
      (strcat (ed:LU:join (reverse head)) " 외 " (itoa (- n ed:LU:*show-max*)) "개")))
)

;;; 결과 보고 (공통 구역 ed:c1:report 는 "잠긴 레이어" 문구가 고정이라 전용 보고를 씀)
(defun ed:LU:report (done skip fail)
  (ed:c1:say (strcat "[ED_LU] 잠금 해제한 레이어 " (itoa done)
                     " / 건너뜀(잠겨 있지 않음) " (itoa skip)
                     " / 실패 " (itoa fail)))
)

;;; 명령
(defun c:ED_LU (/ *error* st cfg layers run p ss kw names res filt hist done skip fail n hl own allp)
  (defun *error* (msg)
    (setq hl (ed:LU:hl-clear hl))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LU] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LU" ed:LU:*defaults*)
        layers (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 filt "" run T)
  (while run
    ;; 현재 설정 안내
    (ed:c1:say (strcat "[ED_LU] " (ed:LU:mode-name cfg)
                       " · 블록 내부 처리 " (ed:LU:onoff cfg "nested")
                       (if (/= filt "") (strcat " · 이름 조건 [" filt "]") "")))
    (setq names nil kw nil own nil allp nil)
    (if (ed:LU:window-p cfg)
      ;; 다중 선택: 객체 선택에는 키워드를 붙일 수 없으므로 빈 Enter → 메뉴
      (progn
        (ed:c1:say "레이어 잠금을 풀 객체를 선택하세요 (빈 상태 Enter = 메뉴)")
        (if (setq ss (ssget))
          (setq names (ed:LU:ss-layers ss (ed:LU:yes-p cfg "nested")))
          (progn
            (initget "A S N U X")
            (setq kw (getkword "\n[모든 레이어(A)/설정(S)/이름 조건(N)/되돌리기(U)/종료(X)] <종료>: "))
            (if (null kw) (setq kw "X")))))
      ;; 개별 선택: CAD 기본 선택 한 번 (선택 상자로 찍기·윈도우·크로싱) (2026-12-07)
      ;;  객체 선택 줄에는 키워드를 붙일 수 없으므로 빈 Enter → 메뉴 (다중 선택과 같음)
      (progn
        (ed:c1:say "레이어 잠금을 풀 객체를 선택하세요 — 찍기 또는 창 선택 (빈 상태 Enter = 메뉴)")
        (if (setq p (ed:LU:pick-one (ed:LU:yes-p cfg "nested")))
          (setq names (car p) own (cadr p))
          (progn
            (initget "A S N U X")
            (setq kw (getkword "\n[모든 레이어(A)/설정(S)/이름 조건(N)/되돌리기(U)/종료(X)] <종료>: "))
            (if (null kw) (setq kw "X"))))))
    ;; 모든 레이어(A): 도면의 레이어 전체를 선택 결과처럼 처리 (이름 조건·되돌리기 그대로)
    ;;  (잠겨 있지 않은 레이어는 많을 수 있어 건너뜀 수에 넣지 않음)
    (if (= kw "A") (setq names (ed:LU:all-names) kw nil allp T))
    ;; 선택 결과 처리
    (if names
      (progn
        (setq res (ed:LU:apply names layers filt)
              skip (if allp skip (+ skip (cadr res)))
              fail (+ fail (caddr res)))
        (if (car res)
          (progn
            (setq hist (cons (car res) hist)
                  done (+ done (length (car res))))
            (ed:LU:refresh)
            (ed:c1:say (strcat "[ED_LU] 잠금 해제: " (ed:LU:join-short (car res)))))
          (ed:c1:say "[ED_LU] 새로 잠금 해제한 레이어가 없습니다"))
        (if own (setq hl (ed:LU:hl-add-all hl own)))))
    ;; 키워드 처리
    (cond
      ((= kw "S") (setq cfg (ed:LU:settings cfg)))
      ((= kw "N") (setq filt (ed:LU:ask-name filt)))
      ((= kw "U")
        (if hist
          (progn
            (setq n (ed:LU:undo-last (car hist) layers))
            (ed:LU:refresh)
            (ed:LU:hl-show hl)
            (ed:c1:say (strcat "[ED_LU] 되돌리기: " (ed:LU:join-short (car hist)) " 다시 잠금"))
            (setq done (- done n)
                  hist (cdr hist)))
          (ed:c1:say "[ED_LU] 되돌릴 것이 없습니다")))
      ((= kw "X") (setq run nil))))
  (ed:LU:report done skip fail)
  (setq hl (ed:LU:hl-clear hl))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 레이어 잠금 해제 로드 완료 — 명령: ED_LU")
(princ)
