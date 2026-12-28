;;;@ID        ED_KCH
;;;@이름      블록 한꺼번에 변경
;;;@분류      Block
;;;@명령      ED_KCH
;;;@유형      B
;;;@버전      0.1.12
;;;@기준버전  0.1.11
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.12 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) · 블록 분해(EXPLODE) 허용·금지 더함 - 대화창 '블록 분해' 칸 (그대로/허용/금지), 지금 설정을 위에 보임. '선택한 블록만' 으로 새 이름 정의를 만들 때 원래 정의의 분해 금지 설정도 따라감 (관리자 요청 2026-12-24) / 0.1.11 @상태 CAD 실행 검증 - 관리자 화면 확인, 머리말만 (2026-12-24) / 0.1.10 '선택한 블록만'인데 새 이름이 지금 이름과 똑같으면 색·선종류·축척·기준점이 같은 블록 모두에 들어가던 것을 고침 → 이때도 '지금과 다른 이름을 넣으세요' 로 막음 (대소문자만 다를 때와 같게, '같은 이름 모두'는 그대로) (관리자 요청 2026-12-24) / 0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 @상태 CAD 실행 검증 (동작 같음, 관리자 2026-11-24) / 0.1.1 선종류 칸에 선종류 축척 넣기 - 블록 안 객체(중첩·속성 포함)의 선종류 축척을 넣은 값으로, 빈칸 = 그대로 (관리자 2026-11-18) / 0.1.0 최초 작성 — 블록 하나를 선택하면 대화창에서 이름·기준점·블록 안 색·선종류를 한꺼번에 바꿈 (이름은 ED_KR, 기준점은 ED_KB, 색·선종류는 ED_KCO·ED_KLT 와 같은 방식, 관리자 2026-11-18)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 블록 하나를 선택하면 대화창이 떠서 이름·기준점·블록 안 객체 색·선종류·선종류 축척을 한꺼번에 바꿉니다.
;;; 사용법 : ED_KCH → 블록 선택 (미리 선택해 두어도 됨) → 대화창에서 바꿀 것만 정함 → [바꾸기]
;;; 이름   : 같은 이름 모두(정의 이름을 바꿈) / 선택한 블록만(새 이름 정의로 복사해 바꿔 끼움 — 이때 색·선종류·기준점도 새 정의에만)
;;; 기준점 : 그대로 / 화면에서 점 지정 / 블록 외곽 9곳(왼쪽 아래 … 가운데 … 오른쪽 위). 블록 위치는 그대로. 동적 블록·3D 로 기울어 놓인 블록은 바꿀 수 없음
;;; 색상   : 그대로 / ByLayer / ByBlock / 색 지정(번호·R,G,B, [색 선택...])
;;; 선종류 : 그대로 / ByLayer / ByBlock / 도면의 선종류 / 다른 선종류(이름 입력 — 선종류 파일에서 불러옴). 선종류 축척 칸(빈칸 = 그대로)으로 블록 안 객체의 선종류 축척도 바꿈
;;; 분해   : 그대로 / 허용 / 금지 — 금지하면 EXPLODE 로 분해되지 않음 (이 블록 정의만, 안에 든 블록은 그대로)
;;; 범위   : 같은 블록은 도면 전체에서 모두 바뀜 (대화창에 개수 표시). 블록 안 색·선종류는 중첩 블록 안·속성 값까지. 외부참조는 다루지 않음
;;; 순서   : (선택한 블록만 새 이름) → 기준점 → 색 → 선종류 → 선종류 축척 → 분해 → (같은 이름 모두 새 이름). 기준점을 못 바꾸면 그 뒤 것은 하지 않음
;;; 스크립트 실행 중에는 대화창 없이 명령창에서 차례로 물음
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;; [블록 공통 BK]·[블록 변환 공통 BX]는 ED_KB 등과, [블록 안 특성 공통 KP]는 ED_KCO·ED_KLT 와 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KCH: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KCH — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [블록 공통 BK] ED_KM·KC·KR·KS·KL·QB 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹5_사전시험결과.md (LT 2027 사전 시험 K1~K12)
(defun ed:KCH:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:KCH:blocks () (vla-get-Blocks (ed:KCH:doc)))
(defun ed:KCH:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:KCH:try (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil (if r r T))
)
;;; 지금 공간 (모형 / 배치) 객체 모음
(defun ed:KCH:space (/ doc)
  (setq doc (ed:KCH:doc))
  (if (= (getvar "CVPORT") 1) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:KCH:p3 (p) (vlax-3d-point (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0))))
(defun ed:KCH:arr (objs)
  (vlax-make-variant
    (vlax-safearray-fill (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))) objs))
)
;;; 와일드카드 특수 문자 앞에 ` (ssget·wcmatch 에서 이름 그대로 비교)
(defun ed:KCH:wc-escape (s / i ch out)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq ch (substr s i 1) i (1+ i))
    (setq out (strcat out (if (vl-string-search ch "#@.*?~[]-,`") "`" "") ch)))
  out
)
;;; 블록 정의 정보
(defun ed:KCH:xref-p (nm / b)
  (and (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 4 (cdr (assoc 70 b)))))
)
(defun ed:KCH:anon-p (nm) (= (substr nm 1 1) "*"))
;;; 삽입의 보이는 이름 (동적 블록은 원래 이름)
(defun ed:KCH:eff (e / o r)
  (setq o (ed:KCH:obj e))
  (setq r (if o (vl-catch-all-apply 'vla-get-EffectiveName (list o))))
  (if (or (null r) (vl-catch-all-error-p r)) (cdr (assoc 2 (entget e))) r)
)
;;; 새 블록 이름 검사 → nil 이면 통과, 문자열이면 안 되는 이유
(defun ed:KCH:bad-name (nm)
  (cond ((or (null nm) (= (vl-string-trim " " nm) "")) "이름이 비었습니다.")
        ((ed:KCH:anon-p nm) "* 로 시작할 수 없습니다.")
        ((not (snvalid nm)) "쓸 수 없는 글자가 있습니다 (< > / \\ \" : ; ? * | , = `).")
        ((tblsearch "BLOCK" nm) "이미 있는 블록 이름입니다.")
        (T nil))
)
;;; 머리말 + 번호 중 비어 있는 첫 이름 (예: BLK_001)
(defun ed:KCH:next-name (pre / i nm)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq nm (strcat pre (substr (itoa (+ 1000 i)) 2)))) (setq i (1+ i)))
  nm
)
;;; 원래이름(n) 중 비어 있는 첫 이름
(defun ed:KCH:copy-name (nm / i out)
  (setq i 1)
  (while (tblsearch "BLOCK" (setq out (strcat nm "(" (itoa i) ")"))) (setq i (1+ i)))
  out
)
;;; 새 이름 묻기 (공백 허용). Enter = 기본 이름 dflt (dflt 가 nil 이면 Enter = 취소). 문자 선택(T): 도면 문자 내용
;;;  → 이름 / nil(취소)
(defun ed:KCH:ask-name (msg dflt / s nm why e ed stop)
  (while (and (null nm) (null stop))
    (setq s (getstring T (strcat "\n" msg " [문자 선택은 T] <" (if dflt dflt "취소") ">: ")))
    (cond ((and (= s "") (null dflt)) (setq stop T s nil))
          ((= s "") (setq s dflt))
          ((= (strcase s) "T")
            (setq e (entsel "\n이름으로 쓸 문자 선택: "))
            (setq s (if (and e (wcmatch (cdr (assoc 0 (setq ed (entget (car e))))) "TEXT,MTEXT"))
                      (vl-string-trim " " (vla-get-TextString (ed:KCH:obj (car e)))) ""))))
    (if (and s (setq why (ed:KCH:bad-name s)))
      (ed:c1:say (strcat "  → " why " 다시 입력하세요."))
      (if s (setq nm s))))
  nm
)
;;; 정의 src 를 새 이름 nm 으로 복사 (속성 정의 포함, 기준점·균일 축척 같게) → 새 정의 / nil
(defun ed:KCH:copy-def (src nm / sd nd items)
  (if (setq sd (ed:KCH:try 'vla-Item (list (ed:KCH:blocks) src)))
    (progn
      (vlax-for o sd (setq items (cons o items)))
      (setq nd (vla-Add (ed:KCH:blocks) (vla-get-Origin sd) nm))
      (vl-catch-all-apply 'vla-put-BlockScaling (list nd (vla-get-BlockScaling sd)))
      (if items (vla-CopyObjects (ed:KCH:doc) (ed:KCH:arr (reverse items)) nd))
      nd))
)
;;; 바꿔 끼우기: 삽입들 이름을 nm 으로 → ATTSYNC 로 속성 맞춤 (같은 태그 값 유지, K4 확인)
;;;  ins-list: 도면 객체 이름 목록 → 바꾼 개수
(defun ed:KCH:swap (ins-list nm / n o)
  (setq n 0)
  (foreach e ins-list
    (if (and (setq o (ed:KCH:obj e)) (ed:KCH:try 'vla-put-Name (list o nm))) (setq n (1+ n))))
  (if (and (> n 0) (tblsearch "BLOCK" nm)
           (/= 0 (logand 2 (cdr (assoc 70 (tblsearch "BLOCK" nm))))))
    (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ATTSYNC" "_N" nm))))
  n
)
;;; 블록 하나 고르기 (빈 곳 클릭 = 다시, Enter = nil). 외부참조는 거절
(defun ed:KCH:pick-ins (msg / ss e run)
  (setq run T)
  (while run
    (ed:c1:say msg)
    (setq ss (ssget "_:S" '((0 . "INSERT"))))
    (cond ((null ss) (setq run nil e nil))
          ((ed:KCH:xref-p (cdr (assoc 2 (entget (ssname ss 0)))))
            (ed:c1:say "  → 외부참조는 선택할 수 없습니다."))
          (T (setq e (ssname ss 0) run nil))))
  e
)
;;; ---------- [블록 공통 BK 끝] ----------

;;; ---------- [블록 변환 공통 BX] ED_KB·KA·KX·KN 같은 코드 (고칠 때 함께) ----------
;;; 행렬 = 4×4 목록(행 단위, 이동은 4번째 열) — nentselp 가 주는 것과 같은 꼴, vlax-tmatrix 에 그대로 (사전 시험 K6)
(defun ed:KCH:m-pt (m p / x y z)
  (setq x (float (car p)) y (float (cadr p)) z (if (caddr p) (float (caddr p)) 0.0))
  (mapcar '(lambda (r) (+ (* (car r) x) (* (cadr r) y) (* (caddr r) z) (cadddr r))) (list (car m) (cadr m) (caddr m)))
)
;;; 방향(이동 없이)
(defun ed:KCH:m-vec (m v / x y z)
  (setq x (float (car v)) y (float (cadr v)) z (if (caddr v) (float (caddr v)) 0.0))
  (mapcar '(lambda (r) (+ (* (car r) x) (* (cadr r) y) (* (caddr r) z))) (list (car m) (cadr m) (caddr m)))
)
;;; a × b (b 를 먼저 적용)
(defun ed:KCH:m-mul (a b)
  (mapcar '(lambda (row)
             (apply 'mapcar (cons '(lambda (c1 c2 c3 c4)
                                     (+ (* (car row) c1) (* (cadr row) c2) (* (caddr row) c3) (* (cadddr row) c4)))
                                  b)))
          a)
)
;;; 역행렬 (아핀 변환) → 행렬 / nil(뒤집을 수 없음)
(defun ed:KCH:m-inv (m / a b c d e f g h i det r1 r2 r3 tv)
  (setq a (car (car m)) b (cadr (car m)) c (caddr (car m))
        d (car (cadr m)) e (cadr (cadr m)) f (caddr (cadr m))
        g (car (caddr m)) h (cadr (caddr m)) i (caddr (caddr m)))
  (setq det (+ (* a (- (* e i) (* f h))) (- (* b (- (* d i) (* f g)))) (* c (- (* d h) (* e g)))))
  (if (> (abs det) 1e-15)
    (progn
      (setq r1 (mapcar '(lambda (x) (/ x det)) (list (- (* e i) (* f h)) (- (* c h) (* b i)) (- (* b f) (* c e))))
            r2 (mapcar '(lambda (x) (/ x det)) (list (- (* f g) (* d i)) (- (* a i) (* c g)) (- (* c d) (* a f))))
            r3 (mapcar '(lambda (x) (/ x det)) (list (- (* d h) (* e g)) (- (* b g) (* a h)) (- (* a e) (* b d)))))
      (setq tv (list (cadddr (car m)) (cadddr (cadr m)) (cadddr (caddr m))))
      (list (append r1 (list (- (apply '+ (mapcar '* r1 tv)))))
            (append r2 (list (- (apply '+ (mapcar '* r2 tv)))))
            (append r3 (list (- (apply '+ (mapcar '* r3 tv)))))
            '(0.0 0.0 0.0 1.0))))
)
;;; 삽입(도면 객체 이름)의 행렬: 블록 좌표 → 삽입이 놓인 공간(또는 바깥 정의) 좌표
;;;  돌출 방향이 Z 가 아니면 nil (3D 로 기울어 놓인 삽입은 다루지 않음)
(defun ed:KCH:ins-mtx (e / ed n bh bp ip r sx sy sz c s)
  (setq ed (entget e) n (cdr (assoc 210 ed)))
  (if (or (null n) (equal n '(0.0 0.0 1.0) 1e-9))
    (progn
      (setq bh (tblobjname "BLOCK" (cdr (assoc 2 ed)))
            bp (if bh (cdr (assoc 10 (entget bh))) '(0.0 0.0 0.0))
            ip (cdr (assoc 10 ed)) r (cond ((cdr (assoc 50 ed))) (0.0))
            sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0)) sz (cond ((cdr (assoc 43 ed))) (1.0))
            c (cos r) s (sin r))
      (list (list (* sx c) (- (* sy s)) 0.0 (- (car ip) (- (* sx c (car bp)) (* sy s (cadr bp)))))
            (list (* sx s) (* sy c) 0.0 (- (cadr ip) (+ (* sx s (car bp)) (* sy c (cadr bp)))))
            (list 0.0 0.0 sz (- (caddr ip) (* sz (caddr bp))))
            '(0.0 0.0 0.0 1.0))))
)
;;; 평면(XY)에서 닮은꼴(균일 축척·회전·미러)인가 — 아니면 TransformBy 가 거부함 (K6)
(defun ed:KCH:m-sim-p (m / a b c d k1 k2)
  (setq a (car (car m)) b (cadr (car m)) c (car (cadr m)) d (cadr (cadr m))
        k1 (sqrt (+ (* a a) (* c c))) k2 (sqrt (+ (* b b) (* d d))))
  (and (> k1 1e-12) (equal k1 k2 (* k1 1e-9)) (equal (+ (* a b) (* c d)) 0.0 (* k1 k1 1e-9))
       (equal (caddr (car m)) 0.0 1e-12) (equal (caddr (cadr m)) 0.0 1e-12)
       (equal (car (caddr m)) 0.0 1e-12) (equal (cadr (caddr m)) 0.0 1e-12))
)
;;; TransformBy 에 넘길 행렬: Z 축척을 XY 축척과 같게 (평면 객체는 Z 축척과 상관없음)
(defun ed:KCH:m-tb (m / k)
  (setq k (sqrt (+ (expt (car (car m)) 2) (expt (car (cadr m)) 2))))
  (list (car m) (cadr m) (list 0.0 0.0 k (cadddr (caddr m))) (cadddr m))
)
;;; 다른 곳에 entmake 하려고 소유·핸들·공간 정보를 뺌. lay 가 있으면 레이어를 바꿈
(defun ed:KCH:strip (ed lay / out)
  (setq out (vl-remove-if '(lambda (x) (member (car x) '(-1 330 5 102 360 67 410))) ed))
  (if lay (setq out (subst (cons 8 lay) (assoc 8 out) out)))
  (if (= (getvar "CVPORT") 1) (setq out (append out (list '(67 . 1) (cons 410 (getvar "CTAB"))))))
  out
)
;;; 외부참조 레이어 이름 "도면|레이어" → "레이어"
(defun ed:KCH:xlay (nm / i)
  (if (setq i (vl-string-search "|" nm)) (substr nm (+ i 2)) nm)
)
(defun ed:KCH:straight-p (ed) (not (vl-some '(lambda (x) (and (= (car x) 42) (/= (cdr x) 0.0))) ed)))
;;; 좌표를 직접 바꿈 (선·점·곧은 폴리선) → e / nil
(defun ed:KCH:map-pts (e m / ed tp z q)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (if (= tp "LWPOLYLINE")
    (progn
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)) q (ed:KCH:m-pt m (list 0.0 0.0 z)))
      (setq ed (mapcar '(lambda (x) (if (= (car x) 10)
                                      (list 10 (car (ed:KCH:m-pt m (list (cadr x) (caddr x) z))) (cadr (ed:KCH:m-pt m (list (cadr x) (caddr x) z))))
                                      x))
                       ed))
      (if (assoc 38 ed) (setq ed (subst (cons 38 (caddr q)) (assoc 38 ed) ed))))
    (setq ed (mapcar '(lambda (x) (if (member (car x) '(10 11)) (cons (car x) (ed:KCH:m-pt m (cdr x))) x)) ed)))
  (if (entmod ed) e (progn (entdel e) nil))
)
;;; 객체 src 를 owner(블록 정의·공간 VLA)에 복사하고 행렬 m 적용 → 새 객체 이름 / nil(못 함)
;;;  xr  : src 가 외부참조 안 객체면 T — CopyObjects 가 안 되므로 지금 공간에 entmakex (K7)
;;;  lay : 새 객체 레이어 (nil = 그대로)
;;;  닮은꼴이 아니면(비균일 축척) 선·점·곧은 폴리선만 좌표로 만들고 나머지는 nil (K6)
(defun ed:KCH:xcopy (src owner m xr lay / ed tp sim ne r)
  (setq ed (entget src) tp (cdr (assoc 0 ed)) sim (ed:KCH:m-sim-p m))
  (if (or sim (member tp '("LINE" "POINT")) (and (= tp "LWPOLYLINE") (ed:KCH:straight-p ed)))
    (progn
      (if xr
        (progn
          (setq ne (vl-catch-all-apply 'entmakex (list (ed:KCH:strip ed lay))))
          (if (vl-catch-all-error-p ne) (setq ne nil)))
        (progn
          (setq r (vl-catch-all-apply 'vla-CopyObjects (list (ed:KCH:doc) (ed:KCH:arr (list (ed:KCH:obj src))) owner)))
          (setq ne (if (vl-catch-all-error-p r) nil
                     (vlax-vla-object->ename (car (vlax-safearray->list (vlax-variant-value r))))))
          (if (and ne lay) (vl-catch-all-apply 'vla-put-Layer (list (ed:KCH:obj ne) lay)))))
      (cond ((null ne) nil)
            ((not sim) (ed:KCH:map-pts ne m))
            ((ed:KCH:try 'vla-TransformBy (list (ed:KCH:obj ne) (vlax-tmatrix (ed:KCH:m-tb m)))) ne)
            (T (entdel ne) nil))))
)
;;; 객체가 들어 있는 정의(또는 공간)의 이름
(defun ed:KCH:owner-name (e / br)
  (if (setq br (cdr (assoc 330 (entget e)))) (cdr (assoc 2 (entget br))))
)
;;; nentselp 결과 해석 → (객체 행렬 바깥삽입 외부참조?) / 문자열(안 되는 이유)
;;;  inner : "obj" = 집은 객체 하나 / "block" = 바깥 블록 바로 안의 블록 자체 (외부참조에서는 obj)
;;;  치수 안 객체를 집으면 치수 자체. 속성(ATTRIB)은 (속성 행렬 nil nil)
(defun ed:KCH:resolve (ns inner / e m par outer xr dim k)
  (setq e (car ns) m (if (= (length (caddr ns)) 4) (caddr ns)) par (cadddr ns) outer (last par))
  (if (null m) (setq m '((1.0 0.0 0.0 0.0) (0.0 1.0 0.0 0.0) (0.0 0.0 1.0 0.0) (0.0 0.0 0.0 1.0))))
  (cond
    ((= (cdr (assoc 0 (entget e))) "ATTRIB") (list e m nil nil))
    ((or (null outer) (/= (cdr (assoc 0 (entget outer))) "INSERT")) "블록·외부참조 안의 객체가 아닙니다.")
    (T
      (foreach p par
        (if (and (= (cdr (assoc 0 (entget p))) "INSERT") (ed:KCH:xref-p (cdr (assoc 2 (entget p))))) (setq xr T))
        (if (and (null dim) (= (cdr (assoc 0 (entget p))) "DIMENSION")) (setq dim p)))
      (if dim (setq e dim))
      (if (and (= inner "block") (not xr) (>= (length par) 2))
        (progn
          (setq k (nth (- (length par) 2) par))
          (if (setq m (ed:KCH:ins-mtx outer)) (setq e k))))
      (if m (list e m outer xr) "3D 로 기울어 놓인 블록은 다루지 않습니다.")))
)
;;; 블록 이름(대문자) → ((놓인 정의·공간 VLA . 삽입 이름) ...) 색인. 외부참조 정의 안은 뺌
(defun ed:KCH:ins-index (/ idx k)
  (vlax-for b (ed:KCH:blocks)
    (if (= (vla-get-IsXRef b) :vlax-false)
      (vlax-for o b
        (if (= (vla-get-ObjectName o) "AcDbBlockReference")
          (progn
            (setq k (strcase (vla-get-Name o)))
            (setq idx (if (assoc k idx)
                        (subst (cons k (cons (cons b (vlax-vla-object->ename o)) (cdr (assoc k idx)))) (assoc k idx) idx)
                        (cons (list k (cons b (vlax-vla-object->ename o))) idx))))))))
  idx
)
;;; 블록 nm 이 놓인 모든 자리를 공간(배치)까지 거슬러 올라가 행렬을 곱함 → ((공간 VLA . 행렬) ...)
(defun ed:KCH:paths (idx nm depth / out m)
  (if (< depth 16)
    (foreach x (cdr (assoc (strcase nm) idx))
      (if (setq m (ed:KCH:ins-mtx (cdr x)))
        (if (= (vla-get-IsLayout (car x)) :vlax-true)
          (setq out (cons (cons (car x) m) out))
          (foreach p (ed:KCH:paths idx (vla-get-Name (car x)) (1+ depth))
            (setq out (cons (cons (car p) (ed:KCH:m-mul (cdr p) m)) out)))))))
  out
)
;;; 정의 a 안에 (중첩 끝까지) 블록 b 가 들어 있거나 a = b 인가 — 자기 자신을 품는 블록 방지
(defun ed:KCH:uses-p (a b depth / hit)
  (cond ((= (strcase a) (strcase b)) T)
        ((or (>= depth 16) (null (tblsearch "BLOCK" a))) nil)
        (T
          (vlax-for o (vla-Item (ed:KCH:blocks) a)
            (if (and (null hit) (= (vla-get-ObjectName o) "AcDbBlockReference"))
              (setq hit (ed:KCH:uses-p (vla-get-Name o) b (1+ depth)))))
          hit))
)
;;; 동적 블록인가
(defun ed:KCH:dyn-p (e / r)
  (setq r (vl-catch-all-apply 'vla-get-IsDynamicBlock (list (ed:KCH:obj e))))
  (or (ed:KCH:anon-p (cdr (assoc 2 (entget e)))) (and (not (vl-catch-all-error-p r)) (= r :vlax-true)))
)
;;; ---------- [블록 변환 공통 BX 끝] ----------

;;; ---------- 기준점 엔진 (ED_KB 0.1.3 과 같은 코드) ----------
;;; XCLIP(공간 필터) 엔티티 데이터 / nil
(defun ed:KCH:spf (e / xd fd)
  (if (and (setq xd (cdr (assoc 360 (entget e)))) (setq fd (dictsearch xd "ACAD_FILTER")))
    (dictsearch (cdr (assoc -1 fd)) "SPATIAL"))
)
;;; XCLIP 경계 보정 → T / nil
;;;  경계 점(그룹 10)은 '자를 때의 삽입 변환' 좌표계에 있음 (G5 KB-2: 30도·2배 삽입에서 확인. K5 는 0도·1배라 구분 안 됨)
;;;  그룹 40 의 첫 12개 = 3×4 행렬(행 순서, KB-2b 로 확인) = 자를 때 삽입 변환의 역 → 그 역행렬로 블록 좌표 d 를 경계 좌표 벡터로 바꿔 뺌
;;;  (그룹 72 = 1 이면 앞 자르기 거리 40 하나가 먼저 옴)
(defun ed:KCH:clip-shift (e d / sp vs m0 v)
  (if (setq sp (ed:KCH:spf e))
    (progn
      (foreach x sp (if (= (car x) 40) (setq vs (cons (cdr x) vs))))
      (setq vs (reverse vs))
      (if (= (cdr (assoc 72 sp)) 1) (setq vs (cdr vs)))
      (if (>= (length vs) 12)
        (setq m0 (ed:KCH:m-inv (list (list (nth 0 vs) (nth 1 vs) (nth 2 vs) (nth 3 vs))
                                    (list (nth 4 vs) (nth 5 vs) (nth 6 vs) (nth 7 vs))
                                    (list (nth 8 vs) (nth 9 vs) (nth 10 vs) (nth 11 vs))
                                    '(0.0 0.0 0.0 1.0)))))
      (setq v (ed:KCH:m-vec (if m0 m0 (ed:KCH:ins-mtx e)) d))
      (entmod (mapcar '(lambda (x) (if (= (car x) 10) (list 10 (- (cadr x) (car v)) (- (caddr x) (cadr v))) x)) sp))))
)
;;; 안 되는 이유 / nil
(defun ed:KCH:check (e / nm bad)
  (setq nm (cdr (assoc 2 (entget e))))
  (cond ((ed:KCH:xref-p nm) "외부참조는 기준점을 바꿀 수 없습니다.")
        ((ed:KCH:dyn-p e) "동적 블록은 기준점을 바꿀 수 없습니다 (블록 편집기에서 바꿔 주세요).")
        ((null (ed:KCH:ins-mtx e)) "3D 로 기울어 놓인 블록은 다루지 않습니다.")
        (T nil))
)
;;; 처리: 삽입 e 의 블록 기준점을 pt(e 가 놓인 공간의 월드 좌표)로 바꿈. 화면 위치는 그대로
;;;  정의 안 객체를 −d 옮기고, 모든 삽입(모든 배치 + 다른 정의 안 중첩 삽입)을 회전·축척·미러에 맞춰 +d 보정 (K5-b·e)
;;;  속성은 제자리, XCLIP 경계도 보정 → (삽입 개수 XCLIP개수 경계실패개수) / 문자열(안 되는 이유)
(defun ed:KCH:rebase (e pt / nm why inv bh bp b d idx all lk o v nc nf)
  (setq nm (cdr (assoc 2 (entget e))))
  (cond
    ((setq why (ed:KCH:check e)) why)
    (T
      (setq inv (ed:KCH:m-inv (ed:KCH:ins-mtx e))
            bh (tblobjname "BLOCK" nm) bp (cdr (assoc 10 (entget bh)))
            b (ed:KCH:m-pt inv pt)
            d (list (- (car b) (car bp)) (- (cadr b) (cadr bp)) 0.0)
            idx (ed:KCH:ins-index) all (cdr (assoc (strcase nm) idx)) lk 0 nc 0 nf 0)
      (foreach x all
        (cond ((ed:c1:locked-p (cdr x)) (setq lk (1+ lk)))
              ((null (ed:KCH:ins-mtx (cdr x))) (setq why "3D 로 기울어 놓인 같은 블록이 있어 바꿀 수 없습니다."))))
      (vlax-for o (vla-Item (ed:KCH:blocks) nm) (if (ed:c1:locked-p (vlax-vla-object->ename o)) (setq lk (1+ lk))))
      (cond
        (why why)
        ((> lk 0) (strcat "잠긴 레이어에 이 블록(또는 블록 안 객체)이 " (itoa lk) "개 있습니다. 레이어 잠금을 풀고 다시 하세요."))
        ((equal d '(0.0 0.0 0.0) 1e-9) "지금 기준점과 같은 점입니다.")
        (T
          (vlax-for o (vla-Item (ed:KCH:blocks) nm) (vla-Move o (ed:KCH:p3 '(0 0 0)) (ed:KCH:p3 (mapcar '- d))))
          (foreach x all
            (setq o (ed:KCH:obj (cdr x)) v (ed:KCH:m-vec (ed:KCH:ins-mtx (cdr x)) d))
            (vla-Move o (ed:KCH:p3 '(0 0 0)) (ed:KCH:p3 v))
            (if (= (vla-get-HasAttributes o) :vlax-true)
              (foreach a (vlax-invoke o 'GetAttributes) (vla-Move a (ed:KCH:p3 v) (ed:KCH:p3 '(0 0 0)))))
            (if (ed:KCH:spf (cdr x))
              (if (ed:KCH:clip-shift (cdr x) d) (setq nc (1+ nc)) (setq nf (1+ nf)))))
          (list (length all) nc nf)))))
)
;;; ---------- 기준점 엔진 끝 ----------

;;; ---------- 이름 엔진 (ED_KR 0.1.3 과 같은 코드) ----------
;;; 처리: 정의 old 의 이름을 nm 으로 → nil(성공) / 문자열(실패 이유)
;;;  모든 삽입이 따라옴 (K4-a). 동적 블록은 원래 정의 이름을 바꿈
(defun ed:KCH:rename-all (old nm / bd)
  (cond ((ed:KCH:bad-name nm))
        ((ed:KCH:xref-p old) "외부참조 이름은 바꾸지 않습니다.")
        ((null (setq bd (ed:KCH:try 'vla-Item (list (ed:KCH:blocks) old)))) "정의를 찾지 못했습니다.")
        ((not (ed:KCH:try 'vla-put-Name (list bd nm))) "이름을 바꾸지 못했습니다.")
        (T nil))
)
;;; 처리: 고른 삽입들만 새 이름으로 (정의 복사 → 바꿔 끼움) → 바꾼 개수 / 문자열
(defun ed:KCH:rename-some (ins-list nm / src)
  (setq src (cdr (assoc 2 (entget (car ins-list)))))
  (cond ((ed:KCH:bad-name nm))
        ((null (ed:KCH:copy-def src nm)) "정의를 복사하지 못했습니다.")
        (T (ed:KCH:swap ins-list nm)))
)
;;; ---------- 이름 엔진 끝 ----------

;;; ---------- [블록 안 특성 공통 KP] ED_KCO·ED_KLT 같은 코드 (고칠 때 함께, 함수 접두사만 다름) ----------
;;; 블록 정의를 바꾸므로 도면에 놓인 같은 블록이 모두 바뀝니다.
;;; 동적 블록은 원래 이름이 같은 정의(*U…)를 모두 바꿉니다. 외부참조는 건드리지 않습니다.
;;; 각 파일은 ed:KCH:one (객체 하나 바꾸기 → 'done / 'same / 'fail) 과
;;; ed:KCH:doc · ed:KCH:obj · ed:KCH:eff (블록 공통 BK 와 같은 내용) 를 이 블록 밖에 둡니다.
(setq ed:KCH:*max-depth* 32)

;;; 외부참조이거나 외부참조에 딸린 블록인가
(defun ed:KCH:xr-p (nm / b)
  (and nm (setq b (tblsearch "BLOCK" nm)) (/= 0 (logand 20 (cdr (assoc 70 b)))))
)
;;; 대소문자 없이 겹치지 않게 더하기
(defun ed:KCH:add-u (lst x)
  (if (or (null x) (member (strcase x) (mapcar 'strcase lst))) lst (append lst (list x)))
)
(defun ed:KCH:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

;;; [호환 구역] 레이어 잠금 (ED_LCX 와 같은 방식)
(defun ed:KCH:lay-locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name)) (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:KCH:lay-lock (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e) fl (cdr (assoc 70 ed)) fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)
;;; 잠긴 레이어면 잠깐 풀고 바꾼 뒤 다시 잠금 → 'done / 'same / 'fail
(defun ed:KCH:one-safe (e val / lay lk r)
  (setq lay (cdr (assoc 8 (entget e))) lk (ed:KCH:lay-locked-p lay))
  (if lk (ed:KCH:lay-lock lay nil))
  (setq r (vl-catch-all-apply 'ed:KCH:one (list e val)))
  (if lk (ed:KCH:lay-lock lay T))
  (if (vl-catch-all-error-p r) 'fail r)
)
(defun ed:KCH:tally (cnt r)
  (cond ((eq r 'done) (list (1+ (car cnt)) (cadr cnt) (caddr cnt)))
        ((eq r 'same) (list (car cnt) (1+ (cadr cnt)) (caddr cnt)))
        (T (list (car cnt) (cadr cnt) (1+ (caddr cnt)))))
)

;;; 블록 선택 (미리 선택해 두어도 됨) → 선택 / nil
(defun ed:KCH:pick (msg / ss)
  (if (setq ss (ssget "_I" '((0 . "INSERT"))))
    (sssetfirst nil nil)
    (progn
      (ed:c1:say msg)
      (setq ss (ssget '((0 . "INSERT"))))))
  ss
)

;;; 선택한 삽입 → (보이는 이름 목록  바꿀 정의 이름 목록  도면의 같은 블록 삽입 목록  외부참조 수)
;;;  보이는 이름이 같은 삽입을 도면 전체(모형·모든 배치)에서 모음
(defun ed:KCH:collect (ss / i e effs xr s defs ins)
  (setq i 0 xr 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i))
    (if (ed:KCH:xr-p (cdr (assoc 2 (entget e))))
      (setq xr (1+ xr))
      (setq effs (ed:KCH:add-u effs (ed:KCH:eff e)))))
  (if (and effs (setq s (ssget "_X" '((0 . "INSERT")))))
    (progn
      (setq i 0)
      (repeat (sslength s)
        (setq e (ssname s i) i (1+ i))
        (if (member (strcase (ed:KCH:eff e)) (mapcar 'strcase effs))
          (setq ins (cons e ins) defs (ed:KCH:add-u defs (cdr (assoc 2 (entget e)))))))))
  (foreach x effs (if (tblsearch "BLOCK" x) (setq defs (ed:KCH:add-u defs x))))
  (list effs defs (reverse ins) xr)
)

;;; 블록 정의 안 객체 모두 (중첩 블록 정의 포함, 외부참조 제외) → ((바꿈 같음 실패) seen)
(defun ed:KCH:walk (bname val seen depth cnt / b e ed tp res)
  (if (and bname (< depth ed:KCH:*max-depth*)
           (not (member (strcase bname) seen)) (not (ed:KCH:xr-p bname))
           (setq b (tblobjname "BLOCK" bname)))
    (progn
      (setq seen (cons (strcase bname) seen) e (entnext b))
      (while e
        (setq ed (entget e) tp (cdr (assoc 0 ed)))
        (if (= tp "ENDBLK")
          (setq e nil)
          (progn
            (if (not (member tp '("SEQEND" "VERTEX")))
              (setq cnt (ed:KCH:tally cnt (ed:KCH:one-safe e val))))
            (if (= tp "INSERT")
              (setq res (ed:KCH:walk (cdr (assoc 2 ed)) val seen (1+ depth) cnt)
                    cnt (car res) seen (cadr res)))
            (setq e (entnext e)))))))
  (list cnt seen)
)

;;; 도면에 놓인 삽입의 속성 → (바꿈 같음 실패)
(defun ed:KCH:attribs (ins val / cnt e ed)
  (setq cnt (list 0 0 0))
  (foreach x ins
    (if (= 1 (cdr (assoc 66 (entget x))))
      (progn
        (setq e (entnext x))
        (while (and e (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
          (setq cnt (ed:KCH:tally cnt (ed:KCH:one-safe e val)) e (entnext e))))))
  cnt
)

;;; 바꾸기 전 확인 → T / nil
(defun ed:KCH:confirm (title effs cnt / kw)
  (ed:c1:say (strcat "[" title "] 블록 정의를 바꿉니다: " (ed:KCH:join effs)))
  (ed:c1:say (strcat "  → 도면에 놓인 같은 블록 " (itoa cnt) "개가 모두 바뀝니다. (중첩 블록 포함, 외부참조 제외)"))
  (initget "Y N")
  (setq kw (getkword "\n바꿀까요? [예(Y)/아니오(N)] <예>: "))
  (/= kw "N")
)

;;; 실행 → (보이는 이름 목록  삽입 수  정의 안 (바꿈 같음 실패)  속성 (바꿈 같음 실패)  외부참조 수) / nil (바꿀 것 없음·그만둠)
;;;  ask = T 이면 바꾸기 전에 확인
(defun ed:KCH:run (title ss val ask / col effs defs ins xr cnt res seen at)
  (setq col (ed:KCH:collect ss) effs (car col) defs (cadr col) ins (caddr col) xr (cadddr col))
  (cond
    ((null defs)
      (ed:c1:say (strcat "[" title "] 바꿀 블록이 없습니다" (if (> xr 0) " (외부참조는 건드리지 않음)." ".")))
      nil)
    ((and ask (not (ed:KCH:confirm title effs (length ins))))
      (ed:c1:say (strcat "[" title "] 바꾸지 않았습니다."))
      nil)
    (T
      (setq cnt (list 0 0 0))
      (foreach d defs
        (setq res (ed:KCH:walk d val seen 0 cnt) cnt (car res) seen (cadr res)))
      (setq at (ed:KCH:attribs ins val))
      (vl-catch-all-apply 'vla-Regen (list (ed:KCH:doc) acAllViewports))
      (list effs (length ins) cnt at xr)))
)

;;; 결과 한 줄
(defun ed:KCH:report (title res what / cnt at)
  (setq cnt (nth 2 res) at (nth 3 res))
  (ed:c1:say (strcat "[" title "] 블록 " (itoa (length (car res))) "종 (도면에 놓인 " (itoa (cadr res)) "개) → " what
                     " · 블록 안 바꿈 " (itoa (car cnt)) " / 이미 그 값 " (itoa (cadr cnt)) " / 실패 " (itoa (caddr cnt))
                     (if (> (+ (car at) (cadr at) (caddr at)) 0)
                       (strcat " · 속성 바꿈 " (itoa (car at)) (if (> (caddr at) 0) (strcat " (실패 " (itoa (caddr at)) ")") ""))
                       "")))
  (if (> (nth 4 res) 0) (ed:c1:say (strcat "  외부참조 " (itoa (nth 4 res)) "개는 건너뜀")))
)
;;; ---------- [블록 안 특성 공통 KP 끝] ----------

;;; 기본 설정: 기억하는 것 없음 (블록마다 다름)
;;; 도면에 없는 선종류를 찾아 불러올 파일 (앞에서부터)
(setq ed:KCH:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "acad.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
;;; 기준점 목록 (대화창 순서) — 블록 정의 외곽 상자에서의 자리 (x 비율 y 비율)
(setq ed:KCH:*bp-list*
  '(("그대로") ("화면에서 점 지정") ("왼쪽 아래" 0.0 0.0) ("아래 가운데" 0.5 0.0) ("오른쪽 아래" 1.0 0.0)
    ("왼쪽 가운데" 0.0 0.5) ("가운데" 0.5 0.5) ("오른쪽 가운데" 1.0 0.5)
    ("왼쪽 위" 0.0 1.0) ("위 가운데" 0.5 1.0) ("오른쪽 위" 1.0 1.0)))
(setq ed:KCH:*col-list* '("그대로" "ByLayer" "ByBlock" "색 지정"))

;;; ── 색 (ED_KCO 와 같은 방식) ──
;;;  번호 색: (I . 번호) — 0 ByBlock, 256 ByLayer, 1~255 / 트루컬러: (T . 24비트 값)
(defun ed:KCH:key (ed)
  (cond ((assoc 420 ed) (cons "T" (cdr (assoc 420 ed))))
        (T (cons "I" (cond ((cdr (assoc 62 ed))) (256)))))
)
(defun ed:KCH:key-name (k)
  (if (= (car k) "T")
    (strcat (itoa (lsh (cdr k) -16)) "," (itoa (logand (lsh (cdr k) -8) 255)) "," (itoa (logand (cdr k) 255)))
    (cond ((= (cdr k) 256) "ByLayer") ((= (cdr k) 0) "ByBlock") (T (itoa (cdr k)))))
)
(defun ed:KCH:parse (s / p1 p2 r g b v)
  (setq s (strcase (vl-string-trim " " (if s s ""))))
  (cond
    ((member s '("BYLAYER" "BL")) (cons "I" 256))
    ((member s '("BYBLOCK" "BB")) (cons "I" 0))
    ((and (setq p1 (vl-string-search "," s)) (setq p2 (vl-string-search "," s (1+ p1))))
      (setq r (atoi (substr s 1 p1)) g (atoi (substr s (+ p1 2) (- p2 p1 1))) b (atoi (substr s (+ p2 2))))
      (if (and (<= 0 r 255) (<= 0 g 255) (<= 0 b 255))
        (cons "T" (+ (lsh r 16) (lsh g 8) b))))
    ((and (setq v (distof s 2)) (= v (fix v)) (<= 0 (fix v) 256)) (cons "I" (fix v))))
)
;;; [호환 구역] 객체에 색 열쇠 넣기 (ED_LCX 와 같은 방식 — TrueColor 객체)
(defun ed:KCH:put (e k / o c)
  (setq o (ed:KCH:obj e))
  (if o
    (not (vl-catch-all-error-p
           (vl-catch-all-apply
             '(lambda ()
                (setq c (vla-get-TrueColor o))
                (if (= (car k) "T")
                  (vla-SetRGB c (lsh (cdr k) -16) (logand (lsh (cdr k) -8) 255) (logand (cdr k) 255))
                  (vla-put-ColorIndex c (cdr k)))
                (vla-put-TrueColor o c))
             nil))))
)

;;; ── 선종류 (ED_KLT 와 같은 방식) ──
(defun ed:KCH:cur (ed) (strcase (cond ((cdr (assoc 6 ed))) ("BYLAYER"))))
;;; 입력 이름 → 쓸 이름 / nil.  load = T 이면 도면에 없을 때 선종류 파일에서 불러봄
(defun ed:KCH:norm (s load / u t1 f)
  (setq s (vl-string-trim " " (if s s "")) u (strcase s))
  (cond
    ((= s "") nil)
    ((member u '("BYLAYER" "BL")) "ByLayer")
    ((member u '("BYBLOCK" "BB")) "ByBlock")
    ((or (vl-string-search "*" s) (vl-string-search "?" s) (vl-string-search "|" s)) nil)
    ((setq t1 (tblsearch "LTYPE" s)) (cdr (assoc 2 t1)))
    (load
      (foreach fl ed:KCH:*lin-files*
        (if (and (not (tblsearch "LTYPE" s)) (setq f (findfile fl)))
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:KCH:doc)) s f))))
      (if (setq t1 (tblsearch "LTYPE" s)) (cdr (assoc 2 t1)))))
)
;;; 도면의 선종류 이름 목록 (외부참조 것·ByLayer·ByBlock 빼고)
(defun ed:KCH:names (/ t1 out nm)
  (setq t1 (tblnext "LTYPE" T))
  (while t1
    (setq nm (cdr (assoc 2 t1)))
    (if (not (or (wcmatch nm "*|*") (member (strcase nm) '("BYLAYER" "BYBLOCK"))))
      (setq out (cons nm out)))
    (setq t1 (tblnext "LTYPE")))
  (reverse out)
)

;;; 객체의 선종류 축척 (그룹 48, 없으면 1)
(defun ed:KCH:ltsc (ed) (cond ((cdr (assoc 48 ed))) (1.0)))
;;; 숫자 → 짧은 글자 (0.5 · 10 · 12.5)
(defun ed:KCH:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)

;;; 블록 안 특성 공통 KP 가 부르는 객체 하나 바꾸기 — val: ("C" . 색 열쇠) / ("L" . 선종류 이름) / ("S" . 선종류 축척)
(defun ed:KCH:one (e val / k nm o v)
  (cond
    ((= (car val) "S")
      ;; 선종류 축척 (그룹 48, 없으면 1)
      (setq v (cdr val))
      (cond ((equal (ed:KCH:ltsc (entget e)) v 1e-9) 'same)
            ((and (setq o (ed:KCH:obj e))
                  (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-LinetypeScale (list o v))))
                  (equal (ed:KCH:ltsc (entget e)) v 1e-9))
              'done)
            (T 'fail)))
    ((= (car val) "C")
      (setq k (cdr val))
      (cond ((equal (ed:KCH:key (entget e)) k) 'same)
            ((and (ed:KCH:put e k) (equal (ed:KCH:key (entget e)) k)) 'done)
            (T 'fail)))
    (T
      (setq nm (cdr val))
      (cond ((= (ed:KCH:cur (entget e)) (strcase nm)) 'same)
            ((and (setq o (ed:KCH:obj e))
                  (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Linetype (list o nm))))
                  (= (ed:KCH:cur (entget e)) (strcase nm)))
              'done)
            (T 'fail))))
)

;;; ── 기준점 자리 ──
;;; 블록 정의 안 객체 외곽 (블록 좌표, 속성 정의 뺌) → (xmin ymin xmax ymax) / nil
(defun ed:KCH:def-box (nm / bd b mn mx o)
  (if (setq bd (ed:KCH:try 'vla-Item (list (ed:KCH:blocks) nm)))
    (vlax-for o bd
      (if (and (/= (vla-get-ObjectName o) "AcDbAttributeDefinition")
               (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))))
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
              b (if b
                  (list (min (car b) (car mn)) (min (cadr b) (cadr mn)) (max (caddr b) (car mx)) (max (cadddr b) (cadr mx)))
                  (list (car mn) (cadr mn) (car mx) (cadr mx)))))))
  b
)
;;; 기준점 목록 번호 i (2~10) → 삽입 e 가 놓인 공간 좌표의 점 / nil
(defun ed:KCH:bp-point (e i / it b m)
  (setq it (nth i ed:KCH:*bp-list*))
  (if (and (cdr it) (setq b (ed:KCH:def-box (cdr (assoc 2 (entget e))))) (setq m (ed:KCH:ins-mtx e)))
    (ed:KCH:m-pt m (list (+ (car b) (* (cadr it) (- (caddr b) (car b))))
                         (+ (cadr b) (* (caddr it) (- (cadddr b) (cadr b))))
                         0.0)))
)

;;; ── 이름 (ED_KR 방식) ──
;;; 같은 이름 모두: 대소문자만 바꾸는 것도 됨 → nil(성공) / 문자열(실패 이유)
(defun ed:KCH:rename (old nm / bd)
  (if (and (= (strcase old) (strcase nm)) (/= old nm))
    (cond ((null (setq bd (ed:KCH:try 'vla-Item (list (ed:KCH:blocks) old)))) "정의를 찾지 못했습니다.")
          ((not (ed:KCH:try 'vla-put-Name (list bd nm))) "이름을 바꾸지 못했습니다.")
          (T nil))
    (ed:KCH:rename-all old nm))
)

;;; ── 분해 허용 (0.1.12) ──
(setq ed:KCH:*exp-list* '("그대로" "허용" "금지"))
;;; 삽입 e 의 블록 정의들 (동적 블록은 원래 정의와 지금 모양의 정의)
(defun ed:KCH:exp-defs (e / out d)
  (foreach nm (list (ed:KCH:eff e) (cdr (assoc 2 (entget e))))
    (if (and (setq d (ed:KCH:try 'vla-Item (list (ed:KCH:blocks) nm))) (not (vl-some '(lambda (x) (= (vla-get-Name x) (vla-get-Name d))) out)))
      (setq out (cons d out))))
  (reverse out)
)
;;; 지금 분해할 수 있는가
(defun ed:KCH:exp-p (e / d)
  (setq d (car (ed:KCH:exp-defs e)))
  (or (null d) (not (eq (vl-catch-all-apply 'vla-get-Explodable (list d)) :vlax-false)))
)
;;; 허용(on = T)·금지 → 성공하면 T
(defun ed:KCH:exp-set (e on / ok)
  (setq ok T)
  (foreach d (ed:KCH:exp-defs e)
    (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Explodable (list d (if on :vlax-true :vlax-false)))) (setq ok nil)))
  ok
)
;;; ── 바꿀 내용 정하기 ──
;;; 처음 상태 (대화창 칸 값) — name scope colm col ltl lt lts bp pt + 보기용 cnt why
(defun ed:KCH:state (e / col)
  (setq col (ed:KCH:collect (ssadd e)))
  (list (cons "name" (ed:KCH:eff e)) '("scope" . "A") '("colm" . "0") '("col" . "") '("ltl" . "0") '("lt" . "") '("lts" . "")
        '("bp" . "0") '("exp" . "0") '("pt") (cons "cnt" (length (caddr col))) (cons "why" (ed:KCH:check e)))
)

;;; 상태 → (새이름|nil 범위 색열쇠|nil 선종류|nil 기준점|nil 선종류축척|nil 분해|nil(허용 Y·금지 N)) / 문자열(안 되는 이유)
(defun ed:KCH:plan (e sv / old nm sc cm ck li ln bpi pt why ls lv ex)
  (setq old (ed:KCH:eff e)
        nm (vl-string-trim " " (ed:c1:cfg-get sv "name"))
        sc (ed:c1:cfg-get sv "scope")
        cm (ed:c1:cfg-get sv "colm")
        li (atoi (ed:c1:cfg-get sv "ltl"))
        bpi (atoi (ed:c1:cfg-get sv "bp")))
  (setq ex (cdr (assoc (ed:c1:cfg-get sv "exp") '(("1" . "Y") ("2" . "N")))))
  ;; 이름
  ;;  (0.1.10) '선택한 블록만'은 새 이름 정의가 있어야 이 블록 하나만 바뀜 → 이름이 똑같을 때도 막음
  (cond ((and (= nm old) (/= sc "S")) (setq nm nil))
        ((= nm "") (setq why "새 이름이 비었습니다."))
        ((= (strcase nm) (strcase old))
          (if (= sc "S") (setq why "선택한 블록만 바꿀 때는 지금과 다른 이름을 넣으세요.")))
        ((setq why (ed:KCH:bad-name nm)) (setq why (strcat "이름: " why))))
  ;; 색
  (if (null why)
    (cond ((= cm "1") (setq ck (cons "I" 256)))
          ((= cm "2") (setq ck (cons "I" 0)))
          ((= cm "3")
            (if (null (setq ck (ed:KCH:parse (ed:c1:cfg-get sv "col"))))
              (setq why "색은 번호 0~256, ByLayer, ByBlock 또는 R,G,B 로 넣으세요.")))))
  ;; 선종류: 0 그대로 · 1 ByLayer · 2 ByBlock · 3~ 도면 선종류 · 그 뒤 = 이름 입력
  (if (null why)
    (cond ((= li 0) nil)
          ((= li 1) (setq ln "ByLayer"))
          ((= li 2) (setq ln "ByBlock"))
          ((< li (+ 3 (length ed:KCH:*lts*))) (setq ln (nth (- li 3) ed:KCH:*lts*)))
          ((null (setq ln (ed:KCH:norm (ed:c1:cfg-get sv "lt") T)))
            (setq why (strcat "'" (ed:c1:cfg-get sv "lt") "' 선종류가 도면에 없고 선종류 파일에서도 찾지 못했습니다.")))))
  ;; 선종류 축척: 빈칸 = 그대로
  (if (null why)
    (progn
      (setq ls (vl-string-trim " " (cond ((ed:c1:cfg-get sv "lts")) (""))))
      (if (/= ls "")
        (if (and (setq lv (distof ls 2)) (> lv 0.0))
          (setq lv (float lv))
          (setq why "선종류 축척은 0보다 큰 숫자로 넣으세요 (빈칸 = 그대로).")))))
  ;; 기준점
  (if (null why)
    (cond ((= bpi 0) nil)
          ((ed:c1:cfg-get sv "why") (setq why (strcat "기준점: " (ed:c1:cfg-get sv "why"))))
          ((= bpi 1)
            (if (null (setq pt (ed:c1:cfg-get sv "pt"))) (setq why "[점 지정 <] 으로 새 기준점을 찍어 주세요.")))
          ((null (setq pt (ed:KCH:bp-point e bpi))) (setq why "블록 외곽을 구하지 못했습니다."))))
  (cond (why why)
        ((not (or nm ck ln pt lv ex)) "바꿀 것이 없습니다.")
        (T (list nm sc ck ln pt lv ex)))
)

;;; KP 실행 결과 → 한 줄
(defun ed:KCH:line (what r / c a)
  (if r
    (progn
      (setq c (nth 2 r) a (nth 3 r))
      (strcat what ": 블록 안 " (itoa (car c)) "개 바꿈 (이미 그 값 " (itoa (cadr c)) ", 실패 " (itoa (caddr c)) ")"
              (if (> (+ (car a) (cadr a) (caddr a)) 0) (strcat ", 속성 " (itoa (car a)) "개") "")))
    (strcat what ": 바꿀 블록이 없습니다."))
)

;;; 실행 → (결과 줄 목록 . 모두 됐나)
;;;  순서: (선택한 블록만 새 이름) → 기준점 → 색 → 선종류 → 선종류 축척 → 분해 → (같은 이름 모두 새 이름)
(defun ed:KCH:apply (e plan / nm sc ck ln pt lv old out r ok ex exp0)
  (setq nm (nth 0 plan) sc (nth 1 plan) ck (nth 2 plan) ln (nth 3 plan) pt (nth 4 plan) lv (nth 5 plan)
        ex (nth 6 plan) old (ed:KCH:eff e) ok T exp0 (ed:KCH:exp-p e))
  (if (and nm (= sc "S"))
    (if (= (type (setq r (ed:KCH:rename-some (list e) nm))) 'STR)
      (setq ok nil out (cons (strcat "이름: " r) out))
      (setq out (cons (strcat "이름: " old " → " nm " (선택한 블록만, 원래 이름 블록은 그대로)") out))))
  ;; 새 정의는 분해 허용으로 만들어지므로 원래 금지였으면 따라감 (0.1.12)
  (if (and ok nm (= sc "S") (not exp0) (null ex)) (ed:KCH:exp-set e nil))
  (if (and ok pt)
    (if (= (type (setq r (ed:KCH:rebase e pt))) 'STR)
      (setq ok nil out (cons (strcat "기준점: " r) out))
      (setq out (cons (strcat "기준점: 바꿈 (삽입 " (itoa (car r)) "개 보정"
                              (if (> (cadr r) 0) (strcat ", XCLIP 경계 " (itoa (cadr r)) "개 보정") "")
                              (if (> (caddr r) 0) (strcat ", XCLIP 경계 보정 실패 " (itoa (caddr r)) "개 — 경계를 다시 지정해 주세요") "")
                              ")")
                      out))))
  (if (and ok ck)
    (setq out (cons (ed:KCH:line (strcat "색 " (ed:KCH:key-name ck)) (ed:KCH:run "ED_KCH" (ssadd e) (cons "C" ck) nil)) out)))
  (if (and ok ln)
    (setq out (cons (ed:KCH:line (strcat "선종류 " ln) (ed:KCH:run "ED_KCH" (ssadd e) (cons "L" ln) nil)) out)))
  (if (and ok lv)
    (setq out (cons (ed:KCH:line (strcat "선종류 축척 " (ed:KCH:num-str lv)) (ed:KCH:run "ED_KCH" (ssadd e) (cons "S" lv) nil)) out)))
  (if (and ok ex)
    (if (ed:KCH:exp-set e (= ex "Y"))
      (setq out (cons (strcat "블록 분해: " (if (= ex "Y") "허용" "금지") (if (eq exp0 (= ex "Y")) " (이미 그 설정)" "")) out))
      (setq ok nil out (cons "블록 분해: 설정을 바꾸지 못했습니다." out))))
  (if (and ok nm (= sc "A"))
    (if (setq r (ed:KCH:rename old nm))
      (setq ok nil out (cons (strcat "이름: " r) out))
      (setq out (cons (strcat "이름: " old " → " nm " (같은 이름 모두)") out))))
  (if (not ok) (setq out (cons "그 뒤 변경은 하지 않았습니다. (U 로 이번 실행 전체를 되돌릴 수 있습니다)" out)))
  (cons (reverse out) ok)
)

;;; ---------- 대화창 ----------
(setq ed:KCH:*dcl*
  '("ed_kch : dialog {"
    "  label = \"블록 한꺼번에 변경 (ED_KCH)\";"
    "  : boxed_column { label = \"선택한 블록\";"
    "    : text { key = \"info\"; width = 72; }"
    "    : text { key = \"info2\"; width = 72; }"
    "  }"
    "  : boxed_column { label = \"이름\";"
    "    : edit_box { key = \"name\"; label = \"새 이름\"; edit_width = 40; }"
    "    : radio_row { key = \"scope\";"
    "      : radio_button { key = \"sa\"; label = \"같은 이름 모두\"; }"
    "      : radio_button { key = \"ss\"; label = \"선택한 블록만 (새 이름으로 복사해 바꿔 끼움)\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"기준점 (블록 위치는 그대로)\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : popup_list { key = \"bp\"; width = 30; fixed_width = true; }"
    "      : button { key = \"bpick\"; label = \"점 지정 <\"; fixed_width = true; }"
    "    }"
    "    : text { key = \"bpt\"; width = 72; }"
    "  }"
    "  : boxed_column { label = \"블록 안 객체 색상\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : popup_list { key = \"colm\"; width = 16; fixed_width = true; }"
    "      : edit_box { key = \"col\"; label = \"색\"; edit_width = 14; fixed_width = true; }"
    "      : button { key = \"colb\"; label = \"색 선택...\"; fixed_width = true; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"블록 안 객체 선종류\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : popup_list { key = \"ltl\"; width = 34; fixed_width = true; }"
    "      : edit_box { key = \"lt\"; label = \"이름\"; edit_width = 16; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lts\"; label = \"선종류 축척\"; edit_width = 10; fixed_width = true; }"
    "      : text { label = \"빈칸 = 그대로. 블록 안 객체마다 넣는 축척 (LTSCALE 과 곱해짐)\"; }"
    "    }"
    "  }"
    "  : row { fixed_width = true; alignment = left;"
    "    : popup_list { key = \"exp\"; label = \"블록 분해 (EXPLODE)\"; width = 32; fixed_width = true; }"
    "    : text { key = \"expt\"; width = 30; }"
    "  }"
    "  : text { key = \"warn\"; width = 72; }"
    "  : text { key = \"msg\"; width = 72; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"바꾸기\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:KCH:*nodlg* 를 켬
(defun ed:KCH:no-dlg-p () (or ed:KCH:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(defun ed:KCH:fill (key items)
  (start_list key)
  (mapcar 'add_list items)
  (end_list)
)
;;; 선종류 목록 칸 글자
(defun ed:KCH:lt-items () (append '("그대로" "ByLayer" "ByBlock") ed:KCH:*lts* '("다른 선종류 (이름 입력, 파일에서 불러옴)")))

;;; 칸 사이 맞춤 (쓰지 않는 칸 흐리게, 안내 글)
(defun ed:KCH:dlg-sync (sv / bp p)
  (mode_tile "col" (if (= (get_tile "colm") "3") 0 1))
  (mode_tile "colb" (if (= (get_tile "colm") "3") 0 1))
  (mode_tile "lt" (if (= (atoi (get_tile "ltl")) (+ 3 (length ed:KCH:*lts*))) 0 1))
  (setq bp (atoi (get_tile "bp")) p (ed:c1:cfg-get sv "pt"))
  (set_tile "bpt"
    (cond ((ed:c1:cfg-get sv "why") (strcat "바꿀 수 없음: " (ed:c1:cfg-get sv "why")))
          ((= bp 0) "")
          ((= bp 1) (if p (strcat "찍은 점: " (rtos (car p) 2 2) ", " (rtos (cadr p) 2 2)) "[점 지정 <] 으로 점을 찍으세요."))
          (T (strcat "새 기준점: 블록 외곽 " (car (nth bp ed:KCH:*bp-list*))))))
  (set_tile "warn"
    (if (= (get_tile "scope") "ss")
      "선택한 블록만: 새 이름 정의를 만들어 이 블록 하나만 바꿉니다 (색·선종류·기준점도 새 정의에만)."
      (strcat "도면에 놓인 같은 블록 " (itoa (ed:c1:cfg-get sv "cnt")) "개가 모두 바뀝니다. (중첩 블록 안 포함)")))
)

(defun ed:KCH:dlg-init (e sv)
  (set_tile "info" (strcat "이름 " (ed:KCH:eff e) " · 도면에 놓인 같은 블록 " (itoa (ed:c1:cfg-get sv "cnt")) "개 (모형·배치)"))
  (set_tile "info2" (if (ed:KCH:dyn-p e) "동적 블록 — 기준점은 바꿀 수 없고, 색·선종류는 원래 이름이 같은 블록 모두에" "바꿀 것만 정하고 나머지는 '그대로' 두세요."))
  (ed:KCH:fill "bp" (mapcar 'car ed:KCH:*bp-list*))
  (ed:KCH:fill "exp" ed:KCH:*exp-list*)
  (set_tile "expt" (if (ed:KCH:exp-p e) "지금: 허용" "지금: 금지"))
  (ed:KCH:fill "colm" ed:KCH:*col-list*)
  (ed:KCH:fill "ltl" (ed:KCH:lt-items))
  (set_tile "name" (ed:c1:cfg-get sv "name"))
  (set_tile "scope" (if (= (ed:c1:cfg-get sv "scope") "S") "ss" "sa"))
  (foreach k '("bp" "colm" "col" "ltl" "lt" "lts" "exp") (set_tile k (ed:c1:cfg-get sv k)))
  (if (ed:c1:cfg-get sv "why") (progn (set_tile "bp" "0") (mode_tile "bp" 1) (mode_tile "bpick" 1)))
  (set_tile "msg" "")
  (ed:KCH:dlg-sync sv)
  (foreach k '("scope" "bp" "colm" "ltl") (action_tile k "(ed:KCH:dlg-sync sv)"))
  (action_tile "colb" "(ed:KCH:dlg-color)")
)

;;; 대화창 칸 → 상태
(defun ed:KCH:dlg-grab (sv)
  (setq sv (ed:c1:cfg-set sv "name" (get_tile "name"))
        sv (ed:c1:cfg-set sv "scope" (if (= (get_tile "scope") "ss") "S" "A")))
  (foreach k '("bp" "colm" "col" "ltl" "lt" "lts" "exp") (setq sv (ed:c1:cfg-set sv k (get_tile k))))
  sv
)

;;; [색 선택...] — CAD 색 창 (트루컬러 창이 없으면 번호 색 창)
(defun ed:KCH:dlg-color (/ k r)
  (setq k (ed:KCH:parse (get_tile "col")))
  (setq r (vl-catch-all-apply 'acad_truecolordlg
            (list (if (and k (= (car k) "T")) (cons 420 (cdr k)) (cons 62 (if k (cdr k) 7))) nil)))
  (if (vl-catch-all-error-p r)
    (progn
      (setq r (vl-catch-all-apply 'acad_colordlg (list (if (and k (= (car k) "I")) (cdr k) 7) nil)))
      (if (and r (not (vl-catch-all-error-p r))) (set_tile "col" (itoa r))))
    (if r
      (set_tile "col" (ed:KCH:key-name (if (assoc 420 r) (cons "T" (cdr (assoc 420 r))) (cons "I" (cdr (assoc 62 r))))))))
)

;;; 대화창 → (번호 . 상태). 1 = 바꾸기 / 0 = 취소 / -1 = 열지 못함 (3 = 점 찍고 다시)
(defun ed:KCH:dialog (e sv / path id code er p)
  (setq code 3)
  (while (= code 3)
    (setq path (ed:c1:dcl-write ed:KCH:*dcl*) code -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_kch" id))
      (progn
        (ed:KCH:dlg-init e sv)
        (action_tile "accept" "(setq sv (ed:KCH:dlg-grab sv) er (ed:KCH:plan e sv)) (if (= (type er) 'STR) (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "bpick" "(setq sv (ed:KCH:dlg-grab sv)) (done_dialog 3)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq code (start_dialog)))
      (ed:c1:say "[ED_KCH] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (if (= code 3)
      (progn
        (setq p (getpoint (trans (cdr (assoc 10 (entget e))) 0 1) "\n새 기준점 지정 (Enter = 대화창으로): "))
        (if p (setq sv (ed:c1:cfg-set (ed:c1:cfg-set sv "pt" (trans p 1 0)) "bp" "1"))))))
  (cons code sv)
)

;;; 스크립트 실행 중: 명령창에서 차례로 (Enter = 그대로)
(defun ed:KCH:ask-cmd (e sv / old v kw p)
  (setq old (ed:KCH:eff e))
  (setq v (vl-string-trim " " (getstring T (strcat "\n새 이름 <" old ">: "))))
  (if (/= v "")
    (progn
      (setq sv (ed:c1:cfg-set sv "name" v))
      (initget "All Selected")
      (setq kw (getkword "\n이름 바꿀 범위 [같은 이름 모두(A)/선택한 블록만(S)] <같은 이름 모두>: "))
      (setq sv (ed:c1:cfg-set sv "scope" (if (= kw "Selected") "S" "A")))))
  (setq v (getstring "\n블록 안 객체 색 (번호 0~256, ByLayer, ByBlock, R,G,B) <그대로>: "))
  (if (/= v "") (setq sv (ed:c1:cfg-set (ed:c1:cfg-set sv "colm" "3") "col" v)))
  (setq v (vl-string-trim " " (getstring T "\n블록 안 객체 선종류 이름 <그대로>: ")))
  (if (/= v "") (setq sv (ed:c1:cfg-set (ed:c1:cfg-set sv "ltl" "9999") "lt" v)))
  (setq v (vl-string-trim " " (getstring "
블록 안 객체 선종류 축척 <그대로>: ")))
  (if (/= v "") (setq sv (ed:c1:cfg-set sv "lts" v)))
  (setq p (getpoint "\n새 기준점 <그대로>: "))
  (if p (setq sv (ed:c1:cfg-set (ed:c1:cfg-set sv "pt" (trans p 1 0)) "bp" "1")))
  (initget "Y N")
  (setq kw (getkword (strcat "\n블록 분해(EXPLODE) [허용(Y)/금지(N)] <그대로 — 지금 " (if (ed:KCH:exp-p e) "허용" "금지") ">: ")))
  (if kw (setq sv (ed:c1:cfg-set sv "exp" (if (= kw "Y") "1" "2"))))
  sv
)

;;; 블록 하나 (미리 선택한 것이 있으면 그 첫 블록)
(defun ed:KCH:pick1 (/ ss e)
  (if (setq ss (ssget "_I" '((0 . "INSERT"))))
    (progn (setq e (ssname ss 0)) (sssetfirst nil nil))
    (setq e (ed:KCH:pick-ins "[ED_KCH] 바꿀 블록 선택 (Enter = 끝)")))
  e
)

;;; ---------- 명령 ----------
(defun c:ED_KCH (/ *error* st e sv r res)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KCH] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (ed:c1:say "[ED_KCH] 블록 한꺼번에 변경 — 이름·기준점·블록 안 색·선종류·분해 허용")
  (setq e (ed:KCH:pick1))
  (cond
    ((null e) nil)
    ((ed:KCH:xr-p (cdr (assoc 2 (entget e)))) (ed:c1:say "  → 외부참조는 바꿀 수 없습니다."))
    (T
      (setq ed:KCH:*lts* (ed:KCH:names) sv (ed:KCH:state e))
      (if (ed:KCH:no-dlg-p)
        (setq sv (ed:KCH:ask-cmd e sv) r (ed:KCH:plan e sv))
        (progn
          (setq r (ed:KCH:dialog e sv) sv (cdr r))
          (setq r (if (= (car r) 1) (ed:KCH:plan e sv)))))
      (cond
        ((null r) (ed:c1:say "[ED_KCH] 바꾸지 않았습니다."))
        ((= (type r) 'STR) (ed:c1:say (strcat "[ED_KCH] " r)))
        (T
          (setq res (ed:KCH:apply e r))
          (foreach ln (car res) (ed:c1:say (strcat "  → " ln)))
          (ed:c1:say (if (cdr res) "[ED_KCH] 모두 바꿨습니다." "[ED_KCH] 일부만 바꿨습니다."))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 블록 한꺼번에 변경 로드 완료 — 명령: ED_KCH")
(princ)
