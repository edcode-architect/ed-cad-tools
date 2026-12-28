;;;@ID        ED_ASE
;;;@이름      계단 입·단면
;;;@분류      Architecture
;;;@명령      ED_ASE
;;;@유형      B
;;;@버전      0.2.11
;;;@기준버전  0.2.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.11 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.9 선종류 - 숨은선 HID·중심선 CEN 은 사무소 선종류 파일에만 있어 다른 PC 에서는 HIDDEN·CENTER 로 그려져 모양이 달랐음 → 도면·선종류 파일에 없으면 사무소 정의(HID 1.5,-0.8 · CEN 60,-1,0,-1)로 직접 만들고, 도면에 HIDDEN·CENTER 만 있어도 HID·CEN 을 먼저 씀 (관리자 결정 2026-12-10) / 0.2.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.5 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) · 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 줄바꿈만 바꿈 - LF → CRLF (동작 같음, 검증 1단계 11-13) / 0.2.1 두 점을 계단 구조 기준으로(아래층 구조 바닥·첫 구조 챌판 / 위층 구조 바닥·마지막 구조 챌판) · 난간 중심선(CEN) 켬/끔 설정 · 난간을 위층 바닥 첫 단(마지막 챌판 위)까지 — 기둥 하나 더, 핸드레일 위 끝은 그 단 끝까지 수평 (관리자 2026-11-12) / 0.2.0 단면을 다시 만듦 - 대화창(마감 TYPE1 마감선·TYPE2 석재, 난간 없음·TYPE1 점선·TYPE2 핸드레일) → 두 점 선택(단높이·단너비 자동) → 확인 대화창(단수) → 그리기. 구조 COL·마감 FIN·HID·ELE·CEN. 계단 엔진 ST·ED_STAIR.txt 를 더 쓰지 않음, 설정 ED_ASE.txt (견본 STR.dxf, 관리자 2026-11-12) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 계단 단면(구조 단·슬래브 아랫선·천장 마감·마감·난간)을 그립니다. 한 번 실행에 계단 하나.
;;; 사용법 : ED_ASE → 대화창 1 (종류·두께) [확인] → 첫 점(아래층 구조 바닥 윗면, 첫 구조 챌판)
;;;          → 둘째 점(위층 구조 바닥 윗면, 마지막 구조 챌판 — 사각형으로 보임) → 대화창 2 (계산 확인, 단수 고침) [그리기]
;;;          두 점은 어느 쪽을 먼저 찍어도 됨(낮은 점 = 아래층). 올라가는 방향 = 높은 점 쪽
;;; 계산   : 단수 = 층고 ÷ 최대 단높이 올림(대화창 2 에서 고칠 수 있음), 단높이 = 층고 ÷ 단수, 단너비 = 수평 길이 ÷ (단수 − 1)
;;; 마감   : TYPE1 마감선 = 구조 단에서 마감 두께만큼 띄운 선(디딤판·챌판 같음)
;;;          TYPE2 석재 = 붙임층 + 석재(디딤판·챌판 사각형), 디딤판 석재 코 내밀기 10, 챌판 석재는 위·아래 디딤판 석재 사이
;;; 난간   : TYPE1 = 점선(HID)으로 위치만 — 첫·마지막 디딤판 가운데 세로선 + 경사선
;;;          TYPE2 = 핸드레일 40(윗선·아랫선 ELE, 중심선 CEN — 끌 수 있음) + 기둥 20 디딤판마다 가운데(위층 바닥 첫 단 포함),
;;;          아래 끝은 첫 챌판 면까지, 위 끝은 위층 바닥 첫 단 끝까지 수평
;;;          난간 높이 = 디딤판 가운데 마감 윗면 ~ 점선·핸드레일 중심
;;; 기억   : 대화창 1 값 (ED_ASE.txt)
;;; 레이어 : 구조 COL, 마감·석재·천장 마감 FIN, 점선 난간 HID, 난간 ELE, 중심선 CEN. 없으면 사무소 표준 레이어 색으로 만듦
;;;          (COL 2·FIN 4·HID 4·ELE 4·CEN 1), 있으면 그대로. 객체는 ByLayer
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 법규 판정·경고는 하지 않음. 스크립트 실행 중에는 대화창 없이 기억된 값·자동 단수
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·ASE·ASP 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ASE: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ASE — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:ASE:*scl-def* '(("scl" . "100")))

(defun ed:ASE:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:ASE:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:ASE:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:ASE:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:ASE:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:ASE:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:ASE:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:ASE:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:ASE:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:ASE:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:ASE:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:ASE:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:ASE:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:ASE:scl () (ed:ASE:num (ed:c1:cfg-load "ED_QE" ed:ASE:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:ASE:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:ASE:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:ASE:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:ASE:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:ASE:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:ASE:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:ASE:3 p)) (cons 11 (ed:ASE:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:ASE:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- [계단 단면 ASE] 기본 설정 ----------
;;; 두 점 = 계단 구조 기준 (아래층 구조 바닥 윗면·첫 구조 챌판 / 위층 구조 바닥 윗면·마지막 구조 챌판)
;;; 지역 좌표: x = 올라가는 방향(수평), y = 위. 원점 = 마감면 기준 첫 챌판 아래 = 첫 점에서 (−F, +F)
;;;   마감면 단: 챌판 i 는 x = i·T (y i·R ~ (i+1)·R), 디딤판 i 는 y = (i+1)·R (x i·T ~ (i+1)·T), i = 0 … n-1
;;;   위층 바닥 마감면 y = H 를 마지막 챌판에서 단너비 하나만큼 그림 (= 위층 바닥 첫 단, 난간은 이 단까지)
;;;   구조 단(COL) = 마감면 단을 마감 전체 두께 F 만큼 안쪽(x +F, y −F)으로. F = 마감 두께(TYPE1) 또는 석재 + 붙임층(TYPE2)
;;;   슬래브 아랫선(COL) = 구조 단 안쪽 모서리를 잇는 선에서 슬래브 두께(직각)만큼 아래 — 아래층 구조 바닥 ~ 위층 슬래브 아랫면
;;;   천장 마감(FIN) = 슬래브 아랫선에서 천장 마감 두께(직각)만큼 아래
;;;   난간 높이 = 디딤판 가운데의 마감 윗면 ~ 점선(TYPE1)·핸드레일 중심(TYPE2)
;;; 설정 (ED_ASE.txt): fin 마감 종류 1·2 / ft 마감 두께 / st 석재 두께 / mt 붙임층 두께 / slab 슬래브 두께 /
;;;   ct 천장 마감 두께(0 = 안 그림) / rail 난간 종류 0 없음·1 점선·2 핸드레일 / rh 난간 높이 / cen 난간 중심선 1 켬·0 끔 /
;;;   rmax 자동 단수 최대 단높이
(setq ed:ASE:*def*
  '(("fin" . "1") ("ft" . "30") ("st" . "30") ("mt" . "25") ("slab" . "150") ("ct" . "25")
    ("rail" . "1") ("rh" . "900") ("cen" . "1") ("rmax" . "180")))
(setq ed:ASE:*kinds* '(("fin" "1" "2") ("rail" "1" "0" "2") ("cen" "1" "0")))
(setq ed:ASE:*num1* '("ft" "st" "mt" "rh" "slab" "ct" "rmax"))
(setq ed:ASE:*nose* 10.0)     ; 석재 디딤판 코 내밀기
(setq ed:ASE:*hr* 40.0)       ; 핸드레일 두께 (경사에 직각)
(setq ed:ASE:*post* 20.0)     ; 난간 기둥 폭
(setq ed:ASE:*knee* 50.0)     ; 핸드레일 양 끝 수평 부분 길이 (단너비의 1/4 을 넘지 않음)
;;; 레이어 (이름 색 선종류 후보) — 없으면 사무소 표준 레이어 색·선종류로 만듦, 있으면 그대로. 객체는 ByLayer
(setq ed:ASE:*lays* '(("COL" 2 nil) ("FIN" 4 nil) ("HID" 4 ("HID" "HIDDEN")) ("ELE" 4 nil) ("CEN" 1 ("CEN" "CENTER"))))
(setq ed:ASE:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)

;;; ---------- 숫자 ----------
(defun ed:ASE:g (c k) (cdr (assoc k c)))
(defun ed:ASE:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:ASE:pos (v) (and v (> v 0)))
(defun ed:ASE:nng (v) (and v (>= v 0)))
(defun ed:ASE:ceil (x / i)
  (setq i (fix x))
  (if (> (- x i) 1e-9) (1+ i) i)
)
;;; 소수 한 자리까지, 끝 0 없이 (150 / 173.7)
(defun ed:ASE:f1 (x) (ed:ASE:str (/ (fix (+ (* x 10.0) 0.5)) 10.0)))

;;; ---------- 설정 검사·계산 ----------
;;; 설정 값 검사 → nil(맞음) / 안내 문자열
(defun ed:ASE:chk (cfg / f2)
  (setq f2 (= (ed:c1:cfg-get cfg "fin") "2"))
  (cond
    ((and (not f2) (not (ed:ASE:pos (ed:ASE:val cfg "ft")))) "마감 두께는 0보다 큰 숫자")
    ((and f2 (not (ed:ASE:pos (ed:ASE:val cfg "st")))) "석재 두께는 0보다 큰 숫자")
    ((and f2 (not (ed:ASE:nng (ed:ASE:val cfg "mt")))) "붙임층 두께는 0 이상")
    ((and (/= (ed:c1:cfg-get cfg "rail") "0") (not (ed:ASE:pos (ed:ASE:val cfg "rh")))) "난간 높이는 0보다 큰 숫자")
    ((not (ed:ASE:pos (ed:ASE:val cfg "slab"))) "슬래브 두께는 0보다 큰 숫자")
    ((not (ed:ASE:nng (ed:ASE:val cfg "ct"))) "천장 마감 두께는 0 이상 (0 = 안 그림)")
    ((not (ed:ASE:pos (ed:ASE:val cfg "rmax"))) "최대 단높이는 0보다 큰 숫자"))
)
;;; 자동 단수 = 층고 ÷ 최대 단높이 올림 (2 이상)
(defun ed:ASE:auto-n (cfg hh / r)
  (setq r (ed:ASE:val cfg "rmax"))
  (if (ed:ASE:pos r) (max 2 (ed:ASE:ceil (- (/ hh r) 1e-9))) 2)
)
;;; 높이 hh·수평 길이 ll·단수 nn(0 = 자동) → 연관 목록 / 안내 문자열
(defun ed:ASE:calc (cfg hh ll nn / e n f2 ff rr tw)
  (setq e (ed:ASE:chk cfg))
  (cond
    (e e)
    ((not (ed:ASE:pos hh)) "두 점의 높이 차이가 없습니다")
    ((not (ed:ASE:pos ll)) "두 점의 수평 거리가 없습니다")
    ((not (and nn (>= nn 0))) "단수는 0(자동) 또는 2 이상")
    (T
     (setq n (if (< nn 0.5) (ed:ASE:auto-n cfg hh) (fix (+ nn 0.5))))
     (if (< n 2)
       "단수는 2 이상"
       (progn
         (setq f2 (= (ed:c1:cfg-get cfg "fin") "2")
               ff (if f2 (+ (ed:ASE:val cfg "st") (ed:ASE:val cfg "mt")) (ed:ASE:val cfg "ft"))
               rr (/ hh n) tw (/ ll (1- n)))
         (cond
           ((>= ff rr) (strcat "마감 두께 " (ed:ASE:f1 ff) " 가 단높이 " (ed:ASE:f1 rr) " 보다 큽니다"))
           ((>= ff tw) (strcat "마감 두께 " (ed:ASE:f1 ff) " 가 단너비 " (ed:ASE:f1 tw) " 보다 큽니다"))
           (T (list (cons "H" hh) (cons "L" ll) (cons "n" n) (cons "R" rr) (cons "T" tw) (cons "F" ff) (cons "f2" f2)
                    (cons "s" (ed:ASE:val cfg "st")) (cons "slab" (ed:ASE:val cfg "slab")) (cons "ct" (ed:ASE:val cfg "ct"))
                    (cons "rail" (ed:c1:cfg-get cfg "rail")) (cons "rh" (ed:ASE:val cfg "rh"))
                    (cons "cen" (= (ed:c1:cfg-get cfg "cen") "1")))))))))
)
;;; 계산 결과 한 줄
(defun ed:ASE:info (c / n rr tw)
  (if (= (type c) 'STR)
    (strcat "확인 필요: " c)
    (progn
      (setq n (ed:ASE:g c "n") rr (ed:ASE:g c "R") tw (ed:ASE:g c "T"))
      (strcat "단 " (itoa n) " · 단높이 " (ed:ASE:f1 rr) " · 단너비 " (ed:ASE:f1 tw)
              " · 디딤판 " (itoa (1- n)) "개 · 2R+T " (ed:ASE:f1 (+ rr rr tw)))))
)
;;; 그릴 내용 세 줄
(defun ed:ASE:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:ASE:desc (cfg / rl)
  (setq rl (ed:c1:cfg-get cfg "rail"))
  (list (if (= (ed:c1:cfg-get cfg "fin") "2")
          (strcat "마감 TYPE2 석재 " (ed:ASE:cs cfg "st") " + 붙임층 " (ed:ASE:cs cfg "mt") " (코 내밀기 " (ed:ASE:f1 ed:ASE:*nose*) ") — FIN")
          (strcat "마감 TYPE1 마감선 " (ed:ASE:cs cfg "ft") " — FIN"))
        (strcat "구조 단·슬래브 " (ed:ASE:cs cfg "slab") " — COL · 천장 마감 "
                (if (equal (ed:ASE:val cfg "ct") 0.0 1e-9) "없음" (strcat (ed:ASE:cs cfg "ct") " — FIN")))
        (cond ((= rl "0") "난간 없음")
              ((= rl "2") (strcat "난간 TYPE2 핸드레일 " (ed:ASE:f1 ed:ASE:*hr*) " · 기둥 " (ed:ASE:f1 ed:ASE:*post*)
                                  " · 높이 " (ed:ASE:cs cfg "rh") (if (= (ed:c1:cfg-get cfg "cen") "1") " · 중심선 — ELE·CEN" " · 중심선 없음 — ELE")))
              (T (strcat "난간 TYPE1 점선 · 높이 " (ed:ASE:cs cfg "rh") " — HID"))))
)

;;; ---------- 대화창 ----------
(defun ed:ASE:eb (key lab) (strcat "      : edit_box { key = \"" key "\"; label = \"" lab "\"; edit_width = 8; }"))
(defun ed:ASE:rb (key lab) (strcat "        : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
(defun ed:ASE:tx (key) (strcat "    : text { key = \"" key "\"; width = 62; }"))
;;; 1. 종류와 두께
(defun ed:ASE:dcl1 ()
  (list "ed_ase1 : dialog {"
        "  label = \"계단 단면 (ED_ASE) - 1. 종류와 두께\";"
        "  : row {"
        "    : boxed_column {"
        "      label = \"마감 종류\";"
        "      : radio_column {"
        "        key = \"fin\";"
        (ed:ASE:rb "f1" "TYPE1 마감선")
        (ed:ASE:rb "f2" "TYPE2 석재")
        "      }"
        (ed:ASE:eb "ft" "마감 두께 (TYPE1)")
        (ed:ASE:eb "st" "석재 두께 (TYPE2)")
        (ed:ASE:eb "mt" "붙임층 두께 (TYPE2)")
        "    }"
        "    : boxed_column {"
        "      label = \"난간 종류\";"
        "      : radio_column {"
        "        key = \"rail\";"
        (ed:ASE:rb "r0" "없음")
        (ed:ASE:rb "r1" "TYPE1 점선 (위치만)")
        (ed:ASE:rb "r2" "TYPE2 핸드레일 40 · 기둥 20")
        "      }"
        (ed:ASE:eb "rh" "난간 높이 (디딤판 마감면에서)")
        "      : toggle { key = \"cen\"; label = \"중심선 (핸드레일·기둥, TYPE2)\"; }"
        "    }"
        "  }"
        "  : boxed_column {"
        "    label = \"구조·천장 (mm)\";"
        (ed:ASE:eb "slab" "슬래브 두께")
        (ed:ASE:eb "ct" "천장 마감 두께 (0 = 안 그림)")
        (ed:ASE:eb "rmax" "단수 자동 계산 최대 단높이")
        "  }"
        (ed:ASE:tx "msg")
        "  : text { label = \"[확인] 뒤 계단 구조의 두 점을 선택합니다: 아래층 구조 바닥·첫 챌판 → 위층 구조 바닥·마지막 챌판\"; }"
        "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
        "}")
)
(defun ed:ASE:d1-read (cfg)
  (foreach k ed:ASE:*num1* (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "fin" (if (= (get_tile "fin") "f2") "2" "1")))
  (setq cfg (ed:c1:cfg-set cfg "rail" (cond ((= (get_tile "rail") "r0") "0") ((= (get_tile "rail") "r2") "2") (T "1"))))
  (ed:c1:cfg-set cfg "cen" (if (= (get_tile "cen") "1") "1" "0"))
)
;;; 쓰지 않는 칸은 흐리게, 잘못된 값 안내 → nil(맞음) / 안내 문자열
(defun ed:ASE:d1-show (cfg / e f2)
  (setq e (ed:ASE:chk cfg) f2 (= (ed:c1:cfg-get cfg "fin") "2"))
  (mode_tile "ft" (if f2 1 0))
  (mode_tile "st" (if f2 0 1))
  (mode_tile "mt" (if f2 0 1))
  (mode_tile "rh" (if (= (ed:c1:cfg-get cfg "rail") "0") 1 0))
  (mode_tile "cen" (if (= (ed:c1:cfg-get cfg "rail") "2") 0 1))
  (set_tile "msg" (if e (strcat "확인 필요: " e) ""))
  e
)
;;; 대화창 1 → 새 설정 / nil(취소)
(defun ed:ASE:dlg1 (cfg / id st)
  (setq st 0 id -1 ed:ASE:*tmp* (ed:c1:dcl-write (ed:ASE:dcl1)))
  (cond
    ((null ed:ASE:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:ASE:*tmp*)) 0) (not (new_dialog "ed_ase1" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (foreach k ed:ASE:*num1* (set_tile k (ed:c1:cfg-get cfg k)))
     (set_tile "fin" (if (= (ed:c1:cfg-get cfg "fin") "2") "f2" "f1"))
     (set_tile "rail" (strcat "r" (ed:c1:cfg-get cfg "rail")))
     (set_tile "cen" (if (= (ed:c1:cfg-get cfg "cen") "1") "1" "0"))
     (foreach k (append ed:ASE:*num1* '("fin" "f1" "f2" "rail" "r0" "r1" "r2" "cen"))
       (action_tile k "(setq cfg (ed:ASE:d1-read cfg)) (ed:ASE:d1-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:ASE:d1-read cfg)) (if (null (ed:ASE:d1-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:ASE:d1-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:ASE:*tmp* (ed:c1:dcl-delete ed:ASE:*tmp*))
  (if (= st 1) cfg)
)
;;; 2. 확인 (단수만 고칠 수 있음)
(defun ed:ASE:dcl2 ()
  (list "ed_ase2 : dialog {"
        "  label = \"계단 단면 (ED_ASE) - 2. 확인\";"
        "  : boxed_column {"
        "    label = \"선택한 두 점\";"
        (ed:ASE:tx "m1")
        "  }"
        "  : boxed_column {"
        "    label = \"계산 (단수를 고치면 다시 계산)\";"
        (ed:ASE:eb "n" "단수 (챌판 수)")
        (ed:ASE:tx "i1")
        (ed:ASE:tx "i2")
        "  }"
        "  : boxed_column {"
        "    label = \"그릴 내용\";"
        (ed:ASE:tx "d1")
        (ed:ASE:tx "d2")
        (ed:ASE:tx "d3")
        "  }"
        "  : row {"
        "    : button { key = \"accept\"; label = \"그리기\"; is_default = true; width = 12; fixed_width = true; }"
        "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 12; fixed_width = true; }"
        "  }"
        "}")
)
(defun ed:ASE:d2-show (cfg hh ll / c nv)
  (setq nv (distof (vl-string-trim " " (get_tile "n")) 2)
        c (ed:ASE:calc cfg hh ll (if nv nv -1.0)))
  (set_tile "i1" (ed:ASE:info c))
  (set_tile "i2" (strcat "자동 단수 " (itoa (ed:ASE:auto-n cfg hh)) " (최대 단높이 " (vl-string-trim " " (ed:c1:cfg-get cfg "rmax"))
                         " 기준) · 단너비 = 수평 길이 ÷ (단수 − 1)"))
  c
)
;;; 대화창 2 → 단수 / nil(취소)
(defun ed:ASE:dlg2 (cfg hh ll sgn / id st c n ds)
  (setq st 0 id -1 ed:ASE:*tmp* (ed:c1:dcl-write (ed:ASE:dcl2)))
  (cond
    ((null ed:ASE:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:ASE:*tmp*)) 0) (not (new_dialog "ed_ase2" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (setq ds (ed:ASE:desc cfg))
     (set_tile "m1" (strcat "층고 " (ed:ASE:f1 hh) " · 수평 길이 " (ed:ASE:f1 ll) " · 올라가는 방향 " (if (< sgn 0) "왼쪽" "오른쪽")))
     (set_tile "n" (itoa (ed:ASE:auto-n cfg hh)))
     (set_tile "d1" (car ds))
     (set_tile "d2" (cadr ds))
     (set_tile "d3" (caddr ds))
     (action_tile "n" "(ed:ASE:d2-show cfg hh ll)")
     (action_tile "accept" "(setq c (ed:ASE:d2-show cfg hh ll)) (if (listp c) (progn (setq n (ed:ASE:g c \"n\")) (done_dialog 1)))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:ASE:d2-show cfg hh ll)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:ASE:*tmp* (ed:c1:dcl-delete ed:ASE:*tmp*))
  (if (= st 1) n)
)

;;; ---------- 그리기 도우미 ----------
;;; 선종류: names 앞 이름부터 — 도면에 있으면 그대로, 없으면 acadltiso.lin 등에서 불러옴, 그래도 없으면 *ltdefs* 정의(HID·CEN)로 만듦.
;;;  안 되면 다음 이름 (HID → HIDDEN, CEN → CENTER) → 이름 / nil
(defun ed:ASE:ltype (names / r f d)
  (foreach nm names
    (if (and (null r) (tblsearch "LTYPE" nm)) (setq r nm))
    (foreach fl (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin")))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if (and (null r) (setq f (findfile fl)))
        (progn
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:ASE:doc)) nm f))
          (if (tblsearch "LTYPE" nm) (setq r nm)))))
    (if (and (null r) (setq d (assoc nm ed:ASE:*ltdefs*)))
      (progn
        (ed:ASE:ltype-make d)
        (if (tblsearch "LTYPE" nm) (setq r nm)))))
  r
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:ASE:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; 레이어 (없으면 정한 색·선종류로 만듦, 있으면 그대로)
(defun ed:ASE:lay (nm / d ly lt)
  (setq d (assoc nm ed:ASE:*lays*))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:ASE:doc)) nm)))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Color (list ly (if d (cadr d) 7)))
          (if (and (caddr d) (setq lt (ed:ASE:ltype (caddr d))))
            (vl-catch-all-apply 'vla-put-Linetype (list ly lt)))))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 이번 설정이 쓰는 레이어 중 잠긴 것 → 이름 목록
(defun ed:ASE:locked-lays (cfg / rl out r)
  (setq rl (ed:c1:cfg-get cfg "rail"))
  (foreach nm (append '("COL" "FIN") (cond ((= rl "1") '("HID")) ((= rl "2") (if (= (ed:c1:cfg-get cfg "cen") "1") '("ELE" "CEN") '("ELE")))))
    (setq r (tblsearch "LAYER" nm))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r))))) (setq out (cons nm out))))
  (reverse out)
)
;;; UCS 가 평면(XY)과 나란한가 — 아니면 그리지 않음
(defun ed:ASE:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:ASE:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
;;; 지역 좌표 (x, y) → 도면 좌표. fr = (원점 x방향 y방향), 방향은 단위 벡터(WCS)
(defun ed:ASE:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
;;; 지역 좌표 선 (길이 0 이면 만들지 않고 nil)
(defun ed:ASE:ln (fr x1 y1 x2 y2 lay)
  (if (> (distance (list x1 y1) (list x2 y2)) 1e-6)
    (ed:ASE:line (ed:ASE:lp fr x1 y1) (ed:ASE:lp fr x2 y2) lay))
)
;;; 지역 좌표 폴리선 (cl = 닫힘)
(defun ed:ASE:pl (fr xys cl lay)
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                          (cons 90 (length xys)) (cons 70 (if cl 1 0)) (cons 38 (float (caddr (car fr)))))
                    (mapcar '(lambda (q / p) (setq p (ed:ASE:lp fr (car q) (cadr q))) (list 10 (car p) (cadr p))) xys)))
)
;;; 지역 좌표 사각형 (닫힌 폴리선)
(defun ed:ASE:box (fr x1 y1 x2 y2 lay)
  (ed:ASE:pl fr (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2)) T lay)
)
;;; 난간 중심 높이: 디딤판 i 가운데 (i·T + T/2) 에서 (i+1)·R + 난간 높이, 계단 기울기
(defun ed:ASE:yc (x rr tw rh) (+ (* (/ rr tw) (- x (* 0.5 tw))) rr rh))

;;; ---------- 단면 그리기 ----------
;;; fr = 지역 좌표 틀, c = 계산 결과 → 만든 객체 목록
(defun ed:ASE:draw (fr c / hh n rr tw ff f2 s slab ct rl rh ln k x1 y1 x2 y2 nx ny i pts out
                         lc lf lh le lce nose hw vh kn xa xb xe ya yb xk yk xp cn)
  (setq hh (ed:ASE:g c "H") n (ed:ASE:g c "n") rr (ed:ASE:g c "R") tw (ed:ASE:g c "T") ff (ed:ASE:g c "F")
        f2 (ed:ASE:g c "f2") s (ed:ASE:g c "s") slab (ed:ASE:g c "slab") ct (ed:ASE:g c "ct")
        rl (ed:ASE:g c "rail") rh (ed:ASE:g c "rh") cn (ed:ASE:g c "cen") nose ed:ASE:*nose*
        ln (sqrt (+ (* tw tw) (* rr rr))) k (/ (* slab ln) tw)
        lc (ed:ASE:lay "COL") lf (ed:ASE:lay "FIN")
        ;; 두 점은 구조 기준 → 마감면 기준 원점 = 첫 점에서 (−F, +F)
        fr (list (ed:ASE:lp fr (- ff) ff) (cadr fr) (caddr fr)))
  ;; 1. 구조 단 (COL): 마감면 단을 F 만큼 안쪽으로 + 위층 바닥 단너비 하나
  (setq i 0 pts nil)
  (repeat n
    (setq pts (append pts (list (list (+ (* i tw) ff) (- (* i rr) ff)) (list (+ (* i tw) ff) (- (* (1+ i) rr) ff)))) i (1+ i)))
  (setq out (list (ed:ASE:pl fr (append pts (list (list (+ (* n tw) ff) (- hh ff)))) nil lc)))
  ;; 2. 슬래브 아랫선 (COL): 아래층 구조 바닥 높이 ~ 위층 슬래브 아랫면
  (setq x1 (+ ff (/ (* k tw) rr)) y1 (- ff)
        x2 (+ ff (/ (* (+ (- hh slab) k) tw) rr)) y2 (- hh ff slab))
  (setq out (cons (ed:ASE:ln fr x1 y1 x2 y2 lc) out))
  ;; 3. 천장 마감 (FIN): 슬래브 아랫선에서 직각으로 아래
  (if (> ct 1e-9)
    (setq nx (/ (* ct rr) ln) ny (- (/ (* ct tw) ln))
          out (cons (ed:ASE:ln fr (+ x1 nx) (+ y1 ny) (+ x2 nx) (+ y2 ny) lf) out)))
  ;; 4. 마감 (FIN)
  (if f2
    (progn
      ;; 디딤판 석재: 코 내밀기 ~ 위 챌판 석재 밑까지
      (setq i 0)
      (repeat (1- n)
        (setq out (cons (ed:ASE:box fr (- (* i tw) nose) (- (* (1+ i) rr) s) (+ (* (1+ i) tw) s) (* (1+ i) rr) lf) out) i (1+ i)))
      ;; 챌판 석재: 아래 디딤판 석재(첫 단은 아래층 바닥 마감면) 위 ~ 위 디딤판 석재 밑
      (setq i 0)
      (repeat n
        (setq out (cons (ed:ASE:box fr (* i tw) (* i rr) (+ (* i tw) s) (- (* (1+ i) rr) s) lf) out) i (1+ i)))
      ;; 위층 바닥 석재 (위층 쪽 끝은 열어 둠)
      (setq xa (- (* (1- n) tw) nose) xe (* n tw))
      (setq out (cons (ed:ASE:pl fr (list (list xe hh) (list xa hh) (list xa (- hh s)) (list xe (- hh s))) nil lf) out)))
    (progn
      ;; 마감선: 마감면 단 + 위층 바닥 단너비 하나
      (setq i 0 pts nil)
      (repeat n
        (setq pts (append pts (list (list (* i tw) (* i rr)) (list (* i tw) (* (1+ i) rr)))) i (1+ i)))
      (setq out (cons (ed:ASE:pl fr (append pts (list (list (* n tw) hh))) nil lf) out))))
  ;; 5. 난간
  (cond
    ;; TYPE1 점선 (HID): 첫 디딤판·위층 바닥 첫 단 가운데 세로선 + 두 세로선 위를 잇는 경사선
    ((= rl "1")
     (setq lh (ed:ASE:lay "HID") xa (* 0.5 tw) xb (+ (* (1- n) tw) (* 0.5 tw)))
     (setq out (append (list (ed:ASE:ln fr xa rr xa (+ rr rh) lh)
                             (ed:ASE:ln fr xb hh xb (+ hh rh) lh)
                             (ed:ASE:ln fr xa (+ rr rh) xb (+ hh rh) lh))
                       out)))
    ;; TYPE2 핸드레일 (ELE 윗선·아랫선·끝막음, CEN 중심선 — 끌 수 있음) + 디딤판마다 기둥 (위층 바닥 첫 단 포함)
    ((= rl "2")
     (setq le (ed:ASE:lay "ELE") lce (if cn (ed:ASE:lay "CEN"))
           hw (* 0.5 ed:ASE:*hr*) vh (/ (* hw ln) tw)
           kn (min ed:ASE:*knee* (* 0.25 tw))
           xa kn xe (* n tw) xb (- xe kn)
           ya (ed:ASE:yc xa rr tw rh) yb (ed:ASE:yc xb rr tw rh))
     ;; 중심선: 첫 챌판 마감면에서 수평 → 경사 → 위층 바닥 첫 단 끝까지 수평
     (if cn (setq out (cons (ed:ASE:pl fr (list (list 0.0 ya) (list xa ya) (list xb yb) (list xe yb)) nil lce) out)))
     ;; 윗선·아랫선: 중심선에서 두께의 반, 꺾인 곳은 수평선과 경사선이 만나는 점
     (foreach sg '(1.0 -1.0)
       (setq xp (/ (* sg hw (- tw ln)) rr))
       (setq out (cons (ed:ASE:pl fr (list (list 0.0 (+ ya (* sg hw))) (list (+ xa xp) (+ ya (* sg hw)))
                                           (list (+ xb xp) (+ yb (* sg hw))) (list xe (+ yb (* sg hw))))
                                  nil le) out)))
     ;; 양 끝 막음
     (setq out (append (list (ed:ASE:ln fr 0.0 (- ya hw) 0.0 (+ ya hw) le) (ed:ASE:ln fr xe (- yb hw) xe (+ yb hw) le)) out))
     ;; 기둥: 옆선(ELE)은 디딤판 마감면 ~ 핸드레일 아랫선, 중심선(CEN)은 ~ 핸드레일 중심. 디딤판 n−1 개 + 위층 바닥 첫 단
     (setq i 0)
     (repeat n
       (setq xk (+ (* i tw) (* 0.5 tw)) yk (* (1+ i) rr))
       (foreach sg '(-1.0 1.0)
         (setq xp (+ xk (* sg 0.5 ed:ASE:*post*)))
         (setq out (cons (ed:ASE:ln fr xp yk xp (- (ed:ASE:yc xp rr tw rh) vh) le) out)))
       (if cn (setq out (cons (ed:ASE:ln fr xk yk xk (ed:ASE:yc xk rr tw rh) lce) out)))
       (setq i (1+ i)))))
  (vl-remove nil out)
)

;;; ---------- ED_ASE 명령 ----------
;;; 두 점(UCS) → (틀 높이 수평길이 방향). 낮은 점 = 첫 점(아래층), 올라가는 방향 = 높은 점 쪽
(defun ed:ASE:frame (p1 p2 / a b sgn)
  (if (< (cadr p2) (cadr p1)) (setq a p2 b p1) (setq a p1 b p2))
  (setq sgn (if (< (car b) (car a)) -1.0 1.0))
  (list (list (trans a 1 0) (trans (list sgn 0.0 0.0) 1 0 T) (trans '(0.0 1.0 0.0) 1 0 T))
        (- (cadr b) (cadr a)) (abs (- (car b) (car a))) sgn)
)
;;; 두 점(UCS)·단수(0 = 자동)로 그림 → 만든 객체 목록 / 안내 문자열 (대화창 없음)
(defun ed:ASE:make (cfg p1 p2 nn / f c)
  (setq f (ed:ASE:frame p1 p2) c (ed:ASE:calc cfg (cadr f) (caddr f) nn))
  (if (= (type c) 'STR) c (ed:ASE:draw (car f) c))
)
;;; 두 점 선택 → 확인 대화창(스크립트 실행 중에는 없이 자동 단수) → 그리기. 그린 객체 목록 / nil
(defun ed:ASE:pick-draw (cfg / p1 p2 f n c ents)
  (cond
    ((null (setq p1 (getpoint "\n[ED_ASE] 첫 점 — 계단 구조: 아래층 구조 바닥 윗면, 첫 챌판: "))) nil)
    ((null (setq p2 (getcorner p1 "\n[ED_ASE] 둘째 점 — 계단 구조: 위층 구조 바닥 윗면, 마지막 챌판: "))) nil)
    ((progn (setq f (ed:ASE:frame p1 p2)) (not (and (> (cadr f) 1e-6) (> (caddr f) 1e-6))))
     (ed:c1:say "[ED_ASE] 두 점의 높이 차이와 수평 거리가 모두 있어야 합니다."))
    ((and (not (ed:ASE:script-p)) (null (setq n (ed:ASE:dlg2 cfg (cadr f) (caddr f) (cadddr f))))) nil)
    ((= (type (setq c (ed:ASE:calc cfg (cadr f) (caddr f) (if n n 0)))) 'STR) (ed:c1:say (strcat "[ED_ASE] " c)))
    (T
     (setq ents (ed:ASE:draw (car f) c))
     (ed:c1:say (strcat "[ED_ASE] 계단 단면을 그렸습니다 — " (ed:ASE:info c) " (" (if (< (cadddr f) 0) "왼쪽" "오른쪽")
                        "으로 올라감, 객체 " (itoa (length ents)) "개)."))
     ents))
)

(defun c:ED_ASE (/ *error* st cfg lk ents)
  (defun *error* (msg)
    (setq ed:ASE:*tmp* (ed:c1:dcl-delete ed:ASE:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ASE] 오류: " msg)))
    (princ))
  (if (not (ed:ASE:ucs-ok))
    (ed:c1:say "[ED_ASE] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      (setq cfg (ed:ASE:fix (ed:c1:cfg-load "ED_ASE" ed:ASE:*def*) ed:ASE:*kinds*))
      (if (not (ed:ASE:script-p))
        (if (setq cfg (ed:ASE:dlg1 cfg)) (ed:c1:cfg-save "ED_ASE" cfg)))
      (cond
        ((null cfg) nil)
        ((ed:ASE:chk cfg) (ed:c1:say (strcat "[ED_ASE] 설정 확인 필요: " (ed:ASE:chk cfg))))
        ((setq lk (ed:ASE:locked-lays cfg))
         (ed:c1:say (strcat "[ED_ASE] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
        (T (setq ents (ed:ASE:pick-draw cfg))))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_ASE" (if ents 1 0) 0 0))))
  (princ)
)

(prompt "\n[ED] 계단 단면 로드 완료 — 명령: ED_ASE")
(princ)
