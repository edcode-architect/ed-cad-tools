;;;@ID        ED_LWK
;;;@이름      레이어별 보기
;;;@분류      Layer
;;;@명령      ED_LWK
;;;@유형      A
;;;@버전      0.1.5
;;;@기준버전  0.1.4
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.5 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 글을 줄임 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.4 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.3 창이 떠 있는 동안 레이어를 클릭하거나 이전/다음을 누르면 창 뒤 도면에 바로 그 레이어만 보임 ([보기] 단추 없앰), [작업] = 창만 잠시 닫고 그 레이어로 작업 (LWK 를 다시 치면 창이 다시 뜸), [종료] 를 눌러야 끝남, 목록을 표처럼 (레이어 · 상태 · 객체 · 블록 안 칸) (관리자 2026-12-15). [0.1.2] 관리자 화면에서 "잘못된 인수 유형: stringp nil" — 오류 안내에 단계 이름을 붙임, 블록 안 객체 수는 읽을 수 없는 객체를 건너뛰고 세기 오류가 나도 명령을 멈추지 않음, 도면 기억·설정 값이 꼴에 맞지 않으면 기본값으로 (관리자 2026-12-15). [0.1.1] 끝내기 단추 둘을 '종료' 하나로 — '종료 시 복원' 체크 (켜면 처음대로, 끄면 모든 레이어 켜기, CAD 의 LAYWALK 와 같은 꼴, 설정 기억) · 목록 줄에 블록 안 객체 수 (관리자 2026-12-15). [0.1.0] 최초 — 레이어 목록 창에서 선택한 레이어만 켜고 창을 닫아, 그 레이어의 객체를 바로 이동·복사·지우기 등으로 고칠 수 있음 (CAD 의 LAYWALK 는 보기만 됨). LWK 를 다시 실행하면 다른 레이어 보기·이전/다음 레이어·끝내기(모두 켜기 / 처음대로). 처음 보기 전 레이어 켜기·동결 상태와 현재 레이어는 도면에 기억해 저장·다시 열기 뒤에도 끝내기로 되돌림 (관리자 2026-12-15)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 레이어 목록에서 선택한 레이어만 켜 두고 그 레이어의 객체로 작업합니다. 다 보면 모든 레이어를 다시 켭니다.
;;; 사용법 : ED_LWK → 목록에서 레이어 클릭 (창 뒤 도면에 그 레이어만 바로 보임) · < 이전 / 다음 > 으로 넘겨 보기
;;;          → [작업] (창만 잠시 닫힘) → 이동·복사·지우기 등 작업 → ED_LWK (창이 다시 뜸) … → [종료]
;;;          CAD 의 LISP 대화창은 떠 있는 동안 도면 작업을 막음 (떠 있는 창은 LISP 로 만들 수 없음) → [작업] 으로 창을 닫고 작업
;;; 목록 창 : 이름 거르기 = 와일드카드 * ? (쉼표로 여러 개, 예: A-*,WALL) · Ctrl·Shift + 클릭 = 여러 레이어
;;;           표 칸 = 레이어 · 상태 (처음 상태: 꺼짐·동결·잠김) · 객체 (모형·배치 모두) · 블록 안 (블록 정의마다 한 번)
;;;           창 오른쪽 위 X·Esc = [작업] 과 같음 (보이는 그대로 창을 닫음)
;;; 현재 레이어: '현재 레이어를 보는 레이어로 바꿈' 을 켜 두면 (기본) 보는 레이어 중 첫 레이어가 현재 레이어
;;; 동결   : 보는 레이어가 동결되어 있으면 잠시 동결을 풂 (종료 때 다시 동결)
;;; 블록 안 : 나머지 레이어는 동결이 아니라 끄기라, 블록이 놓인 레이어가 꺼져도 블록 안의 보는 레이어 객체는 보임
;;;           (CAD 기본 동작 — 블록 안 0 레이어 객체만 블록 레이어를 따라 꺼짐)
;;;           창·걸치기로 그 객체 자리를 선택하면 블록째 잡힘 (LT 2027 확인) — 블록 안 객체만 고치려면 블록 편집
;;; 종료   : '종료 시 복원' 을 켜면 (기본) 처음 보기 전 상태로 (켜기·끄기·동결, 현재 레이어). 그 사이 새로 만든 레이어는 켬
;;;          끄면 모든 레이어를 켬 (처음에 동결이던 레이어는 다시 동결, 현재 레이어는 그대로 —
;;;          단 현재 레이어가 처음에 동결이던 레이어면 처음 현재 레이어로)
;;; 기억   : 처음 상태와 보는 레이어는 도면 안(사전 ED_LWK)에 기억 — 저장·다시 열어도 종료로 되돌림
;;;          이름 거르기·현재 레이어 바꿈·종료 시 복원 설정은 다음 실행 때도 그대로
;;; 주의   : 선택의 '전체(ALL)' 는 꺼진 레이어의 객체도 잡습니다 (CAD 기본 동작). 창·걸치기 선택은 보이는 객체만
;;; 되돌리기: U 한 번으로 이번 실행 (창을 띄운 동안 바꾼 보기 모두, 또는 종료)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LWK: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LWK — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_LWK 레이어별 보기 ----------
;;; 근거: 관리자 요청 2026-12-15 '레이어별로 보기. 기본 LAYWALK 는 볼 수는 있지만 작업은 할 수 없다.
;;;       목록에서 레이어를 선택하면 그 레이어만 켜지도록 하면서 객체를 선택해 변경·복사 등을 할 수 있도록.
;;;       종료하면 모든 레이어가 켜지도록 하는 옵션 선택도'
;;;  · 대화창(목록)은 CAD 작업을 막으므로 '보기' 를 누르면 창을 닫고 명령도 끝냄 → 그대로 CAD 명령으로 작업
;;;    다시 LWK = 다른 레이어 / 이전·다음 / 종료. 보는 중인지는 도면의 사전 ED_LWK 에 둔 LISP 자료(vlax-ldata)로 앎
;;;  · 자료: (처음 현재 레이어  보는 레이어 목록  ((레이어 이름 . 처음 상태) …)), 처음 상태 = 1 꺼짐 + 2 동결
;;;    한 번의 실행이 되돌리기 한 묶음이라 U 하면 자료도 함께 돌아감
;;;  · 켜기·끄기만 바꿈 (끄기는 화면 재생성 없이 빠름). 보는 레이어가 동결이면 동결을 풀고 화면 재생성
;;;  · 0.1.1 관리자 '캐드 기본 명령에서는 종료 시 복원 으로 체크 박스를 두고 있다. 끝내기 대신 종료 버튼 하나만 둔다.
;;;    블록 안에 레이어도 검토될 수 있도록 한다' → 종료 + '종료 시 복원' 체크, 목록 줄에 블록 안 객체 수
;;;  · 0.1.3 관리자 '종료를 누르지 않는 한 창은 계속 떠 있고, 다음을 선택하거나 레이어를 클릭하면 그 레이어만 보이도록.
;;;    보기(작업하기)는 필요 없다. 레이어 이름과 객체, 블록이 표처럼 구분되어' → 창 안에서 바로 보기 (B형 → 창 안 동작),
;;;    떠 있는 창은 LISP 로 못 만들어 [작업] = 창만 잠시 닫기 (관리자 Q1 답 '클릭 즉시 보기 + [작업]')
;;;  설정 (ED_LWK.txt, 기억함): flt = 이름 거르기 · cur = 1 이면 현재 레이어를 보는 레이어로 바꿈
;;;                             rst = 1 이면 종료 때 처음대로 복원, 0 이면 모든 레이어 켜기
(setq ed:LWK:*defaults* '(("flt" . "*") ("cur" . "1") ("rst" . "1")))
;;; 도면 사전 이름
(setq ed:LWK:*dict* "ED_LWK")
;;; 목록 줄에 객체 수를 적을지 (큰 도면에서 느리면 nil)
(setq ed:LWK:*count* T)
;;; 목록 창에서 쓰는 값 (창 안 동작 함수가 읽고 씀)
(setq ed:LWK:*all* nil ed:LWK:*names* nil ed:LWK:*cnt* nil ed:LWK:*bcnt* nil ed:LWK:*orig* nil ed:LWK:*ret* nil)
;;; 0.1.3 창 안에서 보기: 도면 · 지금 기억 · 마지막 보기 안내
(setq ed:LWK:*doc* nil ed:LWK:*st* nil ed:LWK:*msgs* nil ed:LWK:*first* nil)
;;; 표 칸 탭 위치 (글자 폭): 레이어 | 상태 | 객체 | 블록 안
(setq ed:LWK:*tabs* "32 46 56")
;;; 지금 하는 단계 (오류 안내에 붙임)
(setq ed:LWK:*step* nil)

;;; ---------- 레이어 ----------
;;; 도면의 레이어 이름 모두 (가나다순, 외부참조 레이어 포함)
(defun ed:LWK:layers (/ r out)
  (setq r (tblnext "LAYER" T))
  (while r (setq out (cons (cdr (assoc 2 r)) out) r (tblnext "LAYER")))
  (acad_strlsort out)
)
;;; 레이어 상태 수: 1 꺼짐 + 2 동결 + 4 잠김 (없는 레이어 0)
(defun ed:LWK:flags (nm / r f)
  (if (setq r (tblsearch "LAYER" nm))
    (progn
      (setq f (cdr (assoc 70 r)))
      (+ (if (< (cdr (assoc 62 r)) 0) 1 0) (if (= 1 (logand 1 f)) 2 0) (if (= 4 (logand 4 f)) 4 0)))
    0)
)
;;; 레이어 객체 (없으면 nil)
(defun ed:LWK:lobj (doc nm / r)
  (setq r (vl-catch-all-apply 'vla-item (list (vla-get-Layers doc) nm)))
  (if (vl-catch-all-error-p r) nil r)
)
;;; 오류 없이 되면 T
(defun ed:LWK:try (fn args) (not (vl-catch-all-error-p (vl-catch-all-apply fn args))))
(defun ed:LWK:regen (doc) (vl-catch-all-apply 'vla-Regen (list doc 1)) nil)
;;; 이름 목록 → "A, B, C" (넷부터는 '외 n개')
(defun ed:LWK:show (lst / s i)
  (setq s "" i 0)
  (foreach nm lst
    (if (< i 3) (setq s (strcat s (if (= s "") "" ", ") nm)))
    (setq i (1+ i)))
  (cond ((null lst) "없음") ((> i 3) (strcat s " 외 " (itoa (- i 3)) "개")) (T s))
)
;;; 선택 조건 글자에서 와일드카드 글자 앞에 ` (레이어 이름 그대로 찾기)
(defun ed:LWK:esc (s / i c out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 레이어의 객체 수 (모형·배치 모두, 블록 안 객체는 ed:LWK:bcount)
(defun ed:LWK:count (nm / s)
  (if (setq s (ssget "_X" (list (cons 8 (ed:LWK:esc nm))))) (sslength s) 0)
)
;;; 블록 안 객체 수 → ((대문자 레이어 이름 . 수) …)
;;;  이름 있는 블록 정의마다 한 번 (도면에 넣은 횟수와 상관없음, 블록 안 블록도 그 정의에서 셈)
;;;  * 로 시작하는 블록(치수·동적 블록 사본 등)·외부 참조는 뺌
;;;  0.1.2 읽을 수 없는 객체(entget nil·레이어 없음)는 건너뜀
(defun ed:LWK:bcount (/ b e d nm k p out)
  (setq b (tblnext "BLOCK" T))
  (while b
    (setq nm (cdr (assoc 2 b)))
    (if (and (= (type nm) 'STR) (/= "*" (substr nm 1 1)) (= 0 (logand 20 (cond ((cdr (assoc 70 b))) (0)))))
      (progn
        (setq e (cdr (assoc -2 b)))
        (while e
          (setq d (entget e) k (cdr (assoc 8 d)))
          (if (= (type k) 'STR)
            (setq k (strcase k) p (assoc k out)
                  out (if p (subst (cons k (1+ (cdr p))) p out) (cons (cons k 1) out))))
          (setq e (entnext e)))))
    (setq b (tblnext "BLOCK")))
  out
)
;;; 이름 거르기 (와일드카드, 쉼표로 여러 개, 대소문자 무시, 빈칸 = 모두)
(defun ed:LWK:match (pat names / parts p i c)
  (setq parts nil p "" i 1)
  (if (null pat) (setq pat ""))
  (while (<= i (strlen pat))
    (setq c (substr pat i 1) i (1+ i))
    (if (= c ",") (setq parts (cons p parts) p "") (setq p (strcat p c))))
  (setq parts (vl-remove "" (mapcar '(lambda (x) (strcase (vl-string-trim " " x))) (cons p parts))))
  (if (null parts)
    names
    (vl-remove-if-not '(lambda (nm) (vl-some '(lambda (q) (wcmatch (strcase nm) q)) parts)) names))
)

;;; ---------- 도면에 기억 (사전 ED_LWK 의 LISP 자료) ----------
;;;  LT 2027 은 entmakex 로 XRECORD 를 만들지 못하고 vla-AddXRecord 도 오류 (2026-12-15 확인) → vlax-ldata (LT 에서 됨)
;;;  자료 = (처음현재레이어 보는레이어목록 ((이름 . 처음상태) …)). 못 읽고 못 쓰면 nil (기억 없이 동작)
;;; → 자료 / nil (보는 중 아님)
(defun ed:LWK:state-get (/ r)
  (setq r (vl-catch-all-apply 'vlax-ldata-get (list ed:LWK:*dict* "state")))
  (if (and (not (vl-catch-all-error-p r)) (listp r) r) r)
)
(defun ed:LWK:state-clear ()
  (vl-catch-all-apply 'vlax-ldata-delete (list ed:LWK:*dict* "state"))
  nil
)
(defun ed:LWK:state-put (cl shown orig)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'vlax-ldata-put (list ed:LWK:*dict* "state" (list cl shown orig)))))
)
;;; 0.1.2 도면 기억이 꼴에 맞는지 (처음현재레이어 글자 · 보는레이어 글자 목록 · ((글자 . 수) …)) — 아니면 nil (기억 없음으로)
(defun ed:LWK:state-ok (st)
  (if (and (listp st) (= (type (car st)) 'STR)
           (listp (cadr st)) (vl-every '(lambda (x) (= (type x) 'STR)) (cadr st))
           (listp (caddr st))
           (vl-every '(lambda (x) (and (listp x) (= (type (car x)) 'STR) (= (type (cdr x)) 'INT))) (caddr st)))
    st)
)
;;; 0.1.2 설정 값이 글자가 아니면 기본값으로 (대화창 칸·설정 파일 쓰기에서 오류 나지 않게)
(defun ed:LWK:cfg-fix (cfg)
  (mapcar '(lambda (d / v) (setq v (cdr (assoc (car d) cfg))) (cons (car d) (if (= (type v) 'STR) v (cdr d))))
          ed:LWK:*defaults*)
)
;;; 지금 모든 레이어의 꺼짐·동결 → ((이름 . 상태) …)
(defun ed:LWK:snapshot ()
  (mapcar '(lambda (n) (cons n (logand 3 (ed:LWK:flags n)))) (ed:LWK:layers))
)

;;; ---------- 보기·종료 ----------
;;; keep 레이어만 켜고 나머지는 끔. setcur = T 이면 현재 레이어가 keep 에 없을 때 keep 첫 레이어로
;;;  → (끈수 실패수 동결푼수 새현재레이어또는nil 잠긴레이어목록)
(defun ed:LWK:isolate (doc keep setcur / uk off fail thaw newcur locked obj)
  (setq uk (mapcar 'strcase keep) off 0 fail 0 thaw 0)
  ;; 1. 보는 레이어: 동결 풀기 · 켜기
  (foreach k keep
    (if (setq obj (ed:LWK:lobj doc k))
      (progn
        (if (eq (vla-get-Freeze obj) :vlax-true)
          (if (ed:LWK:try 'vla-put-Freeze (list obj :vlax-false)) (setq thaw (1+ thaw)) (setq fail (1+ fail))))
        (if (eq (vla-get-LayerOn obj) :vlax-false)
          (if (not (ed:LWK:try 'vla-put-LayerOn (list obj :vlax-true))) (setq fail (1+ fail))))
        (if (eq (vla-get-Lock obj) :vlax-true) (setq locked (cons (vla-get-Name obj) locked))))))
  ;; 2. 현재 레이어 (setvar 대신 vla — ed:c1:end 가 되돌리지 않게)
  (if (and setcur (not (member (strcase (getvar "CLAYER")) uk)))
    (foreach k keep
      (if (and (null newcur) (setq obj (ed:LWK:lobj doc k))
               (eq (vla-get-Freeze obj) :vlax-false)
               (ed:LWK:try 'vla-put-ActiveLayer (list doc obj)))
        (setq newcur (vla-get-Name obj)))))
  ;; 3. 나머지 레이어 끄기
  (vlax-for obj (vla-get-Layers doc)
    (if (and (not (member (strcase (vla-get-Name obj)) uk)) (eq (vla-get-LayerOn obj) :vlax-true))
      (if (ed:LWK:try 'vla-put-LayerOn (list obj :vlax-false)) (setq off (1+ off)) (setq fail (1+ fail)))))
  (if (> thaw 0) (ed:LWK:regen doc))
  (list off fail thaw newcur (reverse locked))
)
;;; 종료. st = state-get 값(nil 이면 기억 없음), mode = 'all(모두 켜기) / 'rest(처음대로)
;;;  모두 켜기: 모든 레이어 켬 · 처음에 동결이던 레이어가 풀려 있으면 다시 동결 · 현재 레이어 그대로
;;;             (단 지금 현재 레이어가 처음에 동결이던 레이어면 처음 현재 레이어로 되돌린 뒤 다시 동결)
;;;  처음대로 : 처음 현재 레이어로 · 기억한 레이어는 처음 켜기·동결 그대로 · 기억에 없는 (새) 레이어는 켬
;;;  현재 레이어는 동결할 수 없어 건너뜀. 끝나면 사전을 지움
;;;  → (켠수 끈수 동결바꾼수 실패수 되돌린현재레이어또는nil)
(defun ed:LWK:finish (doc st mode / uo on off frz fail obj cl p f won wfz curback regen)
  (setq uo (mapcar '(lambda (x) (cons (strcase (car x)) (cdr x))) (caddr st)) on 0 off 0 frz 0 fail 0)
  ;; 처음 현재 레이어로: 처음대로 · 모두 켜기에서도 지금 현재 레이어가 처음에 동결이던 레이어면 (다시 동결하려고)
  (if (and (or (eq mode 'rest) (= 2 (logand 2 (cond ((cdr (assoc (strcase (getvar "CLAYER")) uo))) (0)))))
           (setq cl (car st)) (setq obj (ed:LWK:lobj doc cl))
           (/= (strcase cl) (strcase (getvar "CLAYER"))))
    (progn
      (if (eq (vla-get-Freeze obj) :vlax-true)
        (if (ed:LWK:try 'vla-put-Freeze (list obj :vlax-false)) (setq regen T)))
      (if (ed:LWK:try 'vla-put-ActiveLayer (list doc obj)) (setq curback (vla-get-Name obj)))))
  (vlax-for obj (vla-get-Layers doc)
    (setq p (assoc (strcase (vla-get-Name obj)) uo) f (if p (cdr p)))
    ;; 켜기·끄기
    (setq won (if (and (eq mode 'rest) p) (= 0 (logand 1 f)) T))
    (if (not (eq won (eq (vla-get-LayerOn obj) :vlax-true)))
      (if (ed:LWK:try 'vla-put-LayerOn (list obj (if won :vlax-true :vlax-false)))
        (if won (setq on (1+ on)) (setq off (1+ off)))
        (setq fail (1+ fail))))
    ;; 동결: 처음대로 = 처음 그대로 / 모두 켜기 = 처음에 동결이던 것만 다시 동결
    (setq wfz (cond ((null p) nil)
                    ((= 2 (logand 2 f)) T)
                    ((eq mode 'rest) 'thaw)))
    (cond ((and (eq wfz T) (eq (vla-get-Freeze obj) :vlax-false)
                (/= (strcase (vla-get-Name obj)) (strcase (getvar "CLAYER"))))
            (if (ed:LWK:try 'vla-put-Freeze (list obj :vlax-true)) (setq frz (1+ frz) regen T) (setq fail (1+ fail))))
          ((and (eq wfz 'thaw) (eq (vla-get-Freeze obj) :vlax-true))
            (if (ed:LWK:try 'vla-put-Freeze (list obj :vlax-false)) (setq frz (1+ frz) regen T) (setq fail (1+ fail))))))
  (if regen (ed:LWK:regen doc))
  (ed:LWK:state-clear)
  (list on off frz fail curback)
)

;;; ---------- 목록 창 (0.1.3 창 안에서 바로 보기: 레이어를 클릭하면 창 뒤 도면에 그 레이어만) ----------
;;;  머리줄도 같은 탭 위치의 목록 칸이라 표 칸이 맞음 (클릭해도 선택이 바로 풀림)
(defun ed:LWK:dlg-lines ()
  (list
    "ed_lwk : dialog { label = \"ED_LWK 레이어별 보기\";"
    "  : row { : edit_box { key = \"flt\"; label = \"이름 거르기\"; edit_width = 34; }"
    "          : button { key = \"fltgo\"; label = \"거르기\"; fixed_width = true; } }"
    (strcat "  : list_box { key = \"hdr\"; tabs = \"" ed:LWK:*tabs* "\"; tab_truncate = true; width = 74; height = 3; is_tab_stop = false; }")
    (strcat "  : list_box { key = \"lst\"; multiple_select = true; tabs = \"" ed:LWK:*tabs* "\"; tab_truncate = true; width = 74; height = 22; }")
    "  : text { key = \"msg\"; width = 74; }"
    "  : text { key = \"st\"; width = 74; }"
    "  : row { : button { key = \"prev\"; label = \"< 이전 레이어\"; fixed_width = true; width = 16; }"
    "          : button { key = \"next\"; label = \"다음 레이어 >\"; fixed_width = true; width = 16; }"
    "          : toggle { key = \"cur\"; label = \"현재 레이어를 보는 레이어로 바꿈\"; } }"
    "  : row { : toggle { key = \"rst\"; label = \"종료 시 복원\"; }"
    "          : button { key = \"work\"; label = \"작업 (창 잠시 닫기)\"; is_cancel = true; fixed_width = true; width = 20; }"
    "          : button { key = \"end\"; label = \"종료\"; fixed_width = true; width = 14; } }"
    "}")
)
;;; 수 → "1,234"
(defun ed:LWK:num (n / s out)
  (setq s (itoa n) out "")
  (while (> (strlen s) 3)
    (setq out (strcat "," (substr s (- (strlen s) 2)) out) s (substr s 1 (- (strlen s) 3))))
  (strcat s out)
)
;;; 표 머리줄
(defun ed:LWK:hdr-item () "레이어\t상태\t객체\t블록 안")
;;; 목록 한 줄 (탭으로 칸 나눔): 이름 · 처음 상태(보는 중이면 기억한 처음 상태, 아니면 지금 상태) · 객체 수 · 블록 안 객체 수
(defun ed:LWK:item (nm / p f c b st)
  (setq p (assoc (strcase nm) ed:LWK:*orig*)
        f (+ (if p (cdr p) (logand 3 (ed:LWK:flags nm))) (logand 4 (ed:LWK:flags nm)))
        c (cdr (assoc (strcase nm) ed:LWK:*cnt*))
        b (cdr (assoc (strcase nm) ed:LWK:*bcnt*))
        st "")
  (foreach x '((1 . "꺼짐") (2 . "동결") (4 . "잠김"))
    (if (= (car x) (logand (car x) f)) (setq st (strcat st (if (= st "") "" "·") (cdr x)))))
  (strcat nm "\t" st "\t" (if c (ed:LWK:num c) "") "\t" (if b (ed:LWK:num b) ""))
)
;;; 목록 칸의 "0 3 5" → 이름 목록
(defun ed:LWK:pick (s names / r)
  (setq r (vl-catch-all-apply 'read (list (strcat "(" (if s s "") ")"))))
  (if (and (not (vl-catch-all-error-p r)) (listp r))
    (vl-remove nil (mapcar '(lambda (i) (if (and (= (type i) 'INT) (< -1 i (length names))) (nth i names))) r)))
)
;;; 이름 목록 → 목록 칸의 "0 3 5" (없는 이름은 뺌)
(defun ed:LWK:idx (sel names / us i out)
  (setq us (mapcar 'strcase sel) i 0 out "")
  (foreach nm names
    (if (member (strcase nm) us) (setq out (strcat out (if (= out "") "" " ") (itoa i))))
    (setq i (1+ i)))
  out
)
;;; 목록 칸 선택 바꾸기 (여러 개 선택 목록의 set_tile 은 선택을 더하기만 함 → "" 로 비운 뒤, LT 2027 확인)
(defun ed:LWK:dlg-mark (sel)
  (set_tile "lst" "")
  (if (/= (ed:LWK:idx sel ed:LWK:*names*) "") (set_tile "lst" (ed:LWK:idx sel ed:LWK:*names*)))
)
;;; 목록 다시 채우기 (거르기) · sel = 선택해 둘 이름
(defun ed:LWK:dlg-fill (flt sel)
  (setq ed:LWK:*names* (ed:LWK:match flt ed:LWK:*all*))
  (start_list "lst")
  (mapcar 'add_list (mapcar 'ed:LWK:item ed:LWK:*names*))
  (end_list)
  (ed:LWK:dlg-mark sel)
  (set_tile "msg" (strcat "레이어 " (itoa (length ed:LWK:*names*)) " / " (itoa (length ed:LWK:*all*))
                          "개 · 클릭 = 그 레이어만 보기 · Ctrl·Shift + 클릭 = 여러 개"))
)
(defun ed:LWK:dlg-sel () (ed:LWK:pick (get_tile "lst") ed:LWK:*names*))
;;; 이전(d = -1)·다음(d = 1) 레이어 → (이름) / nil (끝이라 못 감, 안내만)
(defun ed:LWK:dlg-step (d / sel n i)
  (setq sel (ed:LWK:dlg-sel) n (length ed:LWK:*names*)
        i (if sel (vl-position (car sel) ed:LWK:*names*)))
  (setq i (if i (+ i d) 0))
  (cond ((= n 0) (set_tile "msg" "목록에 레이어가 없습니다") nil)
        ((< i 0) (set_tile "msg" "첫 레이어입니다") nil)
        ((>= i n) (set_tile "msg" "마지막 레이어입니다") nil)
        (T (list (nth i ed:LWK:*names*))))
)
;;; 보기 안내 줄 → 창 아래 두 줄 (첫 줄 = 보는 레이어, 둘째 줄 = 나머지 안내, '전체(ALL)' 안내는 창을 닫을 때 명령창에)
(defun ed:LWK:dlg-note (msgs / rest)
  (set_tile "msg" (vl-string-left-trim " " (vl-string-subst "" "[ED_LWK]" (car msgs))))
  (setq rest "")
  (foreach m (cdr msgs)
    (if (not (vl-string-search "전체(ALL)" m))
      (setq rest (strcat rest (if (= rest "") "" " · ") (vl-string-trim " " m)))))
  (set_tile "st" rest)
)
;;; 창 안에서 보기: names 만 켬. 처음이면 지금 상태를 기억 → 창 아래 안내
;;;  오류가 나도 창은 그대로 두고 안내 줄에 적음
(defun ed:LWK:dlg-view (names / r)
  (if (null names)
    (set_tile "msg" "볼 레이어를 선택하세요")
    (progn
      (if (null ed:LWK:*st*) (setq ed:LWK:*st* (list (getvar "CLAYER") nil (ed:LWK:snapshot))))
      (setq r (vl-catch-all-apply 'ed:LWK:do-show (list ed:LWK:*doc* ed:LWK:*st* names (= (get_tile "cur") "1"))))
      (if (vl-catch-all-error-p r)
        (set_tile "msg" (strcat "오류 (보기): " (vl-catch-all-error-message r)))
        (progn
          (if (null (cadr ed:LWK:*st*)) (setq ed:LWK:*first* T))
          (setq ed:LWK:*st* (list (car ed:LWK:*st*) names (caddr ed:LWK:*st*)) ed:LWK:*msgs* r)
          (if (null ed:LWK:*orig*)
            (setq ed:LWK:*orig* (mapcar '(lambda (x) (cons (strcase (car x)) (cdr x))) (caddr ed:LWK:*st*))))
          (vl-catch-all-apply 'vla-Update (list (vlax-get-acad-object)))
          (ed:LWK:dlg-note r)))))
)
;;; 이전·다음: 선택을 옮기고 바로 보기
(defun ed:LWK:dlg-go-step (d / s)
  (if (setq s (ed:LWK:dlg-step d)) (progn (ed:LWK:dlg-mark s) (ed:LWK:dlg-view s)))
)
;;; '종료 시 복원' 칸 값 → 'rest (처음대로) / 'all (모두 켜기)
(defun ed:LWK:end-mode (v) (if (= v "1") 'rest 'all))
;;; 창 닫을 때 값: act = 'work (작업) / 'end (종료 → '종료 시 복원' 체크로 'rest / 'all)
;;;  → (act 거르기 현재레이어바꿈 종료시복원)
(defun ed:LWK:dlg-vals (act)
  (list (if (eq act 'end) (ed:LWK:end-mode (get_tile "rst")) act)
        (get_tile "flt") (get_tile "cur") (get_tile "rst"))
)
(defun ed:LWK:dlg-close (act) (setq ed:LWK:*ret* (ed:LWK:dlg-vals act)) (done_dialog 1))
;;; 창 처음 값
(defun ed:LWK:dlg-init (cfg st)
  (set_tile "flt" (ed:c1:cfg-get cfg "flt"))
  (set_tile "cur" (ed:c1:cfg-get cfg "cur"))
  (set_tile "rst" (ed:c1:cfg-get cfg "rst"))
  (start_list "hdr") (add_list (ed:LWK:hdr-item)) (end_list)
  (ed:LWK:dlg-fill (ed:c1:cfg-get cfg "flt") (if st (cadr st) (list (getvar "CLAYER"))))
  (set_tile "st" (if st
                   (strcat "보는 중: " (ed:LWK:show (cadr st)) " · 다른 레이어를 클릭하면 바로 그 레이어만 보입니다")
                   "레이어를 클릭하면 창 뒤 도면에 그 레이어만 보입니다 (처음 상태는 기억)"))
  (action_tile "hdr" "(set_tile \"hdr\" \"\")")
  (action_tile "lst" "(ed:LWK:dlg-view (ed:LWK:dlg-sel))")
  (action_tile "flt" "(ed:LWK:dlg-fill $value (ed:LWK:dlg-sel))")
  (action_tile "fltgo" "(ed:LWK:dlg-fill (get_tile \"flt\") (ed:LWK:dlg-sel))")
  (action_tile "prev" "(ed:LWK:dlg-go-step -1)")
  (action_tile "next" "(ed:LWK:dlg-go-step 1)")
  (action_tile "work" "(ed:LWK:dlg-close 'work)")
  (action_tile "end" "(ed:LWK:dlg-close 'end)")
)
;;; 창에 쓸 값 준비 (레이어 이름·객체 수·처음 상태)
;;;  0.1.2 객체 수·블록 안 객체 수는 세다 오류가 나도 명령을 멈추지 않음 (그 칸만 비움)
(defun ed:LWK:dlg-prep (st / r)
  (setq ed:LWK:*step* "목록 준비 - 레이어")
  (setq ed:LWK:*all* (vl-remove-if-not '(lambda (n) (= (type n) 'STR)) (ed:LWK:layers))
        ed:LWK:*orig* (mapcar '(lambda (x) (cons (strcase (car x)) (cdr x)))
                              (vl-remove-if-not '(lambda (x) (and (listp x) (= (type (car x)) 'STR))) (caddr st)))
        ed:LWK:*ret* nil)
  (setq ed:LWK:*step* "목록 준비 - 객체 수"
        r (if ed:LWK:*count* (vl-catch-all-apply 'mapcar (list '(lambda (n) (cons (strcase n) (ed:LWK:count n))) ed:LWK:*all*)))
        ed:LWK:*cnt* (if (vl-catch-all-error-p r) nil r))
  (setq ed:LWK:*step* "목록 준비 - 블록 안 객체 수"
        r (if ed:LWK:*count* (vl-catch-all-apply 'ed:LWK:bcount nil))
        ed:LWK:*bcnt* (if (vl-catch-all-error-p r) nil r))
)
;;; 창 열기 (doc 도면, st 지금 기억) → (act 거르기 현재레이어바꿈 종료시복원) / nil
;;;  창을 띄운 동안 바꾼 기억은 ed:LWK:*st*, 마지막 보기 안내는 ed:LWK:*msgs*, 이번에 처음 상태를 기억했으면 ed:LWK:*first*
(defun ed:LWK:dlg (doc cfg st / path id r)
  (setq ed:LWK:*doc* doc ed:LWK:*st* st ed:LWK:*msgs* nil ed:LWK:*first* nil)
  (ed:LWK:dlg-prep st)
  (setq ed:LWK:*step* "대화창 만들기")
  (setq path (ed:c1:dcl-write (ed:LWK:dlg-lines)))
  (if (and path (> (setq id (load_dialog path)) 0))
    (progn
      (if (new_dialog "ed_lwk" id)
        (progn (setq ed:LWK:*step* "대화창 채우기") (ed:LWK:dlg-init cfg st)
               (setq ed:LWK:*step* "대화창") (setq r (start_dialog))))
      (unload_dialog id)))
  (ed:c1:dcl-delete path)
  (if (= r 1) ed:LWK:*ret*)
)

;;; ---------- 실행 ----------
;;; 보기: st = 지금 기억(nil 이면 처음 — 지금 상태를 기억). → 안내 줄 목록
(defun ed:LWK:do-show (doc st names setcur / first res msgs)
  ;; 0.1.3 처음 = 아직 보는 레이어가 없음 (창 안 첫 클릭은 기억을 먼저 만들어 넘김)
  (if (null st) (setq st (list (getvar "CLAYER") nil (ed:LWK:snapshot))))
  (setq first (null (cadr st)))
  (setq res (ed:LWK:isolate doc names setcur))
  (ed:LWK:state-put (car st) names (caddr st))
  (setq msgs (list (strcat "[ED_LWK] 보는 레이어: " (ed:LWK:show names)
                           (if (cdr names) (strcat " (" (itoa (length names)) "개)") "")
                           " · 끈 레이어 " (itoa (car res))
                           (if first " · 처음 레이어 상태를 기억했습니다" ""))))
  (if (nth 3 res) (setq msgs (append msgs (list (strcat "  현재 레이어를 [" (nth 3 res) "]로 바꿨습니다")))))
  (if (not (member (strcase (getvar "CLAYER")) (mapcar 'strcase names)))
    (setq msgs (append msgs (list (strcat "  현재 레이어 [" (getvar "CLAYER") "]는 꺼져 있어 새로 그리는 객체가 보이지 않습니다")))))
  (if (> (nth 2 res) 0) (setq msgs (append msgs (list (strcat "  동결된 레이어 " (itoa (nth 2 res)) "개를 풀었습니다 (종료 때 다시 동결)")))))
  (if (nth 4 res) (setq msgs (append msgs (list (strcat "  잠긴 레이어라 고칠 수 없습니다: " (ed:LWK:show (nth 4 res)))))))
  (if (> (nth 1 res) 0) (setq msgs (append msgs (list (strcat "  바꾸지 못한 레이어 " (itoa (nth 1 res)) "개")))))
  (if first (setq msgs (append msgs (list "  선택의 '전체(ALL)' 는 꺼진 레이어의 객체도 잡습니다 — 창·걸치기 선택을 쓰세요"))))
  msgs
)
;;; 종료 (mode 'rest = 종료 시 복원 / 'all = 모두 켜기) → 안내 줄 목록
;;;  보는 중이 아닌데 복원이면 되돌릴 것이 없어 아무것도 바꾸지 않음
(defun ed:LWK:do-end (doc st mode / res)
  (if (and (eq mode 'rest) (null st))
    (list "[ED_LWK] 보는 중이 아니라 되돌릴 레이어 상태가 없습니다 (종료 시 복원을 끄고 종료하면 모든 레이어를 켭니다)")
    (progn
      (setq res (ed:LWK:finish doc st mode))
      (cons (strcat "[ED_LWK] 종료 (" (if (eq mode 'rest) "처음대로 복원" "모두 켜기") ") · 켠 레이어 " (itoa (car res))
                    (if (> (cadr res) 0) (strcat " · 끈 레이어 " (itoa (cadr res))) "")
                    (if (> (caddr res) 0) (strcat " · 동결 되돌림 " (itoa (caddr res))) "")
                    (if (> (nth 3 res) 0) (strcat " · 실패 " (itoa (nth 3 res))) ""))
            (if (nth 4 res) (list (strcat "  현재 레이어를 [" (nth 4 res) "]로 되돌렸습니다"))))))
)

;;; [작업] 으로 닫을 때 명령창 안내: 마지막 보기 안내 + (이번에 처음 기억했으면) 기억·전체(ALL) 안내 + 다시 띄우기
(defun ed:LWK:work-msgs (msgs first)
  (append msgs
          (if (and first (not (vl-some '(lambda (m) (vl-string-search "전체(ALL)" m)) msgs)))
            (list "  처음 레이어 상태를 기억했습니다 (종료 시 복원을 켜고 종료하면 처음대로)"
                  "  선택의 '전체(ALL)' 는 꺼진 레이어의 객체도 잡습니다 — 창·걸치기 선택을 쓰세요"))
          (list "  작업한 뒤 LWK 를 다시 실행하면 창이 다시 뜹니다 (다른 레이어 보기 · 종료)"))
)
;;; ---------- 명령 ----------
;;;  창을 띄운 동안 바꾼 보기는 모두 되돌리기 한 묶음 (U 한 번)
(defun c:ED_LWK (/ *error* ust cfg doc st r msgs)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg))
      (ed:c1:say (strcat "[ED_LWK] 오류" (if ed:LWK:*step* (strcat " (" ed:LWK:*step* ")") "") ": " msg)))
    (princ))
  (setq ed:LWK:*step* "설정 읽기")
  (setq cfg (ed:LWK:cfg-fix (ed:c1:cfg-load "ED_LWK" ed:LWK:*defaults*))
        doc (vla-get-ActiveDocument (vlax-get-acad-object)))
  (setq ed:LWK:*step* "도면 기억 읽기")
  (setq st (ed:LWK:state-ok (ed:LWK:state-get)))
  (setq ust (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq r (ed:LWK:dlg doc cfg st))
  (if r
    (progn
      (setq ed:LWK:*step* "설정 저장")
      (setq cfg (ed:LWK:cfg-fix (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set cfg "flt" (cadr r)) "cur" (caddr r)) "rst" (cadddr r))))
      (ed:c1:cfg-save "ED_LWK" cfg)))
  (setq msgs
    (cond ((and r (member (car r) '(rest all)))
            (setq ed:LWK:*step* "종료")
            (ed:LWK:do-end doc ed:LWK:*st* (car r)))
          (ed:LWK:*msgs* (ed:LWK:work-msgs ed:LWK:*msgs* ed:LWK:*first*))
          (ed:LWK:*st*
            (list (strcat "[ED_LWK] 보는 레이어 그대로: " (ed:LWK:show (cadr ed:LWK:*st*)))
                  "  작업한 뒤 LWK 를 다시 실행하면 창이 다시 뜹니다 (다른 레이어 보기 · 종료)"))
          (T (list "[ED_LWK] 레이어를 보지 않고 창을 닫았습니다"))))
  (setq ust (ed:c1:end ust))
  (foreach m msgs (ed:c1:say m))
  (setq ed:LWK:*step* nil ed:LWK:*doc* nil)
  (princ)
)

(prompt "\n[ED] 레이어별 보기 로드 완료 - 명령: ED_LWK")
(princ)
