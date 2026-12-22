;;;@ID        ED_SID
;;;@이름      단면 지시 기호
;;;@분류      Architecture
;;;@명령      ED_SID
;;;@유형      A
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD, 관리자 확인 2026-12-11)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 G4 — GstarCAD 는 G4 의 SID 부분만 따로)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.2 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-11, 대안 CAD 3종 포함), 동작은 0.1.0 그대로. [0.1.1] 머리말만 - @시험CAD 에 BricsCAD·ZWCAD·GstarCAD (대안 CAD 자동 시험 2026-12-11), 동작은 0.1.0 그대로. [0.1.0] 최초 — 대화창(모양·글자·그리기·크기)이 먼저, 점 물음에서 Enter = 대화창 다시, 종료 = 끝. 두 점 방식 = 찍은 두 점이 각 가로선(크기 100 에서 1500)의 가운데, 가운데는 끊음 / 꺾은선 방식 = 시작점부터 여러 점을 찍고 Enter 로 끝내면 이어진 폴리선 하나로 완성, 양 끝은 찍은 점에서 밖으로 750(크기 100) 늘림. 문자형 = 양 끝 막대(50×300) + 문자 A·A' / 원형 = 시작 끝 막대 + 마지막 끝 원(반지름 300)과 보는 방향 삼각 화살표, 원 안에 번호(·도면 번호). 보는 방향은 끝 구간마다 위·왼쪽 쪽이 처음, 방향 뒤집기(F)로 바꿈. 크기 기본 100 = A3 1:100 (관리자 2026-12-11, 참고 도면 D:\Temp\SCM.dxf)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 평면도의 단면 위치에 단면 지시 기호(A–A', 원 안 번호/도면 번호)를 그립니다.
;;; 사용법 : ED_SID → 대화창(모양·글자·그리기·크기) [그리기] → 점 찍기 → (그려짐) → 반복
;;;          점 물음에서 Enter = 대화창 다시, 대화창 [종료] = 끝
;;; 그리기 : 두 점   — 첫 점 → 둘째 점. 두 점은 각각 가로선의 가운데, 가운데 구간은 비워 둠
;;;          꺾은선 — 시작점 → 다음 점 … → Enter 로 끝. 찍은 점을 이은 폴리선 하나 (U = 마지막 점 취소)
;;;          양 끝은 찍은 시작점·마지막 점에서 밖으로 750 (크기 100, 두 점 방식 가로선 절반) 늘어남
;;; 모양   : 문자형 — 양 끝에 막대와 문자 (A … A'). 다음 기호는 B
;;;          원형   — 시작 끝에 막대, 마지막 끝에 원과 보는 방향 삼각 화살표. 원 안에 번호(위) / 도면 번호(아래).
;;;                   도면 번호가 없으면 번호만 원 가운데. 다음 기호는 번호 + 1
;;; 방향   : 보는 방향은 끝 구간마다 선의 위쪽(세로선은 왼쪽)이 처음. 방향 뒤집기(F) = 방금 그린 기호를 반대 방향으로 다시 그림
;;; 크기   : 기본 100 (A3 1:100). 50 이면 모든 치수·문자가 절반
;;;          (크기 100 에서 가로선 1500 · 막대 50×300 · 원 반지름 300 · 문자 높이 150 · 폭 비율 0.8)
;;; 레이어 : 선·막대·원·화살표 SYM (없으면 6번색으로 만듦) · 문자 TEX (없으면 3번색), 문자 스타일은 현재 스타일
;;; 기억   : 크기, 모양, 그리기 방식, 다음 문자·번호, 도면 번호
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;; 자동 시험(스크립트 실행 중)에는 대화창 대신 점 물음에 크기(S)/모양(T)/그리기(M)/문자·번호(N)/도면 번호(D)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SID: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SID — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 참고 도면 D:\Temp\SCM.dxf (관리자 2026-12-11, A3 1:100) 에서 잰 값 — 크기 100 일 때
;;;  가로선 LINE 1500 (찍은 점이 가운데) · 끝 막대 = 닫힌 폴리선 + SOLID 해치 50(선 방향) × 300(보는 방향), 선 끝 안쪽
;;;  · 문자 A·A' 높이 150 폭 0.8 가운데 맞춤, 막대 끝에서 보는 방향으로 150 (글자 가운데)
;;;  · 원 반지름 300, 선 끝에 붙음 · 삼각 화살표 = 원에 접하는 두 변, 꼭짓점이 원 가운데에서 보는 방향으로 300×√2,
;;;    밑변이 원 가운데를 지나는 선 방향, 원 밖 세 조각 SOLID 해치 · 원 안 글자 두 줄 = 가운데에서 위·아래 125, 사이 가로선(원 지름)
;;;  · 선·막대·원 SYM, 글자 TEX
;;; 꺾은선 (관리자 2026-12-11 화면): 시작점부터 여러 점을 이어 폴리선 하나. 양 끝은 찍은 점에서 밖으로 가로선 절반(크기 100 에서 750) 늘림
;;;  — 시작 끝에 막대, 마지막 끝에 막대(문자형)·원(원형).
;;;  보는 방향은 끝마다 그 끝 구간에 수직 (위·왼쪽 쪽)
;;; 기억하는 설정: size 크기 · type 모양 (L 문자형 / C 원형) · mode 그리기 (2 두 점 / P 꺾은선)
;;;  · lab 다음 문자(문자형) · num 다음 번호(원형) · dwg 도면 번호(원형, 빈칸 = 없음)
(setq ed:SID:*defaults* '(("size" . "100") ("type" . "L") ("mode" . "2") ("lab" . "A") ("num" . "1") ("dwg" . "")))
(setq ed:SID:*base* 100.0)     ; 기준 크기 (A3 1:100) — 아래 길이들이 이 크기의 값
(setq ed:SID:*len* 1500.0)     ; 두 점 방식 가로선 길이 (찍은 점이 가운데)
(setq ed:SID:*bw* 50.0)        ; 끝 막대 폭 (선 방향)
(setq ed:SID:*bh* 300.0)       ; 끝 막대 길이 (보는 방향)
(setq ed:SID:*tgap* 150.0)     ; 막대 끝 → 문자 가운데 (보는 방향)
(setq ed:SID:*r* 300.0)        ; 원 반지름
(setq ed:SID:*tdy* 125.0)      ; 원 안 두 줄 글자 가운데 → 원 가운데 (위·아래)
(setq ed:SID:*tht* 150.0)      ; 문자 높이
(setq ed:SID:*wf* 0.8)         ; 문자 폭 비율
(setq ed:SID:*lay-s* "SYM" ed:SID:*col-s* 6)   ; 선·막대·원 레이어, 없을 때 만드는 색 (사무소 규칙 SYM 6)
(setq ed:SID:*lay-t* "TEX" ed:SID:*col-t* 3)   ; 문자 레이어 (참고 도면 TEX, ED_ELD·PLD 와 같은 3번색)

;;; ---------- 작은 보조 ----------
(defun ed:SID:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:SID:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:SID:trim (s) (if s (vl-string-trim " " s) ""))
;;; 숫자 → 소수 dec 자리까지, 끝 0 없앰 (DIMZIN 은 명령 동안 0)
(defun ed:SID:num (v dec / s)
  (setq s (rtos v 2 dec))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
(defun ed:SID:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)

;;; ---------- 설정 ----------
(defun ed:SID:load () (ed:SID:load-fix (ed:c1:cfg-load "ED_SID" ed:SID:*defaults*)))
;;; 값이 잘못된 칸은 처음 값으로
(defun ed:SID:load-fix (cfg)
  (if (not (ed:SID:pos (ed:c1:cfg-get cfg "size"))) (setq cfg (ed:c1:cfg-set cfg "size" "100")))
  (if (not (member (ed:c1:cfg-get cfg "type") '("L" "C"))) (setq cfg (ed:c1:cfg-set cfg "type" "L")))
  (if (not (member (ed:c1:cfg-get cfg "mode") '("2" "P"))) (setq cfg (ed:c1:cfg-set cfg "mode" "2")))
  (if (= (ed:SID:trim (ed:c1:cfg-get cfg "lab")) "") (setq cfg (ed:c1:cfg-set cfg "lab" "A")))
  (if (= (ed:SID:trim (ed:c1:cfg-get cfg "num")) "") (setq cfg (ed:c1:cfg-set cfg "num" "1")))
  (foreach k '("lab" "num" "dwg") (setq cfg (ed:c1:cfg-set cfg k (ed:SID:trim (ed:c1:cfg-get cfg k)))))
  cfg
)
(defun ed:SID:size (cfg) (cond ((ed:SID:pos (ed:c1:cfg-get cfg "size"))) (ed:SID:*base*)))
(defun ed:SID:circle-p (cfg) (= (ed:c1:cfg-get cfg "type") "C"))
(defun ed:SID:poly-p (cfg) (= (ed:c1:cfg-get cfg "mode") "P"))
;;; 지금 모양의 다음 문자·번호 설정 이름
(defun ed:SID:lkey (cfg) (if (ed:SID:circle-p cfg) "num" "lab"))
(defun ed:SID:dwg (cfg) (ed:SID:trim (ed:c1:cfg-get cfg "dwg")))
;;; 기호 글자 (A–A' / 1/A025 / 1)
(defun ed:SID:label-text (cfg / lb)
  (setq lb (ed:c1:cfg-get cfg (ed:SID:lkey cfg)))
  (if (ed:SID:circle-p cfg)
    (strcat lb (if (/= (ed:SID:dwg cfg) "") (strcat "/" (ed:SID:dwg cfg)) ""))
    (strcat lb "–" lb "'"))
)
;;; 지금 설정 한 줄
(defun ed:SID:head (cfg)
  (strcat "[ED_SID " (if (ed:SID:circle-p cfg) "원형 " "문자형 ") (ed:SID:label-text cfg)
          " · " (if (ed:SID:poly-p cfg) "꺾은선" "두 점") " · 크기 " (ed:SID:num (ed:SID:size cfg) 4) "]")
)

;;; ---------- 문자·번호 ----------
;;; 다음 문자·번호: 끝 숫자 + 1 (자릿수 유지, 09 → 10, S-1 → S-2) / 끝 영문자 + 1 (A → B, Z·z 는 그대로) / 그 밖은 그대로
(defun ed:SID:next (s / n i k c)
  (setq n (strlen s) i n)
  (while (and (> i 0) (<= 48 (ascii (substr s i 1)) 57)) (setq i (1- i)))
  (cond
    ((< i n)
      (setq k (itoa (1+ (atoi (substr s (1+ i))))))
      (while (< (strlen k) (- n i)) (setq k (strcat "0" k)))
      (strcat (substr s 1 i) k))
    ((and (> n 0) (setq c (ascii (substr s n 1))) (or (<= 65 c 89) (<= 97 c 121)))
      (strcat (substr s 1 (1- n)) (chr (1+ c))))
    (T s))
)

;;; ---------- 모양 (UCS 2D 점, 순수 계산) ----------
;;; o + s·u + t·n
(defun ed:SID:pt (o u s n tt)
  (list (+ (car o) (* s (car u)) (* tt (car n))) (+ (cadr o) (* s (cadr u)) (* tt (cadr n))))
)
;;; p → q 단위 방향 / nil (두 점이 같음)
(defun ed:SID:dir (p q / dx dy d)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p)) d (sqrt (+ (* dx dx) (* dy dy))))
  (if (> d 1e-6) (list (/ dx d) (/ dy d)))
)
;;; 보는 방향 (선에 수직인 두 방향 중 위·왼쪽 쪽 — 가로선은 위, 세로선은 왼쪽. 찍는 순서와 상관없음). flip 이면 반대
(defun ed:SID:view (u flip / a s n)
  (setq a (list (- (cadr u)) (car u)) s (+ (- (car a)) (cadr a)))
  (setq n (cond ((> s 1e-9) a) ((< s -1e-9) (list (- (car a)) (- (cadr a)))) ((> (cadr a) 0.0) a) (T (list (- (car a)) (- (cadr a))))))
  (if flip (list (- (car n)) (- (cadr n))) n)
)
;;; 점 목록에서 바로 앞 점과 같은 점을 뺌 (2D, 허용 1e-6)
(defun ed:SID:clean (pts / out)
  (foreach p pts
    (if (or (null out) (ed:SID:dir (car out) p)) (setq out (cons p out))))
  (reverse out)
)
;;; 삼각 화살표의 원 밖 세 조각 (참고 도면과 같이 원에 접하는 점에서 나뉨) — c 원 가운데 · u 선 방향 · n 보는 방향 · r 반지름
;;;  → 고리 3개 ((점목록 볼록목록) …): 왼쪽 모서리 (밑변 끝 → 원 왼쪽 → 접점) · 꼭짓점 (접점 → 꼭짓점 → 접점) · 오른쪽 모서리
;;;  볼록: 45도 호 tan(π/16), 90도 호 tan(π/8). 보는 방향이 선 방향의 왼쪽(반시계 90도)이면 s = −1
(defun ed:SID:arrow (c u n r / k q s b45 b90 tl tr)
  (setq k (* r (sqrt 2.0)) q (/ r (sqrt 2.0))
        s (if (> (- (* (car u) (cadr n)) (* (cadr u) (car n))) 0.0) -1.0 1.0)
        b45 (/ (sin (/ pi 16.0)) (cos (/ pi 16.0))) b90 (/ (sin (/ pi 8.0)) (cos (/ pi 8.0)))
        tl (ed:SID:pt c u (- q) n q) tr (ed:SID:pt c u q n q))
  (list (list (list (ed:SID:pt c u (- k) n 0.0) (ed:SID:pt c u (- r) n 0.0) tl) (list 0.0 (* s b45) 0.0))
        (list (list tl (ed:SID:pt c u 0.0 n k) tr) (list 0.0 0.0 (* (- s) b90)))
        (list (list (ed:SID:pt c u r n 0.0) (ed:SID:pt c u k n 0.0) tr) (list 0.0 0.0 (* s b45))))
)
;;; 기호 하나의 조각 목록 (UCS 2D 점)
;;;  pts 찍은 점 (두 점 방식 = 두 점, 꺾은선 = 꼭짓점 목록) · f 크기 비율 · circ 원형 · lb 문자·번호 · dwg 도면 번호
;;;  · flip 방향 뒤집기 · poly 꺾은선
;;;  조각: (LINE a b) · (PLINE 점목록) 열린 폴리선 · (FILL 고리목록) 고리마다 닫힌 폴리선, 모두 묶어 해치 하나
;;;        (고리 = (점목록 볼록목록/nil)) · (CIRCLE c r) · (TEXT p 글자)
;;;  두 점 방식: 점마다 그 점이 가운데인 가로선, 막대·원은 가로선 바깥 끝. 꺾은선: 점을 이은 폴리선, 양 끝은 찍은 점에서 밖으로 가로선 절반 늘림, 막대·원은 늘린 끝
;;;  → 조각 목록 / nil (점이 모자람)
(defun ed:SID:parts (pts f circ lb dwg flip poly / p1 p2 u0 ul n0 nl hl bw bh tg r c e1 e2 out)
  (setq pts (ed:SID:clean pts) bw (* ed:SID:*bw* f) bh (* ed:SID:*bh* f) tg (+ bh (* ed:SID:*tgap* f)) r (* ed:SID:*r* f) hl (* 0.5 ed:SID:*len* f))
  (if (and (cdr pts) (or poly (null (cddr pts))))
    (progn
      (if poly
        (setq u0 (ed:SID:dir (car pts) (cadr pts))
              ul (ed:SID:dir (cadr (reverse pts)) (last pts))
              e1 (ed:SID:pt (car pts) u0 (- hl) u0 0.0)         ; 시작점에서 첫 구간 반대쪽(밖)으로 가로선 절반
              e2 (ed:SID:pt (last pts) ul hl ul 0.0)            ; 마지막 점에서 끝 구간 쪽(밖)으로 가로선 절반
              out (list (list 'PLINE (append (list e1) (reverse (cdr (reverse (cdr pts)))) (list e2)))))
        (setq p1 (car pts) p2 (cadr pts) u0 (ed:SID:dir p1 p2) ul u0
              e1 (ed:SID:pt p1 u0 (- hl) u0 0.0)                ; 첫 가로선 바깥 끝
              e2 (ed:SID:pt p2 u0 hl u0 0.0)                    ; 둘째 가로선 바깥 끝
              out (list (list 'LINE e1 (ed:SID:pt p1 u0 hl u0 0.0)) (list 'LINE (ed:SID:pt p2 u0 (- hl) u0 0.0) e2))))
      (setq n0 (ed:SID:view u0 flip) nl (ed:SID:view ul flip))
      ;; 시작 끝 막대 (선 방향 안쪽으로 폭, 보는 방향으로 길이)
      (setq out (append out (list (list 'FILL (list (list (list e1 (ed:SID:pt e1 u0 bw n0 0.0) (ed:SID:pt e1 u0 bw n0 bh) (ed:SID:pt e1 u0 0.0 n0 bh)) nil))))))
      (if circ
        (progn
          ;; 원: 선 끝에 붙음. 삼각 화살표 = 원에 접하는 두 변, 원 밖 세 조각을 채움
          (setq c (ed:SID:pt e2 ul r nl 0.0))
          (setq out (append out (list (list 'CIRCLE c r) (list 'FILL (ed:SID:arrow c ul nl r)))))
          (setq out (append out
                      (if (/= dwg "")
                        (list (list 'LINE (list (- (car c) r) (cadr c)) (list (+ (car c) r) (cadr c)))
                              (list 'TEXT (list (car c) (+ (cadr c) (* ed:SID:*tdy* f))) lb)
                              (list 'TEXT (list (car c) (- (cadr c) (* ed:SID:*tdy* f))) dwg))
                        (list (list 'TEXT c lb))))))
        (setq out (append out
                    (list (list 'FILL (list (list (list e2 (ed:SID:pt e2 ul (- bw) nl 0.0) (ed:SID:pt e2 ul (- bw) nl bh) (ed:SID:pt e2 ul 0.0 nl bh)) nil)))
                          (list 'TEXT (ed:SID:pt e1 u0 (* 0.5 bw) n0 tg) lb)
                          (list 'TEXT (ed:SID:pt e2 ul (* -0.5 bw) nl tg) (strcat lb "'"))))))
      out))
)

;;; ---------- 그리기 ----------
;;; 현재 UCS 의 Z 가 WCS Z 와 같은가 (회전만 한 UCS 는 됨)
(defun ed:SID:flat-p () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
;;; UCS X 축의 WCS 각도 (글자 회전)
(defun ed:SID:uang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
;;; UCS 2D 점 + 높이 z → WCS
(defun ed:SID:w (p z) (trans (list (float (car p)) (float (cadr p)) z) 1 0))
;;; 레이어 (없으면 col 색으로 만듦, 있으면 그대로). 만들지 못하면 현재 레이어
(defun ed:SID:layer (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:SID:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 폴리선 (점은 UCS 2D, bs 볼록 목록 / nil = 모두 0, cl 닫힘)
(defun ed:SID:pline (pts bs z lay cl / ws)
  (setq ws (mapcar '(lambda (p) (ed:SID:w p z)) pts))
  (if (null bs) (setq bs (mapcar '(lambda (p) 0.0) pts)))
  (entmakex (append
              (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                    (cons 90 (length ws)) (cons 70 (if cl 1 0)) '(43 . 0.0) (cons 38 (caddr (car ws))))
              (apply 'append (mapcar '(lambda (p b) (list (list 10 (car p) (cadr p)) (cons 42 b))) ws bs))
              (list '(210 0.0 0.0 1.0))))
)
;;; 폴리선들(목록) 안을 SOLID 해치 하나로 칠함 → 해치 / nil. 레이어 lay, 색 ByLayer
;;;  [호환 구역] CAD -HATCH 속성(P) SOLID → 객체 선택(S) (ED_ELD·HW·HS 와 같은 순서, SOLID 는 GstarCAD 도 됨)
(defun ed:SID:hatch (pls lay / e0 ss h)
  (setq e0 (entlast) ss (ssadd))
  (foreach pl pls (ssadd pl ss))
  (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-HATCH" "_P" "SOLID" "_S" ss "" "")))
  (setq h (entlast))
  (if (and h (not (eq h e0)) (= (cdr (assoc 0 (entget h))) "HATCH"))
    (progn
      (vl-catch-all-apply '(lambda (/ o) (setq o (vlax-ename->vla-object h)) (vla-put-Layer o lay) (vla-put-Color o 256)))
      h))
)
;;; 조각 목록 → 만든 객체 목록 (해치를 만들지 못해도 나머지는 그림)
(defun ed:SID:draw (parts z f / ls lt out e pls)
  (setq ls (ed:SID:layer ed:SID:*lay-s* ed:SID:*col-s*)
        lt (ed:SID:layer ed:SID:*lay-t* ed:SID:*col-t*))
  (foreach x parts
    (setq e nil)
    (cond
      ((eq (car x) 'LINE)
        (setq e (entmakex (list '(0 . "LINE") (cons 8 ls) (cons 10 (ed:SID:w (cadr x) z)) (cons 11 (ed:SID:w (caddr x) z))))))
      ((eq (car x) 'PLINE)
        (setq e (ed:SID:pline (cadr x) nil z ls nil)))
      ((eq (car x) 'CIRCLE)
        (setq e (entmakex (list '(0 . "CIRCLE") (cons 8 ls) (cons 10 (ed:SID:w (cadr x) z)) (cons 40 (float (caddr x)))))))
      ((eq (car x) 'FILL)
        (setq pls nil)
        (foreach lp (cadr x)
          (if (setq e (ed:SID:pline (car lp) (cadr lp) z ls T)) (setq pls (cons e pls) out (cons e out))))
        (setq e (if pls (ed:SID:hatch (reverse pls) ls))))
      ((eq (car x) 'TEXT)
        (setq e (entmakex (list '(0 . "TEXT") (cons 8 lt) (cons 10 (ed:SID:w (cadr x) z)) (cons 11 (ed:SID:w (cadr x) z))
                                (cons 40 (* ed:SID:*tht* f)) (cons 1 (caddr x)) (cons 50 (ed:SID:uang))
                                (cons 41 ed:SID:*wf*) (cons 7 (getvar "TEXTSTYLE")) '(72 . 1) '(73 . 2))))))
    (if e (setq out (cons e out))))
  (reverse out)
)
;;; 기호 하나 그리기 — mk = (pts f circ lb dwg flip poly) → 만든 객체 목록 / nil
(defun ed:SID:mark (mk / parts)
  (if (setq parts (apply 'ed:SID:parts mk))
    (ed:SID:draw parts (caddr (ed:SID:3 (car (car mk)))) (nth 1 mk)))
)

;;; ---------- 대화창 ----------
(setq ed:SID:*dcl*
  '("ed_sid : dialog {"
    "  label = \"단면 지시 기호 (ED_SID)\";"
    "  : boxed_column { label = \"모양\";"
    "    : radio_column { key = \"type\";"
    "      : radio_button { key = \"tl\"; label = \"문자형 - 양 끝에 막대와 문자 (A … A')\"; }"
    "      : radio_button { key = \"tc\"; label = \"원형 - 시작 끝에 막대, 마지막 끝에 원과 화살표 (번호 / 도면 번호)\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"글자 (다음 기호는 자동으로 B, 2 …)\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lab\"; label = \"단면 문자\"; edit_width = 8; fixed_width = true; }"
    "      : text { label = \"둘째 끝은 ' 를 붙임 (A → A')\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"num\"; label = \"번호\"; edit_width = 8; fixed_width = true; }"
    "      : edit_box { key = \"dwg\"; label = \"도면 번호 (빈칸 = 없음)\"; edit_width = 10; fixed_width = true; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"그리기\";"
    "    : radio_column { key = \"mode\";"
    "      : radio_button { key = \"m2\"; label = \"두 점 - 찍은 두 점이 각 가로선의 가운데, 가운데는 끊음\"; }"
    "      : radio_button { key = \"mp\"; label = \"꺾은선 - 여러 점 → Enter, 이어진 선 (양 끝은 찍은 점에서 밖으로 늘림)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"size\"; label = \"크기\"; edit_width = 6; fixed_width = true; }"
    "      : text { label = \"100 = A3 1:100 (50 이면 기호·문자 절반)\"; }"
    "    }"
    "  }"
    "  : text { key = \"ex\"; width = 64; }"
    "  : text { key = \"msg\"; width = 64; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"그리기\"; is_default = true; width = 12; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:SID:*nodlg* 를 켬
(defun ed:SID:no-dlg-p () (or ed:SID:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))
;;; 대화창 칸 → cfg (검사 없이)
(defun ed:SID:dlg-grab (cfg)
  (setq cfg (ed:c1:cfg-set cfg "type" (if (= (get_tile "type") "tc") "C" "L"))
        cfg (ed:c1:cfg-set cfg "mode" (if (= (get_tile "mode") "mp") "P" "2")))
  (foreach k '("lab" "num" "dwg" "size") (setq cfg (ed:c1:cfg-set cfg k (ed:SID:trim (get_tile k)))))
  cfg
)
;;; 값 검사 → 안내 글 / nil (문제 없음)
(defun ed:SID:dlg-check (cfg)
  (cond
    ((not (ed:SID:pos (ed:c1:cfg-get cfg "size"))) "크기는 0보다 큰 숫자로 넣으세요.")
    ((and (not (ed:SID:circle-p cfg)) (= (ed:SID:trim (ed:c1:cfg-get cfg "lab")) "")) "단면 문자를 넣으세요 (예 A).")
    ((and (ed:SID:circle-p cfg) (= (ed:SID:trim (ed:c1:cfg-get cfg "num")) "")) "번호를 넣으세요 (예 1).")
    (T nil))
)
;;; 칸 켜고 끄기 · 예 글자
(defun ed:SID:dlg-sync (/ c)
  (setq c (ed:SID:dlg-grab ed:SID:*defaults*))
  (mode_tile "lab" (if (ed:SID:circle-p c) 1 0))
  (mode_tile "num" (if (ed:SID:circle-p c) 0 1))
  (mode_tile "dwg" (if (ed:SID:circle-p c) 0 1))
  (set_tile "ex" (if (ed:SID:dlg-check c) ""
                   (strcat "예: " (if (ed:SID:circle-p c) "원형 " "문자형 ") (ed:SID:label-text c)
                           " · " (if (ed:SID:poly-p c) "꺾은선" "두 점") " · 크기 " (ed:SID:num (ed:SID:size c) 4))))
)
;;; cfg → 대화창 칸
(defun ed:SID:dlg-init (cfg)
  (set_tile "type" (if (ed:SID:circle-p cfg) "tc" "tl"))
  (set_tile "mode" (if (ed:SID:poly-p cfg) "mp" "m2"))
  (set_tile "lab" (ed:c1:cfg-get cfg "lab"))
  (set_tile "num" (ed:c1:cfg-get cfg "num"))
  (set_tile "dwg" (ed:SID:dwg cfg))
  (set_tile "size" (ed:SID:num (ed:SID:size cfg) 6))
  (set_tile "msg" "")
  (foreach k '("type" "mode" "lab" "num" "dwg" "size") (action_tile k "(ed:SID:dlg-sync)"))
  (ed:SID:dlg-sync)
)
;;; 대화창 → cfg (기억함) / nil (종료·열지 못함)
(defun ed:SID:dlg (cfg / path id st g er)
  (setq path (ed:c1:dcl-write ed:SID:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_sid" id))
    (progn
      (ed:SID:dlg-init cfg)
      (action_tile "accept" "(setq g (ed:SID:dlg-grab cfg) er (ed:SID:dlg-check g)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_SID] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (setq cfg (ed:SID:load-fix g))
      (ed:c1:cfg-save "ED_SID" cfg)
      cfg))
)

;;; ---------- 명령창 설정 (스크립트 실행 중 — 자동 시험. 대화창과 같은 값) ----------
(defun ed:SID:ask-size (cfg / v)
  (initget 6)
  (setq v (getreal (strcat "\n크기 (100 = A3 1:100, 기호 전체 크기) <" (ed:SID:num (ed:SID:size cfg) 4) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "size" (ed:SID:num v 6))) (ed:c1:cfg-save "ED_SID" cfg)))
  cfg
)
(defun ed:SID:ask-type (cfg / v)
  (initget "L C")
  (setq v (getkword (strcat "\n모양 [문자형(L)/원형(C)] <" (if (ed:SID:circle-p cfg) "원형" "문자형") ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "type" v)) (ed:c1:cfg-save "ED_SID" cfg)))
  cfg
)
(defun ed:SID:ask-mode (cfg / v)
  (initget "T P")
  (setq v (getkword (strcat "\n그리기 [두 점(T)/꺾은선(P)] <" (if (ed:SID:poly-p cfg) "꺾은선" "두 점") ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "mode" (if (= v "P") "P" "2"))) (ed:c1:cfg-save "ED_SID" cfg)))
  cfg
)
(defun ed:SID:ask-label (cfg / k v)
  (setq k (ed:SID:lkey cfg)
        v (ed:SID:trim (getstring T (strcat "\n" (if (ed:SID:circle-p cfg) "번호" "단면 문자") " <" (ed:c1:cfg-get cfg k) ">: "))))
  (if (/= v "") (progn (setq cfg (ed:c1:cfg-set cfg k v)) (ed:c1:cfg-save "ED_SID" cfg)))
  cfg
)
(defun ed:SID:ask-dwg (cfg / v)
  (setq v (ed:SID:trim (getstring T (strcat "\n도면 번호 (- = 없음) <" (if (= (ed:SID:dwg cfg) "") "없음" (ed:SID:dwg cfg)) ">: "))))
  (cond ((= v "") nil)
        ((= v "-") (setq cfg (ed:c1:cfg-set cfg "dwg" "")) (ed:c1:cfg-save "ED_SID" cfg))
        (T (setq cfg (ed:c1:cfg-set cfg "dwg" v)) (ed:c1:cfg-save "ED_SID" cfg)))
  cfg
)

;;; ---------- 점 받기 ----------
;;; 꺾은선 미리 보기 (임시 선, 화면 다시 그리면 없어짐)
(defun ed:SID:preview (pts / a)
  (redraw)
  (setq a (car pts))
  (foreach b (cdr pts) (grdraw a b -1) (setq a b))
)
;;; 꺾은선 점 받기 — p 시작점 → 점 목록 (UCS, 찍은 순서). Enter = 끝, U = 마지막 점 취소
(defun ed:SID:get-poly (p / pts q run)
  (setq pts (list p) run T)
  (while run
    (if (cdr pts) (initget "U"))
    (setq q (getpoint (car pts) (if (cdr pts) "\n다음 점 또는 [마지막 점 취소(U)] <끝>: " "\n다음 점 <끝>: ")))
    (cond
      ((null q) (setq run nil))
      ((= q "U") (setq pts (cdr pts)) (ed:SID:preview (reverse pts)))
      ((null (ed:SID:dir (car pts) q)) nil)
      (T (grdraw (car pts) q -1) (setq pts (cons (ed:SID:3 q) pts)))))
  (redraw)
  (reverse pts)
)

;;; ---------- 명령 ----------
;;; 대화창이 먼저 (종료 = 끝) → 점 → 그림 → 반복. 점 물음에서 Enter = 대화창 다시 (종료 = 끝)
;;;  스크립트 실행 중에는 대화창 대신 점 물음에 설정 옵션 (Enter = 끝)
(defun c:ED_SID (/ *error* st cfg run p q pts kw mk ents n nodlg)
  (defun *error* (msg)
    (redraw)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SID] 오류: " msg)))
    (princ))
  (setq cfg (ed:SID:load) nodlg (ed:SID:no-dlg-p))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq n 0 run T)
  (cond
    ((not (ed:SID:flat-p))
      (ed:c1:say "[ED_SID] 현재 UCS 의 Z 축이 기울어져 있습니다. 평면 UCS(예: UCS → 표준)에서 다시 실행하세요.")
      (setq run nil))
    (nodlg nil)
    ((setq p (ed:SID:dlg cfg)) (setq cfg p))
    (T (setq run nil)))
  (while run
    ;; mk = 방금 그린 기호 (방향 뒤집기용)
    (setq kw (vl-string-trim " " (strcat (if nodlg (strcat "S T M N" (if (ed:SID:circle-p cfg) " D" "")) "") (if mk " F" ""))))
    (if (/= kw "") (initget kw))
    (setq p (getpoint (strcat "\n" (ed:SID:head cfg) (if (ed:SID:poly-p cfg) " 시작점" " 첫 점")
                              (cond
                                (nodlg (strcat " 또는 [크기(S)/모양(T)/그리기(M)/"
                                               (if (ed:SID:circle-p cfg) "번호(N)/도면 번호(D)" "문자(N)")
                                               (if mk "/방향 뒤집기(F)" "") "] <끝>: "))
                                (mk " 또는 [방향 뒤집기(F)] <대화창>: ")
                                (T " <대화창>: ")))))
    (cond
      ((null p)
        (cond (nodlg (setq run nil))
              ((setq q (ed:SID:dlg cfg)) (setq cfg q mk nil))
              (T (setq run nil))))
      ((= p "S") (setq cfg (ed:SID:ask-size cfg)))
      ((= p "T") (setq cfg (ed:SID:ask-type cfg)))
      ((= p "M") (setq cfg (ed:SID:ask-mode cfg)))
      ((= p "N") (setq cfg (ed:SID:ask-label cfg)))
      ((= p "D") (setq cfg (ed:SID:ask-dwg cfg)))
      ;; 방향 뒤집기 — 방금 그린 기호를 지우고 같은 점·글자로 반대 방향에 다시 그림
      ((= p "F")
        (foreach e ents (if (entget e) (entdel e)))
        (setq mk (list (nth 0 mk) (nth 1 mk) (nth 2 mk) (nth 3 mk) (nth 4 mk) (not (nth 5 mk)) (nth 6 mk))
              ents (ed:SID:mark mk))
        (ed:c1:say "  → 보는 방향을 뒤집었습니다."))
      (T
        (setq p (ed:SID:3 p))
        (setq pts (if (ed:SID:poly-p cfg)
                    (ed:SID:clean (ed:SID:get-poly p))
                    (if (setq q (getpoint p "\n둘째 점: ")) (ed:SID:clean (list p (ed:SID:3 q))) (list p))))
        (if (null (cdr pts))
          (ed:c1:say (if (ed:SID:poly-p cfg) "  → 점이 두 개 이상 있어야 그립니다." "  → 둘째 점이 없거나 첫 점과 같습니다."))
          (progn
            (setq mk (list pts (/ (ed:SID:size cfg) ed:SID:*base*) (ed:SID:circle-p cfg)
                           (ed:c1:cfg-get cfg (ed:SID:lkey cfg)) (if (ed:SID:circle-p cfg) (ed:SID:dwg cfg) "") nil (ed:SID:poly-p cfg))
                  ents (ed:SID:mark mk))
            (if ents
              (progn
                (setq n (1+ n))
                (ed:c1:say (strcat "  → " (ed:SID:label-text cfg)))
                ;; 다음 문자·번호
                (setq cfg (ed:c1:cfg-set cfg (ed:SID:lkey cfg) (ed:SID:next (nth 3 mk))))
                (ed:c1:cfg-save "ED_SID" cfg))
              (setq mk nil)))))))
  (ed:c1:say (strcat "[ED_SID] 단면 지시 기호 " (itoa n) "개 (레이어 " ed:SID:*lay-s* "·" ed:SID:*lay-t* ")"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 단면 지시 기호 로드 완료 — 명령: ED_SID")
(princ)
