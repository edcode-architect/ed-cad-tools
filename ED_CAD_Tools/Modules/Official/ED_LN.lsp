;;;@ID        ED_LN
;;;@이름      꺼진 레이어 켜기
;;;@분류      Layer
;;;@명령      ED_LN
;;;@유형      B
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 꺼진 레이어 목록을 보여 주고, 고른 레이어만 또는 전부를 켭니다.
;;; 사용법 : ED_LN → 대화창
;;;   목록에서 여러 개 선택(Ctrl·Shift + 클릭), [검색] 글자가 든 레이어만 보기
;;;   [선택 레이어 켜기] 고른 레이어만 / [꺼진 레이어 전부 켜기] 목록 조건의 꺼진 레이어 전부
;;;   '외부참조 레이어도 목록에 표시' 체크 시 외부참조 레이어 포함
;;;   (동결) 표시 레이어는 켜도 동결을 풀기 전까지 보이지 않습니다.
;;; 기억   : 외부참조 표시·창 다시 보이기 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 한 번의 켜기가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   xref   : 1 = 외부참조 레이어도 목록에 표시
;;;   reopen : 1 = 완료 후 창 다시 보이기
(setq ed:LN:*defaults* '(("xref" . "0") ("reopen" . "1")))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다 (별도 .dcl 파일 없음)
(setq ed:LN:*dcl*
  '("ed_ln : dialog {"
    "  label = \"꺼진 레이어 켜기 (ED_LN)\";"
    "  : boxed_column {"
    "    label = \"꺼진 레이어 (여러 개: Ctrl·Shift + 클릭)\";"
    "    : row {"
    "      : edit_box { key = \"find\"; label = \"검색\"; edit_width = 22; }"
    "      : button { key = \"dofind\"; label = \"찾기\"; width = 8; }"
    "    }"
    "    : text { label = \"글자가 든 레이어만 보입니다. 쉼표로 여러 개, 비우면 전체.\"; }"
    "    : list_box { key = \"src\"; multiple_select = true; height = 18; width = 48; }"
    "    : row {"
    "      : button { key = \"all\"; label = \"보이는 것 모두 선택\"; }"
    "      : button { key = \"none\"; label = \"선택 모두 해제\"; }"
    "    }"
    "    : text { key = \"cnt\"; width = 48; }"
    "  }"
    "  : toggle { key = \"xref\"; label = \"외부참조 레이어도 목록에 표시\"; }"
    "  : toggle { key = \"reopen\"; label = \"완료 후 창 다시 보이기\"; }"
    "  : text { label = \"(동결) 표시 레이어는 켜도 동결을 풀기 전까지 보이지 않습니다.\"; }"
    "  : text { key = \"msg\"; width = 52; }"
    "  : row {"
    "    : button { key = \"onsel\"; label = \"선택 레이어 켜기\"; is_default = true; }"
    "    : button { key = \"onall\"; label = \"꺼진 레이어 전부 켜기\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))

;;; ---------- 보조 함수 ----------

(defun ed:LN:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

(defun ed:LN:has (name lst) (member (strcase name) (mapcar 'strcase lst)))

;;; 꺼진 레이어 이름 (가나다순). xref 가 "1" 이면 외부참조 레이어 포함
(defun ed:LN:off-layers (xref / rec first nm out)
  (setq first T)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil nm (cdr (assoc 2 rec)))
    (if (and (< (cdr (assoc 62 rec)) 0)
             (or (= xref "1") (not (wcmatch nm "*|*"))))
      (setq out (cons nm out))))
  (acad_strlsort out)
)

(defun ed:LN:frozen-p (name / rec)
  (and (setq rec (tblsearch "LAYER" name)) (= 1 (logand 1 (cdr (assoc 70 rec)))))
)

;;; 목록에 보이는 글자 (동결이면 표시)
(defun ed:LN:label (name) (if (ed:LN:frozen-p name) (strcat name "  (동결)") name))

;;; 검색: 쉼표로 나눈 글자 중 하나라도 이름에 들어 있으면 보임 (대소문자 무시)
(defun ed:LN:filter (all txt / terms pos out)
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
(defun ed:LN:read-sel (shown sel / v idx i)
  (setq v (get_tile "src")
        idx (if (and v (/= v "")) (read (strcat "(" v ")")))
        i 0)
  (foreach nm shown
    (if (member i idx)
      (if (not (ed:LN:has nm sel)) (setq sel (append sel (list nm))))
      (setq sel (vl-remove-if '(lambda (x) (= (strcase x) (strcase nm))) sel)))
    (setq i (1+ i)))
  sel
)

;;; 목록 상자를 shown 으로 채우고 sel 에 든 항목을 선택 표시
(defun ed:LN:fill (shown sel / i s)
  (start_list "src")
  (mapcar 'add_list (mapcar 'ed:LN:label shown))
  (end_list)
  (setq i 0 s "")
  (foreach nm shown
    (if (ed:LN:has nm sel) (setq s (strcat s (if (= s "") "" " ") (itoa i))))
    (setq i (1+ i)))
  (set_tile "src" s)
  (ed:LN:show-cnt sel)
)

(defun ed:LN:show-cnt (sel)
  (set_tile "cnt" (if sel
                    (strcat "선택 " (itoa (length sel)) "개: " (ed:LN:join sel))
                    "선택한 레이어 없음"))
)

;;; ---------- 대화창 ----------
;;; 돌려주는 값: (list 상태 설정 켤레이어목록)  상태 1=선택 켜기, 3=전부 켜기, 0=취소
(defun ed:LN:dialog (cfg / id st all shown sel find xref)
  (setq st 0 find "" xref (ed:c1:cfg-get cfg "xref")
        all (ed:LN:off-layers xref)
        shown all)
  (setq ed:LN:*tmp* (ed:c1:dcl-write ed:LN:*dcl*))
  (cond
    ((null ed:LN:*tmp*) (ed:c1:say "[ED_LN] 대화창 파일을 만들 수 없습니다."))
    ((and (< (setq id (load_dialog ed:LN:*tmp*)) 0) T)
      (ed:c1:say "[ED_LN] 대화창을 열 수 없습니다."))
    ((not (new_dialog "ed_ln" id))
      (unload_dialog id)
      (ed:c1:say "[ED_LN] 대화창을 열 수 없습니다."))
    (T
      (set_tile "find" find)
      (set_tile "xref" xref)
      (set_tile "reopen" (ed:c1:cfg-get cfg "reopen"))
      (ed:LN:fill shown sel)
      ;; 버튼에서는 값만 읽고 바꾼다 (도면 수정 금지 — 대화창 철칙)
      (action_tile "src" "(setq sel (ed:LN:read-sel shown sel)) (ed:LN:show-cnt sel)")
      (action_tile "find" "(setq sel (ed:LN:read-sel shown sel) find $value shown (ed:LN:filter all find)) (ed:LN:fill shown sel)")
      (action_tile "dofind" "(setq sel (ed:LN:read-sel shown sel) find (get_tile \"find\") shown (ed:LN:filter all find)) (ed:LN:fill shown sel)")
      (action_tile "all" "(foreach x shown (if (not (ed:LN:has x sel)) (setq sel (append sel (list x))))) (ed:LN:fill shown sel)")
      (action_tile "none" "(setq sel nil) (ed:LN:fill shown sel)")
      (action_tile "xref" "(setq sel (ed:LN:read-sel shown sel) xref $value all (ed:LN:off-layers xref) sel (vl-remove-if-not '(lambda (x) (ed:LN:has x all)) sel) shown (ed:LN:filter all find)) (ed:LN:fill shown sel)")
      (action_tile "onsel"
        "(setq sel (ed:LN:read-sel shown sel)) (if sel (progn (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg \"xref\" (get_tile \"xref\")) \"reopen\" (get_tile \"reopen\"))) (done_dialog 1)) (set_tile \"msg\" \"켤 레이어를 하나 이상 선택하세요.\"))")
      (action_tile "onall"
        "(setq sel all cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg \"xref\" (get_tile \"xref\")) \"reopen\" (get_tile \"reopen\"))) (done_dialog 3)")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog))
      (unload_dialog id)))
  (setq ed:LN:*tmp* (ed:c1:dcl-delete ed:LN:*tmp*))
  (list st cfg sel)
)

;;; ---------- 켜기 (창이 닫힌 뒤 실행) ----------
(defun ed:LN:turn-on (names / lays r n fail frz)
  (setq lays (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object)))
        n 0 fail 0 frz 0)
  (foreach nm names
    (setq r (vl-catch-all-apply 'vla-item (list lays nm)))
    (if (or (vl-catch-all-error-p r)
            (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-LayerOn (list r :vlax-true))))
      (setq fail (1+ fail))
      (progn
        (setq n (1+ n))
        (if (ed:LN:frozen-p nm) (setq frz (1+ frz))))))
  (ed:c1:say (strcat "[ED_LN] 켠 레이어 " (itoa n)
                     (if (> fail 0) (strcat " / 실패 " (itoa fail)) "")
                     (if (<= n 5) (strcat ": " (ed:LN:join names)) "")))
  (if (> frz 0)
    (ed:c1:say (strcat "[ED_LN] 그중 " (itoa frz) "개는 동결되어 있어 보이지 않습니다 (동결 해제: LAYTHW 또는 레이어 특성 관리자)")))
)

;;; 명령
(defun c:ED_LN (/ *error* st cfg res run)
  (defun *error* (msg)
    (setq ed:LN:*tmp* (ed:c1:dcl-delete ed:LN:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LN" ed:LN:*defaults*) run T)
  (while run
    (if (null (ed:LN:off-layers "1"))
      (progn
        (ed:c1:say "[ED_LN] 꺼진 레이어가 없습니다.")
        (setq run nil))
      (progn
        (setq res (ed:LN:dialog cfg)
              cfg (cadr res))
        (if (member (car res) '(1 3))
          (progn
            (ed:c1:cfg-save "ED_LN" cfg)
            (setq st (ed:c1:begin '("CMDECHO")))
            (setvar "CMDECHO" 0)
            (ed:LN:turn-on (caddr res))
            (setq st (ed:c1:end st))
            (if (/= "1" (ed:c1:cfg-get cfg "reopen")) (setq run nil)))
          (setq run nil)))))
  (princ)
)

(prompt "\n[ED] 꺼진 레이어 켜기 로드 완료 — 명령: ED_LN")
(princ)
