;;;@ID        ED_LMG
;;;@이름      레이어 병합
;;;@분류      Layer
;;;@명령      ED_LMG
;;;@유형      B
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-15)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 @상태 CAD 실행 검증 - [확인]·[종료] 단추 화면 확인 (머리말만, 관리자 확인 2026-12-15) / 0.1.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음 - 누르면 끝, Esc 도 같음, 관리자 요청 2026-12-15) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 병합한 뒤 대화창이 늘 다시 뜸 ('완료 후 창 다시 보이기' 칸 없앰, [취소] = 끝, 스크립트 실행 중에는 한 번만, 관리자 2026-11-11) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 특성 처리 이름 변경 — 객체 특성 그대로/보이던 모양 고정/모두 새 레이어 따르기 (동작 동일)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 레이어의 객체를 한 레이어로 옮기고, 비게 된 레이어를 삭제합니다.
;;; 사용법 : ED_LMG (별칭 LMG) → 대화창
;;;   1. 병합할 레이어 : 목록에서 여러 개 선택 (Ctrl·Shift + 클릭)
;;;                      [검색] 글자가 든 레이어만 보기 (쉼표로 여러 개)
;;;                      [도면에서 선택] 창을 잠깐 닫고 객체를 골라 그 레이어를 추가
;;;   2. 합칠 레이어   : 목록에서 고르거나 [새 이름]을 적으면 만들어서 합침
;;;   3. 특성 처리     : 객체 특성 그대로(레이어만 바꿈) / 보이던 모양 고정(ByLayer였던 색·선종류·선가중치를
;;;                      옛 레이어 값으로 직접 지정) / 모두 새 레이어 따르기(ByLayer)
;;;   [확인] → 창이 닫히고 병합 → 창이 다시 뜸 (다음 병합). [종료] = 끝. 모델·배치·블록 정의·블록 속성 안의 객체까지 옮깁니다.
;;;   외부참조 레이어, 0, Defpoints 는 병합할 수 없어 목록에 없습니다.
;;;   현재 레이어를 병합하면 합칠 레이어가 현재 레이어가 됩니다.
;;; 기억   : 합칠 레이어·특성 처리는 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 한 번의 병합(레이어 삭제 포함)이 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LMG: 로 시작합니다. (다른 파일과 충돌 방지)
;;;  3. 모든 변수는 함수의 / 뒤에 지역 변수로 적습니다.
;;;  4. 머리말의 @버전을 올리고, @기준버전·@수정자·@변경을 적습니다.
;;;  5. 고정값(거리, 높이 등)은 기능 구역 맨 위 기본 설정에 모읍니다.
;;;  6. 파일은 UTF-8(BOM 없음)로 저장합니다.
;;;  7. AI에게는 이 파일과 AI_개발지침.md를 함께 주고
;;;     "AI_개발지침.md에 따라 고쳐줘"라고 요청하세요.
;;;  8. 대화창 철칙: 버튼(action_tile)에서는 값만 읽고, 도면 수정은 창이 닫힌 뒤에 합니다.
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
;;; [기능 구역] ED_LMG — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   target : 마지막으로 고른 합칠 레이어
;;;   props  : none(객체 특성 그대로) / keep(보이던 모양 고정) / bylayer(모두 새 레이어 따르기)
(setq ed:LMG:*defaults* '(("target" . "0") ("props" . "none")))

;;; 병합할 수 없는 레이어 (삭제할 수 없는 레이어) — 목록에서 뺌
(setq ed:LMG:*fixed* '("0" "DEFPOINTS"))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다 (별도 .dcl 파일 없음)
(setq ed:LMG:*dcl*
  '("ed_lmg : dialog {"
    "  label = \"레이어 병합 (ED_LMG)\";"
    "  : row {"
    "    : boxed_column {"
    "      label = \"1. 병합할 레이어 (여러 개: Ctrl·Shift + 클릭)\";"
    "      : row {"
    "        : edit_box { key = \"find\"; label = \"검색\"; edit_width = 22; }"
    "        : button { key = \"dofind\"; label = \"찾기\"; width = 8; }"
    "      }"
    "      : text { label = \"글자가 든 레이어만 보입니다. 쉼표로 여러 개, 비우면 전체.\"; }"
    "      : list_box { key = \"src\"; multiple_select = true; height = 18; width = 44; }"
    "      : row {"
    "        : button { key = \"pick\"; label = \"도면에서 선택\"; }"
    "        : button { key = \"all\"; label = \"보이는 것 모두 선택\"; }"
    "        : button { key = \"none\"; label = \"선택 모두 해제\"; }"
    "      }"
    "      : text { key = \"cnt\"; width = 44; }"
    "    }"
    "    : column {"
    "      : boxed_column {"
    "        label = \"2. 합칠 레이어\";"
    "        : popup_list { key = \"tgt\"; width = 32; }"
    "        : edit_box { key = \"newname\"; label = \"새 이름\"; edit_width = 22; }"
    "        : text { label = \"새 이름을 적으면 그 이름의 레이어를 만들어 합칩니다.\"; }"
    "      }"
    "      : boxed_radio_column {"
    "        label = \"3. 옮긴 객체의 특성\"; key = \"props\";"
    "        : radio_button { key = \"p_none\"; label = \"객체 특성 그대로 (레이어만 바꿈)\"; }"
    "        : radio_button { key = \"p_keep\"; label = \"보이던 모양 고정\"; }"
    "        : radio_button { key = \"p_bylayer\"; label = \"모두 새 레이어 따르기 (ByLayer)\"; }"
    "      }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 70; }"
    "  : text { label = \"[확인] = 병합하고(병합한 레이어는 삭제) 창이 다시 뜹니다. [종료] = 끝.\"; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; ---------- 보조 함수 ----------

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:LMG:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; 목록을 "A, B" 문자열로
(defun ed:LMG:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; 대소문자 무시 포함 여부
(defun ed:LMG:has (name lst) (member (strcase name) (mapcar 'strcase lst)))

;;; 도면의 레이어 이름 (외부참조 레이어 제외, 가나다순). fixed 가 T 이면 0·Defpoints 도 뺌
(defun ed:LMG:layers (nofixed / rec out first nm)
  (setq first T)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil nm (cdr (assoc 2 rec)))
    (if (and (not (wcmatch nm "*|*"))
             (not (and nofixed (member (strcase nm) ed:LMG:*fixed*))))
      (setq out (cons nm out))))
  (acad_strlsort out)
)

;;; 검색: 쉼표로 나눈 글자 중 하나라도 이름에 들어 있으면 보임 (대소문자 무시)
(defun ed:LMG:filter (all txt / terms pos out)
  (setq txt (vl-string-trim " " (strcase txt)))
  (while (setq pos (vl-string-search "," txt))
    (setq terms (cons (vl-string-trim " " (substr txt 1 pos)) terms)
          txt (substr txt (+ pos 2))))
  (setq terms (vl-remove "" (cons (vl-string-trim " " txt) terms)))
  (if (null terms)
    all
    (progn
      (foreach nm all
        (if (vl-some '(lambda (t1) (vl-string-search t1 (strcase nm))) terms)
          (setq out (cons nm out))))
      (reverse out)))
)

;;; 목록 상자의 선택을 sel(이름 목록)에 반영. 보이는 항목만 바꾸고 숨은 항목의 선택은 유지
(defun ed:LMG:read-sel (shown sel / v idx i nm)
  (setq v (get_tile "src")
        idx (if (and v (/= v "")) (read (strcat "(" v ")")))
        i 0)
  (foreach nm shown
    (if (member i idx)
      (if (not (ed:LMG:has nm sel)) (setq sel (append sel (list nm))))
      (setq sel (vl-remove-if '(lambda (x) (= (strcase x) (strcase nm))) sel)))
    (setq i (1+ i)))
  sel
)

;;; 목록 상자를 shown 으로 채우고 sel 에 든 항목을 선택 표시, 선택 개수 안내
(defun ed:LMG:fill (shown sel / i s)
  (start_list "src")
  (mapcar 'add_list shown)
  (end_list)
  (setq i 0 s "")
  (foreach nm shown
    (if (ed:LMG:has nm sel) (setq s (strcat s (if (= s "") "" " ") (itoa i))))
    (setq i (1+ i)))
  (set_tile "src" s)
  (ed:LMG:show-cnt sel)
)

(defun ed:LMG:show-cnt (sel)
  (set_tile "cnt" (if sel
                    (strcat "선택 " (itoa (length sel)) "개: " (ed:LMG:join sel))
                    "선택한 레이어 없음"))
)

;;; 합칠 레이어 이름: 새 이름이 있으면 그것, 없으면 목록에서 고른 것
(defun ed:LMG:target (tgts newname)
  (if (/= (vl-string-trim " " newname) "")
    (vl-string-trim " " newname)
    (nth (atoi (get_tile "tgt")) tgts))
)

;;; [확인] 전에 값 검사 — 문제가 있으면 안내 문구, 없으면 nil
(defun ed:LMG:check (sel tgt newname)
  (cond
    ((null sel) "병합할 레이어를 하나 이상 선택하세요.")
    ((and (/= (vl-string-trim " " newname) "") (not (snvalid (vl-string-trim " " newname))))
      "새 이름에 레이어 이름으로 쓸 수 없는 글자가 들어 있습니다.")
    ((or (null tgt) (= tgt "")) "합칠 레이어를 선택하세요.")
    ((ed:LMG:has tgt sel) (strcat "합칠 레이어 [" tgt "]가 병합할 목록에 들어 있습니다. 목록에서 빼세요."))
    (T nil))
)

;;; 대화창 값 → 설정 (대화창 버튼 안에서 호출)
(defun ed:LMG:read (cfg tgts)
  (setq cfg (ed:c1:cfg-set cfg "target" (nth (atoi (get_tile "tgt")) tgts))
        cfg (ed:c1:cfg-set cfg "props"
              (cond ((= (get_tile "props") "p_keep") "keep")
                    ((= (get_tile "props") "p_bylayer") "bylayer")
                    (T "none"))))
  cfg
)

;;; 도면에서 선택: 고른 객체들의 레이어 (외부참조·0·Defpoints 제외)
(defun ed:LMG:pick-layers (/ ss i nm out)
  (ed:c1:say "[ED_LMG] 병합할 레이어의 객체를 선택하세요 (Enter = 창으로 돌아가기)")
  (if (setq ss (ssget))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq nm (cdr (assoc 8 (entget (ssname ss i)))) i (1+ i))
        (if (and (not (wcmatch nm "*|*"))
                 (not (member (strcase nm) ed:LMG:*fixed*))
                 (not (ed:LMG:has nm out)))
          (setq out (append out (list nm)))))))
  out
)

;;; ---------- 대화창 ----------
;;; 돌려주는 값: (list 상태 설정 병합목록 새이름)  상태 1=확인, 0=취소
(defun ed:LMG:dialog (cfg sel / id st all shown tgts idx again newname find err added)
  (setq again T st 0 newname "" find "")
  (setq ed:LMG:*tmp* (ed:c1:dcl-write ed:LMG:*dcl*))
  (if (null ed:LMG:*tmp*)
    (progn (ed:c1:say "[ED_LMG] 대화창 파일을 만들 수 없습니다.") (setq again nil)))
  (while again
    (setq all (ed:LMG:layers T)
          tgts (ed:LMG:layers nil)
          shown (ed:LMG:filter all find)
          sel (vl-remove-if-not '(lambda (x) (ed:LMG:has x all)) sel)
          id (load_dialog ed:LMG:*tmp*))
    (if (or (< id 0) (not (new_dialog "ed_lmg" id)))
      (progn
        (if (>= id 0) (unload_dialog id))
        (ed:c1:say "[ED_LMG] 대화창을 열 수 없습니다.")
        (setq again nil st 0))
      (progn
        (set_tile "find" find)
        (ed:LMG:fill shown sel)
        (start_list "tgt")
        (mapcar 'add_list tgts)
        (end_list)
        (setq idx (vl-position (strcase (ed:c1:cfg-get cfg "target")) (mapcar 'strcase tgts)))
        (set_tile "tgt" (itoa (if idx idx 0)))
        (set_tile "newname" newname)
        (set_tile "props" (cond ((= (ed:c1:cfg-get cfg "props") "keep") "p_keep")
                                ((= (ed:c1:cfg-get cfg "props") "bylayer") "p_bylayer")
                                (T "p_none")))
        ;; 버튼에서는 값만 읽고 바꾼다 (도면 수정 금지 — 대화창 철칙)
        (action_tile "src" "(setq sel (ed:LMG:read-sel shown sel)) (ed:LMG:show-cnt sel)")
        (action_tile "find" "(setq sel (ed:LMG:read-sel shown sel) find $value shown (ed:LMG:filter all find)) (ed:LMG:fill shown sel)")
        (action_tile "dofind" "(setq sel (ed:LMG:read-sel shown sel) find (get_tile \"find\") shown (ed:LMG:filter all find)) (ed:LMG:fill shown sel)")
        (action_tile "all" "(foreach x shown (if (not (ed:LMG:has x sel)) (setq sel (append sel (list x))))) (ed:LMG:fill shown sel)")
        (action_tile "none" "(setq sel nil) (ed:LMG:fill shown sel)")
        (action_tile "pick" "(setq sel (ed:LMG:read-sel shown sel) newname (get_tile \"newname\") find (get_tile \"find\") cfg (ed:LMG:read cfg tgts)) (done_dialog 2)")
        (action_tile "accept"
          "(setq sel (ed:LMG:read-sel shown sel) newname (get_tile \"newname\") err (ed:LMG:check sel (ed:LMG:target tgts newname) newname)) (if err (set_tile \"msg\" err) (progn (setq cfg (ed:LMG:read cfg tgts) newname (ed:LMG:target tgts newname)) (done_dialog 1)))")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog))
        (unload_dialog id)
        (if (= st 2)
          ;; 창이 닫힌 뒤 도면에서 선택 → 같은 값으로 창 다시 열기
          (progn
            (setq added (ed:LMG:pick-layers))
            (foreach x added (if (not (ed:LMG:has x sel)) (setq sel (append sel (list x)))))
            (if added (ed:c1:say (strcat "[ED_LMG] 추가: " (ed:LMG:join added)))))
          (setq again nil)))))
  (setq ed:LMG:*tmp* (ed:c1:dcl-delete ed:LMG:*tmp*))
  (list st cfg sel newname)
)

;;; ---------- 병합 (창이 닫힌 뒤 실행) ----------

;;; [호환 구역] 레이어 잠금 읽기·쓰기 — entmod 방식 (LT 2027 진단 T1)
(defun ed:LMG:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name))
       (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LMG:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e)
            fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 레이어의 색·선종류·선가중치 (보이던 모양 고정용): (list 색번호 트루컬러또는nil 선종류 선가중치)
(defun ed:LMG:layer-props (name / ed)
  (setq ed (entget (tblobjname "LAYER" name)))
  (list (abs (cdr (assoc 62 ed))) (cdr (assoc 420 ed)) (cdr (assoc 6 ed)) (cdr (assoc 370 ed)))
)

;;; [호환 구역] 객체 색 — 색 번호(256=ByLayer) / 트루컬러
(defun ed:LMG:set-color-idx (o idx / c)
  (ed:LMG:try '(lambda ()
                 (setq c (vla-get-TrueColor o))
                 (vla-put-ColorIndex c idx)
                 (vla-put-TrueColor o c))
              nil)
)
(defun ed:LMG:set-color-rgb (o tc / c)
  (ed:LMG:try '(lambda ()
                 (setq c (vla-get-TrueColor o))
                 (vla-SetRGB c (lsh tc -16) (logand (lsh tc -8) 255) (logand tc 255))
                 (vla-put-TrueColor o c))
              nil)
)

;;; 객체 하나를 target 으로 옮기고 특성 처리. lp = 옛 레이어 특성(보이던 모양 고정용). 성공하면 T
(defun ed:LMG:move-obj (o target mode lp / ok)
  (setq ok (ed:LMG:try 'vla-put-Layer (list o target)))
  (if ok
    (cond
      ((= mode "keep")
        ;; ByLayer 였던 특성만 옛 레이어 값으로 고정
        (if (= (vla-get-ColorMethod (vla-get-TrueColor o)) 192)
          (if (cadr lp) (ed:LMG:set-color-rgb o (cadr lp)) (ed:LMG:set-color-idx o (car lp))))
        (if (= (strcase (vla-get-Linetype o)) "BYLAYER")
          (ed:LMG:try 'vla-put-Linetype (list o (caddr lp))))
        (if (= (vla-get-Lineweight o) -1)
          (ed:LMG:try 'vla-put-Lineweight (list o (nth 3 lp)))))
      ((= mode "bylayer")
        (ed:LMG:set-color-idx o 256)
        (ed:LMG:try 'vla-put-Linetype (list o "ByLayer"))
        (ed:LMG:try 'vla-put-Lineweight (list o -1))
        (ed:LMG:try 'vla-put-EntityTransparency (list o "ByLayer")))))
  ok
)

;;; 병합 실행: 모델·배치·블록 정의(외부참조 제외)·블록 속성 안의 객체를 모두 옮기고 원래 레이어 삭제
(defun ed:LMG:merge (sel target cfg / doc layers mode usel lps tlock moved fail
                                       nm o deleted delfail cur r wasl)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object))
        layers (vla-get-Layers doc)
        mode (ed:c1:cfg-get cfg "props")
        usel (mapcar 'strcase sel)
        moved 0 fail 0)
  ;; 1. 합칠 레이어 준비 (없으면 만듦)
  (if (not (tblsearch "LAYER" target))
    (if (ed:LMG:try 'vla-Add (list layers target))
      (ed:c1:say (strcat "[ED_LMG] 새 레이어 [" target "]를 만들었습니다"))
      (progn (ed:c1:say (strcat "[ED_LMG] 레이어 [" target "]를 만들지 못했습니다")) (setq target nil))))
  (if target
    (progn
      (setq target (cdr (assoc 2 (tblsearch "LAYER" target))))
      ;; 2. 모양 고정용 옛 레이어 특성 기록, 잠긴 레이어는 잠깐 풂
      (foreach s sel
        (setq lps (cons (cons (strcase s) (ed:LMG:layer-props s)) lps))
        (if (ed:LMG:locked-p s)
          (progn (setq wasl (cons (strcase s) wasl)) (ed:LMG:lock-set s nil))))
      (setq tlock (ed:LMG:locked-p target))
      (if tlock (ed:LMG:lock-set target nil))
      ;; 3. 모든 블록(모델·배치 포함)의 객체를 돌며 옮기기
      (vlax-for b (vla-get-Blocks doc)
        (if (eq (vla-get-IsXRef b) :vlax-false)
          (vlax-for o b
            (setq nm (strcase (vla-get-Layer o)))
            (if (member nm usel)
              (if (ed:LMG:move-obj o target mode (cdr (assoc nm lps)))
                (setq moved (1+ moved))
                (setq fail (1+ fail))))
            ;; 블록 속성(ATTRIB)은 블록 참조에 딸려 있어 따로 돌아야 함
            (if (and (= (vla-get-ObjectName o) "AcDbBlockReference")
                     (eq (vla-get-HasAttributes o) :vlax-true))
              (foreach a (vlax-invoke o 'GetAttributes)
                (setq nm (strcase (vla-get-Layer a)))
                (if (member nm usel)
                  (if (ed:LMG:move-obj a target mode (cdr (assoc nm lps)))
                    (setq moved (1+ moved))
                    (setq fail (1+ fail)))))))))
      ;; 4. 현재 레이어가 병합 대상이면 합칠 레이어로 바꿈 (setvar 대신 vla — ed:c1:end 가 되돌리지 않도록)
      (setq cur (strcase (getvar "CLAYER")))
      (if (member cur usel)
        (if (ed:LMG:try 'vla-put-ActiveLayer (list doc (vla-item layers target)))
          (ed:c1:say (strcat "[ED_LMG] 현재 레이어를 [" target "]로 바꿨습니다"))
          (ed:c1:say "[ED_LMG] 현재 레이어를 바꾸지 못했습니다 (합칠 레이어가 동결되어 있는지 확인)")))
      ;; 5. 원래 레이어 삭제
      (foreach s sel
        (setq r (vl-catch-all-apply 'vla-item (list layers s)))
        (if (and (not (vl-catch-all-error-p r)) (ed:LMG:try 'vla-Delete (list r)))
          (setq deleted (append deleted (list s)))
          (progn
            (setq delfail (append delfail (list s)))
            ;; 삭제하지 못했으면 잠겨 있던 레이어는 다시 잠금
            (if (member (strcase s) wasl) (ed:LMG:lock-set s T)))))
      (if tlock (ed:LMG:lock-set target T))
      ;; 6. 블록 정의를 고쳤으므로 다시 그리기
      (vl-catch-all-apply 'vla-Regen (list doc acActiveViewport))
      ;; 7. 결과 보고
      (ed:c1:say (strcat "[ED_LMG] " (ed:LMG:join sel) " → " target))
      (ed:c1:say (strcat "[ED_LMG] 옮긴 객체 " (itoa moved) " / 옮기지 못한 객체 " (itoa fail)
                         " / 삭제한 레이어 " (itoa (length deleted))))
      (if delfail
        (ed:c1:say (strcat "[ED_LMG] 삭제하지 못한 레이어: " (ed:LMG:join delfail)
                           " (다른 곳에서 쓰이는 중 — 객체는 옮겨졌습니다)")))))
  (princ)
)

;;; 명령
(defun c:ED_LMG (/ *error* st cfg res run sel)
  (defun *error* (msg)
    (setq ed:LMG:*tmp* (ed:c1:dcl-delete ed:LMG:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LMG] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LMG" ed:LMG:*defaults*) run T)
  (while run
    (setq res (ed:LMG:dialog cfg sel)
          cfg (cadr res)
          sel (caddr res))
    (if (= (car res) 1)
      (progn
        (ed:c1:cfg-save "ED_LMG" cfg)
        (setq st (ed:c1:begin '("CMDECHO")))
        (setvar "CMDECHO" 0)
        (ed:LMG:merge sel (nth 3 res) cfg)
        (setq st (ed:c1:end st)
              sel nil)
        ;; 창 다시 띄움. 스크립트 실행 중(CMDACTIVE 4)에는 한 번만
        (if (= 4 (logand 4 (getvar "CMDACTIVE"))) (setq run nil)))
      (setq run nil)))
  (princ)
)

(prompt "\n[ED] 레이어 병합 로드 완료 — 명령: ED_LMG")
(princ)
