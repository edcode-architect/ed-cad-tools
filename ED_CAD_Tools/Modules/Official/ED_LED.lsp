;;;@ID        ED_LED
;;;@이름      지시선 문자
;;;@분류      Dimension
;;;@명령      ED_LED
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 대화창의 문자 높이 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.9 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 머리말만 — @상태 CAD 실행 검증, @분류 Dimension (치수 묶음, 동작 같음, 관리자 2026-11-24) / 0.1.1 화살표 모양을 CAD 치수 스타일 목록과 같은 20가지로 (닫힌 공백·닫힘·기울기·열기·원점 표시기 1·2·직각·공백 점·작은 공백 점·상자·채워진 상자·데이텀 삼각형 2종·적분 더함, 모양마다 크기 기억, 관리자 2026-11-24) / 0.1.0 최초 — 1번 점 → 2번 점 → 직교 켜고 길이(또는 끝점) → 명령창에 문자 → 끝. 지시선(LEADER) + 문자(TEXT, 왼→오른 중간 왼쪽 / 오른→왼 중간 오른쪽, 지시선 끝에). 설정 대화창(화살표 모양·모양별 크기·치수 축척·문자 높이·폭·스타일·레이어)은 첫 점 빈 Enter (관리자 2026-11-24)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 지시선과 문자를 한 번에 씁니다 (참고 도면 D:\Temp\led.dwg).
;;; 사용법 : ED_LED → 시작 줄에 지금 설정(문자 높이·폭·레이어)
;;;          → 1번 점(화살표 끝) 지정 <설정> — 빈 Enter = 설정 대화창, 확인·취소 뒤 다시 1번 점
;;;          → 2번 점(꺾는 점) 지정 (직교 끔)
;;;          → 직교 켜짐, 길이 입력 또는 끝점 지정 <지난 길이> → 지시선이 그려짐
;;;          → 명령창에 문자 입력 → 문자가 지시선 끝에 생기고 끝 (빈 Enter = 지시선만 남기고 끝)
;;; 방향   : 끝점이 2번 점의 오른쪽이면 문자 정렬 '중간 왼쪽', 왼쪽이면 '중간 오른쪽'. 정렬점 = 지시선 끝
;;;          길이만 넣었거나(Enter 포함) 위·아래로 찍으면 1번 → 2번 점 방향(오른쪽/왼쪽)을 따름
;;; 지시선 : LEADER 객체(주석 없음). 화살표 모양 20가지(CAD 목록과 같음), 실제 크기 = 화살표 크기 × 치수 축척 (기본 2 × 100 = 200)
;;;          색은 ByLayer. 지금 치수 스타일에 객체별 재지정으로 넣고, 치수 변수는 끝나면 되돌림
;;; 문자   : 높이(기본 175)·폭(기본 0.8)·스타일(기본 돋움 — 도면에 없으면 현재 문자 스타일)
;;;          대화창에서 치수 축척을 바꾸면 문자 높이도 같은 비율로 바뀜 (100 → 50 이면 175 → 87.5)
;;; 레이어 : 문자 TEX, 지시선 DIM (기본값, 비우면 현재 레이어, 도면에 없으면 만듦)
;;; 기억   : 모든 설정과 지난 길이, 화살표 크기는 모양마다 따로 기억
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다. 문자 입력 중 ESC = 지시선도 지움
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LED: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LED — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값) — 참고 도면 led.dwg 기준 (관리자 2026-11-24)
;;;  arrow : 화살표 모양 코드 / asz-<모양> : 그 모양의 화살표 크기 (출력 mm, 모양마다 따로 기억)
;;;  dsc   : 치수 축척 (실제 화살표 = 크기 × 축척. 기본 100 → 닫힌 채움 2 × 100 = 200)
;;;  th·tw : 문자 높이(도면 단위, 축척 100 에 175)·폭 / style : 문자 스타일 (없으면 현재 스타일)
;;;  tlay·llay : 문자·지시선 레이어 (빈 값 = 현재 레이어) / len : 지난 길이 (3번 점에서 Enter)
;;; 화살표 모양: (코드 DIMLDRBLK값 이름) — CAD 치수 스타일 화살표 목록과 같은 20가지, 같은 순서 (0.1.1)
;;;  "." = 닫힌 채움(기본 화살표). 코드 "closed" 는 0.1.0 부터 닫힌 채움 (기억한 설정과 맞춤)
(setq ed:LED:*arrows*
  '(("closed" "." "닫힌 채움") ("closedblank" "_CLOSEDBLANK" "닫힌 공백") ("closedline" "_CLOSED" "닫힘")
    ("dot" "_DOT" "점") ("archtick" "_ARCHTICK" "건축 눈금") ("oblique" "_OBLIQUE" "기울기")
    ("open" "_OPEN" "열기") ("origin" "_ORIGIN" "원점 표시기") ("origin2" "_ORIGIN2" "원점 표시기 2")
    ("open90" "_OPEN90" "직각") ("open30" "_OPEN30" "30도 열기") ("dotsmall" "_DOTSMALL" "작은 점")
    ("dotblank" "_DOTBLANK" "공백 점") ("dotsmallblank" "_SMALL" "작은 공백 점") ("box" "_BOXBLANK" "상자")
    ("boxfilled" "_BOXFILLED" "채워진 상자") ("datum" "_DATUMBLANK" "데이텀 삼각형")
    ("datumfilled" "_DATUMFILLED" "채워진 데이텀 삼각형") ("integral" "_INTEGRAL" "적분") ("none" "_NONE" "없음")))

;;; 화살표 크기 asz-<코드> 는 모양마다 하나씩, 기본 모두 2
(setq ed:LED:*defaults*
  (append
    '(("arrow" . "closed") ("dsc" . "100") ("th" . "175") ("tw" . "0.8") ("style" . "돋움")
      ("tlay" . "TEX") ("llay" . "DIM") ("len" . "250"))
    (mapcar '(lambda (a) (cons (strcat "asz-" (car a)) "2")) ed:LED:*arrows*)))

;;; 지시선을 그리는 동안 잠시 바꾸는 시스템 변수 (끝나면 되돌림)
(setq ed:LED:*dimvars* '("DIMLDRBLK" "DIMSCALE" "DIMASZ" "DIMCLRD" "CLAYER"))
(setq ed:LED:*clrd* 256)   ; 지시선·화살표 색 = ByLayer

;;; 실행 중 상태 (*error* 가 알아야 하는 것)
(setq ed:LED:*ldr* nil      ; 방금 그린 지시선 (문자 입력 중 ESC 면 지움)
      ed:LED:*dsave* nil)   ; 바꾸기 전 치수 변수

;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 consp nil 오류
(defun ed:LED:at (lst i) (if lst (nth i lst)))

;;; 숫자 → 필요한 소수 자리만 (ED_TN 방식)
(defun ed:LED:num-str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (vl-string-right-trim "." s))
    s)
)

;;; 0보다 큰 숫자 글자면 그 값, 아니면 nil
(defun ed:LED:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)

;;; 지정 레이어 확인 — 빈 이름이면 현재 레이어, 도면에 없으면 만듦 (ED_TBN 방식)
(defun ed:LED:layer (name)
  (if (or (null name) (= name ""))
    (getvar "CLAYER")
    (progn
      (if (not (tblsearch "LAYER" name))
        (vl-catch-all-apply 'vla-Add
          (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) name)))
      name))
)

(defun ed:LED:lay-label (v) (if (= v "") "현재 레이어" v))

;;; 화살표 모양 레코드 (없는 코드면 닫힌 채움)
(defun ed:LED:arrow (cfg / r)
  (cond ((assoc (ed:c1:cfg-get cfg "arrow") ed:LED:*arrows*)) ((car ed:LED:*arrows*)))
)
(defun ed:LED:asz-key (code) (strcat "asz-" code))
;;; 지금 모양의 화살표 크기 (출력 mm)
(defun ed:LED:asz (cfg)
  (cond ((ed:LED:pos (ed:c1:cfg-get cfg (ed:LED:asz-key (car (ed:LED:arrow cfg)))))) (2.0))
)

;;; 문자 스타일 이름 — 설정 스타일이 도면에 없으면 현재 문자 스타일
(defun ed:LED:style (cfg / s)
  (setq s (ed:c1:cfg-get cfg "style"))
  (if (and s (/= s "") (tblsearch "STYLE" s)) s (getvar "TEXTSTYLE"))
)

;;; 도면의 문자 스타일 이름 목록 (모양 파일 스타일·이름 없는 스타일 뺌)
(defun ed:LED:styles (/ r out)
  (setq r (tblnext "STYLE" T))
  (while r
    (if (and (/= (cdr (assoc 2 r)) "") (= 0 (logand 1 (cdr (assoc 70 r)))))
      (setq out (cons (cdr (assoc 2 r)) out)))
    (setq r (tblnext "STYLE")))
  (reverse out)
)

;;; 시작 줄 (문자 높이·폭·레이어만 — 관리자 2026-11-24)
(defun ed:LED:key (cfg)
  (strcat "문자 높이 " (ed:c1:cfg-get cfg "th") ", 폭 " (ed:c1:cfg-get cfg "tw")
          ", 레이어 문자 " (ed:LED:lay-label (ed:c1:cfg-get cfg "tlay"))
          " · 지시선 " (ed:LED:lay-label (ed:c1:cfg-get cfg "llay")))
)

;;; ---------- 설정 ----------
;;; 값 바로잡기 (읽을 때·대화창 뒤) — 숫자가 아니면 기본값
(defun ed:LED:load-fix (cfg / k)
  (if (not (assoc (ed:c1:cfg-get cfg "arrow") ed:LED:*arrows*)) (setq cfg (ed:c1:cfg-set cfg "arrow" "closed")))
  (foreach k (append '("dsc" "th" "tw" "len") (mapcar '(lambda (a) (ed:LED:asz-key (car a))) ed:LED:*arrows*))
    (if (null (ed:LED:pos (ed:c1:cfg-get cfg k)))
      (setq cfg (ed:c1:cfg-set cfg k (cdr (assoc k ed:LED:*defaults*))))))
  cfg
)
(defun ed:LED:load () (ed:LED:load-fix (ed:c1:cfg-load "ED_LED" ed:LED:*defaults*)))

;;; ---------- 계산 ----------
;;; 끝점 구하기 (UCS 점). p3 = 찍은 점 또는 nil(Enter), len = 지난 길이
;;;  → (끝점 방향 길이)  방향 1 = 오른쪽(문자 중간 왼쪽), -1 = 왼쪽(문자 중간 오른쪽)
;;;  찍은 점이 옆쪽이면 그 쪽, 위·아래(또는 Enter)면 1번 → 2번 점 방향을 따름 (같은 x 면 오른쪽)
;;;  길이 = 찍은 점까지 가로·세로 중 큰 쪽 (직교로 찍으면 거리와 같음)
(defun ed:LED:tail (p1 p2 p3 len / dx dy d dir)
  (setq dx 0.0 dy 0.0 d 0.0)
  (if p3 (setq dx (- (car p3) (car p2)) dy (- (cadr p3) (cadr p2)) d (max (abs dx) (abs dy))))
  (if (< d 1e-6) (setq d len dx 0.0 dy 0.0))
  (setq dir (cond ((> (abs dx) (abs dy)) (if (< dx 0.0) -1 1))
                  ((< (- (car p2) (car p1)) -1e-9) -1)
                  (T 1)))
  (list (list (+ (car p2) (* dir d)) (cadr p2) (cond ((caddr p2)) (0.0))) dir d)
)

;;; ---------- 그리기 ----------
;;; 치수 변수 되돌리기 (DIMLDRBLK 가 빈 값이면 '.' = 닫힌 채움 — 빈 값은 setvar 가 받지 않음)
(defun ed:LED:dim-restore (/ v)
  (foreach p ed:LED:*dsave*
    (setq v (cdr p))
    (if (and (= (car p) "DIMLDRBLK") (= v "")) (setq v "."))
    (vl-catch-all-apply 'setvar (list (car p) v)))
  (setq ed:LED:*dsave* nil)
)

;;; 지시선(LEADER, 주석 없음) 그리기 — p1 p2 p3 는 UCS 점. 만든 객체 또는 nil
;;;  지금 치수 스타일에 화살표 모양·크기·축척·색을 잠시 넣고 LEADER 명령 → 객체별 재지정으로 남음
(defun ed:LED:leader (p1 p2 p3 cfg / ar e0 e r)
  (setq ar (ed:LED:arrow cfg)
        ed:LED:*dsave* (mapcar '(lambda (v) (cons v (getvar v))) ed:LED:*dimvars*))
  (setq r (vl-catch-all-apply 'setvar (list "CLAYER" (ed:LED:layer (ed:c1:cfg-get cfg "llay")))))
  (if (vl-catch-all-error-p r) (ed:c1:say "  지시선 레이어를 현재로 할 수 없어(동결 등) 현재 레이어에 그립니다."))
  (setvar "DIMLDRBLK" (cadr ar))
  (setvar "DIMSCALE" (cond ((ed:LED:pos (ed:c1:cfg-get cfg "dsc"))) (100.0)))
  (setvar "DIMASZ" (ed:LED:asz cfg))
  (setvar "DIMCLRD" ed:LED:*clrd*)
  (setq e0 (entlast))
  (command "_.LEADER" "_non" p1 "_non" p2 "_non" p3 "" "" "_N")
  (ed:LED:dim-restore)
  (setq e (entlast))
  (if (and e (not (equal e e0)) (= (cdr (assoc 0 (entget e))) "LEADER")) e)
)

;;; 문자 (TEXT) — p 는 UCS 점(지시선 끝), dir 1 = 중간 왼쪽 / -1 = 중간 오른쪽. 만든 객체 또는 nil
;;;  회전 = 지금 UCS 의 X 방향 (가로로 그린 지시선과 나란히)
(defun ed:LED:text (p dir s cfg / pw ang)
  (setq pw (trans p 1 0)
        ang (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
  (entmakex (list '(0 . "TEXT") (cons 8 (ed:LED:layer (ed:c1:cfg-get cfg "tlay")))
                  (cons 7 (ed:LED:style cfg)) (cons 10 pw) (cons 11 pw)
                  (cons 40 (cond ((ed:LED:pos (ed:c1:cfg-get cfg "th"))) (175.0)))
                  (cons 41 (cond ((ed:LED:pos (ed:c1:cfg-get cfg "tw"))) (1.0)))
                  (cons 1 s) (cons 50 ang) (cons 72 (if (< dir 0) 2 0)) '(73 . 2)))
)

;;; ---------- 대화창 ----------
;;;  첫 점에서 빈 Enter 로 엶. [확인] = 기억하고 1번 점으로 / [닫기] = 그대로 1번 점으로
(setq ed:LED:*dcl*
  '("ed_led : dialog {"
    "  label = \"지시선 문자 설정 (ED_LED)\";"
    "  : boxed_column { label = \"지시선\";"
    "    : popup_list { key = \"arrow\"; label = \"화살표 모양\"; width = 40; fixed_width = true; }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"asz\"; label = \"화살표 크기\"; edit_width = 6; fixed_width = true; }"
    "      : edit_box { key = \"dsc\"; label = \"치수 축척\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "    : text { key = \"aszt\"; width = 52; }"
    "  }"
    "  : boxed_column { label = \"문자\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"th\"; label = \"문자 높이\"; edit_width = 8; fixed_width = true; }"
    "      : edit_box { key = \"tw\"; label = \"문자 폭\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "    : popup_list { key = \"style\"; label = \"문자 스타일\"; width = 40; fixed_width = true; }"
    "    : text { key = \"tht\"; width = 52; }"
    "    : text { key = \"tht2\"; width = 52; }"
    "  }"
    "  : boxed_column { label = \"레이어 (비우면 현재 레이어, 도면에 없으면 만듦)\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"tlay\"; label = \"문자\"; edit_width = 12; fixed_width = true; }"
    "      : edit_box { key = \"llay\"; label = \"지시선\"; edit_width = 12; fixed_width = true; }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 12; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:LED:*nodlg* 를 켬
(defun ed:LED:no-dlg-p () (or ed:LED:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 대화창이 열려 있는 동안의 상태 (ed:LED:dlg 가 채우고 닫을 때 비움)
;;;  *dcfg* 고치는 중인 설정 / *dcur* 보이는 화살표 모양 / *ds0* 지난 치수 축척 / *dsty* 스타일 목록
(setq ed:LED:*dcfg* nil ed:LED:*dcur* nil ed:LED:*ds0* nil ed:LED:*dsty* nil)

;;; 실제 화살표 크기 안내
(defun ed:LED:dlg-aszt (/ a d)
  (setq a (ed:LED:pos (get_tile "asz")) d (ed:LED:pos (get_tile "dsc")))
  (set_tile "aszt"
    (cond ((= ed:LED:*dcur* "none") "(화살표 없음)")
          ((and a d) (strcat "실제 화살표 크기 = " (ed:LED:num-str a) " × " (ed:LED:num-str d)
                             " = " (ed:LED:num-str (* a d)) "  (크기는 모양마다 따로 기억)"))
          (T "(화살표 크기·치수 축척을 확인하세요)")))
)

;;; 화살표 모양을 바꿈 — 보던 모양의 크기를 그 모양에 넣어 두고, 새 모양의 기억된 크기를 보임
(defun ed:LED:dlg-arrow (/ r)
  (if (ed:LED:pos (get_tile "asz"))
    (setq ed:LED:*dcfg* (ed:c1:cfg-set ed:LED:*dcfg* (ed:LED:asz-key ed:LED:*dcur*) (vl-string-trim " " (get_tile "asz")))))
  (if (setq r (ed:LED:at ed:LED:*arrows* (atoi (get_tile "arrow")))) (setq ed:LED:*dcur* (car r)))
  (set_tile "asz" (ed:c1:cfg-get ed:LED:*dcfg* (ed:LED:asz-key ed:LED:*dcur*)))
  (mode_tile "asz" (if (= ed:LED:*dcur* "none") 1 0))
  (ed:LED:dlg-aszt)
)

;;; 치수 축척을 바꿈 — 문자 높이도 같은 비율로 (관리자 2026-11-24 Q5)
(defun ed:LED:dlg-dsc (/ v h)
  (setq v (ed:LED:pos (get_tile "dsc")))
  (if (and v ed:LED:*ds0* (not (equal v ed:LED:*ds0* 1e-9)))
    (progn
      (if (setq h (ed:LED:pos (get_tile "th")))
        (set_tile "th" (ed:LED:num-str (* h (/ v ed:LED:*ds0*)))))
      (setq ed:LED:*ds0* v)))
  (ed:LED:dlg-aszt)
)

;;; 창 처음 그리기 — 설정은 ed:LED:*dcfg* 에서 읽음
(defun ed:LED:dlg-init (/ i b x cfg cur sty)
  (setq cfg ed:LED:*dcfg* cur (car (ed:LED:arrow cfg)) sty (ed:LED:styles))
  (setq ed:LED:*dcur* cur ed:LED:*ds0* (ed:LED:pos (ed:c1:cfg-get cfg "dsc")) ed:LED:*dsty* sty)
  (start_list "arrow") (mapcar 'add_list (mapcar 'caddr ed:LED:*arrows*)) (end_list)
  (setq i 0 b 0)
  (foreach x ed:LED:*arrows* (if (= (car x) cur) (setq b i)) (setq i (1+ i)))
  (set_tile "arrow" (itoa b))
  (start_list "style") (mapcar 'add_list sty) (end_list)
  (setq i 0 b nil)
  (foreach x sty (if (= (strcase x) (strcase (ed:LED:style cfg))) (setq b i)) (setq i (1+ i)))
  (if (and sty b) (set_tile "style" (itoa b)))
  (set_tile "asz" (ed:c1:cfg-get cfg (ed:LED:asz-key cur)))
  (mode_tile "asz" (if (= cur "none") 1 0))
  (foreach x '("dsc" "th" "tw" "tlay" "llay") (set_tile x (ed:c1:cfg-get cfg x)))
  (set_tile "tht" "치수 축척을 바꾸면 문자 높이도 같은 비율로 바뀝니다")
  (set_tile "tht2" "예: 치수 축척 100 → 50 이면 문자 높이 175 → 87.5")
  (set_tile "msg" "")
  (ed:LED:dlg-aszt)
  (action_tile "arrow" "(ed:LED:dlg-arrow)")
  (action_tile "asz" "(ed:LED:dlg-aszt)")
  (action_tile "dsc" "(ed:LED:dlg-dsc)")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:LED:dlg-grab (/ c x)
  (setq c (ed:c1:cfg-set ed:LED:*dcfg* "arrow" ed:LED:*dcur*))
  (setq c (ed:c1:cfg-set c (ed:LED:asz-key ed:LED:*dcur*) (vl-string-trim " " (get_tile "asz"))))
  (foreach x '("dsc" "th" "tw" "tlay" "llay") (setq c (ed:c1:cfg-set c x (vl-string-trim " " (get_tile x)))))
  (if (setq x (ed:LED:at ed:LED:*dsty* (atoi (get_tile "style")))) (setq c (ed:c1:cfg-set c "style" x)))
  c
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:LED:dlg-check (c)
  (cond
    ((null (ed:LED:pos (ed:c1:cfg-get c (ed:LED:asz-key (ed:c1:cfg-get c "arrow")))))
      "화살표 크기는 0보다 큰 숫자로 넣으세요.")
    ((null (ed:LED:pos (ed:c1:cfg-get c "dsc"))) "치수 축척은 0보다 큰 숫자로 넣으세요.")
    ((null (ed:LED:pos (ed:c1:cfg-get c "th"))) "문자 높이는 0보다 큰 숫자로 넣으세요.")
    ((null (ed:LED:pos (ed:c1:cfg-get c "tw"))) "문자 폭은 0보다 큰 숫자로 넣으세요.")
    ((vl-some '(lambda (k) (and (/= (ed:c1:cfg-get c k) "") (not (snvalid (ed:c1:cfg-get c k))))) '("tlay" "llay"))
      "레이어 이름에 쓸 수 없는 글자가 있습니다.")
    (T nil))
)

;;; 확인 버튼
(defun ed:LED:dlg-ok (/ c er)
  (setq c (ed:LED:dlg-grab) er (ed:LED:dlg-check c))
  (if er (set_tile "msg" er) (progn (setq ed:LED:*dcfg* c) (done_dialog 1)))
)

;;; 대화창 → 고친 cfg (기억함) / nil (취소) / "FAIL" (열지 못함)
(defun ed:LED:dlg (cfg / path id st r)
  (setq path (ed:c1:dcl-write ed:LED:*dcl*) st -1 id -1 ed:LED:*dcfg* cfg)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_led" id))
    (progn
      (setq r (vl-catch-all-apply 'ed:LED:dlg-init nil))
      (if (vl-catch-all-error-p r) (set_tile "msg" (strcat "내부 오류 (창 그리기): " (vl-catch-all-error-message r))))
      (action_tile "accept"
        "(if (vl-catch-all-error-p (setq r (vl-catch-all-apply 'ed:LED:dlg-ok nil))) (set_tile \"msg\" (strcat \"내부 오류 (버튼): \" (vl-catch-all-error-message r))))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (progn (ed:c1:say "[ED_LED] 대화창을 열 수 없습니다.") (setq st -2)))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1) (setq cfg ed:LED:*dcfg*))
  (setq ed:LED:*dcfg* nil ed:LED:*dcur* nil ed:LED:*ds0* nil ed:LED:*dsty* nil)
  (cond
    ((= st 1)
      (setq cfg (ed:LED:load-fix cfg))
      (ed:c1:cfg-save "ED_LED" cfg)
      cfg)
    ((= st -2) "FAIL"))
)

;;; ---------- 명령 ----------
(defun c:ED_LED (/ *error* st cfg c2 run p1 p2 p3 r ld tx s n)
  (defun *error* (msg)
    (redraw)
    (ed:LED:dim-restore)
    ;; 문자 입력 중 ESC = 방금 그린 지시선도 지움
    (if (and ed:LED:*ldr* (entget ed:LED:*ldr*)) (entdel ed:LED:*ldr*))
    (setq ed:LED:*ldr* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LED] 오류: " msg)))
    (princ))
  (setq ed:LED:*ldr* nil ed:LED:*dsave* nil n 0)
  (setq cfg (ed:LED:load))
  (setq st (ed:c1:begin '("CMDECHO" "ORTHOMODE")))
  (setvar "CMDECHO" 0)
  (ed:c1:say (strcat "[ED_LED] 지시선 문자 — " (ed:LED:key cfg)))
  ;; 1번 점 — 빈 Enter = 설정 대화창 (확인·취소 뒤 다시 1번 점). 스크립트 실행 중 빈 Enter = 끝
  (setq run T)
  (while run
    (setq p1 (getpoint (strcat "\n[ED_LED] 1번 점(화살표 끝) 지정 <설정>: ")))
    (cond (p1 (setq run nil))
          ((ed:LED:no-dlg-p) (setq run nil))
          ((= (setq c2 (ed:LED:dlg cfg)) "FAIL") (setq run nil))
          (c2 (setq cfg c2) (ed:c1:say (strcat "  " (ed:LED:key cfg))))))
  ;; 2번 점 — 직교 끔
  (if p1
    (progn
      (setvar "ORTHOMODE" 0)
      (setq p2 (getpoint p1 "\n2번 점(꺾는 점) 지정: "))
      (if (and p2 (equal (list (car p1) (cadr p1)) (list (car p2) (cadr p2)) 1e-9))
        (progn (ed:c1:say "  1번 점과 같은 점입니다. 끝냅니다.") (setq p2 nil)))))
  ;; 3번 점 — 직교 켬, 길이 입력 또는 끝점 (Enter = 지난 길이)
  (if p2
    (progn
      (setvar "ORTHOMODE" 1)
      (grdraw p1 p2 -1 1)
      (setq p3 (getpoint p2 (strcat "\n길이 입력 또는 끝점 지정 <" (ed:c1:cfg-get cfg "len") ">: ")))
      (redraw)
      (setq r (ed:LED:tail p1 p2 p3 (ed:LED:pos (ed:c1:cfg-get cfg "len"))))
      (setq cfg (ed:c1:cfg-set cfg "len" (ed:LED:num-str (caddr r))))
      (ed:c1:cfg-save "ED_LED" cfg)
      (setq ld (ed:LED:leader p1 p2 (car r) cfg))
      (if ld
        (progn
          (setq n 1 ed:LED:*ldr* ld)
          ;; 문자 — 명령창에 입력 (Q3), 빈 Enter = 지시선만
          (setq s (getstring T "\n문자 입력 <지시선만>: "))
          (setq ed:LED:*ldr* nil)
          (if (/= s "")
            (if (not (setq tx (ed:LED:text (car r) (cadr r) s cfg)))
              (ed:c1:say "  문자를 만들지 못했습니다."))))
        (ed:c1:say "  지시선을 만들지 못했습니다."))))
  (if p2 (ed:c1:report "ED_LED" n 0 (- 1 n)))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 지시선 문자 로드 완료 — 명령: ED_LED")
(princ)
