;;;@ID        ED_AI
;;;@이름      단열재 그리기
;;;@분류      Architecture
;;;@명령      ED_AI
;;;@유형      B
;;;@버전      0.2.14
;;;@기준버전  0.2.13
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.14 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.13 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.12 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.11 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.10 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.9 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.2.8 공통 벽 정의(WL) 갱신만 - 외벽 종류 기록에 구조 종류·구조 두께 칸(7칸)을 읽고 저장할 때 지우지 않음 (단열재 그리기 동작은 같음, AW 0.2.9·AF 0.2.6 과 함께, 관리자 2026-12-06) / 0.2.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.5 대화창을 쉽게 - 'BATTING 축척 기준' 칸을 없앰 (BATTING 크기는 전부터 두께·LTSCALE 로 자동 계산, 공통 값 0.05 그대로), 두께 칸은 처음부터 숫자(외벽 종류의 단열 두께, 기본 125)로 보이고 직접 고침 — '0 = 외벽 종류' 규칙을 화면에서 없앰, 안내 문구 세 줄 (관리자 2026-11-16) / 0.2.4 대화창(B형)으로 바꿈 - 명령을 치면 대화창(단열재 모양 곡선/BATTING · BATTING 축척 기준 · 두께) → [두 선 사이에 그리기]/[점 찍어 그리기]/[선 따라 그리기]/[종료], 그린 뒤 명령창에서 이어 감(설정(S) = 대화창 다시). 스크립트 실행 중에는 대화창 없이 전처럼 명령창 (관리자 2026-11-16) / 0.2.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.2.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.2.1 공통 벽 정의(WL) 갱신만 — 내벽 종류(itypes·icur)도 함께 저장 (단열재 그리기 동작은 같음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 두 평행선 사이, 또는 한쪽 면을 따라 찍은 점·고른 폴리선을 따라 단열재를 그립니다.
;;; 사용법 : ED_AI → 대화창(단열재 모양·두께) → [두 선 사이에 그리기] 첫째 선 → 마주 보는 둘째 선
;;;          / [점 찍어 그리기] / [선 따라 그리기] → 이어서 다음 첫째 선 또는 [점 찍기(P)/선 따라(L)/설정(S) = 대화창 다시] → Enter = 끝
;;;          스크립트 실행 중에는 대화창 없이 명령창 (모양 M · 두께 T · BATTING 축척 B 키워드)
;;; 점 찍기(P, 빈 곳 클릭): 한쪽 면의 점을 차례로 (C = 닫기) → 단열이 놓일 쪽 점 (Enter = 왼쪽). 두께는 설정
;;; 폴리선 따라(L): 한쪽 면이 되는 선·폴리선(직선만) → 쪽 점. 두께는 설정(0 = 외벽 종류의 단열 두께)
;;; 모서리 : 가로에 가까운 띠가 모서리 정사각을 지나가고 세로 띠는 가로 띠에서 멈춤 (볼록·오목 모두)
;;; 모양   : 곡선 폴리선(기본, ISL.dxf 모양) / BATTING 선종류 (대화창) — 벽 그리기(AW)·마감선(AF)과 같은 공통 설정
;;; BATTING: 크기 자동 — 객체 선종류 축척 = 축척 기준(공통 0.05) × 두께/100 × 100/LTSCALE (LTSCALE 100·두께 100 → 0.05)
;;; 레이어 : INS (없으면 6번색으로 만들고, 있으면 색을 바꾸지 않음)
;;; 기억   : 두께 / 모양은 공통(ED_WALL, AW·AF 와 같음). [종료]를 누르면 대화창에서 바꾼 내용을 저장하지 않습니다
;;; 대화창 철칙: 버튼에서는 값만 읽고, 그리기는 창이 닫힌 뒤에 합니다 (지침 4.2)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·AW·AI·AF가, [공통 벽 정의 WL]은 ED_AW·AI·AF가 같은 코드입니다.
;;; 고칠 때는 함께 고칩니다. (ED_AF 0.1.3 은 개발 보류 중이라 옛 WL 그대로 — 결정 41)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:AI: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_AI — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:AI:*scl-def* '(("scl" . "100")))

(defun ed:AI:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:AI:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:AI:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:AI:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:AI:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:AI:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:AI:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:AI:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:AI:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:AI:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:AI:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:AI:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:AI:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:AI:scl () (ed:AI:num (ed:c1:cfg-load "ED_QE" ed:AI:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:AI:scl-set (v / f h ln pos al ls)
  (setq f (ed:c1:cfg-file "ED_QE"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (setq pos (vl-string-search "=" ln))
          (setq al (cons (cons (substr ln 1 pos) (substr ln (+ pos 2))) al))))))
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:AI:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:AI:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:AI:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AI:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:AI:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:AI:3 p)) (cons 11 (ed:AI:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:AI:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- [공통 벽 정의 WL] ED_AW·AI·AF 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-1 (결정 2·6·9·20)
;;;  · 실내 마감 25(FIN)은 고정 (결정 2). 구조벽 레이어는 COL
;;;  · 외벽 종류(이름·전체 두께 T·단열 두께 i·최외부 마감 두께 f·외부 마감 레이어·구조 종류·구조 두께)를 여러 개 저장, 지금 쓰는 종류 하나
;;;      구조 종류·두께 (2026-12-06): 이름은 글자(기본 콘크리트), 두께 기본 200. 옛 기록(5칸)은 콘크리트 200
;;;      저장할 때 콘크리트 200 이면 옛 5칸 그대로 (구조 칸을 모르는 옛 판도 읽게), 다르면 7칸
;;;      콘크리트 바깥면 0 → INS ~ i: ISL → 공간 g = T−i−f → (f>0) T−f: 마감 안쪽 WAL → T: 최외부 마감선
;;;  · 단열 표현: 곡선 폴리선(기본, ISL.dxf 모양 — 묶음 5 검토 결정 8) / BATTING 선종류 (결정 9) + BATTING 축척 기준 설정
;;;  설정 파일 ED_WALL.txt (AW·AI·AF 가 함께 씀, 모두 기억함)
;;;    types = 이름,T,i,f,레이어[,구조종류,구조두께];…   cur = 지금 쓰는 종류 이름
;;;    itypes = 내벽 종류 이름,두께,레이어;…   icur = 지금 쓰는 내벽 종류 이름 (ED_AW 0.2.0, 결정 45)
;;;      비어 있으면 기본 RC 200(COL) · 칸막이(WAL, 두께 = part)
;;;    part = 칸막이 두께 (마감선 명령 AF 가 칸막이를 알아보는 값) · ins = c 곡선 / b BATTING
;;;    bs = BATTING 축척 기준: LTSCALE 100 에서 두께 100mm 일 때의 객체 선종류 축척 (기본 0.05, 결정 35)
;;;    (옛 bh = BATTING 기준 높이는 읽지 않음 — 0.1 처럼 축척 값을 넣어 200배 커진 사례, 결정 39)
(setq ed:AI:*wall-def* '(("types" . "기본,150,125,0,WAL") ("cur" . "기본") ("part" . "100") ("ins" . "c") ("bs" . "0.05") ("itypes" . "") ("icur" . "")))
;;; 고정값 (결정 2·6·16)
(setq ed:AI:*st* 200.0)
;;; 외벽 구조 종류 기본 이름 (구조 두께 기본은 *st*)
(setq ed:AI:*sk* "콘크리트")
(setq ed:AI:*fin* 25.0)
;;; 레이어 이름과 새로 만들 때의 색 (있으면 색을 건드리지 않음). WAL·FIN·CEN 은 색을 정하지 않음 → 7
(setq ed:AI:*lays* '(("COL" . 2) ("WAL" . 7) ("CEN" . 7) ("INS" . 6) ("ISL" . 6) ("FIN" . 7)))
;;; acadltiso.lin BATTING 무늬 길이 = 정의 합계 .00254+2.54+5.08+2.54 = 10.16254 (사전 시험 P2-b 원문에서 계산)
;;;  — 다른 파일(인치)로 불러온 BATTING 은 이 비율로 맞춤. 로그 표시값(10.1625)을 옮기지 않음 (지침 후보 4)
(setq ed:AI:*batt-len* 10.16254)
;;; 단열재 모양 비율 (ISL.dxf, 두께 T 기준): 간격 · 원호 반지름 · 원호 볼록 값 (tan(212.86°/4))
(setq ed:AI:*batt-p* 0.4)
(setq ed:AI:*batt-r* 0.185)
(setq ed:AI:*batt-b* 1.3374)
;;; 날카로운 모서리 한도: 꺾인 점이 원래 점에서 (두께 × 이 배수)보다 멀어지면 그리지 않음
(setq ed:AI:*miter* 20.0)

;;; ---------- 설정 ----------
(defun ed:AI:wcfg () (ed:c1:cfg-load "ED_WALL" ed:AI:*wall-def*))
(defun ed:AI:wsave (w) (ed:c1:cfg-save "ED_WALL" w) w)
;;; 숫자 문자열 → 0 이상 숫자 / nil
(defun ed:AI:n0 (s / v) (setq v (if s (distof s 2))) (if (and v (>= v 0)) v))
;;; 외벽 종류 목록 → ((이름 T i f 레이어 구조종류 구조두께) …), 잘못된 기록은 뺌
;;;  5칸(옛 기록) = 구조 콘크리트 200 / 7칸 = 구조 종류(빈칸이면 콘크리트)·구조 두께(0 보다 큰 숫자, 아니면 기록을 뺌)
(defun ed:AI:types (w / out rec fs sk ss)
  (foreach rec (ed:AI:split (ed:c1:cfg-get w "types") ";")
    (setq fs (ed:AI:split rec ",")
          sk (if (= (length fs) 7) (vl-string-trim " " (nth 5 fs)) "")
          ss (if (= (length fs) 7) (ed:AI:n0 (nth 6 fs)) ed:AI:*st*))
    (if (and (member (length fs) '(5 7)) (/= (car fs) "") ss (> ss 0)
             (ed:AI:type-ok (ed:AI:n0 (nth 1 fs)) (ed:AI:n0 (nth 2 fs)) (ed:AI:n0 (nth 3 fs))))
      (setq out (cons (list (car fs) (ed:AI:n0 (nth 1 fs)) (ed:AI:n0 (nth 2 fs)) (ed:AI:n0 (nth 3 fs))
                            (if (= (nth 4 fs) "") "WAL" (nth 4 fs))
                            (if (= sk "") ed:AI:*sk* sk) (float ss))
                      out))))
  (if out (reverse out) (list (list "기본" 150.0 125.0 0.0 "WAL" ed:AI:*sk* ed:AI:*st*)))
)
;;; 외벽 구성 검사 (결정 20): T > 0, 단열 + 마감 ≤ T → 공간 g = T − i − f ≥ 0
(defun ed:AI:type-ok (tt ii ff) (and tt ii ff (> tt 0) (<= (+ ii ff) (+ tt 1e-9))))
;;;  구조가 기본(콘크리트 200)이면 옛 5칸, 아니면 7칸
(defun ed:AI:types-str (lst)
  (ed:AI:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AI:str (cadr x)) "," (ed:AI:str (caddr x)) ","
                                          (ed:AI:str (cadddr x)) "," (nth 4 x)
                                          (if (and (or (null (nth 5 x)) (= (nth 5 x) ed:AI:*sk*))
                                                   (or (null (nth 6 x)) (equal (nth 6 x) ed:AI:*st* 1e-9)))
                                            ""
                                            (strcat "," (ed:AI:tsk x) "," (ed:AI:str (ed:AI:tss x))))))
                     lst)
             ";")
)
;;; 외벽 종류의 구조 종류 이름·구조 두께 (5칸 목록이면 기본)
(defun ed:AI:tsk (ty) (cond ((nth 5 ty)) (T ed:AI:*sk*)))
(defun ed:AI:tss (ty) (cond ((nth 6 ty)) (T ed:AI:*st*)))
;;; 외벽 구조 두께 목록 (같은 값 한 번, 기본 200 늘 포함) — AF 가 콘크리트 띠·끝막음을 알아보는 두께
(defun ed:AI:sts (w / out)
  (foreach x (cons ed:AI:*st* (mapcar 'ed:AI:tss (ed:AI:types w)))
    (if (not (vl-some '(lambda (y) (equal x y 1e-6)) out)) (setq out (cons x out))))
  (reverse out)
)
;;; 지금 쓰는 종류 (없으면 첫째)
(defun ed:AI:cur (w / lst)
  (setq lst (ed:AI:types w))
  (cond ((assoc (ed:c1:cfg-get w "cur") lst)) (T (car lst)))
)
(defun ed:AI:type-s (ty)
  (strcat (car ty) " " (ed:AI:tsk ty) " " (ed:AI:str (ed:AI:tss ty))
          " T" (ed:AI:str (cadr ty)) " 단열" (ed:AI:str (caddr ty)) " 마감" (ed:AI:str (cadddr ty)))
)
;;; 내벽 종류 목록 → ((이름 두께 레이어) …), 잘못된 기록은 뺌. 하나도 없으면 기본 2종 (결정 45)
(defun ed:AI:itypes (w / out rec fs th)
  (foreach rec (ed:AI:split (ed:c1:cfg-get w "itypes") ";")
    (setq fs (ed:AI:split rec ","))
    (if (and (= (length fs) 3) (/= (car fs) "") (setq th (ed:AI:n0 (cadr fs))) (> th 0))
      (setq out (cons (list (car fs) th (if (= (caddr fs) "") "COL" (caddr fs))) out))))
  (if out
    (reverse out)
    (list (list "RC" ed:AI:*st* "COL") (list "칸막이" (ed:AI:num w "part" 100.0) "WAL")))
)
(defun ed:AI:itypes-str (lst)
  (ed:AI:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AI:str (cadr x)) "," (caddr x))) lst) ";")
)
;;; 지금 쓰는 내벽 종류 (없으면 첫째)
(defun ed:AI:icur (w / lst)
  (setq lst (ed:AI:itypes w))
  (cond ((assoc (ed:c1:cfg-get w "icur") lst)) (T (car lst)))
)
(defun ed:AI:itype-s (ty) (strcat (car ty) " " (ed:AI:str (cadr ty)) " " (caddr ty)))
(defun ed:AI:split (s sep / out pos)
  (if (null s) (setq s ""))
  (while (setq pos (vl-string-search sep s))
    (setq out (cons (substr s 1 pos) out) s (substr s (+ pos 1 (strlen sep)))))
  (reverse (cons s out))
)
(defun ed:AI:join (lst sep / out)
  (setq out "")
  (foreach x lst (setq out (if (= out "") x (strcat out sep x))))
  out
)

;;; ---------- 레이어 ----------
;;; 레이어 이름 (없으면 정한 색으로 만듦, 있으면 그대로)
(defun ed:AI:mklay (nm / ly col)
  (setq col (cond ((cdr (assoc (strcase nm) ed:AI:*lays*))) (T 7)))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AI:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)

;;; ---------- 길 (점 목록) 계산 ----------
(defun ed:AI:v- (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:AI:unit2 (a b / d)
  (setq d (distance (list (car a) (cadr a)) (list (car b) (cadr b))))
  (if (> d 1e-9) (list (/ (- (car b) (car a)) d) (/ (- (cadr b) (cadr a)) d)))
)
(defun ed:AI:cross2 (u v) (- (* (car u) (cadr v)) (* (cadr u) (car v))))
(defun ed:AI:dot2 (u v) (+ (* (car u) (car v)) (* (cadr u) (cadr v))))
;;; 점 + 벡터 × 거리 (z 는 점의 것)
(defun ed:AI:mv (p v d) (list (+ (car p) (* d (car v))) (+ (cadr p) (* d (cadr v))) (if (caddr p) (caddr p) 0.0)))
;;; 진행 방향 왼쪽 법선
(defun ed:AI:left (u) (list (- (cadr u)) (car u)))

;;; 점 목록 정리 → 점 목록 / 안내 문자열
;;;  겹친 점·한 줄 위 가운데 점을 빼고, 되돌아가는 꺾임(180도)이 있으면 안내
(defun ed:AI:clean (pts cl / out p u v n i a b c bad go)
  (foreach p pts
    (if (or (null out) (> (distance (list (car p) (cadr p)) (list (car (car out)) (cadr (car out)))) 1e-6))
      (setq out (cons (ed:AI:3 p) out))))
  (setq out (reverse out))
  (if (and cl (> (length out) 1) (< (distance (car out) (last out)) 1e-6)) (setq out (reverse (cdr (reverse out)))))
  ;; 한 줄 위 가운데 점 빼기 (바뀌지 않을 때까지)
  (setq go T)
  (while go
    (setq go nil n (length out) i 0)
    (while (and (not go) (< i n) (> n 2))
      (if (or cl (and (> i 0) (< i (1- n))))
        (progn
          (setq a (nth (rem (+ i n -1) n) out) b (nth i out) c (nth (rem (1+ i) n) out)
                u (ed:AI:unit2 a b) v (ed:AI:unit2 b c))
          (cond
            ((or (null u) (null v)) nil)
            ((< (abs (ed:AI:cross2 u v)) 1e-9)
              (if (< (ed:AI:dot2 u v) 0) (setq bad T))
              (setq out (vl-remove-if '(lambda (x) (eq x b)) out) go T)))))
      (setq i (1+ i))))
  (cond
    (bad "벽이 같은 줄 위에서 되돌아갑니다 (180도 꺾임).")
    ((and cl (< (length out) 3)) "닫힌 벽은 꺾인 점이 3개 이상이어야 합니다.")
    ((< (length out) 2) "점이 2개 이상이어야 합니다.")
    (T out))
)
;;; 닫힌 길의 넓이 부호 (양수 = 시계 반대 방향)
(defun ed:AI:area2 (pts / s i n a b)
  (setq s 0.0 n (length pts) i 0)
  (while (< i n)
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts) s (+ s (- (* (car a) (cadr b)) (* (car b) (cadr a)))) i (1+ i)))
  (/ s 2.0)
)
;;; 길을 왼쪽으로 d 만큼 띄운 점 목록 (꺾인 곳은 두 띄운 선의 교점) → 점 목록 / nil(너무 뾰족함)
(defun ed:AI:offp (pts cl d / n m k us i pa ua ub q out bad)
  (setq n (length pts) m (if cl n (1- n)) k 0)
  (while (< k m)
    (setq us (cons (ed:AI:unit2 (nth k pts) (nth (rem (1+ k) n) pts)) us) k (1+ k)))
  (setq us (reverse us) i 0)
  (while (< i n)
    (setq pa (nth i pts))
    (cond
      ((and (not cl) (= i 0)) (setq q (ed:AI:mv pa (ed:AI:left (car us)) d)))
      ((and (not cl) (= i (1- n))) (setq q (ed:AI:mv pa (ed:AI:left (last us)) d)))
      (T
        (setq ua (nth (rem (+ i m -1) m) us) ub (nth i us)
              q (inters (ed:AI:mv pa (ed:AI:left ua) d) (ed:AI:mv (ed:AI:mv pa ua -1.0) (ed:AI:left ua) d)
                        (ed:AI:mv pa (ed:AI:left ub) d) (ed:AI:mv (ed:AI:mv pa ub 1.0) (ed:AI:left ub) d) nil))
        (if q (setq q (list (car q) (cadr q) (caddr pa))) (setq q (ed:AI:mv pa (ed:AI:left ub) d)))
        (if (> (distance (list (car q) (cadr q)) (list (car pa) (cadr pa))) (* ed:AI:*miter* (max 1.0 (abs d))))
          (setq bad T))))
    (setq out (cons q out) i (1+ i)))
  (if (not bad) (reverse out))
)
;;; 점 목록을 잇는 선들 (닫힌 길은 마지막→처음까지) → 객체 목록
(defun ed:AI:lines (pts cl lay / n i out e)
  (setq n (length pts) i 0)
  (while (< i (if cl n (1- n)))
    (if (setq e (ed:AI:line (nth i pts) (nth (rem (1+ i) n) pts) lay)) (setq out (cons e out)))
    (setq i (1+ i)))
  (reverse out)
)

;;; ---------- 단열재 (AI·AF 같은 엔진) ----------
;;; BATTING 선종류 준비 → T / nil. 이미 있으면 다시 불러오지 않음 (다시 부르면 '중복 레코드' 오류, P2-d)
(defun ed:AI:batt-load (/ f)
  (if (not (tblsearch "LTYPE" "BATTING"))
    (progn
      (setq f (cond ((findfile "acadltiso.lin")) ((findfile "acadiso.lin")) ((findfile "acadlt.lin")) ((findfile "acad.lin")) ((findfile "iso.lin")) ((findfile "default.lin"))
                    ((and (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (findfile "gcadiso.lin")))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if f (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:AI:doc)) "BATTING" f)))))
  (if (tblsearch "LTYPE" "BATTING") T)
)
;;; BATTING 객체 선종류 축척 = 기준 축척 × (두께 ÷ 100) × (100 ÷ LTSCALE) × (표준 무늬 길이 ÷ 불러온 무늬 길이)
;;;  기준 축척(bs) = LTSCALE 100 에서 두께 100mm 일 때의 축척 (기본 0.05, 결정 35). 예) 두께 125·LTSCALE 100 → 0.0625
;;;  무늬 길이 비: 다른 파일(인치)로 불러온 BATTING 도 같은 폭이 되게 맞춤 (acadltiso.lin 이면 1)
(defun ed:AI:batt-scale (tt w / lt len bs)
  (setq lt (tblsearch "LTYPE" "BATTING") len (if lt (cdr (assoc 40 lt)))
        bs (ed:AI:num w "bs" 0.05))
  (if (and len (> len 1e-9)) (setq bs (* bs (/ ed:AI:*batt-len* len))))
  (/ (* bs tt) (max 1e-9 (getvar "LTSCALE")))
)
;;; 단열재 모양 (ISL.dxf 기준, 묶음 5 검토 결정 8) — 두께 T 하나로 모두 정해짐
;;;  간격 p = 0.4T · 원호 반지름 r = 0.185T · 원호 볼록 값 b = 1.3374 (원호 각 212.86°)
;;;  띠 좌표 (길이 x, 두께 y: 0 = 기준 면, T = 다른 면): 위 꼭짓점 높이 T − s, 아래 s (s = 원호 처짐)
;;;  한 주기 4점: (x, 위) → 사선 뒤로 → (x − dx, 아래) 아래 원호 → (x − dx + c, 아래) → 사선 뒤로 → (x − 2dx + c, 위) 위 원호 → (x + p, 위)
;;;  시작 = 띠 시작의 위 꼭대기 (0, T) 에서 반 원호, 끝 = 띠 끝 x 에서 자름 (잘린 원호 볼록 값 다시 계산)
(defun ed:AI:tan (a) (/ (sin a) (cos a)))
;;; 띠 좌표 원호 a→b (볼록 bul) 가 x = lx 를 넘으면 처음 넘는 곳에서 자름 → (새 볼록 값 (자른 점)) / nil (넘지 않음)
(defun ed:AI:arc-cut (a b bul lx / th ch sg r h ux uy cx cy a0 k d best ph)
  (setq a (list (car a) (cadr a)) b (list (car b) (cadr b))
        th (* 4.0 (atan bul)) ch (distance a b) sg (if (> bul 0) 1.0 -1.0)
        r (/ ch (* 2.0 (sin (/ (abs th) 2.0)))) h (* r (cos (/ th 2.0)))
        ux (/ (- (car b) (car a)) ch) uy (/ (- (cadr b) (cadr a)) ch)
        cx (- (/ (+ (car a) (car b)) 2.0) (* uy h sg)) cy (+ (/ (+ (cadr a) (cadr b)) 2.0) (* ux h sg)))
  (if (and (> (+ cx r) (+ lx 1e-9)) (<= (abs (setq k (/ (- lx cx) r))) 1.0))
    (progn
      (setq a0 (atan (- (cadr a) cy) (- (car a) cx)) d (atan (sqrt (max 0.0 (- 1.0 (* k k)))) k))
      ;; x = lx 인 두 각 (±d) 중 시작에서 원호 방향으로 먼저 닿는 것
      (foreach ph (list d (- d))
        (setq ph (* sg (- ph a0)))
        (while (< ph 0.0) (setq ph (+ ph (* 2.0 pi))))
        (while (>= ph (* 2.0 pi)) (setq ph (- ph (* 2.0 pi))))
        (if (and (> ph 1e-9) (<= ph (+ (abs th) 1e-9)) (or (null best) (< ph best))) (setq best ph)))
      (if best
        (progn
          (setq ph (+ a0 (* sg best)))
          (list (* sg (ed:AI:tan (/ best 4.0))) (list (+ cx (* r (cos ph))) (+ cy (* r (sin ph)))))))))
)
;;; 단열재 꼭짓점·볼록 값: p q = 기준 면 위 두 점, nv = 다른 면 쪽 단위 법선, tt = 두께 → ((점 …) (bulge …))
(defun ed:AI:batt (p q nv tt / u L bb th r pp c s dx yt yb v x out a b bul cut done k sgn)
  (setq u (ed:AI:unit2 p q) L (distance (list (car p) (cadr p)) (list (car q) (cadr q)))
        bb ed:AI:*batt-b* th (* 4.0 (atan bb)) r (* ed:AI:*batt-r* tt) pp (* ed:AI:*batt-p* tt)
        c (* 2.0 r (sin (/ th 2.0))) s (* r (- 1.0 (cos (/ th 2.0)))) dx (- c (/ pp 2.0)) yt (- tt s) yb s
        v (list (list (/ c 2.0) yt 0.0) (list 0.0 tt (- (ed:AI:tan (/ th 8.0))))) x (/ c 2.0))
  ;; 띠 끝보다 조금 더 (2T) 만들어 두고 끝에서 자름 (v 는 거꾸로 쌓음)
  (while (< x (+ L (* 2.0 tt)))
    (setq v (append (list (list (+ x pp) yt 0.0) (list (+ (- x (* 2.0 dx)) c) yt (- bb))
                          (list (+ (- x dx) c) yb 0.0) (list (- x dx) yb bb))
                    v)
          x (+ x pp)))
  (setq v (reverse v) out (list (car v)) v (cdr v))
  (while (and v (not done))
    (setq a (car out) b (car v) bul (caddr a))
    (cond
      ((< (abs bul) 1e-12)
        (if (<= (car b) (+ L 1e-9))
          (setq out (cons b out))
          (setq k (/ (- L (car a)) (- (car b) (car a)))
                out (cons (list L (+ (cadr a) (* k (- (cadr b) (cadr a)))) 0.0) out) done T)))
      ((setq cut (ed:AI:arc-cut a b bul L))
        (setq out (cons (list (car (cadr cut)) (cadr (cadr cut)) 0.0) (cons (list (car a) (cadr a) (car cut)) (cdr out))) done T))
      (T (setq out (cons b out))))
    (setq v (cdr v)))
  ;; 볼록 값의 부호는 도면 기준 (시계 반대 = +). nv 가 진행 방향 오른쪽이면 띠 좌표가 뒤집히므로 부호를 바꿈
  (setq out (reverse out) sgn (if (< (ed:AI:cross2 u nv) 0) -1.0 1.0))
  (list (mapcar '(lambda (e) (ed:AI:mv (ed:AI:mv p u (car e)) nv (cadr e))) out) (mapcar '(lambda (e) (* sgn (caddr e))) out))
)
;;; 단열재 그리기 (INS) → (객체 방식) 방식 = "c" 곡선(ed:AI:batt 모양) / "b" BATTING / nil 실패
;;;  BATTING 을 불러오지 못하면 곡선으로 그리고 방식 "c!" 를 돌려줌
(defun ed:AI:ins (p q nv tt w / lay sty wv e mid1 mid2)
  (setq lay (ed:AI:mklay "INS") sty (ed:c1:cfg-get w "ins"))
  (if (and (= sty "b") (not (ed:AI:batt-load))) (setq sty "c!"))
  (if (= sty "b")
    (progn
      ;; BATTING: 띠 가운데 선 하나, 객체 선종류 BATTING (곡선 폴리선이 같은 레이어에 있어 레이어 선종류로 정할 수 없음)
      (setq mid1 (ed:AI:mv p nv (/ tt 2.0)) mid2 (ed:AI:mv q nv (/ tt 2.0))
            e (entmakex (list '(0 . "LINE") (cons 8 lay) '(6 . "BATTING") (cons 48 (ed:AI:batt-scale tt w))
                              (cons 10 (ed:AI:3 mid1)) (cons 11 (ed:AI:3 mid2))))))
    (progn
      (setq wv (ed:AI:batt p q nv tt)
            e (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                                      (cons 90 (length (car wv))) '(70 . 0) (cons 38 (caddr (ed:AI:3 p))))
                                (apply 'append (mapcar '(lambda (a b) (list (list 10 (car a) (cadr a)) (cons 42 b)))
                                                       (car wv) (cadr wv))))))))
  (if e (list e (if (= sty "b") "b" sty)))
)
;;; ---------- [공통 벽 정의 WL 끝] ----------

;;; ---------- ED_AI 단열재 그리기 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-4 (결정 6·9·24·32·35·43)
;;;  · 두 평행선을 고르면 마주 보는 구간에, 두 선 사이 거리를 두께로 단열재를 그림
;;;  · 점 찍기(P): 단열재 한쪽 면을 따라 점을 차례로 찍고(C = 닫기) + 단열이 놓일 쪽 점 → 설정 두께로 그림
;;;  · 폴리선 따라(L): 한쪽 면이 되는 선·폴리선(직선만)을 고르고 + 쪽 점 → 같은 방식
;;;  · 꺾인 곳(모서리) 규칙 (결정 24·43): 구간마다 띠 하나. 모서리 정사각은 가로에 가까운 띠만 지나가고,
;;;      세로 띠는 가로 띠에서 멈춤 — 볼록 모서리는 가로 띠가 두께만큼 더 나가 채우고,
;;;      오목 모서리는 세로 띠가 가로 띠 두께만큼 물러남 (두 띠가 다 줄어 빈 곳이 생기지 않게, AF 결함 34-③)
;;;  · 모양(공통 ED_WALL.txt, 마감선 명령 AF 와 같은 설정):
;;;      곡선(기본) = 폴리선 1개, 띠 가운데 줄 위에서 반원 비슷한 호를 번갈아 (높이 = 두께)
;;;      BATTING  = 띠 가운데 선 1개, 객체 선종류 BATTING, 선종류 축척 = 기준 축척 × 두께/100 × 100/LTSCALE
;;;  · 직선 구간만 (선, 폴리선의 직선 구간). 직각이 아닌 모서리도 같은 규칙(띠 끝은 띠에 직각)이라 작은 틈이 남을 수 있음
;;;  · 레이어 INS (없으면 6번색으로 만듦, 있으면 색 그대로), 색 ByLayer
;;;  설정 (모두 기억함): ED_AI.txt t = 두께 (0 = 지금 외벽 종류의 단열 두께)
;;;                     ED_WALL.txt ins 모양 · bs BATTING 축척 기준 (공통)
(setq ed:AI:*defaults* '(("t" . "0")))
;;; 두 선이 평행인지 볼 때 허용 (두 방향 단위 벡터 외적의 크기)
(setq ed:AI:*par* 1e-5)
(setq ed:AI:*hl* nil)

;;; 두께: 설정이 0 이면 지금 외벽 종류의 단열 두께
(defun ed:AI:tk (cfg w / v)
  (setq v (ed:AI:n0 (ed:c1:cfg-get cfg "t")))
  (if (and v (> v 0)) v (caddr (ed:AI:cur w)))
)
(defun ed:AI:show (cfg w / v)
  (setq v (ed:AI:n0 (ed:c1:cfg-get cfg "t")))
  (strcat (if (= (ed:c1:cfg-get w "ins") "b") "BATTING" "곡선")
          " · 두께 " (ed:AI:str (ed:AI:tk cfg w))
          (if (and v (> v 0)) "" (strcat "(외벽 " (car (ed:AI:cur w)) ")")))
)
;;; 설정 한 가지 → (cfg . w)
(defun ed:AI:set (cfg w kw / v)
  (cond
    ((= kw "M")
      (setq w (ed:AI:wsave (ed:c1:cfg-set w "ins" (if (= (ed:c1:cfg-get w "ins") "b") "c" "b"))))
      (ed:c1:say (strcat "  → 모양 " (if (= (ed:c1:cfg-get w "ins") "b") "BATTING" "곡선") " (마감선 명령과 같은 설정)")))
    ((= kw "T")
      (initget 4)
      (setq v (getdist (strcat "\n두 점으로 그릴 때 두께 (0 = 외벽 종류의 단열 두께) <" (ed:AI:str (ed:AI:tk cfg w)) ">: ")))
      (if v (setq cfg (ed:c1:cfg-set cfg "t" (ed:AI:str v)))))
    ((= kw "B")
      (initget 6)
      (setq v (getreal (strcat "\nBATTING 축척 기준 (LTSCALE 100·두께 100 일 때 객체 축척) <" (ed:AI:str (ed:AI:num w "bs" 0.05)) ">: ")))
      (if v (setq w (ed:AI:wsave (ed:c1:cfg-set w "bs" (ed:AI:str v)))))))
  (ed:c1:cfg-save "ED_AI" cfg)
  (cons cfg w)
)

;;; 고른 것 (객체 점) → 선분 (시작 끝, 월드) / 'arc (폴리선 호 구간) / nil (선이 아님)  — ED_ADV 와 같은 방식
(defun ed:AI:seg (sel / e ed tp p i ep bs)
  (setq e (car sel) ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed))))
    ((= tp "LWPOLYLINE")
      (setq p (vlax-curve-getClosestPointTo e (trans (cadr sel) 1 0))
            ep (fix (+ (vlax-curve-getEndParam e) 1e-9))
            i (fix (+ (vlax-curve-getParamAtPoint e p) 1e-9)))
      (if (>= i ep) (setq i (1- ep)))
      (setq bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed)))
      (if (> (abs (cond ((nth i bs)) (0.0))) 1e-9)
        'arc
        (list (vlax-curve-getPointAtParam e i) (vlax-curve-getPointAtParam e (1+ i)))))
    (T nil))
)
(defun ed:AI:seg-p (x) (and x (listp x)))
(defun ed:AI:why (x)
  (ed:c1:say (if (= x 'arc) "  → 폴리선의 호 구간은 쓸 수 없습니다. 직선 구간을 선택하세요."
                             "  → 선(LINE)이나 폴리선의 직선 구간을 선택하세요."))
)

;;; 두 선분 사이 → (p q 법선 두께) / 안내 문자열
;;;  p q = 첫째 선 위, 둘째 선과 마주 보는 구간의 양 끝. 법선 = 첫째 선에서 둘째 선 쪽
(defun ed:AI:between (a b / ua ub nv d t1 t2 lo hi la)
  (setq ua (ed:AI:unit2 (car a) (cadr a)) ub (ed:AI:unit2 (car b) (cadr b)))
  (cond
    ((or (null ua) (null ub)) "길이가 0 인 선입니다.")
    ((> (abs (ed:AI:cross2 ua ub)) ed:AI:*par*) "두 선이 평행이 아닙니다.")
    (T
      (setq nv (ed:AI:left ua) d (ed:AI:dot2 nv (ed:AI:v- (car b) (car a))))
      (if (< d 0) (setq nv (list (- (car nv)) (- (cadr nv))) d (- d)))
      (setq la (distance (list (car (car a)) (cadr (car a))) (list (car (cadr a)) (cadr (cadr a))))
            t1 (ed:AI:dot2 ua (ed:AI:v- (car b) (car a))) t2 (ed:AI:dot2 ua (ed:AI:v- (cadr b) (car a)))
            lo (max 0.0 (min t1 t2)) hi (min la (max t1 t2)))
      (cond
        ((< d 1e-6) "두 선이 같은 자리(한 줄 위)에 있습니다.")
        ((< (- hi lo) 1e-6) "두 선이 마주 보는 구간이 없습니다.")
        (T (list (ed:AI:mv (ed:AI:3 (car a)) ua lo) (ed:AI:mv (ed:AI:3 (car a)) ua hi) nv d)))))
)
;;; 두 점 + 쪽 점(UCS) → (p q 법선 두께) / 안내 문자열
(defun ed:AI:by-points (p1 p2 ps tt / a b u nv)
  (setq a (ed:AI:wcs p1) b (ed:AI:wcs p2) u (ed:AI:unit2 a b))
  (cond
    ((null u) "두 점이 같습니다.")
    ((or (null tt) (<= tt 0)) "두께가 0 입니다. 두께(T)를 정하세요.")
    (T
      (setq nv (ed:AI:left u))
      ;; 쪽 점이 오른쪽이면 법선을 뒤집음 (쪽 점이 없으면 왼쪽)
      (if (and ps (< (ed:AI:cross2 u (ed:AI:v- (ed:AI:wcs ps) a)) 0)) (setq nv (list (- (car nv)) (- (cadr nv)))))
      (list (ed:AI:3 a) (ed:AI:3 b) nv tt)))
)
;;; 그리기 → (객체 방식) / 안내 문자열
(defun ed:AI:draw (g w / r)
  (if (= (type g) 'STR)
    g
    (if (setq r (ed:AI:ins (car g) (cadr g) (caddr g) (cadddr g) w)) r "단열재를 만들지 못했습니다."))
)

;;; 미리보기 선 색 (화면 임시 표시)
(setq ed:AI:*pv* 1)
;;; ---------- 꺾인 길을 따라 그리기 (0.2.0, 결정 24·43) ----------
;;; 점 찍기 반복 → (점 목록(월드) 닫힘) / nil(점 1개뿐). p0 = 첫 점(UCS). 미리보기는 화면 임시 선
(defun ed:AI:points (p0 / pts run p cl)
  (setq pts (list p0) run T)
  (while run
    (initget (if (>= (length pts) 3) "C U" "U"))
    (setq p (getpoint (car pts) (strcat "\n같은 면의 다음 점 또는 [" (if (>= (length pts) 3) "닫기(C)/" "") "되돌리기(U)] <다 찍음>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "C") (setq cl T run nil))
      ((= p "U")
        (if (cdr pts) (setq pts (cdr pts)) (ed:c1:say "  → 첫 점입니다."))
        (redraw)
        (ed:AI:preview (reverse pts) nil))
      (T (grdraw (car pts) p ed:AI:*pv* 1) (setq pts (cons p pts)))))
  (redraw)
  (if (cdr pts) (list (mapcar 'ed:AI:wcs (reverse pts)) cl))
)
;;; 점 목록(UCS)을 화면 임시 선으로 (cl = 닫힘)
(defun ed:AI:preview (pts cl / a)
  (setq a (car pts))
  (while (cdr pts) (grdraw (car pts) (cadr pts) ed:AI:*pv* 1) (setq pts (cdr pts)))
  (if (and cl a) (grdraw (car pts) a ed:AI:*pv* 1))
)
;;; 고른 선·폴리선 → (점 목록(월드) 닫힘) / 'arc(호 구간 있음) / nil
(defun ed:AI:path (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed))) nil))
    ((= tp "LWPOLYLINE")
      (if (vl-some '(lambda (x) (and (= (car x) 42) (> (abs (cdr x)) 1e-9))) ed)
        'arc
        (list (mapcar '(lambda (x) (trans (list (cadr x) (caddr x) (cond ((cdr (assoc 38 ed))) (0.0))) e 0))
                      (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed))
              (= 1 (logand 1 (cdr (assoc 70 ed)))))))
    (T nil))
)
;;; 쪽 점 q(월드) 가 길의 어느 쪽인가 → 1.0 왼쪽 / -1.0 오른쪽 (가장 가까운 구간 기준, q 가 없으면 왼쪽)
(defun ed:AI:side (pts cl q / n m k a b u d tt best s)
  (setq s 1.0 n (length pts) m (if cl n (1- n)) k 0)
  (if q
    (while (< k m)
      (setq a (nth k pts) b (nth (rem (1+ k) n) pts) u (ed:AI:unit2 a b))
      (if u
        (progn
          (setq tt (max 0.0 (min (distance (list (car a) (cadr a)) (list (car b) (cadr b))) (ed:AI:dot2 u (ed:AI:v- q a))))
                d (distance (list (car q) (cadr q)) (list (+ (car a) (* tt (car u))) (+ (cadr a) (* tt (cadr u))))))
          (if (or (null best) (< d best))
            (setq best d s (if (< (ed:AI:cross2 u (ed:AI:v- q a)) 0) -1.0 1.0)))))
      (setq k (1+ k))))
  s
)
;;; 길(정리된 월드 점) · 쪽 s(1 왼쪽 / -1 오른쪽) · 두께 tt → 띠 목록 ((p q 법선) …) / 안내 문자열
;;;  구간 k 의 띠 = 면 위 p→q (구간 방향 u 로 t0~t1), 법선 = 단열 쪽
;;;  모서리마다: F = 면의 꺾인 점, O = 반대 면(두께만큼 띄운 길)의 꺾인 점, 둘을 띠 방향에 투영해서
;;;    가로에 가까운 띠(지나가는 띠) = 모서리 쪽으로 F·O 중 먼 곳까지 / 세로 띠(멈추는 띠) = 모서리에서 F·O 중 먼 곳부터
;;;    가로·세로가 같으면(45도) 들어오는 띠가 지나감
(defun ed:AI:bands (pts cl s tt / n m us op k a u la t0 t1 vi ot thr pf po out)
  (setq n (length pts) m (if cl n (1- n)) k 0)
  (while (< k m) (setq us (cons (ed:AI:unit2 (nth k pts) (nth (rem (1+ k) n) pts)) us) k (1+ k)))
  (setq us (reverse us) op (ed:AI:offp pts cl (* s tt)) k 0)
  (if (null op)
    "꺾인 곳이 너무 뾰족합니다."
    (progn
      (while (< k m)
        (setq a (nth k pts) u (nth k us)
              la (distance (list (car a) (cadr a)) (list (car (nth (rem (1+ k) n) pts)) (cadr (nth (rem (1+ k) n) pts))))
              t0 0.0 t1 la)
        ;; 시작 모서리 (열린 길의 첫 구간은 없음)
        (if (or cl (> k 0))
          (setq vi k ot (nth (rem (+ k m -1) m) us)
                thr (> (abs (car u)) (+ (abs (car ot)) 1e-9))
                pf (ed:AI:dot2 u (ed:AI:v- (nth vi pts) a)) po (ed:AI:dot2 u (ed:AI:v- (nth vi op) a))
                t0 (if thr (min pf po) (max pf po))))
        ;; 끝 모서리 (열린 길의 마지막 구간은 없음)
        (if (or cl (< k (1- m)))
          (setq vi (rem (1+ k) n) ot (nth (rem (1+ k) m) us)
                thr (>= (abs (car u)) (- (abs (car ot)) 1e-9))
                pf (ed:AI:dot2 u (ed:AI:v- (nth vi pts) a)) po (ed:AI:dot2 u (ed:AI:v- (nth vi op) a))
                t1 (if thr (max pf po) (min pf po))))
        (if (> (- t1 t0) 1e-6)
          (setq out (cons (list (ed:AI:mv (ed:AI:3 a) u t0) (ed:AI:mv (ed:AI:3 a) u t1) (list (* s (- (cadr u))) (* s (car u)))) out)))
        (setq k (1+ k)))
      (if out (reverse out) "그릴 구간이 없습니다 (구간이 두께보다 짧음).")))
)
;;; 길 + 쪽 점(UCS) + 두께 → 결과 목록 ((객체 방식) …) / 안내 문자열
(defun ed:AI:path-draw (pts cl ps tt w / bl r out)
  (setq pts (ed:AI:clean pts cl))
  (cond
    ((= (type pts) 'STR) pts)
    ((or (null tt) (<= tt 0)) "두께가 0 입니다. 두께(T)를 정하세요.")
    ((= (type (setq bl (ed:AI:bands pts cl (ed:AI:side pts cl (if ps (ed:AI:wcs ps))) tt))) 'STR) bl)
    (T
      (foreach b bl
        (if (setq r (ed:AI:ins (car b) (cadr b) (caddr b) tt w)) (setq out (cons r out))))
      (if out (reverse out) "단열재를 만들지 못했습니다.")))
)

;;; ---------- 대화창 (0.2.4, B형 · 0.2.5 단순하게) ----------
;;;  명령을 치면 대화창이 먼저 뜸: 단열재 모양(곡선/BATTING) · 두께 (기본 = 외벽 종류의 단열 두께 125, 직접 고침)
;;;    → [두 선 사이에 그리기] [점 찍어 그리기] [선 따라 그리기] [종료]
;;;  BATTING 크기는 두께와 LTSCALE 로 자동 계산 (ed:AI:batt-scale) — 0.2.5 부터 '축척 기준' 칸은 대화창에 두지 않음
;;;    (공통 설정 bs 0.05 는 그대로 쓰고, 고칠 일이 있으면 마감선 명령 AF 대화창에서)
;;;  창이 닫힌 뒤 고른 방식으로 그리고 명령창에서 이어 감 (설정(S) = 대화창 다시, 취소하면 설정 그대로)
;;;  스크립트 실행 중(CMDACTIVE 4 — 자동 시험)에는 대화창 없이 전처럼 명령창 (모양 M · 두께 T · BATTING 축척 B)
;;;  대화창 철칙(지침 4.2): 버튼에서는 값만 읽고, 그리기·설정 저장은 창이 닫힌 뒤
;;; 대화창 임시 파일 (*error* 가 지울 수 있게 전역)
(setq ed:AI:*tmp* nil)
(setq ed:AI:*dcl*
  '("ed_ai : dialog {"
    "  label = \"단열재 그리기 (ED_AI)\";"
    "  : boxed_column {"
    "    label = \"단열재\";"
    "    : radio_row {"
    "      key = \"sty\";"
    "      : radio_button { key = \"sc\"; label = \"곡선\"; }"
    "      : radio_button { key = \"sb\"; label = \"BATTING\"; }"
    "    }"
    "    : edit_box { key = \"tk\"; label = \"두께\"; edit_width = 8; fixed_width = true; }"
    "    : text { label = \"· 점 찍어 그리기 · 선 따라 그리기는 이 두께로 그립니다.\"; }"
    "    : text { label = \"· 두 선 사이에 그리기는 두 선 사이 거리가 두께가 됩니다.\"; }"
    "    : text { label = \"· BATTING 크기는 두께와 LTSCALE 에 맞춰 자동으로 정해집니다.\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : text { label = \"[종료]: 대화창에서 바꾼 내용을 저장하지 않습니다.\"; }"
    "  : row {"
    "    : button { key = \"two\"; label = \"두 선 사이에 그리기\"; }"
    "    : button { key = \"pts\"; label = \"점 찍어 그리기\"; }"
    "    : button { key = \"sel\"; label = \"선 따라 그리기\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
(defun ed:AI:g (al k) (cdr (assoc k al)))
;;; 대화창 없이 진행: 스크립트 실행 중 (ED_AF 와 같은 판단)
(defun ed:AI:no-dlg-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
;;; 칸 값 (모양 "sc"/"sb", 두께) → (cfg w 안내/nil). 두께는 0 보다 큰 숫자 — 잘못이면 전 값 그대로 두고 안내
(defun ed:AI:vals (cfg w sty tk / v msg)
  (setq w (ed:c1:cfg-set w "ins" (if (= sty "sb") "b" "c")))
  (if (and (setq v (ed:AI:n0 (vl-string-trim " " tk))) (> v 0))
    (setq cfg (ed:c1:cfg-set cfg "t" (ed:AI:str v)))
    (setq msg "두께는 0 보다 큰 숫자로 넣으세요 (예: 125)."))
  (list cfg w msg)
)
;;; 창 다시 그리기 (타일 값만). fill = T 이면 두께 칸도 설정 값으로 (설정 0 = 외벽 종류의 단열 두께를 숫자로 보임)
(defun ed:AI:render (S fill / cfg w)
  (setq cfg (ed:AI:g S "cfg") w (ed:AI:g S "w"))
  (set_tile "sty" (if (= (ed:c1:cfg-get w "ins") "b") "sb" "sc"))
  (if fill (set_tile "tk" (ed:AI:str (ed:AI:tk cfg w))))
  (set_tile "msg" (ed:AI:g S "msg"))
  S
)
;;; 버튼·칸 하나의 처리 → 새 S (도면은 고치지 않음 — 대화창 철칙)
(defun ed:AI:on1 (key S / r)
  (setq r (ed:AI:vals (ed:AI:g S "cfg") (ed:AI:g S "w") (get_tile "sty") (get_tile "tk"))
        S (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "cfg" (car r)) "w" (cadr r)) "msg" (cond ((caddr r)) (""))))
  (ed:AI:render S nil)
)
;;; 오류가 나도 창이 닫히지 않고 안내 칸에 보임 (지침 4.2)
(defun ed:AI:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:AI:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " — 이 문구를 관리자에게 알려 주세요."))
      (ed:c1:cfg-set S "msg" "오류"))
    r)
)
;;; 대화창 → (상태 cfg w)  상태 1 = 두 선 사이, 2 = 점 찍기, 3 = 선 따라, 0 = 취소
(defun ed:AI:dialog (cfg w / id st S)
  (setq st 0 S (list (cons "cfg" cfg) (cons "w" w) (cons "msg" "")))
  (setq ed:AI:*tmp* (ed:c1:dcl-write ed:AI:*dcl*))
  (if (null ed:AI:*tmp*)
    (ed:c1:say "[ED_AI] 대화창 파일을 만들 수 없습니다.")
    (progn
      (setq id (load_dialog ed:AI:*tmp*))
      (if (or (< id 0) (not (new_dialog "ed_ai" id)))
        (progn
          (if (>= id 0) (unload_dialog id))
          (ed:c1:say "[ED_AI] 대화창을 열 수 없습니다."))
        (progn
          (ed:AI:render S T)
          (foreach k '("sty" "tk")
            (action_tile k (strcat "(setq S (ed:AI:on \"" k "\" S))")))
          ;; 칸 값이 잘못이면 창을 닫지 않고 안내
          (foreach x '(("two" . 1) ("pts" . 2) ("sel" . 3))
            (action_tile (car x) (strcat "(setq S (ed:AI:on \"" (car x) "\" S)) (if (= (ed:AI:g S \"msg\") \"\") (done_dialog " (itoa (cdr x)) "))")))
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id)))))
  (setq ed:AI:*tmp* (ed:c1:dcl-delete ed:AI:*tmp*))
  (list st (ed:AI:g S "cfg") (ed:AI:g S "w"))
)
;;; 대화창 열기 → (상태 cfg w). 그리기 버튼이면 설정 저장, 취소면 원래 cfg w 그대로
(defun ed:AI:ask (cfg w / res)
  (setq res (ed:AI:dialog cfg w))
  (if (> (car res) 0)
    (progn (ed:c1:cfg-save "ED_AI" (cadr res)) (ed:AI:wsave (caddr res)) res)
    (list 0 cfg w))
)

;;; ---------- 그리기 반복 ----------
;;; 한 번 그리기: s1 = "P" 점 찍기 / "L" 선 따라 / (객체 점) 첫째 선 → 결과 (객체 방식)·그 목록 / 안내 문자열 / nil
(defun ed:AI:one (s1 cfg w / r pc ps e pa a b s2 go)
  (cond
    ((or (= s1 'empty) (= s1 "P"))
      (if (and (setq pc (getpoint "\n단열재 한쪽 면의 첫 점: "))
               (setq pc (ed:AI:points pc)))
        (progn
          (ed:AI:preview (mapcar '(lambda (q) (trans q 0 1)) (car pc)) (cadr pc))
          (setq ps (getpoint "\n단열이 놓일 쪽 점 <왼쪽>: "))
          (redraw)
          (setq r (ed:AI:path-draw (car pc) (cadr pc) ps (ed:AI:tk cfg w) w)))))
    ((= s1 "L")
      (if (setq e (car (entsel "\n단열재 한쪽 면이 되는 선·폴리선 선택: ")))
        (cond
          ((not (listp (setq pa (ed:AI:path e)))) (setq r "폴리선의 호 구간은 쓸 수 없습니다 (직선만)."))
          ((null pa) (setq r "선(LINE)이나 경량 폴리선을 선택하세요."))
          (T
            (redraw e 3)
            (setq ps (getpoint "\n단열이 놓일 쪽 점 <왼쪽>: "))
            (redraw e 4)
            (setq r (ed:AI:path-draw (car pa) (cadr pa) ps (ed:AI:tk cfg w) w))))))
    ((not (ed:AI:seg-p (setq a (ed:AI:seg s1)))) (ed:AI:why a))
    (T
      (setq ed:AI:*hl* (car s1))
      (redraw ed:AI:*hl* 3)
      (setq go T)
      (while go
        (setq s2 (ed:AI:pick "\n마주 보는 둘째 선 선택 <취소>: " nil))
        (cond
          ((null s2) (setq go nil))
          ((= s2 'empty) nil)
          ((not (ed:AI:seg-p (setq b (ed:AI:seg s2)))) (ed:AI:why b))
          (T (setq r (ed:AI:draw (ed:AI:between a b) w) go nil))))
      (redraw ed:AI:*hl* 4)
      (setq ed:AI:*hl* nil)))
  r
)
;;; 그리기 반복 → (단열재 수 곡선으로-바꾼-수)
;;;  mode 1 = 두 선 사이부터, 2 = 점 찍기부터, 3 = 선 따라부터. dlg = T 이면 설정(S) = 대화창 다시,
;;;  nil(스크립트) 이면 전처럼 모양(M)·두께(T)·BATTING 축척(B) 키워드
(defun ed:AI:loop (cfg w mode dlg / run s1 r n nb res)
  (setq n 0 nb 0 run T)
  (while run
    (setq s1 (cond ((= mode 2) "P") ((= mode 3) "L")
                   (T (ed:AI:pick (strcat "\n[ED_AI " (ed:AI:show cfg w) "] 첫째 선 선택 (빈 곳 클릭 = 점 찍기) 또는 "
                                          (if dlg "[점 찍기(P)/선 따라(L)/설정(S)]"
                                                  "[점 찍기(P)/폴리선 따라(L)/모양(M)/두께(T)/BATTING 축척(B)]")
                                          " <끝>: ")
                                  (if dlg "P L S" "P L M T B"))))
          mode nil r nil)
    (cond
      ((null s1) (setq run nil))
      ((= s1 "S")
        (setq res (ed:AI:ask cfg w) cfg (cadr res) w (caddr res))
        (if (> (car res) 0) (setq mode (car res))))
      ((member s1 '("M" "T" "B")) (setq r (ed:AI:set cfg w s1) cfg (car r) w (cdr r) r nil))
      (T (setq r (ed:AI:one s1 cfg w))))
    (cond
      ((null r) nil)
      ((= (type r) 'STR) (ed:c1:say (strcat "  → " r)))
      (T
        ;; 결과: (객체 방식) 하나 또는 그 목록 (점 찍기·선 따라)
        (foreach x (if (listp (car r)) r (list r))
          (setq n (1+ n))
          (if (= (cadr x) "c!") (setq nb (1+ nb)))))))
  (list n nb)
)

;;; ---------- 명령 ----------
(defun c:ED_AI (/ *error* st cfg w res r dlg)
  (defun *error* (msg)
    (if ed:AI:*hl* (vl-catch-all-apply 'redraw (list ed:AI:*hl* 4)))
    (setq ed:AI:*hl* nil)
    (vl-catch-all-apply 'redraw nil)
    (setq ed:AI:*tmp* (ed:c1:dcl-delete ed:AI:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_AI] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_AI" ed:AI:*defaults*) w (ed:AI:wcfg) dlg (not (ed:AI:no-dlg-p)))
  (setq res (if dlg (ed:AI:ask cfg w) (list 1 cfg w)))
  (if (= (car res) 0)
    (ed:c1:say "[ED_AI] 종료 — 설정을 바꾸지 않았습니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq r (ed:AI:loop (cadr res) (caddr res) (car res) dlg))
      (if (> (cadr r) 0) (ed:c1:say (strcat "  → BATTING 선종류를 불러오지 못해 곡선으로 그린 것 " (itoa (cadr r)) "개")))
      (ed:c1:say (strcat "[ED_AI] 단열재 " (itoa (car r)) "개 (레이어 INS)"))
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 단열재 그리기 로드 완료 — 명령: ED_AI")
(princ)
