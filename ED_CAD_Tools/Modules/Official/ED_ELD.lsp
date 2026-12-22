;;;@ID        ED_ELD
;;;@이름      입면 레벨 표시
;;;@분류      Architecture
;;;@명령      ED_ELD
;;;@유형      B
;;;@버전      0.1.4
;;;@기준버전  0.1.3
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-11)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 ELD)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.4 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.3 머리말만 - @시험CAD 에 BricsCAD·ZWCAD·GstarCAD (대안 CAD 자동 시험 2026-12-11), 동작은 0.1.2 그대로. [0.1.2] 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-11), 동작은 0.1.1 그대로. [0.1.1] 이름을 '입면 레벨 표시' 로 바꿈 (관리자 2026-12-11 — 평면 레벨 표시 PLD 를 새로 만들어 나눔). 점 물음에서 Enter 면 끝내지 않고 대화창을 다시 띄움 → 기준점(Enter = 지금 기준점 그대로) → 이어서 표시. 대화창 단추 '취소' → '종료' (종료 = 명령 끝, 대화창(S) 에서도 같음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 단면도·입면도에 레벨(높이) 표시를 넣습니다. (평면도 레벨 표시는 ED_PLD)
;;; 사용법 : ED_ELD → 대화창 (기준 G.L/E.L·E.L 높이(m)·기준점에도 레벨 표시 · 층 표시/높이만·F.L/S.L·다음 층 · 문자 높이·글자 쪽·G.L 소수 자리)
;;;          → [레벨 표시] → 기준점 지정 (켜면 기준점 표시 G.L±0 / E.L 기준 높이를 넣음, Enter = 대화창) → 표시할 점 지정 반복
;;;          → Enter = 대화창 다시 → 기준점 지정 (Enter = 지금 기준점 그대로) → 이어서 표시. 대화창 [종료] = 끝
;;;          점 물음 옵션: 대화창(S, 설정만 — 기준점 그대로) · 층 번호(N) · 기준점(B, 새 기준점 — 1F 부터)
;;;          스크립트 실행 중에는 대화창 없이 명령창으로 같은 것을 물음 (Enter = 지난번 값, 소수 자리는 대화창에서만,
;;;          점 물음 Enter 뒤 '대화창 다시 [예/종료]' — Enter = 종료)
;;;          찍은 점 = 수평선의 ▼ 쪽 끝 (▼ 아래 꼭짓점은 그 점에서 글자 쪽으로 ▼ 반폭).
;;;          높이 = 찍은 점과 기준점의 세로(Y) 차이 (현재 UCS 기준, 도면 단위 mm)
;;; 글자   : 층 표시 켬 — 기준점 G.L±0 (E.L 이면 E.L+20.10), 그다음 점마다 위 1F F.L · 2F F.L … (S.L 선택 가능),
;;;                       아래 G.L+3,000 (E.L 이면 E.L+24.30). 층 번호는 찍는 차례로 하나씩 올라감 (대화창 다음 층·층 번호(N) 으로 바꿈, B1 = B1F)
;;;          층 표시 끔 — 기준점 ±0 (E.L 이면 E.L+20.10), 그다음 +3,000 처럼 높이만 한 줄 (E.L 이면 E.L+24.30)
;;;          G.L 은 mm 천 단위 쉼표(대화창 G.L 소수 자리, 기본 0), E.L 은 m 소수 2자리. ± 는 %%p 로 써서 어느 글꼴에서도 보임
;;; 모양   : 관리자 예시 (A3 1/100 에서 문자 높이 150): ▼ 한 변 = 문자 높이 (외곽 폴리선 + SOLID 해치),
;;;          수평선 = 문자 높이 × 10 (찍은 점 = ▼ 쪽 끝에서 글자 쪽으로, ▼ 아래 꼭짓점을 지남),
;;;          글자는 선 끝에서 문자 높이만큼 안쪽에 맞춤, 선 위·아래로 문자 높이 × 0.7 (글자 가운데), 폭 비율 0.8
;;;          글자 쪽 오른쪽(기본) ↔ 왼쪽 (선과 글자가 반대쪽으로)
;;; 문자 높이: 기본 150 (A3 1/100), 1/50 이면 75 — 기호·선·간격이 모두 따라감
;;; 기억   : 대화창 값 — 기준·기준점에도 레벨 표시·층 표시·F.L/S.L·문자 높이·소수 자리·글자 쪽 (설정 파일).
;;;          기준점·층 번호·E.L 높이는 기억하지 않음 — 실행마다 기준점 지정, 1F·E.L 0 부터
;;; 레이어 : ▼·선 SYM (없으면 6번색), 글자 TEX (없으면 3번색 — 관리자 예시). 있으면 그 설정 그대로. 객체 ByLayer, 글자는 현재 문자 스타일
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;; UCS    : 회전한 UCS 는 됨 (글자·기호가 UCS 를 따라 돎). Z 축이 기울어진 UCS 에서는 실행하지 않음
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ELD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ELD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정 (설정 파일, 대화창 처음 값). 기준점·층 번호·E.L 높이는 기억하지 않음 (관리자 12-11 — 실행마다 기준점 지정, 1F·E.L 0 부터)
;;;   ref 기준 (G = G.L 기준점 ±0 / E = E.L 기준점 높이 입력) · el0 기준점의 E.L 높이(m, 실행 안에서만)
;;;   bmark 기준점에도 레벨 표시 (Y 넣음 / N 안 넣음 — G.L±0 · E.L 기준 높이)
;;;   floor 층 표시 (Y 켬 / N 끔) · fl 층 기준 (F = F.L / S = S.L)
;;;   tht 문자 높이 (도면에 그려지는 높이) · dec G.L 소수 자리 0~3 · side 글자 쪽 (R 오른쪽 / L 왼쪽)
(setq ed:ELD:*defaults* '(("ref" . "G") ("el0" . "0") ("bmark" . "Y") ("floor" . "Y") ("fl" . "F")
                          ("tht" . "150") ("dec" . "0") ("side" . "R")))
;;; 모양 — 관리자 예시 D:\Temp\EL.dxf (A3 1/100, 문자 높이 150) 에서 잰 값을 문자 높이 배수로
;;;  ▼ 한 변 150 (정삼각형, 높이 129.9) · 수평선 1500 (▼ 왼쪽 끝에서 — 이 선 끝이 찍은 점) · 글자 맞춤점 = 선 끝에서 150 안쪽
;;;  · 글자 가운데 = 선에서 위·아래 약 105 · 글자 폭 비율 0.8 · ▼ 는 외곽 폴리선 + SOLID 해치 (SYM), 글자 TEX
(setq ed:ELD:*tht* 150.0)      ; 문자 높이 기본값 (A3 1/100)
(setq ed:ELD:*tri* 1.0)        ; ▼ 한 변 = 문자 높이 × 이 값
(setq ed:ELD:*len* 10.0)       ; 수평선 길이 = 문자 높이 × 이 값
(setq ed:ELD:*tin* 1.0)        ; 글자 맞춤점 = 선 끝에서 문자 높이 × 이 값 안쪽
(setq ed:ELD:*tdy* 0.7)        ; 글자 가운데 = 선에서 문자 높이 × 이 값 위·아래
(setq ed:ELD:*wf* 0.8)         ; 글자 폭 비율
(setq ed:ELD:*dec-max* 3)      ; G.L 소수 자리 최대
(setq ed:ELD:*el-dec* 2)       ; E.L 소수 자리 (m)
(setq ed:ELD:*lay-s* "SYM" ed:ELD:*col-s* 6)   ; ▼·선 레이어, 없을 때 만드는 색 (사무소 규칙 SYM 6)
(setq ed:ELD:*lay-t* "TEX" ed:ELD:*col-t* 3)   ; 글자 레이어 (관리자 예시 TEX 3번색)

;;; ---------- 작은 보조 ----------
(defun ed:ELD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:ELD:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
;;; 문자열 → 0 보다 큰 수 / nil
(defun ed:ELD:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)
;;; 숫자 → 설정·안내용 문자열 (끝 0 없앰)
(defun ed:ELD:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)

;;; ---------- 설정 ----------
(defun ed:ELD:load () (ed:ELD:load-fix (ed:c1:cfg-load "ED_ELD" ed:ELD:*defaults*)))
;;; 값이 잘못된 칸은 처음 값으로
(defun ed:ELD:load-fix (cfg)
  (foreach k '(("ref" "G" "E") ("bmark" "Y" "N") ("floor" "Y" "N") ("fl" "F" "S") ("side" "R" "L") ("dec" "0" "1" "2" "3"))
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  (if (not (ed:ELD:pos (ed:c1:cfg-get cfg "tht"))) (setq cfg (ed:c1:cfg-set cfg "tht" "150")))
  (if (not (distof (ed:c1:cfg-get cfg "el0") 2)) (setq cfg (ed:c1:cfg-set cfg "el0" "0")))
  cfg
)
(defun ed:ELD:tht (cfg) (cond ((ed:ELD:pos (ed:c1:cfg-get cfg "tht"))) (ed:ELD:*tht*)))
(defun ed:ELD:dec (cfg) (max 0 (min ed:ELD:*dec-max* (atoi (cond ((ed:c1:cfg-get cfg "dec")) ("0"))))))
(defun ed:ELD:el-p (cfg) (= (ed:c1:cfg-get cfg "ref") "E"))
(defun ed:ELD:el0 (cfg) (cond ((distof (ed:c1:cfg-get cfg "el0") 2)) (0.0)))
(defun ed:ELD:bmark-p (cfg) (/= (ed:c1:cfg-get cfg "bmark") "N"))
(defun ed:ELD:floor-p (cfg) (= (ed:c1:cfg-get cfg "floor") "Y"))
(defun ed:ELD:fl-txt (cfg) (if (= (ed:c1:cfg-get cfg "fl") "S") "S.L" "F.L"))
(defun ed:ELD:left-p (cfg) (= (ed:c1:cfg-get cfg "side") "L"))
;;; 지금 설정 한 줄
(defun ed:ELD:head (cfg)
  (strcat (if (ed:ELD:el-p cfg) (strcat "E.L (기준점 " (ed:ELD:fmt (ed:ELD:el0 cfg) ed:ELD:*el-dec*) "m)") "G.L")
          " · 기준점 표시 " (if (ed:ELD:bmark-p cfg) "넣음" "안 넣음")
          " · 층 표시 " (if (ed:ELD:floor-p cfg) (ed:ELD:fl-txt cfg) "끔")
          " · 문자 높이 " (ed:ELD:str (ed:ELD:tht cfg))
          (if (ed:ELD:el-p cfg) "" (strcat " · 소수 " (itoa (ed:ELD:dec cfg))))
          " · 글자 " (if (ed:ELD:left-p cfg) "왼쪽" "오른쪽"))
)

;;; ---------- 글자 ----------
;;; 정수 부분 문자열에 천 단위 쉼표 ("1234567" → "1,234,567")
(defun ed:ELD:commas (s / out)
  (setq out "")
  (while (> (strlen s) 3)
    (setq out (strcat "," (substr s (- (strlen s) 2)) out)
          s (substr s 1 (- (strlen s) 3))))
  (strcat s out)
)
;;; 수 v → 글자. 소수 dec 자리로 반올림, 천 단위 쉼표, 앞에 + / - , 0 이면 ±0 (%%p0, 소수 자리가 있으면 %%p0.00)
;;;  DIMZIN 과 상관없이 같은 결과 (소수 자리 끝 0 을 채우고, 앞 0 이 빠지면 붙임)
(defun ed:ELD:fmt (v dec / s p ip fp)
  (setq s (rtos (abs v) 2 dec))
  (if (= (substr s 1 1) ".") (setq s (strcat "0" s)))
  (if (setq p (vl-string-search "." s))
    (setq ip (substr s 1 p) fp (substr s (+ p 2)))
    (setq ip s fp ""))
  (if (= ip "") (setq ip "0"))
  (while (< (strlen fp) dec) (setq fp (strcat fp "0")))
  (strcat (cond ((= (vl-string-trim "0" (strcat ip fp)) "") (setq ip "0") "%%p") ((< v 0.0) "-") (T "+"))
          (ed:ELD:commas ip) (if (> dec 0) (strcat "." fp) ""))
)
;;; 명령창 안내용 (%%p → ±)
(defun ed:ELD:show (s / p)
  (while (setq p (vl-string-search "%%p" s)) (setq s (strcat (substr s 1 p) "±" (substr s (+ p 4)))))
  s
)
;;; 층 번호 → 글자 (1 → 1F, -1 → B1F) · 다음 층 (B1F 다음은 1F)
(defun ed:ELD:flabel (n) (if (< n 0) (strcat "B" (itoa (- n)) "F") (strcat (itoa n) "F")))
(defun ed:ELD:fnext (n) (if (= n -1) 1 (1+ n)))
;;; 글자 "3", "3F", "B1", "b1f" → 3 / -1, 잘못되면 nil
(defun ed:ELD:fparse (s / b n)
  (setq s (strcase (vl-string-trim " " s)))
  (if (and (> (strlen s) 1) (= (substr s (strlen s)) "F")) (setq s (substr s 1 (1- (strlen s)))))
  (if (and (> (strlen s) 0) (= (substr s 1 1) "B")) (setq b T s (substr s 2)))
  (if (and (> (strlen s) 0) (vl-every '(lambda (c) (<= 48 c 57)) (vl-string->list s)) (> (setq n (atoi s)) 0))
    (if b (- n) n))
)
;;; 표시 글자 (위 아래) — diff 기준점과의 높이 차(mm) · basep 기준점 표시 · fn 층 번호
;;;  층 표시 켬: 기준점 = G.L±0 / E.L+20.10 한 줄, 그 밖 = 위 1F F.L · 아래 G.L+3,000 / E.L+24.30
;;;  층 표시 끔: G.L = ±0 · +3,000 (머리 없음), E.L = E.L+20.10 · E.L+24.30
(defun ed:ELD:labels (cfg diff basep fn / el pre val)
  (setq el (ed:ELD:el-p cfg) pre (if el "E.L" "G.L")
        val (if el (ed:ELD:fmt (+ (ed:ELD:el0 cfg) (/ diff 1000.0)) ed:ELD:*el-dec*) (ed:ELD:fmt diff (ed:ELD:dec cfg))))
  (if (and (ed:ELD:floor-p cfg) (not basep))
    (list (strcat (ed:ELD:flabel fn) " " (ed:ELD:fl-txt cfg)) (strcat pre val))
    (list (strcat (if (or el (ed:ELD:floor-p cfg)) pre "") val) nil))
)

;;; ---------- 모양 (UCS 점, 순수 계산) ----------
;;; p ▼ 아래 꼭짓점 (찍은 점에서 글자 쪽으로 ▼ 반폭) · h 문자 높이 · left 글자 왼쪽
(defun ed:ELD:hw (h) (* 0.5 h ed:ELD:*tri*))
;;; ▼ 꼭짓점 3개 (아래 꼭짓점, 윗변 왼쪽, 윗변 오른쪽)
(defun ed:ELD:tri (p h / hw th)
  (setq hw (ed:ELD:hw h) th (* h ed:ELD:*tri* 0.5 (sqrt 3.0)))
  (list (ed:ELD:3 p) (list (- (car p) hw) (+ (cadr p) th) (caddr p)) (list (+ (car p) hw) (+ (cadr p) th) (caddr p)))
)
;;; 수평선 두 점 — ▼ 반대쪽 끝에서 글자 쪽으로 문자 높이 × 10
(defun ed:ELD:lead (p h left / s x0)
  (setq s (if left -1.0 1.0) x0 (- (car p) (* s (ed:ELD:hw h))))
  (list (list x0 (cadr p) (caddr p)) (list (+ x0 (* s ed:ELD:*len* h)) (cadr p) (caddr p)))
)
;;; 글자 맞춤점 (up = 선 위 / nil = 선 아래). 오른쪽 = 오른쪽 가운데 맞춤, 왼쪽 = 왼쪽 가운데 맞춤
(defun ed:ELD:tpos (p h left up / s)
  (setq s (if left -1.0 1.0))
  (list (+ (car p) (* s (- (* (- ed:ELD:*len* ed:ELD:*tin*) h) (ed:ELD:hw h))))
        (+ (cadr p) (* (if up 1.0 -1.0) ed:ELD:*tdy* h)) (caddr p))
)

;;; ---------- 그리기 ----------
;;; 현재 UCS 의 Z 가 WCS Z 와 같은가 (회전만 한 UCS 는 됨)
(defun ed:ELD:flat-p () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
;;; UCS X 축의 WCS 각도 (글자 회전)
(defun ed:ELD:uang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
(defun ed:ELD:w (p) (trans (ed:ELD:3 p) 1 0))
;;; 레이어 (없으면 col 색으로 만듦, 있으면 그대로). 만들지 못하면 현재 레이어
(defun ed:ELD:layer (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:ELD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
;;; 닫힌 폴리선 (점은 UCS)
(defun ed:ELD:pline (pts lay / ws)
  (setq ws (mapcar 'ed:ELD:w pts))
  (entmakex (append
              (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                    (cons 90 (length ws)) '(70 . 1) '(43 . 0.0) (cons 38 (caddr (car ws))))
              (mapcar '(lambda (p) (list 10 (car p) (cadr p))) ws)
              (list '(210 0.0 0.0 1.0))))
)
;;; 폴리선 안을 SOLID 해치로 칠함 → 해치 / nil. 레이어 lay, 색 ByLayer
;;;  [호환 구역] CAD -HATCH 속성(P) SOLID → 객체 선택(S) (ED_HW·HS 와 같은 순서, SOLID 는 GstarCAD 도 됨)
(defun ed:ELD:hatch (pl lay / e0 ss h)
  (setq e0 (entlast) ss (ssadd pl (ssadd)))
  (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.-HATCH" "_P" "SOLID" "_S" ss "" "")))
  (setq h (entlast))
  (if (and h (not (eq h e0)) (= (cdr (assoc 0 (entget h))) "HATCH"))
    (progn
      (vl-catch-all-apply '(lambda (/ o) (setq o (vlax-ename->vla-object h)) (vla-put-Layer o lay) (vla-put-Color o 256)))
      h))
)
(defun ed:ELD:line (ab lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:ELD:w (car ab))) (cons 11 (ed:ELD:w (cadr ab)))))
)
;;; 글자 (점은 UCS). 오른쪽 = 오른쪽 가운데 맞춤, 왼쪽 = 왼쪽 가운데 맞춤
(defun ed:ELD:text (p h s left lay / pw)
  (setq pw (ed:ELD:w p))
  (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 10 pw) (cons 11 pw) (cons 40 (float h)) (cons 1 s)
                  (cons 50 (ed:ELD:uang)) (cons 41 ed:ELD:*wf*) (cons 7 (getvar "TEXTSTYLE"))
                  (cons 72 (if left 0 2)) '(73 . 2)))
)
;;; 찍은 점 = 수평선의 ▼ 쪽 끝 → ▼ 아래 꼭짓점 (글자 쪽으로 ▼ 반폭)
(defun ed:ELD:apex (p h left)
  (list (+ (car p) (* (if left -1.0 1.0) (ed:ELD:hw h))) (cadr p) (caddr p))
)
;;; 레벨 표시 하나: p 찍은 점 (수평선 끝) · bu 기준점 (둘 다 UCS) · basep 기준점 표시 · fn 층 번호
;;;  → 글자 (위 아래) / nil (만들지 못함). 해치를 만들지 못해도 나머지는 그림
(defun ed:ELD:mark (p bu cfg basep fn / h left lb ls lt e1 e2 e3 e4)
  (setq h (ed:ELD:tht cfg) left (ed:ELD:left-p cfg) p (ed:ELD:apex (ed:ELD:3 p) h left)
        lb (ed:ELD:labels cfg (if basep 0.0 (- (cadr p) (cadr bu))) basep fn)
        ls (ed:ELD:layer ed:ELD:*lay-s* ed:ELD:*col-s*)
        lt (ed:ELD:layer ed:ELD:*lay-t* ed:ELD:*col-t*))
  (if (setq e1 (ed:ELD:pline (ed:ELD:tri p h) ls)) (ed:ELD:hatch e1 ls))
  (setq e2 (ed:ELD:line (ed:ELD:lead p h left) ls)
        e3 (ed:ELD:text (ed:ELD:tpos p h left T) h (car lb) left lt)
        e4 (if (cadr lb) (ed:ELD:text (ed:ELD:tpos p h left nil) h (cadr lb) left lt) T))
  (if (and e1 e2 e3 e4) lb)
)

;;; 기준점 묻기 → UCS 점 / nil (Enter). 기준점 표시를 넣으면 그 점이 수평선 끝
(defun ed:ELD:ask-base (cfg msg / p)
  (if (setq p (getpoint (strcat "\n기준점 지정" (if (ed:ELD:bmark-p cfg) " (수평선 끝, 기준점 표시를 넣음)" " (표시 없음)")
                                " <" msg ">: ")))
    (ed:ELD:3 p))
)

;;; ---------- 설정 묻기 (Enter = 지난번 값) ----------
(defun ed:ELD:kw (cfg key kws msg / v)
  (initget kws)
  (setq v (getkword msg))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg key v)) (ed:c1:cfg-save "ED_ELD" cfg)))
  cfg
)
(defun ed:ELD:ask-ref (cfg)
  (ed:ELD:kw cfg "ref" "G E" (strcat "\n기준 [G.L(G)/E.L(E)] <" (if (ed:ELD:el-p cfg) "E.L" "G.L") ">: "))
)
(defun ed:ELD:ask-el (cfg / v)
  (setq v (getreal (strcat "\n기준점의 E.L 높이 (m) <" (ed:ELD:show (ed:ELD:fmt (ed:ELD:el0 cfg) ed:ELD:*el-dec*)) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "el0" (ed:ELD:str v))) (ed:c1:cfg-save "ED_ELD" cfg)))
  cfg
)
(defun ed:ELD:ask-bmark (cfg)
  (ed:ELD:kw cfg "bmark" "Y N" (strcat "\n기준점에도 레벨 표시 [예(Y)/아니오(N)] <" (if (ed:ELD:bmark-p cfg) "예" "아니오") ">: "))
)
(defun ed:ELD:ask-floor (cfg)
  (ed:ELD:kw cfg "floor" "Y N" (strcat "\n층 표시 (1F·2F … 자동) [예(Y)/아니오(N)] <" (if (ed:ELD:floor-p cfg) "예" "아니오") ">: "))
)
(defun ed:ELD:ask-fl (cfg)
  (ed:ELD:kw cfg "fl" "F S" (strcat "\n층 기준 [F.L(F)/S.L(S)] <" (ed:ELD:fl-txt cfg) ">: "))
)
(defun ed:ELD:ask-h (cfg / v)
  (initget 6)
  (setq v (getdist (strcat "\n문자 높이 (A3 1/100 = 150, 기호 크기도 따라감) <" (ed:ELD:str (ed:ELD:tht cfg)) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "tht" (ed:ELD:str v))) (ed:c1:cfg-save "ED_ELD" cfg)))
  cfg
)
(defun ed:ELD:ask-side (cfg)
  (ed:ELD:kw cfg "side" "R L" (strcat "\n글자 쪽 [오른쪽(R)/왼쪽(L)] <" (if (ed:ELD:left-p cfg) "왼쪽" "오른쪽") ">: "))
)
;;; 대화창 대신 명령창으로 설정 묻기 (스크립트 실행 중 — 자동 시험). 소수 자리는 대화창에서만
(defun ed:ELD:ask-all (cfg)
  (setq cfg (ed:ELD:ask-ref cfg))
  (if (ed:ELD:el-p cfg) (setq cfg (ed:ELD:ask-el cfg)))
  (setq cfg (ed:ELD:ask-bmark cfg))
  (setq cfg (ed:ELD:ask-floor cfg))
  (if (ed:ELD:floor-p cfg) (setq cfg (ed:ELD:ask-fl cfg)))
  (setq cfg (ed:ELD:ask-h cfg))
  (ed:ELD:ask-side cfg)
)

;;; ---------- 대화창 ----------
(setq ed:ELD:*dcl*
  '("ed_eld : dialog {"
    "  label = \"입면 레벨 표시 (ED_ELD)\";"
    "  : boxed_column { label = \"기준\";"
    "    : radio_row { key = \"ref\";"
    "      : radio_button { key = \"rg\"; label = \"G.L - 기준점 ±0\"; }"
    "      : radio_button { key = \"re\"; label = \"E.L - 기준점 높이 입력\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"el0\"; label = \"기준점의 E.L 높이 (m)\"; edit_width = 10; fixed_width = true; }"
    "    }"
    "    : toggle { key = \"bmark\"; label = \"기준점에도 레벨 표시 (G.L±0 · E.L 기준 높이)\"; }"
    "  }"
    "  : boxed_column { label = \"층 표시\";"
    "    : radio_column { key = \"floor\";"
    "      : radio_button { key = \"fy\"; label = \"층 표시 - 기준점 다음부터 1F, 2F, 3F … 자동 (위 층, 아래 높이)\"; }"
    "      : radio_button { key = \"fo\"; label = \"높이만 - 기준점과 높이만 한 줄\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : radio_row { key = \"fl\";"
    "        : radio_button { key = \"ff\"; label = \"F.L\"; }"
    "        : radio_button { key = \"fs\"; label = \"S.L\"; }"
    "      }"
    "      : edit_box { key = \"nxt\"; label = \"다음 층 (처음 1F, B1 = 지하 1층)\"; edit_width = 5; fixed_width = true; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"모양\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 6; fixed_width = true; }"
    "      : text { label = \"A3 1/100 = 150, 1/50 = 75 (기호·선도 따라감)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : text { label = \"글자 쪽\"; }"
    "      : radio_row { key = \"side\";"
    "        : radio_button { key = \"sr\"; label = \"오른쪽\"; }"
    "        : radio_button { key = \"sl\"; label = \"왼쪽\"; }"
    "      }"
    "      : edit_box { key = \"dec\"; label = \"G.L 소수 자리\"; edit_width = 3; fixed_width = true; }"
    "    }"
    "  }"
    "  : text { key = \"ex\"; width = 72; }"
    "  : text { key = \"msg\"; width = 72; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"레벨 표시\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:ELD:*nodlg* 를 켬
(defun ed:ELD:no-dlg-p () (or ed:ELD:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 대화창 칸 → (cfg 다음층글자) (검사 없이)
(defun ed:ELD:dlg-grab (cfg)
  (setq cfg (ed:c1:cfg-set cfg "ref" (if (= (get_tile "ref") "re") "E" "G"))
        cfg (ed:c1:cfg-set cfg "floor" (if (= (get_tile "floor") "fo") "N" "Y"))
        cfg (ed:c1:cfg-set cfg "fl" (if (= (get_tile "fl") "fs") "S" "F"))
        cfg (ed:c1:cfg-set cfg "side" (if (= (get_tile "side") "sl") "L" "R"))
        cfg (ed:c1:cfg-set cfg "bmark" (if (= (get_tile "bmark") "0") "N" "Y")))
  (foreach k '("el0" "tht" "dec") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (list cfg (vl-string-trim " " (get_tile "nxt")))
)
;;; 값 검사 → 안내 글 / nil (문제 없음). g = dlg-grab 결과
(defun ed:ELD:dlg-check (g / cfg)
  (setq cfg (car g))
  (cond
    ((not (ed:ELD:pos (ed:c1:cfg-get cfg "tht"))) "문자 높이는 0보다 큰 숫자로 넣으세요.")
    ((and (= (ed:c1:cfg-get cfg "ref") "E") (not (distof (ed:c1:cfg-get cfg "el0") 2)))
      "E.L 높이는 숫자로 넣으세요 (m, 예 20.10).")
    ((and (= (ed:c1:cfg-get cfg "floor") "Y") (not (ed:ELD:fparse (cadr g))))
      "다음 층은 1 이상의 번호나 B1 처럼 넣으세요.")
    ((and (= (ed:c1:cfg-get cfg "ref") "G") (not (member (ed:c1:cfg-get cfg "dec") '("0" "1" "2" "3"))))
      "G.L 소수 자리는 0~3 으로 넣으세요.")
    (T nil))
)
;;; 칸 켜고 끄기 · 예 글자
(defun ed:ELD:dlg-sync (/ g c)
  (mode_tile "el0" (if (= (get_tile "ref") "re") 0 1))
  (mode_tile "fl" (if (= (get_tile "floor") "fo") 1 0))
  (mode_tile "nxt" (if (= (get_tile "floor") "fo") 1 0))
  (mode_tile "dec" (if (= (get_tile "ref") "re") 1 0))
  (setq g (ed:ELD:dlg-grab ed:ELD:*defaults*) c (car g))
  (set_tile "ex"
    (if (ed:ELD:dlg-check g)
      ""
      (strcat "예: " (if (ed:ELD:bmark-p c) (ed:ELD:show (car (ed:ELD:labels (ed:ELD:load-fix c) 0.0 T 1))) "(기준점 표시 없음)")
              " → " (ed:ELD:show (vl-string-right-trim " " (apply 'strcat (mapcar '(lambda (x) (if x (strcat x " ") ""))
                                                        (ed:ELD:labels (ed:ELD:load-fix c) 3000.0 nil (ed:ELD:fparse (cadr g))))))))))
)
;;; cfg → 대화창 칸. nx = 다음 층 번호
(defun ed:ELD:dlg-init (cfg nx)
  (set_tile "ref" (if (ed:ELD:el-p cfg) "re" "rg"))
  (set_tile "el0" (ed:ELD:str (ed:ELD:el0 cfg)))
  (set_tile "bmark" (if (ed:ELD:bmark-p cfg) "1" "0"))
  (set_tile "floor" (if (ed:ELD:floor-p cfg) "fy" "fo"))
  (set_tile "fl" (if (= (ed:c1:cfg-get cfg "fl") "S") "fs" "ff"))
  (set_tile "nxt" (ed:ELD:flabel nx))
  (set_tile "tht" (ed:ELD:str (ed:ELD:tht cfg)))
  (set_tile "side" (if (ed:ELD:left-p cfg) "sl" "sr"))
  (set_tile "dec" (itoa (ed:ELD:dec cfg)))
  (set_tile "msg" "")
  (foreach k '("ref" "bmark" "floor" "fl" "side" "el0" "tht" "dec" "nxt") (action_tile k "(ed:ELD:dlg-sync)"))
  (ed:ELD:dlg-sync)
)
;;; 대화창 → (cfg 다음층) (cfg 기억함) / nil (종료·열지 못함)
(defun ed:ELD:dlg (cfg nx / path id st g er)
  (setq path (ed:c1:dcl-write ed:ELD:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_eld" id))
    (progn
      (ed:ELD:dlg-init cfg nx)
      (action_tile "accept" "(setq g (ed:ELD:dlg-grab cfg) er (ed:ELD:dlg-check g)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_ELD] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (setq cfg (ed:ELD:load-fix (car g)))
      (ed:c1:cfg-save "ED_ELD" cfg)
      (list cfg (ed:ELD:fparse (cadr g)))))
)

;;; ---------- 설정·기준점 정하기 ----------
;;; fn0 다음 층 · first 실행 처음 (기준점을 정함)
;;;  → (cfg 기준점UCS/nil 다음층) / nil (취소, 처음인데 기준점 없이 Enter)
;;;  대화창 → 처음이면 명령창에서 기준점 (Enter = 대화창 다시). 스크립트 실행 중에는 대화창 대신 명령창 물음
(defun ed:ELD:setup (cfg fn0 first / d go res p)
  (if (ed:ELD:no-dlg-p)
    (progn
      (setq cfg (ed:ELD:ask-all cfg))
      (cond
        ((not first) (list cfg nil fn0))
        ((setq p (ed:ELD:ask-base cfg "끝")) (list cfg p fn0))))
    (progn
      (setq go T)
      (while go
        (setq d (ed:ELD:dlg cfg fn0))
        (cond
          ((null d) (setq go nil))
          ((not first) (setq go nil res (list (car d) nil (cond ((cadr d)) (fn0)))))
          (T
            (setq cfg (car d))
            (if (setq p (ed:ELD:ask-base cfg "대화창"))
              (setq go nil res (list cfg p (cond ((cadr d)) (fn0))))))))
      res))
)
;;; 점 물음에서 Enter → 대화창 다시 → 기준점 (Enter = 지금 기준점 그대로)
;;;  fn 지금 다음 층 → (cfg 새기준점UCS/nil 다음층) / nil (대화창 종료 = 명령 끝)
;;;  스크립트 실행 중에는 '대화창 다시 [예/종료]' (Enter = 종료) → 예면 명령창 설정 물음
(defun ed:ELD:again (cfg fn / k d p)
  (if (ed:ELD:no-dlg-p)
    (progn
      (initget "Y X")
      (setq k (getkword "\n대화창 다시 [예(Y)/종료(X)] <종료>: "))
      (if (= k "Y") (setq d (list (ed:ELD:ask-all cfg) fn))))
    (setq d (ed:ELD:dlg cfg fn)))
  (if d
    (progn
      (setq cfg (car d) p (ed:ELD:ask-base cfg "지금 기준점 그대로"))
      (list cfg p (cond ((cadr d)) (fn)))))
)
;;; 다음 층 번호 묻기 → 번호 (Enter·잘못된 값 = 그대로)
(defun ed:ELD:ask-n (n / s v)
  (setq s (getstring (strcat "\n다음 층 번호 (예 3 = 3F, B1 = 지하 1층) <" (ed:ELD:flabel n) ">: ")))
  (cond
    ((= (vl-string-trim " " s) "") n)
    ((setq v (ed:ELD:fparse s)) (ed:c1:say (strcat "  → 다음 층 " (ed:ELD:flabel v))) v)
    (T (ed:c1:say "  → 층 번호를 읽지 못했습니다 (예 3, B1). 그대로 둡니다.") n))
)

;;; ---------- 명령 ----------
(defun c:ED_ELD (/ *error* st cfg r bu fn p v lb run n fail)
  (defun *error* (msg)
    (redraw)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ELD] 오류: " msg)))
    (princ))
  ;; E.L 높이는 기억하지 않음 — 실행마다 0 에서
  (setq cfg (ed:c1:cfg-set (ed:ELD:load) "el0" "0"))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq n 0 fail 0 run T fn 1)
  (cond
    ((not (ed:ELD:flat-p))
      (ed:c1:say "[ED_ELD] 현재 UCS 의 Z 축이 기울어져 있습니다. 평면 UCS(예: UCS → 표준)에서 다시 실행하세요.")
      (setq run nil))
    ;; 대화창이 먼저 (종료 = 끝) → 기준점 지정 → (기준점에도 레벨 표시면) 기준점 표시부터
    ((setq v (ed:ELD:setup cfg 1 T))
      (setq cfg (nth 0 v) bu (nth 1 v) fn (nth 2 v) r (if (ed:ELD:bmark-p cfg) (list bu T)))
      (ed:c1:say (strcat "[ED_ELD] " (ed:ELD:head cfg))))
    (T (setq run nil)))
  (while run
    ;; r = (점 기준점표시) 가 있으면 먼저 그림 (새 기준점 = 기준점 표시)
    (if r
      (progn
        (if (setq lb (ed:ELD:mark (car r) bu cfg (cadr r) fn))
          (progn
            (setq n (1+ n))
            (ed:c1:say (strcat "  → " (ed:ELD:show (car lb)) (if (cadr lb) (strcat " · " (ed:ELD:show (cadr lb))) "")))
            (if (and (not (cadr r)) (ed:ELD:floor-p cfg)) (setq fn (ed:ELD:fnext fn))))
          (progn (setq fail (1+ fail)) (ed:c1:say "  → 만들지 못했습니다.")))
        (setq r nil)))
    (initget "S N B")
    (setq p (getpoint (strcat "\n" (if (ed:ELD:floor-p cfg) (strcat (ed:ELD:flabel fn) " ") "")
                              "레벨 표시할 점 지정 또는 [대화창(S)/층 번호(N)/기준점(B)] <대화창>: ")))
    (cond
      ;; Enter = 대화창 다시 → 기준점 (Enter = 그대로, 새 기준점이면 기준점 표시부터). 대화창 종료 = 끝
      ((null p)
        (if (setq v (ed:ELD:again cfg fn))
          (progn
            (setq cfg (nth 0 v) fn (nth 2 v))
            (if (nth 1 v) (setq bu (nth 1 v) r (if (ed:ELD:bmark-p cfg) (list bu T))))
            (ed:c1:say (strcat "[ED_ELD] " (ed:ELD:head cfg))))
          (setq run nil)))
      ;; 대화창 다시 — 설정만 바꾸고 기준점은 그대로 (종료 = 끝)
      ((= p "S")
        (if (setq v (ed:ELD:setup cfg fn nil))
          (progn
            (setq cfg (nth 0 v) fn (nth 2 v))
            (ed:c1:say (strcat "[ED_ELD] " (ed:ELD:head cfg))))
          (setq run nil)))
      ((= p "N") (setq fn (ed:ELD:ask-n fn)))
      ;; 새 기준점 (Enter = 지금 기준점 그대로) → (기준점에도 레벨 표시면) 기준점 표시 · 1F 부터
      ((= p "B")
        (if (setq v (ed:ELD:ask-base cfg "지금 기준점 그대로")) (setq bu v fn 1 r (if (ed:ELD:bmark-p cfg) (list bu T)))))
      (T (setq r (list p nil)))))
  (if (> (+ n fail) 0) (ed:c1:report "ED_ELD" n 0 fail))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 입면 레벨 표시 로드 완료 — 명령: ED_ELD")
(princ)
