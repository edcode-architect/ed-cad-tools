;;;@ID        ED_HK
;;;@이름      한글 명령 자동 해석
;;;@분류      Utility
;;;@명령      ED_HK
;;;@유형      A
;;;@시작      예
;;;@버전      0.3.7
;;;@기준버전  0.3.6
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-19)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.7 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.3.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.1 머리말만 바꿈 - @상태 CAD 실행 검증(관리자 화면 확인 2026-11-19) (동작 같음) / 0.3.0 입력기를 미리 영문으로 바꿔 둠 - 도면을 열 때(ED_HK 로드)와 문자 명령(TEXT·MTEXT·문자 고치기 등)이 끝나거나 취소될 때. 한글 상태로 친 명령의 첫 글자가 빠지는 일(ㅏㅊㅗ → 초 → CH)을 줄임 (관리자 2026-11-19) / 0.2.2 ED_HK 명령에 오류 처리(*error*)와 UNDO 묶음·시스템 변수 저장(ed:c1:begin/end)을 넣음 — 취소(Esc) 때도 되돌림 (동작 같음, 검증 1단계 11-13) / 0.2.1 머리말만 바꿈 - @상태 CAD 실행 검증(관리자 화면 확인), 메뉴 버튼·PGP 별칭 HK (동작 같음) / 0.2.0 명령을 바꿔 실행한 뒤 입력기를 영문으로 바꿈(끌 수 있음), ED_HK 는 상태를 보이고 해석·영문 전환 중 하나를 바꿈 (관리자 2026-11-07) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 한/영 키가 한글 상태일 때 명령을 치면(예: 'ㅣㅑㅜㄷ', '채ㅔㅛ') 같은 자판 자리의
;;; 영문 명령(LINE, COPY)으로 바꿔 실행합니다.
;;; 사용법 : ED CAD Tools 가 로드될 때 함께 켜집니다(@시작 예). 따로 할 일은 없습니다.
;;;           한글로 친 명령을 실행한 뒤 입력기도 영문으로 바꿔 두어 다음 입력은 영문으로 들어갑니다.
;;;           도면을 열 때와 문자 명령(TEXT·MTEXT·문자 고치기 등)이 끝날 때도 입력기를 미리 영문으로 바꿉니다.
;;;           (한글 상태로 명령을 치면 CAD·입력기 사이에서 첫 글자가 빠질 수 있어서 - 예 ㅏㅊㅗ → 초)
;;;           ED_HK → 지금 상태 → [해석 켜기·끄기(H)/영문 전환 켜기·끄기(I)] <나가기> (상태는 기억)
;;; 한계   : 입력기 영문 전환은 윈도우 PowerShell 을 숨겨서 잠깐 부릅니다. 백신·회사 보안 설정이
;;;           막으면 전환만 안 되고 명령은 그대로 실행됩니다(그때는 ED_HK → I 로 끌 수 있음).
;;;           영문 전환을 끄면 명령 중간에 치는 옵션 글자(예: 닫기 C)는 한글로 들어갑니다. 바꾼 명령이 실행되기 전에
;;;           '알 수 없는 명령' 안내가 한 번 나올 수 있습니다.
;;; 방식   : 명령 반응(vlr-command-reactor)의 '모르는 명령' 알림 → 두벌식 자판 위치로 풀기
;;;           → vla-SendCommand. 도면마다 한 번만 등록합니다.
;;;           같은 반응의 '명령 끝남·취소' 알림 → 문자 명령이면 입력기 영문 전환.
;;;           영문 전환: 처음 쓸 때 %LOCALAPPDATA%\ED_CAD_Tools 에 보조 ED_HK_IME_1.ps1 을 만들고
;;;           startapp + conhost --headless(창 안 보임)로 실행 → CAD 창 입력기를 영문으로.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HK: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역 ED_HK]
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
(setq ed:HK:*id*      "ED_HK"
      ed:HK:*defaults* '(("사용" . "1") ("영문전환" . "1"))
      ;; 끝나거나 취소되면 입력기를 영문으로 되돌리는 문자 명령 (반응이 알려 주는 영문 명령 이름)
      ed:HK:*text-cmds* '("TEXT" "DTEXT" "MTEXT" "TEXTEDIT" "DDEDIT" "MTEDIT" "ATTEDIT" "EATTEDIT"
                          "ATTIPEDIT" "TABLEDIT" "TABLE" "FIND" "MLEADER" "QLEADER" "LEADER")
      ;; 두벌식 자판: 초성 19 · 중성 21 · 종성 28(없음 포함) · 자음 낱자 30 (U+3131~314E)
      ;; 모음 낱자 21 (U+314F~3163) 은 중성 표를 그대로 씀
      ed:HK:*cho*  '("r" "R" "s" "e" "E" "f" "a" "q" "Q" "t" "T" "d" "w" "W" "c" "z" "x" "v" "g")
      ed:HK:*jung* '("k" "o" "i" "O" "j" "p" "u" "P" "h" "hk" "ho" "hl" "y" "n" "nj" "np" "nl" "b" "m" "ml" "l")
      ed:HK:*jong* '("" "r" "R" "rt" "s" "sw" "sg" "e" "f" "fr" "fa" "fq" "ft" "fx" "fv" "fg"
                     "a" "q" "qt" "t" "T" "d" "w" "c" "z" "x" "v" "g")
      ed:HK:*cj*   '("r" "R" "rt" "s" "sw" "sg" "e" "E" "f" "fr" "fa" "fq" "ft" "fx" "fv" "fg"
                     "a" "q" "Q" "qt" "t" "T" "d" "w" "W" "c" "z" "x" "v" "g")
      ;; 입력기 영문 전환 보조 (PowerShell). 처음 쓸 때 %LOCALAPPDATA%\ED_CAD_Tools 에 만듦.
      ;; 내용을 바꾸면 파일 이름 끝 번호(_1)를 올린다 (이미 만든 옛 파일을 쓰지 않게)
      ;; 방식: CAD 창 스레드의 기본 IME 창에 WM_IME_CONTROL(0x283) / IMC_SETCONVERSIONMODE(2), 0 = 영문
      ;; C# 을 매번 컴파일하면 느려서 처음 한 번 같은 폴더에 dll 로 만들어 둠
      ed:HK:*ps1-name* "ED_HK_IME_1.ps1"
      ed:HK:*ps1*
      '("# ED CAD Tools ED_HK - switch the CAD window input method (0 = English). Made by ED_HK.lsp."
        "param([long]$Hwnd = 0, [int]$Mode = 0)"
        "$dll = Join-Path (Split-Path -Parent $PSCommandPath) 'ED_HK_IME_1.dll'"
        "$src = 'using System; using System.Runtime.InteropServices; public static class GaHkIme1 { [DllImport(\"imm32.dll\")] public static extern IntPtr ImmGetDefaultIMEWnd(IntPtr h); [DllImport(\"user32.dll\")] public static extern IntPtr SendMessage(IntPtr h, int m, IntPtr w, IntPtr l); }'"
        "if (Test-Path $dll) { Add-Type -Path $dll } else { try { Add-Type -TypeDefinition $src -OutputAssembly $dll; Add-Type -Path $dll } catch { Add-Type -TypeDefinition $src } }"
        "$ime = [GaHkIme1]::ImmGetDefaultIMEWnd([IntPtr]$Hwnd)"
        "[void][GaHkIme1]::SendMessage($ime, 0x283, [IntPtr]2, [IntPtr]$Mode)"))

;;; ---------- 한글 → 자판 영문 ----------
(defun ed:HK:conv (s / i c k out)
  (setq i 1 out "")
  (while (<= i (strlen s))
    (setq c (substr s i 1) k (ascii c) i (1+ i))
    (setq out
      (strcat out
        (cond ((and (>= k 44032) (<= k 55203))
               (setq k (- k 44032))
               (strcat (nth (/ k 588) ed:HK:*cho*) (nth (/ (rem k 588) 28) ed:HK:*jung*)
                       (nth (rem k 28) ed:HK:*jong*)))
              ((and (>= k 12593) (<= k 12622)) (nth (- k 12593) ed:HK:*cj*))
              ((and (>= k 12623) (<= k 12643)) (nth (- k 12623) ed:HK:*jung*))
              (T c)))))
  out
)

(defun ed:HK:hangul-p (s / i k r)
  (setq i 1)
  (while (and (not r) (<= i (strlen s)))
    (setq k (ascii (substr s i 1)) i (1+ i))
    (if (or (and (>= k 44032) (<= k 55203)) (and (>= k 12593) (<= k 12643))) (setq r T)))
  r
)

;;; ---------- 입력기 영문 전환 ----------
;;; 보조 파일 경로 (없으면 만듦). 못 만들면 nil
(defun ed:HK:ps1 (/ base dir f h)
  (setq base (getenv "LOCALAPPDATA"))
  (if (or (null base) (= base "")) (setq base (getvar "TEMPPREFIX")))
  (setq dir (strcat (vl-string-right-trim "\\/" base) "\\ED_CAD_Tools"))
  (vl-mkdir dir)
  (setq f (strcat dir "\\" ed:HK:*ps1-name*))
  (if (and (not (findfile f)) (setq h (open f "w")))
    (progn (foreach ln ed:HK:*ps1* (write-line ln h)) (close h)))
  (findfile f)
)
;;; startapp 에 줄 명령 한 줄 (둘째 인수로 나눠 주면 startapp 이 통째로 따옴표에 넣어 안 돎).
;;; conhost --headless = PowerShell 창이 잠깐 보이지 않게 (관리자 화면 확인 2026-11-07)
(defun ed:HK:ime-cmd (ps1 hwnd)
  (strcat "conhost.exe --headless powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \""
          ps1 "\" -Hwnd " hwnd " -Mode 0")
)
;;; 입력기를 영문으로. 실패해도 조용히 넘어감 (명령 실행은 이미 됨)
;;; ed:HK:*ime-n* = 이 도면에서 실행한 횟수 (시험·확인용, 다시 로드해도 이어 셈)
(defun ed:HK:ime-english (/ ps1 hwnd r ok)
  (setq ps1 (ed:HK:ps1)
        hwnd (vl-catch-all-apply 'vla-get-HWND (list (vlax-get-acad-object))))
  (if (and ps1 (numberp hwnd))
    (progn
      (setq r (vl-catch-all-apply 'startapp (list (ed:HK:ime-cmd ps1 (vl-princ-to-string hwnd)))))
      (if (setq ok (and (numberp r) (> r 32)))
        (setq ed:HK:*ime-n* (1+ (if (numberp ed:HK:*ime-n*) ed:HK:*ime-n* 0))))
      ok))
)
(defun ed:HK:ime-on-p ()
  (/= (ed:c1:cfg-get (ed:c1:cfg-load ed:HK:*id* ed:HK:*defaults*) "영문전환") "0")
)

;;; ---------- 모르는 명령 알림 ----------
(defun ed:HK:unknown (rx args / nm cv r)
  (setq nm (car args))
  (if (and (= (type nm) 'STR) (ed:HK:hangul-p nm))
    (progn
      (setq cv (strcase (ed:HK:conv nm)))
      (ed:c1:say (strcat "[ED] 한글 명령 " nm " → " cv))
      (setq r (vl-catch-all-apply 'vla-SendCommand
                (list (vla-get-ActiveDocument (vlax-get-acad-object)) (strcat cv " "))))
      (if (vl-catch-all-error-p r)
        (ed:c1:say (strcat "[ED] 한글 명령 바꾸기 실패: " (vl-catch-all-error-message r))))
      (if (ed:HK:ime-on-p) (vl-catch-all-apply 'ed:HK:ime-english nil))))
  (princ)
)

;;; ---------- 명령 끝남·취소 알림 ----------
;;; 문자 명령이 끝나면 입력기를 영문으로 (한글을 쓴 뒤 다음 명령이 한글 상태로 들어가지 않게).
;;; 바꿨으면 T (시험용, 반응은 돌려주는 값을 쓰지 않음)
(defun ed:HK:ended (rx args / nm ok)
  (setq nm (car args))
  (if (and (= (type nm) 'STR) (member (strcase nm) ed:HK:*text-cmds*) (ed:HK:ime-on-p))
    (setq ok (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:HK:ime-english nil)))))
  ok
)

;;; ---------- 켜기·끄기 ----------
;;; 이 도면에 ED_HK 반응이 있으면 그것을 돌려줌 (다시 로드해도 겹쳐 등록하지 않게)
(defun ed:HK:find (/ grp out)
  (foreach grp (vlr-reactors :vlr-command-reactor)
    (foreach r (cdr grp)
      (if (= (vlr-data r) ed:HK:*id*) (setq out (cons r out)))))
  out
)
;;; 0.2.x 가 이미 등록한 반응에는 끝남·취소 알림이 없으므로 여기서 채움
(defun ed:HK:on (/ lst)
  (setq lst (ed:HK:find))
  (if lst
    (foreach r lst
      (vlr-reaction-set r :vlr-unknownCommand 'ed:HK:unknown)
      (vlr-reaction-set r :vlr-commandEnded 'ed:HK:ended)
      (vlr-reaction-set r :vlr-commandCancelled 'ed:HK:ended)
      (if (not (vlr-added-p r)) (vlr-add r)))
    (vlr-command-reactor ed:HK:*id* '((:vlr-unknownCommand . ed:HK:unknown)
                                      (:vlr-commandEnded . ed:HK:ended)
                                      (:vlr-commandCancelled . ed:HK:ended))))
  T
)
(defun ed:HK:off () (foreach r (ed:HK:find) (vlr-remove r)) nil)
(defun ed:HK:active-p (/ ok)
  (foreach r (ed:HK:find) (if (vlr-added-p r) (setq ok T)))
  ok
)

;;; 설정 바꾸기 (명령과 시험이 같이 씀). key = "사용" 또는 "영문전환", on = T/nil
(defun ed:HK:set (key on / cfg)
  (setq cfg (ed:c1:cfg-load ed:HK:*id* ed:HK:*defaults*))
  (ed:c1:cfg-save ed:HK:*id* (ed:c1:cfg-set cfg key (if on "1" "0")))
  (if (= key "사용") (if on (ed:HK:on) (ed:HK:off)))
  on
)
(defun ed:HK:status ()
  (strcat "[ED] 한글 명령 자동 해석 " (if (ed:HK:active-p) "켜짐" "꺼짐")
          " · 입력기 영문 전환 " (if (ed:HK:ime-on-p) "켜짐" "꺼짐"))
)

;;; ED_HK : 지금 상태를 보이고 하나를 바꿈. 한글 상태로 쳐도 알아듣게 답을 자판 영문으로 바꿔 봄
(defun c:ED_HK (/ *error* st use ime ans)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HK] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setq use (ed:HK:active-p) ime (ed:HK:ime-on-p))
  (ed:c1:say (ed:HK:status))
  (setq ans (getstring (strcat "\n[해석 " (if use "끄기" "켜기") "(H)/영문 전환 " (if ime "끄기" "켜기") "(I)] <나가기>: ")))
  (setq ans (strcase (ed:HK:conv (if ans ans ""))))
  (cond
    ((= ans "H") (ed:HK:set "사용" (not use)) (ed:c1:say (ed:HK:status)))
    ((= ans "I") (ed:HK:set "영문전환" (not ime)) (ed:c1:say (ed:HK:status))))
  (setq st (ed:c1:end st))
  (princ)
)

;;; ---------- 로드될 때 ----------
(if (= (ed:c1:cfg-get (ed:c1:cfg-load ed:HK:*id* ed:HK:*defaults*) "사용") "0")
  (ed:HK:off)
  (progn
    (ed:HK:on)
    ;; 도면을 열 때 입력기를 미리 영문으로 (첫 명령의 첫 글자가 빠지지 않게)
    (if (ed:HK:ime-on-p) (vl-catch-all-apply 'ed:HK:ime-english nil))))
(princ)
