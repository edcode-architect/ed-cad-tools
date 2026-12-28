;;;@ID        ED_LSE
;;;@이름      레이어로 객체 선택
;;;@분류      Layer
;;;@명령      ED_LSE
;;;@유형      A
;;;@버전      0.3.8
;;;@기준버전  0.3.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.8 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) · 객체 종류로(K) 더함 - 문자·치수·블록·해치·선·폴리선 등 종류로 선택, 객체 찍기·이름(N)·목록(L)·빼고 선택(E) 모두 같음. 레이어로 선택한 뒤 다시 ED_LSE → K → 범위에서 P 를 넣으면 그 레이어의 그 종류만 (관리자 요청 2026-12-24) / 0.3.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.3.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.1 @상태 CAD 실행 검증 (동작 같음, 관리자 2026-11-19) / 0.3.0 선종류로(T) 선택 — 기준을 선종류로 바꿔 객체 찍기·이름·목록·빼고 선택, ByLayer 객체는 놓인 레이어의 선종류로 봄, 레이어로(Y) 되돌림, 처음 Enter = 지난 기준까지 (관리자 2026-11-19) / 0.2.1 @상태 CAD 실행 검증 · 머리말 설명을 '지난 레이어'·'빼고 선택' 항목으로 나눔 (동작 같음, 관리자 2026-11-18) / 0.2.0 지난 레이어 다시 쓰기(처음 Enter = 지난번 레이어·방식 그대로) · 빼고 선택(E, 정한 레이어를 빼고 나머지 선택 / I 로 다시 넣어 선택) (관리자 2026-11-18) / 0.1.4 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.3 기능 이름만 바꿈 - '지정 레이어 객체 선택' → '레이어로 객체 선택' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.2 대화창 문구만 바꿈 - 여러 개 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 정한 레이어의 객체만 골라 선택한 상태로 남깁니다 (다음 명령에서 바로 쓰거나 P 로 다시 선택).
;;; 사용법 : ED_LSE → 레이어 정하기 (객체 찍기 / 빈 곳 클릭 = 여러 객체 / 이름(N) / 목록(L)) … → Enter
;;;          → 범위 선택 (Enter = 현재 공간 전체)
;;; 지난 레이어 : 처음 물음에서 바로 Enter = 지난번 레이어·방식(넣기/빼기) 그대로 범위 선택으로
;;; 빼고 선택 : E = 정한 레이어를 빼고 나머지 객체 선택, I = 다시 정한 레이어만 선택. 새로 실행하면 늘 정한 레이어만
;;; 선종류로 : T = 레이어 대신 선종류로 정함 (ByLayer 객체는 놓인 레이어의 선종류로 봄), Y = 다시 레이어로
;;; 종류로 : K = 레이어 대신 객체 종류(문자·치수·지시선·블록·해치·선·폴리선·원·호 …)로 정함. 목록(L)에 현재 공간의 종류와 개수가 보임
;;;          레이어와 함께 쓰기: 레이어로 선택 → ESC → ED_LSE → K → 종류 → 범위에서 P (앞에서 선택한 것 가운데 그 종류만)
;;; 이름   : 와일드카드 * ? 사용, 여러 개는 쉼표 (예: A-*,WALL). 명령 전에 선택한 객체가 있으면 그 레이어
;;; 꺼짐·동결·잠긴 레이어의 객체는 넣지 않고 개수만 알립니다. 현재 공간(모형/지금 배치)만
;;; 기억   : 지난 이름 입력 · 지난 레이어·선종류·객체 종류와 방식(넣기/빼기)·기준
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LSE: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LSE — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_LSE 레이어로 객체 선택 ----------
;;; 근거: 관리자 기록 ED_인수인계_그룹8_8A_2026-11-06.md 4장 (도움말 요약), ED_8A_사전시험결과_2026-11-06.md 1장 (ID)
;;;  · 레이어 정하기 (여러 번 더할 수 있음):
;;;      객체 찍기(그 객체의 레이어) · 빈 곳 클릭 = 여러 객체 선택 · 이름(N) = 이름 입력(와일드카드 * ?, 쉼표로 여러 개)
;;;      · 목록(L) = 레이어 목록 창에서 여러 개 선택. 명령 전에 객체를 선택해 두었으면 그 객체들의 레이어
;;;  · 범위 선택 (Enter = 현재 공간 전체) → 정한 레이어의 객체만 선택한 상태로 남김 (다음 명령에서 P 로도 씀)
;;;  · 꺼짐·동결·잠긴 레이어의 객체는 넣지 않고 개수 안내 (보이지 않거나 고칠 수 없는 객체가 섞이지 않게)
;;;  · 현재 공간만 (모형 / 지금 배치). 블록 안의 객체는 고르지 않음 (블록 자체의 레이어로 봄)
;;;  · 0.2.0 처음 물음에서 바로 Enter = 지난번 레이어·방식 그대로 (도면에 없는 레이어는 뺌)
;;;          빼고 선택(E) = 정한 레이어를 빼고 나머지 (꺼짐·동결·잠긴 레이어는 그대로 넣지 않음), 넣어 선택(I) = 처음 방식
;;;          새로 시작하면 늘 '넣어 선택'. 미리 선택한 객체로 시작하면 넣어 선택
;;;  · 0.3.0 선종류로(T) = 기준을 선종류로 바꿈 (레이어로(Y) = 다시 레이어). 객체 찍기·여러 객체·이름(N)·목록(L)·빼고 선택(E) 모두 같음
;;;          객체의 선종류는 화면에 그려지는 선종류로 봄: ByLayer = 놓인 레이어의 선종류, ByBlock = Continuous
;;;          (블록은 블록 참조 자체의 선종류). 꺼짐·동결·잠김은 레이어와 같이 객체가 놓인 레이어로 뺌
;;;          기준을 바꾸면 지금까지 정한 것은 지움. 새로 시작하면 늘 레이어 기준, 미리 선택한 객체로 시작해도 레이어
;;;          처음 Enter = 지난번 기준·이름·방식 그대로 (이번에 기준을 바꿨으면 그 기준의 지난 이름)
;;;  설정 (ED_LSE.txt, 기억함): pat = 지난 이름 입력 · last = 지난 레이어(쉼표로 이음) · mode = 지난 방식 I(넣기)/E(빼기)
;;;          by = 지난 기준 Y(레이어)/T(선종류)/K(객체 종류) · ltpat = 지난 선종류 이름 입력 · ltlast = 지난 선종류(쉼표로 이음)
;;;          tppat = 지난 객체 종류 이름 입력 · tplast = 지난 객체 종류
;;;  · 0.3.8 객체 종류로(K) = 기준을 객체 종류로 바꿈 (문자·치수·블록 …, 아래 표). 표에 없는 객체는 CAD 의 객체 이름 그대로
;;;          목록(L)에는 현재 공간에 있는 종류만 개수와 함께 보임
(setq ed:LSE:*defaults* '(("pat" . "*") ("last" . "") ("mode" . "I") ("by" . "Y") ("ltpat" . "*") ("ltlast" . "") ("tppat" . "*") ("tplast" . "")))
;;; 선종류 목록·이름 입력에서 뺄 이름 (객체 값으로는 나오지 않음 — elt 가 바꿔 줌)
(setq ed:LSE:*lt-skip* '("BYLAYER" "BYBLOCK"))
(setq ed:LSE:*pick* nil)
;;; 객체 종류 이름표 (이름 객체이름…) — 외부참조·시트 뷰포트는 etype 이 따로 봄
(setq ed:LSE:*types*
  '(("문자" "TEXT" "MTEXT") ("치수" "DIMENSION" "ARC_DIMENSION" "LARGE_RADIAL_DIMENSION") ("지시선" "LEADER" "MULTILEADER")
    ("블록" "INSERT") ("해치" "HATCH") ("선" "LINE" "XLINE" "RAY") ("폴리선" "LWPOLYLINE" "POLYLINE") ("다중선" "MLINE")
    ("원" "CIRCLE") ("호" "ARC") ("타원" "ELLIPSE") ("스플라인" "SPLINE") ("점" "POINT") ("표" "ACAD_TABLE")
    ("이미지" "IMAGE") ("객체 가리기" "WIPEOUT") ("속성 정의" "ATTDEF") ("영역" "REGION") ("뷰포트" "VIEWPORT")))

(defun ed:LSE:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)
;;; 이름 목록에 대소문자 무시로 없으면 더함
(defun ed:LSE:add (lst nm)
  (if (and nm (not (member (strcase nm) (mapcar 'strcase lst)))) (append lst (list nm)) lst)
)
;;; 도면의 레이어 이름 모두 (가나다순)
(defun ed:LSE:layers (/ r out)
  (setq r (tblnext "LAYER" T))
  (while r (setq out (cons (cdr (assoc 2 r)) out) r (tblnext "LAYER")))
  (acad_strlsort out)
)
;;; 이름 입력 (쉼표로 여러 개, 와일드카드) → 맞는 레이어 이름 목록. 앞뒤 공백 무시, 대소문자 무시
(defun ed:LSE:match (pat names / parts p i c out)
  (setq parts nil p "" i 1)
  (while (<= i (strlen pat))
    (setq c (substr pat i 1) i (1+ i))
    (if (= c ",") (setq parts (cons p parts) p "") (setq p (strcat p c))))
  (setq parts (vl-remove "" (mapcar '(lambda (x) (strcase (vl-string-trim " " x))) (cons p parts))))
  (foreach nm names
    (if (vl-some '(lambda (q) (wcmatch (strcase nm) q)) parts) (setq out (cons nm out))))
  (reverse out)
)
;;; 레이어 상태: 'off / 'frozen / 'locked / nil(보통)
(defun ed:LSE:state (nm / r f)
  (setq r (tblsearch "LAYER" nm) f (if r (cdr (assoc 70 r)) 0))
  (cond ((null r) nil)
        ((= 1 (logand 1 f)) 'frozen)
        ((< (cdr (assoc 62 r)) 0) 'off)
        ((= 4 (logand 4 f)) 'locked))
)
;;; 현재 공간 이름 (객체 그룹 410): 모형 공간이면 "Model"
(defun ed:LSE:space ()
  (if (or (= (getvar "TILEMODE") 1) (/= (getvar "CVPORT") 1)) "Model" (getvar "CTAB"))
)
;;; 레이어 lays 의 객체 고르기. ss = 범위 (nil 이면 현재 공간 전체)
;;;  → (선택 세트 또는 nil  꺼짐·동결이라 뺀 수  잠겨서 뺀 수)
(defun ed:LSE:collect (lays ss) (ed:LSE:collect-ex lays ss nil))
;;; ex = T 이면 lays 를 빼고 나머지 레이어의 객체 (꺼짐·동결·잠김 처리는 같음)
(defun ed:LSE:collect-ex (lays ss ex) (ed:LSE:collect-by lays ss ex 'lay))
;;; ---------- 0.3.0 선종류로 ----------
;;; 도면의 선종류 이름 모두 (ByLayer·ByBlock 뺌, 가나다순)
(defun ed:LSE:ltypes (/ r nm out)
  (setq r (tblnext "LTYPE" T))
  (while r
    (setq nm (cdr (assoc 2 r)))
    (if (not (member (strcase nm) ed:LSE:*lt-skip*)) (setq out (cons nm out)))
    (setq r (tblnext "LTYPE")))
  (acad_strlsort out)
)
;;; 객체가 화면에 그려지는 선종류 (도면의 이름 그대로)
;;;  ByLayer(그룹 6 없음 포함) = 놓인 레이어의 선종류 · ByBlock = Continuous (블록 밖 객체는 실선으로 그려짐)
(defun ed:LSE:elt (ed / lt r)
  (setq lt (cdr (assoc 6 ed)))
  (cond ((or (null lt) (= (strcase lt) "BYLAYER"))
          (setq lt (if (setq r (tblsearch "LAYER" (cdr (assoc 8 ed)))) (cdr (assoc 6 r)) "Continuous")))
        ((= (strcase lt) "BYBLOCK") (setq lt "Continuous")))
  (if (setq r (tblsearch "LTYPE" lt)) (cdr (assoc 2 r)) lt)
)
;;; 객체 종류 이름 (0.3.8)
(defun ed:LSE:etype (ed / tp r b)
  (setq tp (cdr (assoc 0 ed)))
  (cond
    ((and (= tp "INSERT") (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (/= 0 (logand 4 (cdr (assoc 70 b))))) "외부참조")
    ((and (= tp "VIEWPORT") (= (cdr (assoc 69 ed)) 1)) "(시트)")   ; 배치 용지 자체
    ((setq r (vl-some '(lambda (x) (if (member tp (cdr x)) (car x))) ed:LSE:*types*)) r)
    (T tp))
)
;;; 현재 공간에 있는 종류 → ((이름 . 개수) …) 이름표 차례, 나머지는 뒤에
;;;  ssget "_X" 는 '이전 선택(P)' 을 바꿔 버려 범위에서 P 를 못 쓰게 되므로 배치의 블록을 직접 읽음 (시험 2026-12-24)
(defun ed:LSE:types-in (/ nm a out srt)
  (vlax-for o (vla-get-Block (vla-Item (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object))) (ed:LSE:space)))
    (setq nm (ed:LSE:etype (entget (vlax-vla-object->ename o))))
    (if (/= nm "(시트)")
      (if (setq a (assoc nm out)) (setq out (subst (cons nm (1+ (cdr a))) a out)) (setq out (cons (cons nm 1) out)))))
  (foreach x ed:LSE:*types* (if (setq a (assoc (car x) out)) (setq srt (cons a srt) out (vl-remove a out))))
  (append (reverse srt) (reverse out))
)
;;; 기억한 "문자,치수" → 이름 목록
(defun ed:LSE:last-tp (s / p out)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search "," s))
    (setq out (ed:LSE:add out (vl-string-trim " " (substr s 1 p))) s (substr s (+ p 2))))
  (vl-remove "" (ed:LSE:add out (vl-string-trim " " s)))
)
;;; 기준별 도면의 이름 모두
(defun ed:LSE:names (by) (cond ((eq by 'lt) (ed:LSE:ltypes)) ((eq by 'tp) (mapcar 'car (ed:LSE:types-in))) (T (ed:LSE:layers))))
;;; 기준별 객체의 값: by = 'lt 이면 그려지는 선종류, 'tp 이면 객체 종류, 아니면 레이어
(defun ed:LSE:key (ed by) (cond ((eq by 'lt) (ed:LSE:elt ed)) ((eq by 'tp) (ed:LSE:etype ed)) (T (cdr (assoc 8 ed)))))
;;; 기준별 이름: "레이어" / "선종류" / "객체 종류"
(defun ed:LSE:by-txt (by) (cond ((eq by 'lt) "선종류") ((eq by 'tp) "객체 종류") (T "레이어")))
;;; 기준별 설정 키 (지난 이름 · 이름 입력 · 기준 글자)
(defun ed:LSE:by-keys (by) (cond ((eq by 'lt) '("ltlast" "ltpat" "T")) ((eq by 'tp) '("tplast" "tppat" "K")) (T '("last" "pat" "Y"))))
;;; collect-ex 를 기준(by)까지 넓힘. 꺼짐·동결·잠김은 늘 객체가 놓인 레이어로 봄
(defun ed:LSE:collect-by (names ss ex by / up out nh nl e d st)
  (setq up (mapcar 'strcase names) out (ssadd) nh 0 nl 0)
  (if (null ss) (setq ss (ssget "_X" (list (cons 410 (ed:LSE:space))))))
  (foreach e (ed:LSE:ss-list ss)
    (setq d (entget e))
    (if (if ex (not (member (strcase (ed:LSE:key d by)) up)) (member (strcase (ed:LSE:key d by)) up))
      (progn
        (setq st (ed:LSE:state (cdr (assoc 8 d))))
        (cond ((member st '(off frozen)) (setq nh (1+ nh)))
              ((= st 'locked) (setq nl (1+ nl)))
              (T (ssadd e out))))))
  (list (if (> (sslength out) 0) out) nh nl)
)
;;; 보이기용: 레이어 이름 셋까지, 나머지는 '외 n개'
(defun ed:LSE:show (lays / s i)
  (setq s "" i 0)
  (foreach nm lays
    (if (< i 3) (setq s (strcat s (if (= s "") "" ", ") nm)))
    (setq i (1+ i)))
  (cond ((null lays) "없음")
        ((> i 3) (strcat s " 외 " (itoa (- i 3)) "개"))
        (T s))
)
;;; 이름 목록 → "A,B" (레이어 이름에는 쉼표가 들어갈 수 없음)
(defun ed:LSE:join (lst / s)
  (setq s "")
  (foreach nm lst (setq s (if (= s "") nm (strcat s "," nm))))
  s
)
;;; 기억한 "A,B" → 도면에 지금 있는 레이어 이름 목록 (도면의 이름 그대로, 겹침 뺌)
;;;  이름에 # @ [ ] 등이 들어갈 수 있어 와일드카드로 맞추지 않고 이름 그대로 찾음
(defun ed:LSE:last (s) (ed:LSE:last-in s "LAYER"))
;;; 같은 일을 표 이름(tbl = "LAYER" / "LTYPE")으로
(defun ed:LSE:last-in (s tbl / p i c out r)
  (setq p "" i 1)
  (if (null s) (setq s ""))
  (while (<= i (1+ (strlen s)))
    (setq c (if (<= i (strlen s)) (substr s i 1) ","))
    (if (= c ",")
      (progn
        (setq p (vl-string-trim " " p))
        (if (and (/= p "") (setq r (tblsearch tbl p))) (setq out (ed:LSE:add out (cdr (assoc 2 r)))))
        (setq p ""))
      (setq p (strcat p c)))
    (setq i (1+ i)))
  out
)
;;; 방식 이름: ex = T → "빼고", nil → "만"
(defun ed:LSE:mode-txt (ex) (if ex "빼고" "만"))

;;; ---------- 목록 창 (B형 대화창 철칙: 창 안에서는 값만 읽음) ----------
(defun ed:LSE:dlg-lines (by)
  (list
    (strcat "ed_lse : dialog { label = \"ED_LSE " (ed:LSE:by-txt by) " 목록에서 선택\";")
    "  : list_box { key = \"lst\"; multiple_select = true; width = 50; height = 20; }"
    "  : text { key = \"msg\"; label = \"Ctrl·Shift 를 누르고 클릭하면 여러 개 선택\"; }"
    "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }"
    "}")
)
;;; 목록 칸에 보일 줄: 레이어 = 이름 + (꺼짐/동결/잠김) · 선종류 = 이름 + 설명
(defun ed:LSE:dlg-items (names / st)
  (mapcar '(lambda (nm)
             (setq st (ed:LSE:state nm))
             (strcat nm (cond ((= st 'off) "  (꺼짐)") ((= st 'frozen) "  (동결)") ((= st 'locked) "  (잠김)") (T ""))))
          names)
)
(defun ed:LSE:dlg-items-lt (names / r ds)
  (mapcar '(lambda (nm)
             (setq r (tblsearch "LTYPE" nm) ds (if r (vl-string-trim " " (cond ((cdr (assoc 3 r))) (""))) ""))
             (if (= ds "") nm (strcat nm "  " ds)))
          names)
)
;;; "0 3 5" → 이름 목록
(defun ed:LSE:dlg-pick (s names / r)
  (setq r (vl-catch-all-apply 'read (list (strcat "(" s ")"))))
  (if (and (not (vl-catch-all-error-p r)) (listp r))
    (vl-remove nil (mapcar '(lambda (i) (if (and (= (type i) 'INT) (< -1 i (length names))) (nth i names))) r)))
)
;;; 창 열기 → 선택한 레이어(by = 'lt 이면 선종류, 'tp 이면 객체 종류) 이름 목록 / nil (취소·없음)
(defun ed:LSE:dlg (by / names path id r tps)
  (setq tps (if (eq by 'tp) (ed:LSE:types-in))
        names (if (eq by 'tp) (mapcar 'car tps) (ed:LSE:names by))
        ed:LSE:*pick* nil path (ed:c1:dcl-write (ed:LSE:dlg-lines by)))
  (if (and path (> (setq id (load_dialog path)) 0))
    (progn
      (if (new_dialog "ed_lse" id)
        (progn
          (start_list "lst")
          (mapcar 'add_list (cond ((eq by 'lt) (ed:LSE:dlg-items-lt names))
                                  ((eq by 'tp) (mapcar '(lambda (x) (strcat (car x) "  " (itoa (cdr x)) "개")) tps))
                                  (T (ed:LSE:dlg-items names))))
          (end_list)
          (action_tile "accept" "(setq ed:LSE:*pick* (get_tile \"lst\")) (done_dialog 1)")
          (action_tile "cancel" "(done_dialog 0)")
          (setq r (start_dialog))))
      (unload_dialog id)))
  (ed:c1:dcl-delete path)
  (if (and (= r 1) ed:LSE:*pick*) (ed:LSE:dlg-pick ed:LSE:*pick* names))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:LSE:pickone (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 명령 ----------
(defun c:ED_LSE (/ *error* ust cfg pre lays run r s m pat pk res ex exset by byset bt lastby lastlay lastlt lasttp lastex lb llst dflt nby)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LSE] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LSE" ed:LSE:*defaults*)
        lastlay (ed:LSE:last-in (ed:c1:cfg-get cfg "last") "LAYER")
        lastlt (ed:LSE:last-in (ed:c1:cfg-get cfg "ltlast") "LTYPE")
        lasttp (ed:LSE:last-tp (ed:c1:cfg-get cfg "tplast"))
        lastby (cond ((= (ed:c1:cfg-get cfg "by") "T") 'lt) ((= (ed:c1:cfg-get cfg "by") "K") 'tp))
        lastex (= (ed:c1:cfg-get cfg "mode") "E"))
  ;; 미리 선택한 객체가 있으면 그 레이어
  (setq pre (ssget "_I"))
  (if pre
    (progn
      (foreach e (ed:LSE:ss-list pre) (setq lays (ed:LSE:add lays (cdr (assoc 8 (entget e))))))
      (sssetfirst nil nil))
    (progn
      (setq run T)
      (while run
        ;; Enter 가 할 일: 정한 것이 있으면 범위 선택, 없으면 지난번 것
        ;;  (기준은 이번에 바꿨으면 바꾼 기준, 아니면 지난 기준 · 방식은 이번에 바꿨으면 바꾼 대로)
        (setq lb (if byset by lastby)
              llst (cond ((eq lb 'lt) lastlt) ((eq lb 'tp) lasttp) (T lastlay))
              bt (ed:LSE:by-txt by))
        (setq dflt (cond (lays "범위 선택으로")
                         (llst (strcat "지난 " (ed:LSE:by-txt lb) ": " (ed:LSE:show llst) " " (ed:LSE:mode-txt (if exset ex lastex))))
                         (T "끝")))
        (setq r (ed:LSE:pickone (strcat "\n[ED_LSE " (if ex "뺄" "넣을") " " bt ": " (ed:LSE:show lays)
                                        "] " bt "를 정할 객체 선택 또는 [이름(N)/목록(L)/"
                                        (if ex "넣어 선택(I)" "빼고 선택(E)") "/"
                                        (cond ((eq by 'lt) "레이어로(Y)/객체 종류로(K)") ((eq by 'tp) "레이어로(Y)/선종류로(T)") (T "선종류로(T)/객체 종류로(K)"))
                                        "] <" dflt ">: ")
                                "N L E I T Y K"))
        (cond
          ((null r)
            (if (and (null lays) llst) (setq lays llst by lb ex (if exset ex lastex)))
            (if (and (null lays) (/= (ed:c1:cfg-get cfg (car (ed:LSE:by-keys lb))) ""))
              (ed:c1:say (strcat "  → 지난번 " (ed:LSE:by-txt lb) "가 이 도면에 없습니다.")))
            (setq run nil))
          ((member r '("T" "Y" "K"))
            (setq nby (cond ((= r "T") 'lt) ((= r "K") 'tp)))
            (if (and lays (not (eq by nby)))
              (progn
                (ed:c1:say (strcat "  → 지금까지 정한 " bt " " (itoa (length lays)) "개는 지웁니다"))
                (setq lays nil)))
            (setq by nby byset T)
            (ed:c1:say (cond ((eq by 'lt) "  → 선종류로 정합니다 (ByLayer 객체는 놓인 레이어의 선종류로 봄)")
                             ((eq by 'tp) "  → 객체 종류로 정합니다 (문자·치수·블록·해치·선·폴리선 …)")
                             (T "  → 레이어로 정합니다"))))
          ((= r "E")
            (setq ex T exset T)
            (ed:c1:say (strcat "  → 정한 " bt "를 빼고 나머지 객체를 선택합니다")))
          ((= r "I")
            (setq ex nil exset T)
            (ed:c1:say (strcat "  → 정한 " bt "의 객체만 선택합니다")))
          ((= r 'empty)
            (ed:c1:say "  → 여러 객체를 선택하세요 (Enter = 끝)")
            (if (setq s (ssget))
              (foreach e (ed:LSE:ss-list s) (setq lays (ed:LSE:add lays (ed:LSE:key (entget e) by)))))
            (sssetfirst nil nil))
          ((= r "N")
            (setq pk (cadr (ed:LSE:by-keys by)))
            (setq pat (getstring T (strcat "\n[ED_LSE] " bt " 이름 (와일드카드 * ?, 여러 개는 쉼표) <"
                                           (ed:c1:cfg-get cfg pk) ">: ")))
            (if (= (vl-string-trim " " pat) "") (setq pat (ed:c1:cfg-get cfg pk)))
            (setq m (ed:LSE:match pat (ed:LSE:names by)))
            (if m
              (progn
                (foreach nm m (setq lays (ed:LSE:add lays nm)))
                (setq cfg (ed:c1:cfg-set cfg pk pat))
                (ed:c1:cfg-save "ED_LSE" cfg)
                (ed:c1:say (strcat "  → 맞는 " bt " " (itoa (length m)) "개")))
              (ed:c1:say (strcat "  → '" pat "' 에 맞는 " bt "가 없습니다."))))
          ((= r "L")
            (foreach nm (ed:LSE:dlg by) (setq lays (ed:LSE:add lays nm))))
          ((listp r) (setq lays (ed:LSE:add lays (ed:LSE:key (entget (car r)) by))))))))
  (setq bt (ed:LSE:by-txt by))
  (if lays
    (progn
      ;; 지난 기준·이름·방식 기억 (범위 선택 중 ESC 해도 남음). 다른 기준의 지난 이름은 그대로 둠
      (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set cfg (car (ed:LSE:by-keys by)) (ed:LSE:join lays))
                                              "mode" (if ex "E" "I"))
                               "by" (caddr (ed:LSE:by-keys by))))
      (ed:c1:cfg-save "ED_LSE" cfg)
      (ed:c1:say (strcat "[ED_LSE " bt ": " (ed:LSE:show lays) " " (ed:LSE:mode-txt ex)
                         "] 범위를 선택하세요 (Enter = 현재 공간 전체)"))
      (setq s (ssget))
      (setq ust (ed:c1:begin '("CMDECHO")))
      (setq res (ed:LSE:collect-by lays s ex by))
      ;; 결과를 '이전 선택' 으로 남김 → ESC 뒤에도 P 로 다시 선택 (0.3.8)
      (if (car res) (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.SELECT" (car res) ""))))
      (setq ust (ed:c1:end ust))
      (if (car res) (sssetfirst nil (car res)))
      (ed:c1:say (strcat "[ED_LSE] " bt " " (itoa (length lays)) "개 (" (ed:LSE:show lays) ") " (ed:LSE:mode-txt ex) " · 선택 "
                         (itoa (if (car res) (sslength (car res)) 0)) "개"
                         (if (> (cadr res) 0) (strcat " / 꺼짐·동결이라 뺌 " (itoa (cadr res))) "")
                         (if (> (caddr res) 0) (strcat " / 잠겨서 뺌 " (itoa (caddr res))) "")))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 레이어로 객체 선택 로드 완료 - 명령: ED_LSE")
(princ)
