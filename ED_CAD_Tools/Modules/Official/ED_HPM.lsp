;;;@ID        ED_HPM
;;;@이름      해치 패턴 만들기
;;;@분류      Modify
;;;@명령      ED_HPM
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-17)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 해치 패턴 목록 - GstarCAD 의 기본 패턴 파일(gcadiso.pat·gcad.pat)을 찾지 못해 기본 15개만 보였음 → GstarCAD 일 때만 이 두 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 패턴 파일을 둘 폴더 찾기 목록 끝에 acadiso.pat 을 더함 - ZWCAD 는 acadiso.pat 을 자기 패턴 파일(ZWCADISO.pat)로 찾아 주는데 목록에 없어 폴더를 못 찾고 패턴을 만들지 못하던 문제 (AutoCAD·LT·BricsCAD 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 패턴 파일을 둘 폴더를 BricsCAD 패턴 파일(iso.pat·default.pat)로도 찾음 - BricsCAD 에서 폴더를 못 찾아 오류로 멈추던 문제 (AutoCAD·LT 는 그대로, 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-17 화면 확인 '확인했다. 올린다') / 0.1.2 무늬가 타일 안에서 되풀이되면 반복 단위를 스스로 줄임 (예: 920 x 1000 벽돌 → 920 x 100) - 반복 간격이 범위만큼 긴 이음(대시)을 CAD 화면이 일부 빼먹던 문제, 테두리를 선택하지 않아 빠진 가장자리 줄도 채워짐 (관리자 2026-11-17 화면 확인 '왼쪽이 오른쪽 결과로 나왔다') / 0.1.1 테두리 사각형(선택 전체 범위와 꼭 맞는 닫힌 사각 폴리선)은 타일 틀로만 쓰고 패턴에서 뺌 - 그것만 선택하면 그대로 사각 격자, 결과 안내에 선택한 객체 수·미리 선택한 객체로 만든다는 안내 (관리자 2026-11-17 화면 확인 '세로선만 원했는데 가로선이 나옴' → Q1 '닫힌 사각형은 틀로만') / 0.1.0 최초 작성 — 선택한 선·호·원·폴리선·점을 패턴 한 칸(타일)으로 삼아 해치 패턴 파일(이름.pat)을 사용자 지원 폴더에 만듦. 타일은 두 점 또는 Enter = 선택한 객체 범위, 곡선은 짧은 직선으로 나눔, 비스듬한 선은 반복되도록 각도를 맞춤, 기본 패턴 파일은 고치지 않음 (관리자 2026-11-17 '권장안대로')
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체로 새 해치 패턴을 만듭니다.
;;; 사용법 : ED_HPM → 패턴 한 칸이 될 선·호·원·폴리선·점 선택
;;;          → 타일(반복 한 칸) 첫 모서리 <Enter = 선택한 객체 범위> → 맞은편 모서리
;;;          → 패턴 이름 (영문·숫자·_·-) <EDPAT1 …>
;;; 반복   : 무늬가 타일 안에서 되풀이되면(벽돌 두 줄이 한 벌 등) 가장 작은 반복 단위로 줄여 씁니다.
;;; 테두리 : 무늬를 둘러싼 닫힌 사각형(폴리선)을 함께 선택하면 타일 틀로만 쓰고 패턴에는 넣지 않습니다.
;;;          테두리도 무늬여야 하면(벽돌 등) 테두리를 낱개 선으로 그립니다.
;;; 결과   : 사용자 지원 폴더(acadltiso.pat 이 있는 폴더)에 '이름.pat' 파일 하나.
;;;          HS(간편 해치)·HW(벽 사이 칸 해치) 패턴 목록에 바로 나오고, 축척 1 = 그린 크기
;;; 한계   : 해치 패턴은 직선·점만 됩니다. 호·원·곡선은 짧은 직선으로 나눠 넣고,
;;;          비스듬한 선은 타일마다 이어지도록 가장 가까운 각도로 조금 맞춥니다.
;;;          문자·해치·블록 등은 넣지 않습니다. 도면은 바꾸지 않습니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HPM: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_HPM — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_HPM 해치 패턴 만들기 ----------
;;; 근거: 관리자 2026-11-17 '객체를 선택해서 해치 패턴을 만드는 명령' → Q1~Q4 '권장안대로'
;;;  Q1 선택한 객체로 새 패턴(.pat)을 만듦 (닫힌 객체 안 해치는 HS 에 이미 있음)
;;;  Q2 타일 = 두 점, Enter = 선택한 객체 범위
;;;     0.1.1 선택 전체 범위와 꼭 맞는 닫힌 사각 폴리선 = 테두리 → 패턴에서 뺌 (그것만 선택했으면 그대로 패턴)
;;;  Q3 호·원(폴리선 호·타원·스플라인 포함)은 짧은 직선으로 나눠 넣음
;;;  Q4 패턴마다 파일 하나 '이름.pat' 를 사용자 지원 폴더에. acadltiso.pat 등 기본 파일은 고치지 않음
;;; 패턴 줄 계산 (.pat 한 줄 = 각도, 원점 x, y, 줄 방향 이동, 줄 간격, 대시…)
;;;  · 타일 W×H 마다 똑같이 반복되려면 선 방향이 (m·W, n·H) (m·n 서로소 정수) 여야 함
;;;    → 선마다 가장 가까운 (m, n) 을 고름 (|m|·|n| ≤ *maxn*). 맞지 않으면 시작점은 그대로, 각도만 조금 맞춤
;;;  · 한 줄의 반복 길이 L = |(m·W, n·H)|, 대시 = 선 길이(맞춘 방향으로 잰 길이), 빈칸 = L - 대시
;;;    선 길이 ≥ L 이면 끊김 없는 줄. 줄 간격·이동은 m·b - n·a = 1 인 (a·W, b·H) 로 (모든 타일을 덮음)
;;;  · 점 = 길이 0 대시. 같은 줄이 두 번 나오면(타일 위·아래 테두리 등) 한 번만
;;;  · 숫자는 한 줄 80자 안에 들게 소수 자리를 줄임 (CAD 패턴 파일 한 줄 제한)
;;;  · 좌표는 현재 UCS 기준. 타일 왼쪽 아래 모서리 = 패턴 원점
;;;  · 파일은 영문만 씀 (패턴 파일 글자 인코딩 문제 없게). 설명 칸 'ED HPM' = 이 명령이 만든 파일 표시
;;;    → 같은 이름 덮어쓰기는 이 표시가 있는 파일만 (사무소에서 따로 넣은 패턴 파일은 지키게)
(setq ed:HPM:*maxn* 16)          ; 방향 맞춤 정수 최대 (클수록 각도 정확, 줄 간격 촘촘)
(setq ed:HPM:*arcstep* 10.0)     ; 호·원 나눔 각도(도)
(setq ed:HPM:*crvseg* 48)        ; 스플라인 나눔 수 (타원은 한 바퀴 36)
(setq ed:HPM:*prefix* "EDPAT")   ; 기본 이름 앞 글자 → EDPAT1, EDPAT2 …
(setq ed:HPM:*maxline* 80)       ; 패턴 파일 한 줄 최대 글자
(setq ed:HPM:*mark* "ED HPM")    ; 이 명령이 만든 파일 표시 (설명 칸)
(setq ed:HPM:*tol* 1e-6)

;;; ---------- 숫자 ----------
;;; 숫자 → 글자 (소수 prec 자리, 끝 0 지움, DIMZIN 영향 없게 앞 0 붙임)
(defun ed:HPM:str (v prec / s)
  (setq s (rtos v 2 prec))
  (if (= (substr s 1 1) ".") (setq s (strcat "0" s)))
  (if (wcmatch s "-.*") (setq s (strcat "-0" (substr s 2))))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (or (= s "") (= s "-0")) "0" s)
)
(defun ed:HPM:rnd (x) (if (< x 0) (- (fix (+ (- x) 0.5))) (fix (+ x 0.5))))
(defun ed:HPM:int-p (x) (equal x (float (ed:HPM:rnd x)) 1e-6))
(defun ed:HPM:floor (x) (if (and (< x 0) (/= x (fix x))) (1- (fix x)) (fix x)))
(defun ed:HPM:ceil (x / n) (setq n (fix x)) (if (> x (+ n 1e-9)) (setq n (1+ n))) (max 1 n))
(defun ed:HPM:sgn (x) (if (< x 0) -1 1))

;;; ---------- 객체 → 선분·점 (현재 UCS 2D 좌표) ----------
;;; e = 엔티티(OCS 점) 또는 0(WCS 점)
(defun ed:HPM:ucs (p e / q) (setq q (trans p e 1)) (list (car q) (cadr q)))
(defun ed:HPM:chain (pts) (mapcar '(lambda (p q) (list "S" p q)) pts (cdr pts)))

;;; 호 위의 점들 (cen OCS 2D, a0 시작각, sw 돌아간 각 +반시계) → UCS 점 목록
(defun ed:HPM:arc-pts (cen r a0 sw z e / n i a out)
  (setq n (ed:HPM:ceil (/ (abs (* sw (/ 180.0 pi))) ed:HPM:*arcstep*)) i 0)
  (while (<= i n)
    (setq a (+ a0 (* sw (/ (float i) n)))
          out (cons (ed:HPM:ucs (list (+ (car cen) (* r (cos a))) (+ (cadr cen) (* r (sin a))) z) e) out)
          i (1+ i)))
  (reverse out)
)
;;; 폴리선 한 구간 a→b (OCS 2D) 볼록(bulge) bul → UCS 점 목록
(defun ed:HPM:bulge-pts (a b bul z e / c h mid nl cen)
  (setq c (distance a b))
  (if (or (< (abs bul) 1e-9) (< c ed:HPM:*tol*))
    (list (ed:HPM:ucs (list (car a) (cadr a) z) e) (ed:HPM:ucs (list (car b) (cadr b) z) e))
    (progn
      (setq h (/ (* c (- 1.0 (* bul bul))) (* 4.0 bul))
            mid (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0))
            nl (list (/ (- (cadr a) (cadr b)) c) (/ (- (car b) (car a)) c))
            cen (list (+ (car mid) (* h (car nl))) (+ (cadr mid) (* h (cadr nl)))))
      (ed:HPM:arc-pts cen (distance cen a) (angle cen a) (* 4.0 (atan bul)) z e)))
)
;;; 폴리선 정점 목록 ((점 . 볼록) …) → 선분 목록
(defun ed:HPM:poly-segs (vs closed z e / out i n a b)
  (setq n (length vs) i 0)
  (while (< i (if closed n (1- n)))
    (setq a (nth i vs) b (nth (rem (1+ i) n) vs)
          out (append out (ed:HPM:chain (ed:HPM:bulge-pts (car a) (car b) (cdr a) z e)))
          i (1+ i)))
  out
)
;;; LWPOLYLINE 정점 ((x y) . 볼록)
(defun ed:HPM:lw-verts (d / out)
  (foreach p d
    (cond ((= (car p) 10) (setq out (cons (cons (list (cadr p) (caddr p)) 0.0) out)))
          ((and (= (car p) 42) out) (setq out (cons (cons (caar out) (cdr p)) (cdr out))))))
  (reverse out)
)
;;; 옛 2D POLYLINE 정점 (스플라인 틀 정점 뺌)
(defun ed:HPM:pl-verts (e / v vd out)
  (setq v (entnext e))
  (while (and v (= (cdr (assoc 0 (setq vd (entget v)))) "VERTEX"))
    (if (/= 16 (logand 16 (cond ((cdr (assoc 70 vd))) (0))))
      (setq out (cons (cons (list (cadr (assoc 10 vd)) (caddr (assoc 10 vd))) (cond ((cdr (assoc 42 vd))) (0.0))) out)))
    (setq v (entnext v)))
  (reverse out)
)
;;; 타원·스플라인: 길이를 n 등분한 점 (WCS → UCS)
(defun ed:HPM:curve-segs (e n / len i p out)
  (setq len (vl-catch-all-apply 'vlax-curve-getDistAtParam (list e (vlax-curve-getEndParam e))))
  (if (and (not (vl-catch-all-error-p len)) (numberp len) (> len ed:HPM:*tol*))
    (progn
      (setq i 0)
      (while (<= i n)
        (setq p (if (= i n) (vlax-curve-getEndPoint e) (vlax-curve-getPointAtDist e (* len (/ (float i) n)))))
        (if p (setq out (cons (ed:HPM:ucs p 0) out)))
        (setq i (1+ i)))
      (ed:HPM:chain (reverse out))))
)
;;; 객체 하나 → (조각 목록 . 곡선이면 T). 조각 = ("S" 점 점) / ("P" 점). 넣을 수 없으면 nil
(defun ed:HPM:pieces (e / d typ fl z c sw r)
  (setq d (entget e) typ (cdr (assoc 0 d)))
  (cond
    ((= typ "LINE") (cons (list (list "S" (ed:HPM:ucs (cdr (assoc 10 d)) 0) (ed:HPM:ucs (cdr (assoc 11 d)) 0))) nil))
    ((= typ "POINT") (cons (list (list "P" (ed:HPM:ucs (cdr (assoc 10 d)) 0))) nil))
    ((= typ "CIRCLE")
      (setq c (cdr (assoc 10 d)))
      (cons (ed:HPM:chain (ed:HPM:arc-pts c (cdr (assoc 40 d)) 0.0 (* 2.0 pi) (caddr c) e)) T))
    ((= typ "ARC")
      (setq c (cdr (assoc 10 d)) sw (- (cdr (assoc 51 d)) (cdr (assoc 50 d))))
      (while (<= sw 1e-12) (setq sw (+ sw (* 2.0 pi))))
      (cons (ed:HPM:chain (ed:HPM:arc-pts c (cdr (assoc 40 d)) (cdr (assoc 50 d)) sw (caddr c) e)) T))
    ((= typ "LWPOLYLINE")
      (setq r (ed:HPM:lw-verts d) z (cond ((cdr (assoc 38 d))) (0.0)))
      (if (cdr r)
        (cons (ed:HPM:poly-segs r (= 1 (logand 1 (cdr (assoc 70 d)))) z e)
              (if (vl-some '(lambda (v) (> (abs (cdr v)) 1e-9)) r) T))))
    ((= typ "POLYLINE")
      (setq fl (cond ((cdr (assoc 70 d))) (0)))
      (if (and (= 0 (logand 88 fl)) (cdr (setq r (ed:HPM:pl-verts e))))
        (cons (ed:HPM:poly-segs r (= 1 (logand 1 fl)) (caddr (cdr (assoc 10 d))) e)
              (if (vl-some '(lambda (v) (> (abs (cdr v)) 1e-9)) r) T))))
    ((= typ "ELLIPSE")
      (setq sw (- (cdr (assoc 42 d)) (cdr (assoc 41 d))))
      (if (<= sw 1e-12) (setq sw (+ sw (* 2.0 pi))))
      (if (setq r (ed:HPM:curve-segs e (ed:HPM:ceil (* 36.0 (/ sw (* 2.0 pi)))))) (cons r T)))
    ((= typ "SPLINE") (if (setq r (ed:HPM:curve-segs e ed:HPM:*crvseg*)) (cons r T))))
)
;;; 테두리 사각형인가: 닫힌 LWPOLYLINE, 볼록 없음, 변 4개가 모두 가로·세로(UCS), 범위 = 선택 전체 범위 ext
(defun ed:HPM:frame-p (e pcs ext / d segs)
  (setq d (entget e)
        segs (vl-remove-if '(lambda (p) (or (/= (car p) "S") (< (distance (cadr p) (caddr p)) ed:HPM:*tol*))) pcs))
  (and (= (cdr (assoc 0 d)) "LWPOLYLINE")
       (= 1 (logand 1 (cdr (assoc 70 d))))
       (not (vl-some '(lambda (v) (> (abs (cdr v)) 1e-9)) (ed:HPM:lw-verts d)))
       (= (length segs) 4) (= (length segs) (length pcs))
       (vl-every '(lambda (p) (or (equal (car (cadr p)) (car (caddr p)) ed:HPM:*tol*)
                                   (equal (cadr (cadr p)) (cadr (caddr p)) ed:HPM:*tol*))) segs)
       (equal (ed:HPM:extents segs) ext ed:HPM:*tol*))
)
;;; 선택 세트 → (조각 목록  넣지 못한 객체 수  곡선을 나눴으면 T  테두리 사각형을 뺐으면 T)
;;;  테두리 사각형(선택 전체 범위와 꼭 맞는 닫힌 사각 폴리선)은 타일 틀로만 쓰고 패턴에서 뺌
;;;  (관리자 2026-11-17 Q1 '닫힌 사각형은 틀로만'). 그것 하나만 선택했으면 그대로 패턴(사각 격자)
(defun ed:HPM:collect (ss / i e r items all skip crv ext fr)
  (setq i 0 skip 0)
  (if ss
    (while (< i (sslength ss))
      (setq e (ssname ss i) r (vl-catch-all-apply 'ed:HPM:pieces (list e)) i (1+ i))
      (if (or (vl-catch-all-error-p r) (null (car r)))
        (setq skip (1+ skip))
        (setq items (append items (list (cons e (car r)))) crv (or crv (cdr r))))))
  (foreach it items (setq all (append all (cdr it))))
  (setq ext (ed:HPM:extents all))
  (if (cdr items)
    (setq fr (vl-some '(lambda (it) (if (ed:HPM:frame-p (car it) (cdr it) ext) it)) items)))
  (if fr
    (progn
      (setq all nil)
      (foreach it items (if (not (eq it fr)) (setq all (append all (cdr it)))))))
  (list all skip crv (if fr T))
)
;;; 조각들의 범위 → ((xmin ymin) (xmax ymax)) / nil
(defun ed:HPM:extents (pcs / xs ys)
  (foreach p pcs (foreach q (cdr p) (setq xs (cons (car q) xs) ys (cons (cadr q) ys))))
  (if xs (list (list (apply 'min xs) (apply 'min ys)) (list (apply 'max xs) (apply 'max ys))))
)

;;; ---------- 패턴 줄 ----------
;;; 선 방향 (dx, dy) 에 가장 가까운 타일 격자 방향 (m n) — m·n 서로소
(defun ed:HPM:dir-mn (dx dy W H / tx ty k m n g c best out)
  (setq tx (/ dx W) ty (/ dy H) k 1 best -2.0)
  (while (<= k ed:HPM:*maxn*)
    (if (>= (abs tx) (abs ty))
      (setq m (* k (ed:HPM:sgn tx)) n (ed:HPM:rnd (/ (* k ty) (abs tx))))
      (setq n (* k (ed:HPM:sgn ty)) m (ed:HPM:rnd (/ (* k tx) (abs ty)))))
    (setq g (cond ((= m 0) (abs n)) ((= n 0) (abs m)) (T (gcd (abs m) (abs n))))
          m (/ m g) n (/ n g)
          c (/ (+ (* dx m W) (* dy n H)) (* (sqrt (+ (* dx dx) (* dy dy))) (sqrt (+ (* m W m W) (* n H n H))))))
    (if (> c (+ best 1e-12)) (setq best c out (list m n)))
    (setq k (1+ k)))
  out
)
;;; 확장 유클리드: a·x + b·y = g → (g x y)
(defun ed:HPM:egcd (a b / r)
  (if (= b 0)
    (list a 1 0)
    (progn (setq r (ed:HPM:egcd b (rem a b)))
           (list (car r) (caddr r) (- (cadr r) (* (/ a b) (caddr r))))))
)
;;; 점 하나 → 패턴 줄 (길이 0 대시, 가로 W 마다, 위로 H 마다)
(defun ed:HPM:dot (p W H) (list (list 0.0 (car p) (cadr p) 0.0 H (list 0.0 (- W)) 1 0) 0.0))
;;; 선분 p→q (타일 원점 기준) → (패턴 줄  끝점이 움직인 거리)
;;;  패턴 줄 = (각도 x y 이동 간격 대시목록 m n), 대시목록 nil = 끊김 없는 줄
(defun ed:HPM:family (p q W H / dx dy m n t1 vx vy L ux uy r x y wx wy dxo dyo dash ang)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p)))
  (if (< (sqrt (+ (* dx dx) (* dy dy))) ed:HPM:*tol*)
    (ed:HPM:dot p W H)
    (progn
      (setq r (ed:HPM:dir-mn dx dy W H) m (car r) n (cadr r))
      ;; 방향을 한쪽으로 (n > 0, 또는 n = 0 이면 m > 0) — 반대로 그린 같은 선도 같은 줄로
      (if (or (< n 0) (and (= n 0) (< m 0)))
        (setq t1 p p q q t1 dx (- dx) dy (- dy) m (- m) n (- n)))
      (setq vx (* m W) vy (* n H) L (sqrt (+ (* vx vx) (* vy vy))) ux (/ vx L) uy (/ vy L)
            r (ed:HPM:egcd m n) x (cadr r) y (caddr r))
      (if (< (car r) 0) (setq x (- x) y (- y)))
      ;; m·b - n·a = 1 → b = x, a = -y
      (setq wx (* (- y) W) wy (* x H)
            dxo (+ (* wx ux) (* wy uy))
            dyo (- (* ux wy) (* uy wx))
            dxo (- dxo (* L (ed:HPM:floor (/ dxo L)))))
      (if (> dxo (- L ed:HPM:*tol*)) (setq dxo 0.0))
      (setq dash (+ (* dx ux) (* dy uy))
            ang (* 180.0 (/ (atan vy vx) pi)))
      (if (< ang 0.0) (setq ang (+ ang 360.0)))
      (list (list ang (car p) (cadr p) dxo dyo (if (< dash (- L ed:HPM:*tol*)) (list dash (- dash L))) m n)
            (abs (- (* dy ux) (* dx uy))))))
)
;;; 같은 줄인가 (방향·대시가 같고, 원점 차이가 타일 격자만큼 — 끊김 없는 줄은 줄 간격의 배수)
(defun ed:HPM:same-p (f g W H / dx dy L)
  (setq dx (- (nth 1 g) (nth 1 f)) dy (- (nth 2 g) (nth 2 f)))
  (and (= (nth 6 f) (nth 6 g)) (= (nth 7 f) (nth 7 g))
       (equal (nth 5 f) (nth 5 g) 1e-6)
       (if (nth 5 f)
         (and (ed:HPM:int-p (/ dx W)) (ed:HPM:int-p (/ dy H)))
         (progn
           (setq L (sqrt (+ (expt (* (nth 6 f) W) 2) (expt (* (nth 7 f) H) 2))))
           (ed:HPM:int-p (/ (/ (- (* (nth 6 f) W dy) (* (nth 7 f) H dx)) L) (nth 4 f))))))
)
;;; 조각 목록 → (패턴 줄 목록  각도 맞춘 선 수  가장 많이 움직인 거리  겹쳐 뺀 줄 수)
;;;  o = 타일 왼쪽 아래 (UCS 2D)
(defun ed:HPM:families (pcs o W H / rel r f fams nap mx dup)
  (setq nap 0 mx 0.0 dup 0)
  (defun rel (p) (list (- (car p) (car o)) (- (cadr p) (cadr o))))
  (foreach pc pcs
    (setq r (if (= (car pc) "P") (ed:HPM:dot (rel (cadr pc)) W H) (ed:HPM:family (rel (cadr pc)) (rel (caddr pc)) W H))
          f (car r))
    (if (> (cadr r) ed:HPM:*tol*) (setq nap (1+ nap) mx (max mx (cadr r))))
    (if (vl-some '(lambda (g) (ed:HPM:same-p g f W H)) fams)
      (setq dup (1+ dup))
      (setq fams (append fams (list f)))))
  (list fams nap mx dup)
)

;;; ---------- 반복 단위 줄이기 (0.1.2) ----------
;;; 근거: 관리자 2026-11-17 화면 확인 — 벽돌 무늬(920 x 1000, 실제로는 세로 100 마다 반복)를 범위 그대로 타일로 삼으니
;;;  이음(대시 50 · 빈칸 950)이 CAD 화면에서 일부만 그려짐 (해치 정의·분해 결과는 정확, LT 화면 표시만 빠짐.
;;;  타일 3배 범위나 920 x 100 으로 줄인 패턴은 다 보임 — 관리자 도면에서 확인 뒤 되돌림)
;;;  → 무늬가 타일 안에서 W/k · H/k 마다 되풀이되면 그 작은 칸을 타일로 씀 (같은 무늬, 빈칸이 짧아짐)
;;;  · 끊긴 줄(대시)이 있고 각도 맞춤이 없을 때만. k = *maxk* 부터 2 까지 큰 것부터
;;;  · 타일 가장자리에 놓일 끊김 없는 가로·세로 줄은 없어도 됨 (테두리를 선택하지 않아 빠진 줄 — 줄이면 채워짐)
(setq ed:HPM:*maxk* 100)
(defun ed:HPM:shift (f dx dy) (append (list (nth 0 f) (+ (nth 1 f) dx) (+ (nth 2 f) dy)) (cdddr f)))
;;; 타일 가장자리의 끊김 없는 가로·세로 줄인가
(defun ed:HPM:edge-p (g W H)
  (and (null (nth 5 g))
       (or (and (= (nth 6 g) 1) (= (nth 7 g) 0) (ed:HPM:int-p (/ (nth 2 g) H)))
           (and (= (nth 6 g) 0) (= (nth 7 g) 1) (ed:HPM:int-p (/ (nth 1 g) W)))))
)
;;; 패턴 줄 목록이 (dx, dy) 의 1 ~ k-1 배만큼 옮겨도 그대로인가 (타일 W x H 기준)
(defun ed:HPM:periodic-p (fams W H dx dy k / ok j g)
  (setq ok T)
  (foreach f fams
    (setq j 1)
    (while (and ok (< j k))
      (setq g (ed:HPM:shift f (* j dx) (* j dy)))
      (if (not (or (ed:HPM:edge-p g W H) (vl-some '(lambda (x) (ed:HPM:same-p x g W H)) fams)))
        (setq ok nil))
      (setq j (1+ j))))
  ok
)
;;; 가장 작은 반복 칸 → (W' H') — 줄일 수 없으면 (W H)
(defun ed:HPM:reduce (fams W H / k kx ky)
  (setq kx 1 ky 1)
  (if (vl-some '(lambda (f) (nth 5 f)) fams)
    (progn
      (setq k ed:HPM:*maxk*)
      (while (and (= ky 1) (> k 1))
        (if (ed:HPM:periodic-p fams W H 0.0 (/ H k) k) (setq ky k))
        (setq k (1- k)))
      (setq k ed:HPM:*maxk*)
      (while (and (= kx 1) (> k 1))
        (if (ed:HPM:periodic-p fams W H (/ W k) 0.0 k) (setq kx k))
        (setq k (1- k)))))
  (list (/ W kx) (/ H ky))
)
;;; 패턴 줄 → 파일 한 줄 (80자 안에 들게 소수 자리를 8 → 2 로 줄임)
(defun ed:HPM:patline (f / prec s)
  (setq prec 8)
  (while (progn
           (setq s (ed:HPM:join (mapcar '(lambda (v) (ed:HPM:str v prec))
                                        (append (list (nth 0 f) (nth 1 f) (nth 2 f) (nth 3 f) (nth 4 f)) (nth 5 f)))))
           (and (> (strlen s) ed:HPM:*maxline*) (> prec 2)))
    (setq prec (1- prec)))
  s
)
(defun ed:HPM:join (lst / s) (setq s (car lst)) (foreach x (cdr lst) (setq s (strcat s "," x))) s)
;;; 파일 내용 (줄 목록)
(defun ed:HPM:pat-lines (nm W H fams)
  (cons (strcat "*" nm "," ed:HPM:*mark* " " (ed:HPM:str W 4) " x " (ed:HPM:str H 4))
        (mapcar 'ed:HPM:patline fams))
)

;;; ---------- 파일·이름 ----------
;;; 패턴 파일을 둘 폴더 = acadltiso.pat(없으면 acadlt.pat, BricsCAD 는 iso.pat·default.pat, ZWCAD 는 acadiso.pat = ZWCADISO.pat) 이 있는 사용자 지원 폴더
(defun ed:HPM:dir (/ f)
  (if (setq f (cond ((findfile "acadltiso.pat")) ((findfile "acadlt.pat")) ((findfile "iso.pat")) ((findfile "default.pat")) ((findfile "acadiso.pat"))
                      ;; GstarCAD 패턴 파일 (12-10, 앞 파일이 없을 때만 — AutoCAD·LT 는 앞에서 찾아 그대로)
                      ((and (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (findfile "gcadiso.pat")))))
    (vl-string-right-trim "\\" (vl-string-translate "/" "\\" (vl-filename-directory f))))
)
(defun ed:HPM:file (dir nm) (strcat dir "\\" nm ".pat"))
(defun ed:HPM:norm (f) (strcase (vl-string-translate "/" "\\" f)))
;;; 패턴 파일 목록: 기본 파일 + 지원 경로(ACADPREFIX)의 .pat 모두 (HS 패턴 목록과 같은 범위)
(defun ed:HPM:patfiles (/ s p dirs out f)
  (foreach f (append '("acadltiso.pat" "acadlt.pat" "acadiso.pat" "acad.pat")
                   ;; GstarCAD 의 기본 패턴 파일 이름 (12-10, GstarCAD 일 때만 — 그 밖 CAD 목록 그대로)
                   (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.pat" "gcad.pat")))
    (if (setq f (findfile f)) (setq out (append out (list (vl-string-translate "/" "\\" f))))))
  (setq s (cond ((getvar "ACADPREFIX")) ("")))
  (while (/= s "")
    (if (setq p (vl-string-search ";" s))
      (setq dirs (append dirs (list (substr s 1 p))) s (substr s (+ p 2)))
      (setq dirs (append dirs (list s)) s "")))
  (foreach d dirs
    (setq d (vl-string-right-trim "\\/" (vl-string-trim " " d)))
    (if (/= d "")
      (foreach x (vl-directory-files d "*.pat" 1)
        (setq f (strcat d "\\" x))
        (if (not (member (ed:HPM:norm f) (mapcar 'ed:HPM:norm out))) (setq out (append out (list f)))))))
  out
)
;;; 등록된 패턴 이름 ((이름 . 파일) …)
(defun ed:HPM:all-names (/ out h ln k nm)
  (foreach f (ed:HPM:patfiles)
    (if (setq h (open f "r"))
      (progn
        (while (setq ln (read-line h))
          (setq ln (vl-string-left-trim " \t" ln))
          (if (and (= (substr ln 1 1) "*") (setq k (vl-string-search "," ln)))
            (if (/= (setq nm (strcase (vl-string-trim " \t" (substr ln 2 (1- k))))) "")
              (setq out (cons (cons nm f) out)))))
        (close h))))
  out
)
;;; 이 명령이 만든 파일인가 (첫 줄 설명 칸에 'ED HPM')
(defun ed:HPM:ours-p (path / h ln)
  (if (and (findfile path) (setq h (open path "r")))
    (progn (setq ln (read-line h)) (close h)
           (and ln (= (substr ln 1 1) "*") (vl-string-search (strcat "," ed:HPM:*mark*) (strcase ln)) T)))
)
;;; 이름 글자 검사: 영문·숫자·_·- , 31자까지
(defun ed:HPM:name-ok (nm)
  (and (<= 1 (strlen nm) 31)
       (vl-every '(lambda (c) (or (<= 65 c 90) (<= 48 c 57) (= c 95) (= c 45))) (vl-string->list nm)))
)
;;; 쓸 수 없는 이름인가: SOLID · 다른 패턴 파일에 있는 이름 · 이 명령이 만들지 않은 같은 이름 파일
(defun ed:HPM:taken-p (nm path names)
  (or (= nm "SOLID")
      (vl-some '(lambda (x) (and (= (car x) nm) (/= (ed:HPM:norm (cdr x)) (ed:HPM:norm path)))) names)
      (and (findfile path) (not (ed:HPM:ours-p path))))
)
;;; 기본 이름: EDPAT1, EDPAT2 … 중 아직 없는 첫 이름
(defun ed:HPM:next-name (dir names / i nm)
  (setq i 1)
  (while (progn (setq nm (strcat ed:HPM:*prefix* (itoa i)))
                (or (assoc nm names) (findfile (ed:HPM:file dir nm))))
    (setq i (1+ i)))
  nm
)
;;; 파일 쓰기 (영문만, BOM 없음) → T / nil
(defun ed:HPM:write (path lines / h)
  (if (setq h (ed:c1:open path "w" "utf8"))
    (progn (foreach ln lines (write-line ln h)) (close h) T))
)
;;; 한 번에: 조각·타일 → 파일
;;;  → (패턴 줄 목록  각도 맞춘 수  최대 이동  겹쳐 뺀 수  (쓴 타일 가로 세로)) / nil (쓰기 실패)
;;;  각도 맞춤이 없으면 반복 단위를 줄여 봄 (0.1.2)
(defun ed:HPM:make (pcs o W H nm path / r t2)
  (setq r (ed:HPM:families pcs o W H) t2 (list W H))
  (if (= (cadr r) 0)
    (progn
      (setq t2 (ed:HPM:reduce (car r) W H))
      (if (not (equal t2 (list W H) 1e-9))
        (setq r (ed:HPM:families pcs o (car t2) (cadr t2))))))
  (if (ed:HPM:write path (ed:HPM:pat-lines nm (car t2) (cadr t2) (car r))) (append r (list t2)))
)

;;; ---------- 묻기 ----------
;;; 타일 → (왼쪽 아래 가로 세로) / Esc 는 오류로 끝남
(defun ed:HPM:ask-tile (ext / run p1 p2 lo hi out)
  (setq run T)
  (while run
    (setq p1 (getpoint "\n[ED_HPM] 타일(반복 한 칸) 첫 모서리 <선택한 객체 범위>: ") lo nil)
    (cond
      ((null p1) (setq lo (car ext) hi (cadr ext)))
      ((setq p2 (getcorner p1 "\n[ED_HPM] 타일 맞은편 모서리: "))
        (setq lo (list (min (car p1) (car p2)) (min (cadr p1) (cadr p2)))
              hi (list (max (car p1) (car p2)) (max (cadr p1) (cadr p2))))))
    (cond
      ((null lo) (ed:c1:say "  → 타일 맞은편 모서리를 찍으세요."))
      ((or (< (- (car hi) (car lo)) ed:HPM:*tol*) (< (- (cadr hi) (cadr lo)) ed:HPM:*tol*))
        (ed:c1:say "  → 타일 가로나 세로가 0 입니다. 두 점으로 타일을 지정하세요."))
      (T (setq out (list lo (- (car hi) (car lo)) (- (cadr hi) (cadr lo))) run nil))))
  out
)
;;; 패턴 이름 → (이름 . 덮어쓰면 T)
(defun ed:HPM:ask-name (dir / names def run s path out)
  (setq names (ed:HPM:all-names) def (ed:HPM:next-name dir names) run T)
  (while run
    (setq s (strcase (vl-string-trim " " (getstring (strcat "\n[ED_HPM] 패턴 이름 (영문·숫자·_·-) <" def ">: ")))))
    (if (= s "") (setq s def))
    (setq path (ed:HPM:file dir s))
    (cond
      ((not (ed:HPM:name-ok s)) (ed:c1:say "  → 이름은 영문·숫자·_·- 로 31자까지 씁니다."))
      ((ed:HPM:taken-p s path names)
        (ed:c1:say (strcat "  → \"" s "\" 는 이미 등록된 패턴 이름입니다. 다른 이름을 넣으세요.")))
      ((findfile path)
        (initget "Y N")
        (if (= (getkword (strcat "\n[ED_HPM] " s " 패턴 파일이 이미 있습니다. 덮어쓸까요? [예(Y)/아니오(N)] <아니오>: ")) "Y")
          (setq out (cons s T) run nil)))
      (T (setq out (cons s nil) run nil))))
  out
)

;;; ---------- 명령 ----------
(defun c:ED_HPM (/ *error* ss r pcs skip crv frm tile dir nm path res red)
  (defun *error* (msg)
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HPM] 오류: " msg)))
    (princ))
  ;; ① 객체 선택 (미리 선택한 객체가 있으면 그것 — 몇 개인지 알림)
  (setq ss (ssget "_I"))
  (if ss
    (progn
      (sssetfirst nil nil)
      (ed:c1:say (strcat "[ED_HPM 해치 패턴 만들기] 미리 선택한 객체 " (itoa (sslength ss)) "개로 만듭니다.")))
    (progn
      (ed:c1:say "[ED_HPM 해치 패턴 만들기] 패턴 한 칸이 될 선·호·원·폴리선·점을 선택하세요 (오른쪽 클릭 또는 Space = 선택 끝)")
      (ed:c1:say "  → 테두리 사각형(닫힌 폴리선)을 함께 선택하면 타일 틀로만 쓰고 패턴에는 넣지 않습니다.")
      (setq ss (ssget))))
  (setq r (ed:HPM:collect ss) pcs (car r) skip (cadr r) crv (caddr r) frm (cadddr r))
  (cond
    ((null pcs) (ed:c1:say "[ED_HPM] 패턴으로 만들 선·호·원·폴리선·점이 없습니다."))
    ((null (setq dir (ed:HPM:dir))) (ed:c1:say "[ED_HPM] 해치 패턴 파일이 있는 지원 폴더를 찾지 못했습니다."))
    (T
      ;; ② 타일 ③ 이름
      (setq tile (ed:HPM:ask-tile (ed:HPM:extents pcs)) nm (ed:HPM:ask-name dir) path (ed:HPM:file dir (car nm)))
      ;; ④ 파일 쓰기
      (if (null (setq res (ed:HPM:make pcs (car tile) (cadr tile) (caddr tile) (car nm) path)))
        (ed:c1:say (strcat "[ED_HPM] 패턴 파일을 쓰지 못했습니다: " path))
        (progn
          (setq red (not (equal (nth 4 res) (list (cadr tile) (caddr tile)) 1e-9)))
          (ed:c1:say (strcat "[ED_HPM] 패턴 " (car nm) " 만듦 - 타일 " (ed:HPM:str (car (nth 4 res)) 4) " x " (ed:HPM:str (cadr (nth 4 res)) 4)
                             ", 선택한 객체 " (itoa (sslength ss)) "개 → 패턴 줄 " (itoa (length (car res))) "개"
                             (if (and (not red) (> (nth 3 res) 0)) (strcat " (겹친 줄 " (itoa (nth 3 res)) "개 뺌)") "")))
          (if red
            (ed:c1:say (strcat "  → 무늬가 되풀이되어 반복 단위를 " (ed:HPM:str (cadr tile) 4) " x " (ed:HPM:str (caddr tile) 4)
                               " → " (ed:HPM:str (car (nth 4 res)) 4) " x " (ed:HPM:str (cadr (nth 4 res)) 4)
                               " 로 줄였습니다 (같은 무늬, 화면에 끊긴 선이 빠지지 않게).")))
          (if frm (ed:c1:say "  → 테두리 사각형은 타일 틀로만 쓰고 패턴에는 넣지 않았습니다."))
          (if crv (ed:c1:say "  → 호·원·곡선은 짧은 직선으로 나눠 넣었습니다."))
          (if (> (cadr res) 0)
            (ed:c1:say (strcat "  → 타일마다 이어지도록 각도를 조금 맞춘 선 " (itoa (cadr res))
                               "개 (끝점이 가장 많이 움직인 거리 " (ed:HPM:str (caddr res) 3) ")")))
          (if (> skip 0) (ed:c1:say (strcat "  → 패턴에 넣을 수 없는 객체(문자·해치·블록 등) " (itoa skip) "개는 뺐습니다.")))
          (ed:c1:say (strcat "  → 파일: " path))
          (if (cdr nm) (ed:c1:say "  → 같은 이름을 덮어썼습니다. 이미 그린 해치는 예전 모양 그대로입니다."))
          (ed:c1:say (strcat "  → HS(간편 해치)·HW 패턴 목록에서 " (car nm) " 을 선택하세요. 축척 1 = 그린 크기 그대로"))))))
  (princ)
)

(prompt "\n[ED] 해치 패턴 만들기 로드 완료 - 명령: ED_HPM")
(princ)
