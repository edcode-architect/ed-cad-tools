;;;@ID        ED_TMG
;;;@이름      문자 스타일 병합
;;;@분류      Text
;;;@명령      ED_TMG
;;;@유형      B
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 병합한 뒤 대화창이 다시 뜸 (목록 새로 읽음, [종료] = 끝, 스크립트 실행 중에는 한 번만, 관리자 2026-11-11) / 0.1.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴·@상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 여러 문자 스타일을 한 스타일로 합침(ED_LMG 방식 대화창), 치수·다중지시선 스타일 포함, 병합한 스타일 삭제
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 문자 스타일을 한 스타일로 합치고, 비게 된 스타일을 삭제합니다 (ED_LMG 레이어 병합과 같은 방식).
;;; 사용법 : ED_TMG (별칭 TMG) → 대화창
;;;   1. 병합할 스타일 : 목록에서 여러 개 선택 (Ctrl·Shift + 클릭)
;;;                      [검색] 글자가 든 스타일만 보기 (쉼표로 여러 개)
;;;                      [도면에서 선택] 창을 잠깐 닫고 문자를 골라 그 스타일을 추가
;;;      목록에는 스타일마다 글꼴(+큰글꼴)을 함께 보여 줍니다.
;;;   2. 합칠 스타일   : 목록에서 고름 (도면에 있는 스타일)
;;;   3. 선택          : MTEXT 안에 따로 지정된 글꼴(\f·\F) 지우기 / 병합한 스타일 삭제(기본 켬)
;;;   [확인] → 창이 닫히고 병합 → 창이 다시 뜸 (다음 병합). [종료] = 끝.
;;; 바꾸는 곳: 모델·배치·블록 정의 안의 TEXT·MTEXT·속성 정의·블록 속성·다중지시선·치수의 문자 스타일,
;;;            치수 스타일·다중지시선 스타일의 문자 스타일, 현재 문자 스타일
;;;            잠긴 레이어는 잠깐 풀었다가 다시 잠급니다. 외부참조 안은 바꾸지 않습니다.
;;; 문자 높이·폭 비율: 각 문자의 값이 그대로 남습니다 (스타일 고정 높이가 다르면 새 문자부터 달라짐).
;;; 기억   : 합칠 스타일·선택 2가지는 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 한 번의 병합(스타일 삭제 포함)이 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TMG: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TMG — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   target : 마지막으로 고른 합칠 스타일 / nofont : 1 = MTEXT 안 글꼴 지정 지우기 / purge : 1 = 병합한 스타일 삭제
(setq ed:TMG:*defaults* '(("target" . "Standard") ("nofont" . "0") ("purge" . "1")))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다
(setq ed:TMG:*dcl*
  '("ed_tmg : dialog {"
    "  label = \"문자 스타일 병합 (ED_TMG)\";"
    "  : row {"
    "    : boxed_column {"
    "      label = \"1. 병합할 스타일 (여러 개: Ctrl·Shift + 클릭)\";"
    "      : row {"
    "        : edit_box { key = \"find\"; label = \"검색\"; edit_width = 22; }"
    "        : button { key = \"dofind\"; label = \"찾기\"; width = 8; }"
    "      }"
    "      : text { label = \"글자가 든 스타일만 보입니다. 쉼표로 여러 개, 비우면 전체.\"; }"
    "      : list_box { key = \"src\"; multiple_select = true; height = 18; width = 56; }"
    "      : row {"
    "        : button { key = \"pick\"; label = \"도면에서 선택\"; }"
    "        : button { key = \"all\"; label = \"보이는 것 모두 선택\"; }"
    "        : button { key = \"none\"; label = \"선택 모두 해제\"; }"
    "      }"
    "      : text { key = \"cnt\"; width = 56; }"
    "    }"
    "    : column {"
    "      : boxed_column {"
    "        label = \"2. 합칠 스타일\";"
    "        : popup_list { key = \"tgt\"; width = 40; }"
    "        : text { key = \"tgtfont\"; width = 40; }"
    "      }"
    "      : boxed_column {"
    "        label = \"3. 선택\";"
    "        : toggle { key = \"nofont\"; label = \"MTEXT 안에 따로 지정된 글꼴 지우기\"; }"
    "        : toggle { key = \"purge\"; label = \"병합한 스타일 삭제\"; }"
    "      }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 90; }"
    "  : text { label = \"[확인] = 병합한 뒤 창이 다시 뜹니다. [종료] = 끝.\"; }"
    "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
    "}"))

;;; ---------- 보조 함수 (ED_LMG 방식) ----------
(defun ed:TMG:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

(defun ed:TMG:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

(defun ed:TMG:has (name lst) (member (strcase name) (mapcar 'strcase lst)))

;;; 도면의 문자 스타일 이름 (외부참조·모양 파일 스타일 제외, 가나다순)
(defun ed:TMG:styles (/ rec out first nm)
  (setq first T out nil)
  (while (setq rec (tblnext "STYLE" first))
    (setq first nil nm (cdr (assoc 2 rec)))
    (if (and nm (/= nm "") (not (wcmatch nm "*|*")) (= 0 (logand 1 (cdr (assoc 70 rec)))))
      (setq out (cons nm out))))
  (acad_strlsort out)
)

;;; 스타일 글꼴 안내 "romans.shx + whgtxt.shx"
(defun ed:TMG:font-of (nm / r b)
  (setq r (tblsearch "STYLE" nm))
  (if r
    (progn
      (setq b (cdr (assoc 4 r)))
      (strcat (cdr (assoc 3 r)) (if (and b (/= b "")) (strcat " + " b) "")))
    ""))

;;; 목록에 보일 글: "스타일  (글꼴)"
(defun ed:TMG:row (nm) (strcat nm "   (" (ed:TMG:font-of nm) ")"))

(defun ed:TMG:filter (all txt / terms pos out)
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

(defun ed:TMG:read-sel (shown sel / v idx i)
  (setq v (get_tile "src")
        idx (if (and v (/= v "")) (read (strcat "(" v ")")))
        i 0)
  (foreach nm shown
    (if (member i idx)
      (if (not (ed:TMG:has nm sel)) (setq sel (append sel (list nm))))
      (setq sel (vl-remove-if '(lambda (x) (= (strcase x) (strcase nm))) sel)))
    (setq i (1+ i)))
  sel
)

(defun ed:TMG:fill (shown sel / i s)
  (start_list "src")
  (mapcar '(lambda (nm) (add_list (ed:TMG:row nm))) shown)
  (end_list)
  (setq i 0 s "")
  (foreach nm shown
    (if (ed:TMG:has nm sel) (setq s (strcat s (if (= s "") "" " ") (itoa i))))
    (setq i (1+ i)))
  (set_tile "src" s)
  (ed:TMG:show-cnt sel)
)

(defun ed:TMG:show-cnt (sel)
  (set_tile "cnt" (if sel (strcat "선택 " (itoa (length sel)) "개: " (ed:TMG:join sel)) "선택한 스타일 없음"))
)

(defun ed:TMG:check (sel tgt)
  (cond
    ((null sel) "병합할 스타일을 하나 이상 선택하세요.")
    ((or (null tgt) (= tgt "")) "합칠 스타일을 선택하세요.")
    ((ed:TMG:has tgt sel) (strcat "합칠 스타일 [" tgt "]가 병합할 목록에 들어 있습니다. 목록에서 빼세요."))
    (T nil))
)

(defun ed:TMG:read (cfg tgts)
  (setq cfg (ed:c1:cfg-set cfg "target" (nth (atoi (get_tile "tgt")) tgts))
        cfg (ed:c1:cfg-set cfg "nofont" (get_tile "nofont")))
  (ed:c1:cfg-set cfg "purge" (get_tile "purge"))
)

;;; 도면에서 선택: 고른 문자들의 스타일
(defun ed:TMG:pick-styles (/ ss i e o nm out)
  (ed:c1:say "[ED_TMG] 병합할 스타일의 문자를 선택하세요 (Enter = 창으로 돌아가기)")
  (if (setq ss (ssget '((0 . "TEXT,MTEXT,ATTDEF,MULTILEADER,DIMENSION"))))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
              nm (ed:TMG:style-of o))
        (if (and nm (not (wcmatch nm "*|*")) (not (ed:TMG:has nm out)))
          (setq out (append out (list nm)))))))
  out
)

;;; 객체 종류별 문자 스타일 속성 (get put) — 종류로 고름
;;;  다중지시선·치수의 StyleName 은 다중지시선 스타일·치수 스타일 이름이라 쓰면 안 됨
(defun ed:TMG:prop (o / on)
  (setq on (vl-catch-all-apply 'vla-get-ObjectName (list o)))
  (cond
    ((not (= (type on) 'STR)) nil)
    ((member on '("AcDbText" "AcDbMText" "AcDbAttribute" "AcDbAttributeDefinition"))
      '(vla-get-StyleName vla-put-StyleName))
    ((= on "AcDbMLeader") '(vla-get-TextStyleName vla-put-TextStyleName))
    ((wcmatch on "AcDb*Dimension") '(vla-get-TextStyle vla-put-TextStyle))
    (T nil))
)

;;; 객체의 문자 스타일 이름 / 없으면 nil
(defun ed:TMG:style-of (o / p r)
  (if (setq p (ed:TMG:prop o))
    (progn
      (setq r (vl-catch-all-apply (car p) (list o)))
      (if (= (type r) 'STR) r)))
)

;;; ---------- 대화창 ----------
(defun ed:TMG:dialog (cfg sel / id st all shown tgts idx again find err added)
  (setq again T st 0 find "")
  (setq ed:TMG:*tmp* (ed:c1:dcl-write ed:TMG:*dcl*))
  (if (null ed:TMG:*tmp*)
    (progn (ed:c1:say "[ED_TMG] 대화창 파일을 만들 수 없습니다.") (setq again nil)))
  (while again
    (setq all (ed:TMG:styles)
          tgts all
          shown (ed:TMG:filter all find)
          sel (vl-remove-if-not '(lambda (x) (ed:TMG:has x all)) sel)
          id (load_dialog ed:TMG:*tmp*))
    (if (or (< id 0) (not (new_dialog "ed_tmg" id)))
      (progn
        (if (>= id 0) (unload_dialog id))
        (ed:c1:say "[ED_TMG] 대화창을 열 수 없습니다.")
        (setq again nil st 0))
      (progn
        (set_tile "find" find)
        (ed:TMG:fill shown sel)
        (start_list "tgt")
        (mapcar 'add_list tgts)
        (end_list)
        (setq idx (vl-position (strcase (ed:c1:cfg-get cfg "target")) (mapcar 'strcase tgts)))
        (set_tile "tgt" (itoa (if idx idx 0)))
        (set_tile "tgtfont" (strcat "글꼴: " (ed:TMG:font-of (nth (if idx idx 0) tgts))))
        (set_tile "nofont" (ed:c1:cfg-get cfg "nofont"))
        (set_tile "purge" (ed:c1:cfg-get cfg "purge"))
        ;; 버튼에서는 값만 읽고 바꾼다 (도면 수정 금지 — 대화창 철칙)
        (action_tile "src" "(setq sel (ed:TMG:read-sel shown sel)) (ed:TMG:show-cnt sel)")
        (action_tile "tgt" "(set_tile \"tgtfont\" (strcat \"글꼴: \" (ed:TMG:font-of (nth (atoi $value) tgts))))")
        (action_tile "find" "(setq sel (ed:TMG:read-sel shown sel) find $value shown (ed:TMG:filter all find)) (ed:TMG:fill shown sel)")
        (action_tile "dofind" "(setq sel (ed:TMG:read-sel shown sel) find (get_tile \"find\") shown (ed:TMG:filter all find)) (ed:TMG:fill shown sel)")
        (action_tile "all" "(foreach x shown (if (not (ed:TMG:has x sel)) (setq sel (append sel (list x))))) (ed:TMG:fill shown sel)")
        (action_tile "none" "(setq sel nil) (ed:TMG:fill shown sel)")
        (action_tile "pick" "(setq sel (ed:TMG:read-sel shown sel) find (get_tile \"find\") cfg (ed:TMG:read cfg tgts)) (done_dialog 2)")
        (action_tile "accept"
          "(setq sel (ed:TMG:read-sel shown sel) err (ed:TMG:check sel (nth (atoi (get_tile \"tgt\")) tgts))) (if err (set_tile \"msg\" err) (progn (setq cfg (ed:TMG:read cfg tgts)) (done_dialog 1)))")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog))
        (unload_dialog id)
        (if (= st 2)
          (progn
            (setq added (ed:TMG:pick-styles))
            (foreach x added (if (not (ed:TMG:has x sel)) (setq sel (append sel (list x)))))
            (if added (ed:c1:say (strcat "[ED_TMG] 추가: " (ed:TMG:join added)))))
          (setq again nil)))))
  (setq ed:TMG:*tmp* (ed:c1:dcl-delete ed:TMG:*tmp*))
  (list st cfg sel)
)

;;; ---------- 병합 (창이 닫힌 뒤 실행) ----------

;;; [호환 구역] 레이어 잠금 읽기·쓰기 — entmod 방식 (ED_LMG와 같음)
(defun ed:TMG:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e)
            fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 잠긴 레이어 이름 목록
(defun ed:TMG:locked-layers (/ rec out first)
  (setq first T out nil)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil)
    (if (and (= 4 (logand 4 (cdr (assoc 70 rec)))) (not (wcmatch (cdr (assoc 2 rec)) "*|*")))
      (setq out (cons (cdr (assoc 2 rec)) out))))
  out
)

;;; MTEXT 글꼴 지정(\f… ; \F… ;) 지우기
(defun ed:TMG:strip-font (s / out i n c j)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "\\") (< i n) (= (substr s (1+ i) 1) "\\"))
        (setq out (strcat out "\\\\") i (+ i 2)))
      ((and (= c "\\") (< i n) (member (substr s (1+ i) 1) '("f" "F")))
        (setq j (vl-string-search ";" s i))
        (setq i (if j (+ j 2) (1+ n))))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)

;;; 객체 하나: 스타일이 병합 대상이면 target 으로. 바꿨으면 T
(defun ed:TMG:fix-obj (o usel target nofont / p nm ok s ns)
  (setq ok nil p (ed:TMG:prop o))
  (if p
    (progn
      (setq nm (vl-catch-all-apply (car p) (list o)))
      (if (and (= (type nm) 'STR) (member (strcase nm) usel))
        (setq ok (ed:TMG:try (cadr p) (list o target))))))
  ;; MTEXT·다중지시선 안 글꼴 지정 지우기 (선택)
  (if (and nofont (member (vla-get-ObjectName o) '("AcDbMText" "AcDbMLeader")))
    (progn
      (setq s (vl-catch-all-apply 'vla-get-TextString (list o)))
      (if (and (= (type s) 'STR) (or (vl-string-search "\\f" s) (vl-string-search "\\F" s)))
        (progn
          (setq ns (ed:TMG:strip-font s))
          (if (/= ns s) (ed:TMG:try 'vla-put-TextString (list o ns)))))))
  ok
)

(defun ed:TMG:merge (sel target cfg / doc usel nofont locked moved fail tst e ed r deleted delfail dsn mln)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object))
        usel (mapcar 'strcase sel)
        nofont (= "1" (ed:c1:cfg-get cfg "nofont"))
        moved 0 fail 0 dsn 0 mln 0)
  (setq target (cdr (assoc 2 (tblsearch "STYLE" target)))
        tst (tblobjname "STYLE" target))
  ;; 1. 잠긴 레이어 잠깐 풀기
  (setq locked (ed:TMG:locked-layers))
  (foreach l locked (ed:TMG:lock-set l nil))
  ;; 2. 모든 블록(모델·배치 포함, 외부참조 제외)의 객체
  (vlax-for b (vla-get-Blocks doc)
    (if (eq (vla-get-IsXRef b) :vlax-false)
      (vlax-for o b
        (if (ed:TMG:style-of o)
          (if (member (strcase (ed:TMG:style-of o)) usel)
            (if (ed:TMG:fix-obj o usel target nofont) (setq moved (1+ moved)) (setq fail (1+ fail)))
            (if nofont (ed:TMG:fix-obj o usel target nofont))))
        (if (and (= (vla-get-ObjectName o) "AcDbBlockReference")
                 (eq (vla-get-HasAttributes o) :vlax-true))
          (foreach a (vlax-invoke o 'GetAttributes)
            (if (and (ed:TMG:style-of a) (member (strcase (ed:TMG:style-of a)) usel))
              (if (ed:TMG:fix-obj a usel target nofont) (setq moved (1+ moved)) (setq fail (1+ fail)))))))))
  ;; 3. 치수 스타일의 문자 스타일 (그룹 340 = 문자 스타일 핸들)
  (setq r (tblnext "DIMSTYLE" T))
  (while r
    (setq e (tblobjname "DIMSTYLE" (cdr (assoc 2 r))) ed (entget e))
    (if (and (assoc 340 ed)
             (member (strcase (cdr (assoc 2 (entget (cdr (assoc 340 ed)))))) usel)
             (entmod (subst (cons 340 tst) (assoc 340 ed) ed)))
      (setq dsn (1+ dsn)))
    (setq r (tblnext "DIMSTYLE")))
  ;; 4. 다중지시선 스타일의 문자 스타일
  (setq r (vl-catch-all-apply 'vla-item (list (vla-get-Dictionaries doc) "ACAD_MLEADERSTYLE")))
  (if (not (vl-catch-all-error-p r))
    (vlax-for m r
      (setq e (vl-catch-all-apply 'vla-get-TextStyle (list m)))
      (if (and (= (type e) 'STR) (member (strcase e) usel) (ed:TMG:try 'vla-put-TextStyle (list m target)))
        (setq mln (1+ mln)))))
  ;; 5. 현재 문자 스타일이 병합 대상이면 합칠 스타일로 (setvar 대신 vla — ed:c1:end 가 되돌리지 않도록)
  (if (member (strcase (getvar "TEXTSTYLE")) usel)
    (ed:TMG:try 'vla-put-ActiveTextStyle (list doc (vla-item (vla-get-TextStyles doc) target))))
  ;; 6. 잠금 되돌리기
  (foreach l locked (ed:TMG:lock-set l T))
  ;; 7. 병합한 스타일 삭제 (선택)
  (if (= "1" (ed:c1:cfg-get cfg "purge"))
    (foreach s sel
      (setq r (vl-catch-all-apply 'vla-item (list (vla-get-TextStyles doc) s)))
      (if (and (not (vl-catch-all-error-p r)) (ed:TMG:try 'vla-Delete (list r)))
        (setq deleted (append deleted (list s)))
        (setq delfail (append delfail (list s))))))
  (vl-catch-all-apply 'vla-Regen (list doc acAllViewports))
  ;; 8. 결과
  (ed:c1:say (strcat "[ED_TMG] " (ed:TMG:join sel) " → " target))
  (ed:c1:say (strcat "[ED_TMG] 바꾼 문자 " (itoa moved) " / 바꾸지 못한 문자 " (itoa fail)
                     " / 치수 스타일 " (itoa dsn) " / 다중지시선 스타일 " (itoa mln)
                     (if (= "1" (ed:c1:cfg-get cfg "purge")) (strcat " / 삭제한 스타일 " (itoa (length deleted))) "")))
  (if delfail
    (ed:c1:say (strcat "[ED_TMG] 삭제하지 못한 스타일: " (ed:TMG:join delfail)
                       " (Standard이거나 표 스타일·외부참조 등 다른 곳에서 쓰이는 중 — 문자는 바뀌었습니다)")))
  (princ)
)

;;; 명령
;;;  병합한 뒤 창이 다시 뜸 ([종료] = 끝). 스크립트 실행 중(CMDACTIVE 4)에는 한 번만
(defun c:ED_TMG (/ *error* st cfg res run)
  (defun *error* (msg)
    (setq ed:TMG:*tmp* (ed:c1:dcl-delete ed:TMG:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TMG] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TMG" ed:TMG:*defaults*) run T)
  (while run
    (setq res (ed:TMG:dialog cfg nil) cfg (cadr res))
    (if (= (car res) 1)
      (progn
        (ed:c1:cfg-save "ED_TMG" cfg)
        (setq st (ed:c1:begin '("CMDECHO")))
        (setvar "CMDECHO" 0)
        (ed:TMG:merge (caddr res) (ed:c1:cfg-get cfg "target") cfg)
        (setq st (ed:c1:end st))
        (if (= 4 (logand 4 (getvar "CMDACTIVE"))) (setq run nil)))
      (setq run nil)))
  (princ)
)

(prompt "\n[ED] 문자 스타일 병합 로드 완료 — 명령: ED_TMG")
(princ)
