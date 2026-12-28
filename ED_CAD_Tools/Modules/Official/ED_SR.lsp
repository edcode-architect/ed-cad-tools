;;;@ID        ED_SR
;;;@이름      도곽 등록
;;;@분류      Sheet
;;;@명령      ED_SR
;;;@유형      B
;;;@버전      0.2.10
;;;@기준버전  0.2.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.10 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.2.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.3 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.2.2 SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.2.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-21, 동작 같음) / 0.2.0 도면 영역(표제란을 뺀 그림 영역) 지정 추가 - 새 도곽 등록 때 용지 영역 다음에 묻고(Enter = 없음), 창의 [도면 영역...] 으로 나중에 지정·지움. 등록 한 줄의 설정 da= 로 저장하며 ED_M2F(도곽 가운데로 옮기기)만 씀 - 출력(ESP)·파일 분리(SDW) 등은 읽지 않음. 영역 보기에 하늘색으로 그림 (관리자 2026-11-21) / 0.1.14 새 도곽 등록·칸 다시 지정을 마치면 바로 ED_SHEET 에 저장 (창에서 [종료]·닫기·ESC 로 등록이 사라지던 문제, 관리자 2026-11-18), 칸 다시 지정에서 도곽을 선택하지 않으면 오류로 창이 닫히던 결함 고침 / 0.1.13 주석만 바꿈 - 다른 기능 이름 GSP·GSN → ESP·EDN (동작 같음, 관리자 2026-11-18) / 0.1.12 머리말만 바꿈 - @상태 CAD 실행 검증 (관리자 화면 확인, 확인표 1 도곽·출력 2026-11-13, 동작 같음) / 0.1.11 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.10 도곽 공통 SH (검증 GSP-3): 배치 이름의 . # [ ] @ 를 글자 그대로 비교 (그 배치 도곽을 놓치거나 다른 배치 도곽을 잡던 결함), 화면 문구 '고르다' → '선택' 꼴·주석의 개인 리습 이름 → 일반 표현 (검증 1단계 Q2·Q3) / 0.1.9 @상태를 '구현 완료' 로 내림 - 0.1.8 등은 문자열만 바뀐 판이라 시험을 거쳐 다시 승격 (관리자 결정 J4 2026-11-06), 코드는 같음
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 도곽(블록·외부참조 또는 특정 문자)과 그 안의 칸(번호·도면명·기타1~4·축척 칸 2개)을 등록합니다.
;;; 사용법 : ED_SR → 대화창 → [새 도곽 등록...] → 도곽 블록(또는 기준 문자) 고르기
;;;          → 용지 영역 두 모서리 (Enter = 블록 외곽) → 도면 영역 두 모서리 (Enter = 없음)
;;;          → 칸마다 두 모서리 (Enter = 건너뜀, A = 도곽 속성, K = 영역 안 속성 블록) → 바로 저장 ([확인] = 창의 나머지 값도 저장)
;;; 출력 용지 : 등록할 때 축척 칸 숫자로 정함 (없으면 용지 영역 크기, 그래도 없으면 물음). 창의 [출력 용지] 에서 A0~A4 로 바꿈
;;;             예) A1 크기로 그린 도곽을 A3 에 출력 → [출력 용지] A3. 도곽 축척 = 블록 X 축척 × (용지 영역 ÷ 출력 용지)
;;; 칸 다시 지정 : Enter = 그대로 둠, X = 지움. 영역 보기 : 용지(초록)·칸(빨강)·도면 영역(하늘색)을 화면에 잠시 그림
;;; 도면 영역 : 표제란을 뺀 그림 그리는 영역. ED_M2F(도곽 가운데로 옮기기)가 이 영역 가운데에 도면을 놓음.
;;;             출력(ESP)·파일 분리(SDW)·번호(EDN) 등 다른 도곽 기능은 쓰지 않음 (용지 영역만 씀). 창의 [도면 영역...] = 다시 지정·지움(X)
;;; 찾기·정렬 : 순서(위→아래 등 4가지)·기준점(기본 왼쪽 아래)·줄 오차·칸 문자 판정(기본 문자 중심)
;;; 기억   : 모두 ED_SHEET.txt (ED_EDN·SL 도 같은 등록을 씀). 새 등록·칸 다시 지정은 마치면 바로 저장, 그 밖의 값은 [확인] 때 저장 ([종료] = 그 값만 버림)
;;; 도면   : 바꾸지 않습니다 (등록만)
;;; 외부참조 도곽 : 칸 값은 외부참조 안의 문자로 읽음 (외부참조 안 블록에 든 문자는 읽지 않음)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [도곽 공통 SH]는 ED_SR·EDN·SL·ESP·SX·SDW 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;; [도곽 등록 창 SHR]은 ED_SR 에만 있습니다. 다른 기능의 [도곽 등록...] 버튼은 ED_SR 을 부릅니다
;;;   (ED_SR 이 로드돼 있지 않으면 "ED_SR 을 먼저 불러오세요" 안내).
;;; 도곽 등록은 ED_SHEET.txt 한 곳에 저장되고 모든 도곽 기능이 함께 씁니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SR: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SR — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:SR:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
;;;  · 하는 일: 도곽 찾기(모형 + 모든 배치) → 정렬 → 칸 읽기 → 칸 쓰기(기존 문자 내용만 바꿈 / 비면 TXT 레이어에 새로)
;;;  ED_SHEET.txt (모두 기억함)
;;;    reg1~reg8 = 등록 한 개를 한 줄로:  종류|이름|기준축척|용지영역|켬|칸들
;;;      종류  B = 블록(외부참조 포함, 동적 블록은 원래 이름) / T = 특정 문자 (이름 = 문자 내용)
;;;      기준축척 = 등록한 도곽이 1:1 용지 크기면 1, 1:100 크기로 그렸으면 100 → 도곽 축척 = X 축척 × 기준축척
;;;      용지영역 = 기준 좌표계(블록 정의 / 문자 삽입점 기준) x1,y1,x2,y2
;;;      칸들 = ; 로 나눔. 칸 = 키~방식~자료 (키 no 번호 · nm 도면명 · e1~e4 기타 · s1·s2 축척 칸)
;;;               방식 R = 영역 x1,y1,x2,y2 / A = 도곽 속성 태그 / K = 영역 안 속성 블록 (블록이름,태그,x1,y1,x2,y2)
;;;             설정 = 키=값 (e1n~e4n 기타 이름, s1m·s2m 축척 칸 배수, s1p·s2p 축척 머리말, j 조각 사이 문자, h0 기준 문자 높이)
;;;    order 순서 tb 위→아래 / bt 아래→위 / lr 왼→오른 / rl 오른→왼,  basis 정렬 기준점 bl tl br tr ins
;;;    rtol 줄 오차 (빈 칸 = 가장 작은 도곽 높이 × 0.25),  hit 칸 문자 판정 c 문자 중심이 칸 안 / o 닿으면 포함
;;;  회전 도곽은 0·90·180·270°만 (그 밖은 건너뛰고 개수 안내)
;;;  외부참조 도곽 (2026-11-05 결함 A): 칸 값은 외부참조 정의 안의 문자로 읽음 (외부참조 안 블록에 든 문자는 읽지 않음).
;;;    쓰기 기능(EDN·SX)은 외부참조 도곽 칸을 건너뜀 — 그 위에 TXT 새 문자를 겹쳐 쓰지 않음. 원본 파일 고치기는 하지 않음
;;;  판이 바뀌어도 등록을 잃지 않음 (0.2.2, 관리자 2026-11-26 '설정 값이 위치에서 삭제되지 않으면 언제나 기존 설정을 읽도록'):
;;;    · 저장 자리는 바꾸지 않음 (%APPDATA%\ED_CAD_Tools\settings\ED_SHEET.txt). 줄 모양은 더하기만 하고 이미 있는 키·칸 뜻은 바꾸지 않음
;;;    · 이 판이 모르는 키·칸 조각·| 뒤 자리·읽지 못한 등록 줄도 버리지 않고 저장할 때 글자 그대로 다시 씀
;;;    · 저장할 때마다 바로 앞 내용(등록이 하나라도 있을 때)을 ED_SHEET_prev.txt 로 남기고,
;;;      ED_SHEET.txt 가 없으면 그것으로 되살림 (모든 등록을 지우고 저장한 것은 그대로 존중 — 파일이 있으면 되살리지 않음)
(setq ed:SR:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:SR:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:SR:*shprev* "ED_SHEET_prev")
(setq ed:SR:*shkeep* nil)
(setq ed:SR:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:SR:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:SR:*txtlay* "TXT")
(setq ed:SR:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:SR:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:SR:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:SR:g (al k) (cdr (assoc k al)))
(defun ed:SR:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:SR:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:SR:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:SR:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:SR:at (lst i) (if lst (nth i lst)))
(defun ed:SR:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:SR:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:SR:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:SR:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:SR:kname (k) (cond ((cdr (assoc k ed:SR:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:SR:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:SR:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:SR:rect (s / v)
  (setq v (mapcar 'ed:SR:num (ed:SR:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:SR:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:SR:rstr (r) (ed:SR:join (mapcar '(lambda (x) (ed:SR:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:SR:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:SR:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:SR:num (nth 2 f)) (> (ed:SR:num (nth 2 f)) 0) (setq pa (ed:SR:rect (nth 3 f))))
    (progn
      (foreach x (ed:SR:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:SR:split x "~"))) 3)
                (member (car it) ed:SR:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:SR:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:SR:tailn f 6))))
)
(defun ed:SR:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:SR:nstr (nth 2 g)) "|" (ed:SR:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:SR:join (append (mapcar '(lambda (it) (ed:SR:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:SR:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:SR:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:SR:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:SR:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:SR:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:SR:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:SR:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:SR:smul (g k / v) (setq v (ed:SR:num (ed:SR:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:SR:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:SR:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:SR:ename-of (g k / v) (setq v (ed:SR:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:SR:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:SR:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:SR:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:SR:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:SR:sh-extra (cfg f / h ln pos key ls)
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (and (setq pos (vl-string-search "=" ln)) (> pos 0)
                 (not (assoc (setq key (substr ln 1 pos)) cfg)))
          (setq cfg (append cfg (list (cons key (substr ln (+ pos 2))))))))))
  cfg
)
;;; ED_SHEET.txt 에 등록이 하나라도 있나
(defun ed:SR:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:SR:*shdef*) i 1)
  (while (and (not ok) (<= i ed:SR:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:SR:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SR:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:SR:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:SR:*shdef*) f) i 1)
  (while (<= i ed:SR:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:SR:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:SR:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:SR:*shkeep* (reverse keep))
  (list (ed:SR:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:SR:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SR:*shprev*))
  (if (and (findfile f) (ed:SR:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:SR:reg-str regs) ed:SR:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:SR:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:SR:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:SR:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:SR:pct (s / i out c3)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (if (= (substr s i 2) "%%")
      (progn
        (setq c3 (strcase (substr s (+ i 2) 1)))
        (cond ((member c3 '("U" "O" "K")) (setq i (+ i 3)))
              ((= c3 "D") (setq out (strcat out "°") i (+ i 3)))
              ((= c3 "P") (setq out (strcat out "±") i (+ i 3)))
              ((= c3 "C") (setq out (strcat out "Ø") i (+ i 3)))
              ((= c3 "%") (setq out (strcat out "%") i (+ i 3)))
              (T (setq out (strcat out "%%") i (+ i 2)))))
      (setq out (strcat out (substr s i 1)) i (1+ i))))
  out
)
;;; MTEXT 서식 코드 제거: \P·\~ → 공백, \S 쌓기 → a/b, \A1; \H..; \f..; \C..; 등 지움, { } 지움, \\ \{ \} → 글자
(defun ed:SR:mclean (s / out i n c d k)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "\\") (< i n))
        (setq d (substr s (1+ i) 1) i (+ i 2))
        (cond
          ((member d '("P" "~")) (setq out (strcat out " ")))
          ((member d '("\\" "{" "}")) (setq out (strcat out d)))
          ((= d "S")
            (setq k (vl-string-search ";" s (1- i)))
            (if k (setq out (strcat out (vl-string-translate "^#" "//" (substr s i (- (1+ k) i)))) i (+ k 2))))
          ((wcmatch d "[ACcfFHQTWpa]")
            (setq k (vl-string-search ";" s (1- i)))
            (setq i (if k (+ k 2) (1+ n))))
          ((wcmatch d "[LlOoKkNX]") nil)
          ((and (= d "U") (= (substr s i 1) "+"))
            (setq out (strcat out (chr (ed:SR:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:SR:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:SR:clean (s mt) (vl-string-trim " " (ed:SR:pct (if mt (ed:SR:mclean s) s))))
(defun ed:SR:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:SR:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:SR:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:SR:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:SR:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:SR:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:SR:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:SR:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:SR:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:SR:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:SR:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:SR:num (ed:SR:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:SR:clean (ed:SR:raw e) (ed:SR:mtext-p e)) (nth 1 g)))
        (setq ins (ed:SR:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:SR:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:SR:setnth fr 9 (ed:SR:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:SR:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:SR:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:SR:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:SR:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:SR:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:SR:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:SR:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:SR:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:SR:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:SR:clean (ed:SR:raw e) (ed:SR:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:SR:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:SR:xref-p (fr) (if (ed:SR:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:SR:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:SR:clean (ed:SR:raw e) (ed:SR:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:SR:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:SR:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:SR:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:SR:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:SR:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:SR:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:SR:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:SR:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:SR:intexts (fr r txs md / b out)
  (setq b (ed:SR:wbox fr r))
  (foreach tx txs (if (ed:SR:inbox tx b md) (setq out (cons tx out))))
  (ed:SR:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:SR:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:SR:clean (ed:SR:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:SR:kval (fr data / d r b ss i e p v)
  (setq d (ed:SR:split data ","))
  (if (and (= (length d) 6) (setq r (ed:SR:rect (ed:SR:join (cddr d) ","))))
    (progn
      (setq b (ed:SR:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:SR:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:SR:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:SR:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:SR:fread (fr it txs md / r out j)
  (setq j (cond ((ed:SR:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:SR:rect (caddr it)))
        (progn (setq out (ed:SR:intexts fr r txs md))
               (list (ed:SR:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:SR:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:SR:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:SR:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:SR:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:SR:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:SR:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:SR:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:SR:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:SR:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:SR:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:SR:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:SR:nat< (a b / i j ca cb na nb r)
  (if (null a) (setq a "")) (if (null b) (setq b ""))
  (cond
    ((= a b) nil)
    ((= a "") nil)
    ((= b "") T)
    (T
      (setq i 1 j 1)
      (while (and (null r) (<= i (strlen a)) (<= j (strlen b)))
        (setq ca (substr a i 1) cb (substr b j 1))
        (if (and (wcmatch ca "#") (wcmatch cb "#"))
          (progn
            (setq na (ed:SR:digits a i) nb (ed:SR:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:SR:nsort (fl) (ed:SR:sort fl '(lambda (a b) (ed:SR:nat< (ed:SR:fval a "no") (ed:SR:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:SR:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:SR:spaces spm)
    (setq txs (ed:SR:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:SR:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:SR:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:SR:xtxloc xn)) xc)))
                   (setq ftx (ed:SR:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:SR:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:SR:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:SR:fdesc (fr)
  (strcat (if (= (ed:SR:fval fr "no") "") "(번호 없음)" (ed:SR:fval fr "no")) " " (ed:SR:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:SR:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:SR:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:SR:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:SR:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:SR:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:SR:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:SR:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:SR:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:SR:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:SR:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:SR:runs v t2))
      (if (equal (mapcar 'car vr) (apply 'append seq))
        (progn
          (foreach sq seq
            (setq cur "")
            (repeat (length sq) (setq cur (strcat cur (cdr (car vr))) vr (cdr vr)))
            (setq out (cons cur out)))
          (reverse out)))))
)
;;; 전체 값 v 를 조각들에 나눠 씀 → 새 조각들 / nil (나눌 수 없음 — 남는 조각을 빈 문자로 만들지 않음)
;;;  1. 숫자가 든 마지막 조각만 바꿔 앞뒤 조각이 그대로 맞으면 그 조각만         (A- 406 + A-101 → A- 101)
;;;  2. 조각 사이 문자 j 가 있으면 v 를 j 로 나눠 조각 수가 같을 때 그대로
;;;  3. 머리말이 다름 (0.1.4, 결정 Q-SX1 바꿈 2026-11-04): 덩어리 모양대로 자름 — 글자/기호/숫자 3가지로 먼저,
;;;     안 되면 글자/숫자 2가지로   (A- 406 + S-001 → S- 001,  A - 406 + S-001 → S - 001,  A- 406 + S001 → S 001)
(defun ed:SR:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:SR:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:SR:join (ed:SR:head strs k) j) post (ed:SR:join (ed:SR:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:SR:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:SR:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:SR:shapecut strs v nil))
        ((ed:SR:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:SR:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:SR:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:SR:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:SR:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:SR:rect (caddr (ed:SR:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:SR:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:SR:rect (caddr pit)))
           (setq pe (car (ed:SR:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:SR:w2l fr (ed:SR:tanchor ed)))
      (list (ed:SR:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:SR:align ed)))
    (progn
      (foreach kk ed:SR:*shkeys* (if (and (null ref) (ed:SR:fents fr kk)) (setq ref (entget (car (ed:SR:fents fr kk))))))
      (list (ed:SR:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:SR:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:SR:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:SR:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:SR:mklay ed:SR:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:SR:*txtlay*))
      (vl-catch-all-apply 'vla-put-Color (list o 256))
      (if (and (caddr np) (tblsearch "STYLE" (caddr np))) (vl-catch-all-apply 'vla-put-StyleName (list o (caddr np))))
      (vl-catch-all-apply 'vla-put-Rotation (list o (nth 6 fr)))
      (if (/= (cadddr np) 0)
        (progn (vl-catch-all-apply 'vla-put-Alignment (list o (cadddr np)))
               (vl-catch-all-apply 'vla-put-TextAlignmentPoint (list o (vlax-3d-point (car np))))))
      (vlax-vla-object->ename o)))
)
;;; 계획 적용: 계획 = ((도곽 키 새조각들) …) 새조각들은 칸의 문자객체 순서대로, 문자객체가 없으면 (새 값 하나)
;;;  먼저 모두 바꾸고, 하나라도 실패하면 바꾼 것을 되돌리고 새로 만든 문자를 지움 (DNO 방식) → (바꾼 칸 수 실패 안내)
;;;  외부참조 도곽 칸은 계획에서 이미 빠지지만, 들어와도 쓰지 않음 (외부참조 정의 문자·겹친 새 문자 방지)
(defun ed:SR:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:SR:xref-p (car p))))
      (progn
        (setq ents (ed:SR:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:SR:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:SR:raw e)) undo))
                  (if (not (ed:SR:settext e s)) (setq fail (strcat (ed:SR:fdesc (car p)) " " (ed:SR:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:SR:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:SR:fdesc (car p)) " " (ed:SR:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:SR:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:SR:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:SR:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:SR:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:SR:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

;;; ---------- [도곽 등록 창 SHR] ED_SR 에만 있음 (결정 G7-D2) ----------
;;;  ED_SR 명령이 여는 창. 다른 도곽 기능의 [도곽 등록...] 버튼은 SH 의 sr-open 으로 ED_SR 을 부름. 새 등록·칸 다시 지정은 바로, 그 밖은 [확인] 때 저장 (ED_SHEET.txt, 0.1.14)
;;; 등록 창 임시 파일 (*error* 가 지울 수 있게 전역)
(setq ed:SR:*shtmp* nil)
;;;  대화창 철칙(지침 4.2): 버튼은 값만 바꿈. 도곽 고르기·칸 지정·영역 보기는 창을 닫고 명령창에서 한 뒤 창을 다시 엶
(setq ed:SR:*shdcl*
  '("ed_shreg : dialog {"
    "  label = \"도곽 등록 (ED 도곽 공통 - ED_SHEET)\";"
    "  : boxed_column {"
    "    label = \"등록된 도곽 (켠 것만 찾음, 최대 8개)\";"
    "    : list_box { key = \"lst\"; height = 6; width = 84; tabs = \"5 8 26 38\"; }"
    "    : row {"
    "      : button { key = \"new\"; label = \"새 도곽 등록...\"; }"
    "      : button { key = \"redo\"; label = \"칸 다시 지정...\"; }"
    "      : button { key = \"da\"; label = \"도면 영역...\"; }"
    "      : button { key = \"show\"; label = \"영역 보기...\"; }"
    "      : button { key = \"onoff\"; label = \"켜기/끄기\"; }"
    "      : button { key = \"del\"; label = \"삭제\"; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"선택한 도곽의 값 - 고친 뒤 [값 적용] (확인을 누르면 함께 적용)\";"
    "    : row {"
    "      : popup_list { key = \"pap\"; label = \"출력 용지\"; edit_width = 16; }"
    "      : edit_box { key = \"j\"; label = \"조각 사이 문자\"; edit_width = 4; }"
    "      : edit_box { key = \"s1m\"; label = \"축척1 배수\"; edit_width = 5; }"
    "      : edit_box { key = \"s2m\"; label = \"축척2 배수\"; edit_width = 5; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"e1n\"; label = \"기타1 이름\"; edit_width = 8; }"
    "      : edit_box { key = \"e2n\"; label = \"기타2\"; edit_width = 8; }"
    "      : edit_box { key = \"e3n\"; label = \"기타3\"; edit_width = 8; }"
    "      : edit_box { key = \"e4n\"; label = \"기타4\"; edit_width = 8; }"
    "    }"
    "    : row {"
    "      : text { key = \"items\"; width = 66; }"
    "      : button { key = \"apply\"; label = \"값 적용\"; width = 10; fixed_width = true; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"찾기·정렬 (모든 도곽 기능 공통)\";"
    "    : radio_row {"
    "      key = \"order\";"
    "      : radio_button { key = \"otb\"; label = \"위→아래 (줄 안 왼→오른)\"; }"
    "      : radio_button { key = \"obt\"; label = \"아래→위\"; }"
    "      : radio_button { key = \"olr\"; label = \"왼→오른 (열 안 위→아래)\"; }"
    "      : radio_button { key = \"orl\"; label = \"오른→왼\"; }"
    "    }"
    "    : radio_row {"
    "      key = \"basis\";"
    "      : radio_button { key = \"bbl\"; label = \"기준점 왼쪽 아래\"; }"
    "      : radio_button { key = \"btl\"; label = \"왼쪽 위\"; }"
    "      : radio_button { key = \"bbr\"; label = \"오른쪽 아래\"; }"
    "      : radio_button { key = \"btr\"; label = \"오른쪽 위\"; }"
    "      : radio_button { key = \"bins\"; label = \"삽입점\"; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"rtol\"; label = \"줄 오차 (빈 칸 = 가장 작은 도곽 높이 × 0.25)\"; edit_width = 8; }"
    "      : radio_row {"
    "        key = \"hit\";"
    "        : radio_button { key = \"hc\"; label = \"문자 중심이 칸 안\"; }"
    "        : radio_button { key = \"ho\"; label = \"칸에 닿으면 포함\"; }"
    "      }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 84; }"
    "  : row {"
    "    : button { key = \"accept\"; label = \"확인 (저장)\"; is_default = true; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))

;;; 등록 한 줄 설명
(defun ed:SR:reg-desc (g)
  (strcat (if (nth 4 g) "켬" "끔") "\t" (nth 0 g) "\t" (nth 1 g) "\t" (ed:SR:papdesc g)
          "\t칸: " (ed:SR:join (mapcar '(lambda (it) (strcat (if (member (car it) '("e1" "e2" "e3" "e4")) (ed:SR:ename-of g (car it)) (ed:SR:kname (car it)))
                                                         (if (/= (cadr it) "R") (strcat "(" (cadr it) ")") "")))
                                      (nth 5 g)) "·")
          (if (ed:SR:darea g) " / 도면 영역" ""))
)
;;; 고른 등록의 값을 입력 칸에
(defun ed:SR:shfill (g / pl)
  ;; 출력 용지 (0.1.6 — 기준 축척 숫자 칸 대신)
  (setq pl (if g (ed:SR:paplist g)))
  (ed:SR:set-list "pap" (car pl) (if pl (itoa (cadr pl))))
  (set_tile "j" (if g (cond ((ed:SR:reg-op g "j")) ("")) ""))
  (foreach k '("s1" "s2") (set_tile (strcat k "m") (if g (ed:SR:nstr (ed:SR:smul g k)) "")))
  (foreach k '("e1" "e2" "e3" "e4") (set_tile (strcat k "n") (if g (cond ((ed:SR:reg-op g (strcat k "n"))) ("")) "")))
  (set_tile "items" (if g (strcat (if (= (nth 0 g) "T") "특정 문자 " "블록 ") (nth 1 g) " / 용지 영역 " (ed:SR:rstr (nth 3 g))
                                  " / 도면 영역 " (if (ed:SR:darea g) (ed:SR:rstr (ed:SR:darea g)) "없음"))
                        "등록된 도곽이 없습니다 - [새 도곽 등록...]"))
  (foreach k '("pap" "j" "s1m" "s2m" "e1n" "e2n" "e3n" "e4n" "apply" "redo" "da" "show" "onoff" "del") (mode_tile k (if g 0 1)))
)
(defun ed:SR:shrender (S fill / regs i)
  (setq regs (ed:SR:g S "regs") i (ed:SR:g S "idx"))
  (if (>= i (length regs)) (setq i (max 0 (1- (length regs))) S (ed:c1:cfg-set S "idx" i)))
  (ed:SR:set-list "lst" (mapcar 'ed:SR:reg-desc regs) (itoa i))
  (if fill (ed:SR:shfill (ed:SR:at regs i)))
  (set_tile "order" (strcat "o" (ed:c1:cfg-get (ed:SR:g S "cfg") "order")))
  (set_tile "basis" (strcat "b" (ed:c1:cfg-get (ed:SR:g S "cfg") "basis")))
  (set_tile "rtol" (ed:c1:cfg-get (ed:SR:g S "cfg") "rtol"))
  (set_tile "hit" (strcat "h" (ed:c1:cfg-get (ed:SR:g S "cfg") "hit")))
  (mode_tile "new" (if (>= (length regs) ed:SR:*shmax*) 1 0))
  (set_tile "msg" (ed:SR:g S "msg"))
  S
)
;;; 입력 칸 값 → 고친 등록 / 안내 문자열.  기준 축척 = 고른 출력 용지 (0.1.6): A0~A4 → 용지 영역 긴 변 ÷ 용지 긴 변,
;;;  '축척 칸 숫자로' → 이 도면 도곽들의 축척 칸 (배수는 이번에 적은 값으로), '지금 값' → 그대로
(defun ed:SR:shread (g cfg / k0 bs j m1 m2)
  (setq k0 (atoi (get_tile "pap")) j (get_tile "j") m1 (ed:SR:num (get_tile "s1m")) m2 (ed:SR:num (get_tile "s2m")))
  (cond
    ((or (and (/= (get_tile "s1m") "") (not (and m1 (> m1 0)))) (and (/= (get_tile "s2m") "") (not (and m2 (> m2 0)))))
      "축척 배수는 0보다 큰 숫자로 적으세요 (빈 칸 = 1).")
    ((vl-some '(lambda (k) (ed:SR:badname-p (get_tile k))) '("j" "e1n" "e2n" "e3n" "e4n"))
      "이름·사이 문자에 | ; ~ = 는 쓸 수 없습니다.")
    (T
      (setq g (ed:SR:reg-opset g "j" j)
            g (ed:SR:reg-opset g "s1m" (if m1 (ed:SR:nstr m1) "")) g (ed:SR:reg-opset g "s2m" (if m2 (ed:SR:nstr m2) "")))
      (foreach k '("e1n" "e2n" "e3n" "e4n") (setq g (ed:SR:reg-opset g k (vl-string-trim " " (get_tile k)))))
      (setq bs (cond ((< k0 5) (ed:SR:pap-bs g (nth k0 ed:SR:*papers*)))
                     ((= k0 5) (ed:SR:bs-from-cells g cfg))
                     (T (nth 2 g))))
      (if bs (ed:SR:setnth g 2 bs) "이 도면에서 축척 칸 숫자가 있는 도곽을 찾지 못했습니다 - 출력 용지(A0~A4)를 선택하세요.")))
)
;;; 공통 찾기·정렬 값 → cfg / 안내 문자열
(defun ed:SR:shcfg (cfg / v rt)
  (if (member (setq v (get_tile "order")) '("otb" "obt" "olr" "orl")) (setq cfg (ed:c1:cfg-set cfg "order" (substr v 2))))
  (if (member (setq v (get_tile "basis")) '("bbl" "btl" "bbr" "btr" "bins")) (setq cfg (ed:c1:cfg-set cfg "basis" (substr v 2))))
  (if (member (setq v (get_tile "hit")) '("hc" "ho")) (setq cfg (ed:c1:cfg-set cfg "hit" (substr v 2))))
  (setq rt (vl-string-trim " " (get_tile "rtol")) v (ed:SR:num rt))
  (cond ((= rt "") (ed:c1:cfg-set cfg "rtol" ""))
        ((and v (> v 0)) (ed:c1:cfg-set cfg "rtol" (ed:SR:nstr v)))
        (T "줄 오차는 0보다 큰 숫자로 적거나 비우세요."))
)
(defun ed:SR:shon1 (key S / regs i g r cfg fill)
  (setq regs (ed:SR:g S "regs") S (ed:c1:cfg-set S "msg" "") S (ed:c1:cfg-set S "err" ""))
  (if (= key "lst") (setq S (ed:c1:cfg-set S "idx" (atoi (get_tile "lst"))) fill T))
  (setq i (ed:SR:g S "idx") g (ed:SR:at regs i))
  (cond
    ((= key "onoff")
      (if g (setq regs (ed:SR:setnth regs i (ed:SR:setnth g 4 (not (nth 4 g))))
                  S (ed:c1:cfg-set S "msg" (strcat "[" (nth 1 g) "] " (if (nth 4 g) "끔" "켬"))))))
    ((= key "del")
      (if g (setq regs (vl-remove g regs) S (ed:c1:cfg-set S "msg" (strcat "[" (nth 1 g) "] 등록을 지웠습니다.")) fill T)))
    ((= key "pap")
      ;; 출력 용지를 바꾸면 결과 도곽 축척을 미리 보여 줌 (등록은 [값 적용] 때 바뀜)
      (if g
        (if (= (type (setq r (ed:SR:shread g (ed:SR:g S "cfg")))) 'STR)
          (setq S (ed:c1:cfg-set S "msg" r))
          (setq S (ed:c1:cfg-set S "msg" (strcat (ed:SR:papdesc r) " → " (ed:SR:sccheck r (ed:SR:wiz-frames r (ed:SR:g S "cfg")))
                                                  " - [값 적용]을 눌러야 바뀝니다."))))))
    ((member key '("apply" "accept"))
      (if g
        (if (= (type (setq r (ed:SR:shread g (ed:SR:g S "cfg")))) 'STR)
          (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "msg" r) "err" r))
          (setq regs (ed:SR:setnth regs i r) fill T
                S (ed:c1:cfg-set S "msg" (if (= key "apply")
                                           (strcat "값을 적용했습니다. " (ed:SR:sccheck r (ed:SR:wiz-frames r (ed:SR:g S "cfg"))))
                                           "값을 적용했습니다.")))))))
  (setq cfg (ed:SR:shcfg (ed:SR:g S "cfg")))
  (if (= (type cfg) 'STR)
    (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "msg" cfg) "err" cfg))
    (setq S (ed:c1:cfg-set S "cfg" cfg)))
  (ed:SR:shrender (ed:c1:cfg-set S "regs" regs) fill)
)
(defun ed:SR:shon (key S / r)
  (setq r (vl-catch-all-apply 'ed:SR:shon1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      (ed:c1:cfg-set S "err" "x"))
    r)
)
;;; 등록 창 한 번 → (상태 S)  1 저장, 0 취소, 2 새 등록, 3 칸 다시 지정, 4 영역 보기, 5 도면 영역 (0.2.0)
(defun ed:SR:shdlg (S / id st)
  (setq st 0 ed:SR:*shtmp* (ed:c1:dcl-write ed:SR:*shdcl*))
  (if ed:SR:*shtmp*
    (progn
      (setq id (load_dialog ed:SR:*shtmp*))
      (if (and (>= id 0) (new_dialog "ed_shreg" id))
        (progn
          (ed:SR:shrender S T)
          (foreach k '("lst" "pap" "onoff" "del" "apply" "order" "basis" "hit")
            (action_tile k (strcat "(setq S (ed:SR:shon \"" k "\" S))")))
          (foreach k '(("new" . 2) ("redo" . 3) ("show" . 4) ("da" . 5))
            (action_tile (car k) (strcat "(setq S (ed:SR:shon \"" (car k) "\" S)) (done_dialog " (itoa (cdr k)) ")")))
          (action_tile "accept" "(setq S (ed:SR:shon \"accept\" S)) (if (= (ed:SR:g S \"err\") \"\") (done_dialog 1))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED] 도곽 등록 창을 열 수 없습니다.")))))
  (setq ed:SR:*shtmp* (ed:c1:dcl-delete ed:SR:*shtmp*))
  (list st S)
)

;;; ---------- 명령창 단계 (창이 닫힌 뒤) ----------
;;; 도면 상자 b(월드)를 화면에 임시 사각형으로
(defun ed:SR:grbox (b col / p)
  (setq p (mapcar '(lambda (q) (trans q 0 1))
                  (list (list (car b) (cadr b) 0.0) (list (caddr b) (cadr b) 0.0) (list (caddr b) (cadddr b) 0.0) (list (car b) (cadddr b) 0.0))))
  (grdraw (car p) (cadr p) col 0) (grdraw (cadr p) (caddr p) col 0)
  (grdraw (caddr p) (cadddr p) col 0) (grdraw (cadddr p) (car p) col 0)
)
;;; 임시 도곽 (등록 g, 객체 e) — 용지 영역이 아직 없으면 블록 외곽을 씀 → 도곽 / 안내 문자열
(defun ed:SR:tmpframe (g e / sp fr o r mn mx a b dummy)
  (setq sp (cdr (assoc 410 (entget e))) dummy (null (nth 3 g)))
  (if dummy (setq g (ed:SR:setnth g 3 '(0.0 0.0 1.0 1.0))))
  (setq fr (ed:SR:mkframe g e sp))
  (cond
    ((null fr) "등록한 도곽과 다른 객체입니다.")
    ((= fr 'rot) "회전이 0·90·180·270° 가 아닌 도곽은 쓸 수 없습니다.")
    (T
      (if dummy
        (progn
          (setq g (ed:SR:setnth g 3 nil))
          ;; 블록이면 블록 외곽 → 지역 좌표 (용지 영역 기본값). 문자 기준은 직접 지정
          (if (= (nth 0 g) "B")
            (progn
              (setq o (vlax-ename->vla-object e) r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
              (if (not (vl-catch-all-error-p r))
                (setq a (ed:SR:w2l fr (vlax-safearray->list mn)) b (ed:SR:w2l fr (vlax-safearray->list mx))
                      g (ed:SR:setnth g 3 (ed:SR:norm a b))))))
          (setq fr (ed:SR:setnth (ed:SR:setnth fr 0 g) 9 (if (nth 3 g) (ed:SR:wbox fr (nth 3 g)))))))
      fr))
)
;;; 두 모서리 → 지역 사각형 / nil (Enter) / 키워드 문자열
(defun ed:SR:pickrect (fr msg kws / p q)
  (if kws (initget kws))
  (setq p (getpoint msg))
  (cond
    ((= (type p) 'STR) p)
    ((null p) nil)
    ((setq q (getcorner p "\n  맞은편 모서리: "))
      (ed:SR:norm (ed:SR:w2l fr (trans p 1 0)) (ed:SR:w2l fr (trans q 1 0)))))
)
;;; 속성 하나 고르기 → 속성 객체 / nil
(defun ed:SR:pickatt (msg / r)
  (setq r (nentsel msg))
  (if (and r (= (cdr (assoc 0 (entget (car r)))) "ATTRIB")) (car r) (progn (ed:c1:say "  → 속성이 아닙니다.") nil))
)
;;; ---------- 도면 영역 (0.2.0, 관리자 2026-11-21) ----------
;;;  표제란을 뺀 그림 그리는 영역. 등록 한 줄의 설정 da=x1,y1,x2,y2 (용지 영역과 같은 지역 좌표)
;;;  ED_M2F(도곽 가운데로 옮기기)만 씀. 출력(ESP)·파일 분리(SDW) 등은 용지 영역만 쓰고 이 값은 읽지 않음
(setq ed:SR:*dacol* 4)
(defun ed:SR:darea (g) (ed:SR:rect (ed:SR:reg-op g "da")))
;;; 도면 영역 지정 → 고친 등록. keep = T 이면 Enter = 그대로 둠·X = 지움 (창의 [도면 영역...]), 아니면 Enter = 없음 (새 등록)
(defun ed:SR:wiz-da (g fr keep / old r pa)
  (setq old (ed:SR:darea g) pa (nth 3 g))
  (if old (ed:SR:grbox (ed:SR:wbox fr old) ed:SR:*dacol*))
  (setq r (ed:SR:pickrect fr (strcat "\n도면 영역(표제란을 뺀 그림 영역 - 도곽 가운데로 옮기기 ED_M2F 가 씀) 첫 모서리"
                                     (if (and keep old) " 또는 [지움(X)] <그대로 둠>: " " <없음>: "))
                         (if (and keep old) "X")))
  (cond
    ((= r "X") (setq g (ed:SR:reg-opset g "da" "")) (ed:c1:say "  → 도면 영역을 지웠습니다."))
    (r
      (ed:SR:grbox (ed:SR:wbox fr r) ed:SR:*dacol*)
      (setq g (ed:SR:reg-opset g "da" (ed:SR:rstr r)))
      (if (and pa (or (< (car r) (- (car pa) 1e-6)) (< (cadr r) (- (cadr pa) 1e-6))
                      (> (caddr r) (+ (caddr pa) 1e-6)) (> (cadddr r) (+ (cadddr pa) 1e-6))))
        (ed:c1:say "  (도면 영역이 용지 영역 밖으로 나갑니다 - 그대로 저장)")))
    ((not keep) (setq g (ed:SR:reg-opset g "da" ""))))
  g
)
;;; 칸 지정 반복 → 고친 등록. keep = T 이면 Enter 가 '그대로 둠'(다시 지정), 아니면 '건너뜀'(새 등록)
(defun ed:SR:wiz-items (g fr keep / k it r a pe nm v opts kws)
  (foreach k ed:SR:*shkeys*
    (setq it (ed:SR:reg-item g k) opts nil kws nil)
    (if (= (nth 0 g) "B") (setq opts '("도곽 속성(A)" "영역 안 속성 블록(K)") kws "A K"))
    (if (and keep it) (setq opts (append opts '("지움(X)")) kws (if kws (strcat kws " X") "X")))
    (setq r (ed:SR:pickrect fr (strcat "\n[" (ed:SR:kname k) "] 칸 첫 모서리"
                                      (if opts (strcat " 또는 [" (ed:SR:join opts "/") "]") "")
                                      (if (and keep it) " <그대로 둠>: " " <건너뜀>: "))
                           kws))
    (cond
      ((null r) (if (not keep) (setq g (ed:SR:reg-itset g k nil))))
      ((= r "X") (setq g (ed:SR:reg-itset g k nil)))
      ((= r "A")
        (if (setq a (ed:SR:pickatt "\n  도곽 블록의 속성을 선택하세요: "))
          (setq g (ed:SR:reg-itset g k (list k "A" (cdr (assoc 2 (entget a))))))))
      ((= r "K")
        (if (and (setq a (ed:SR:pickatt "\n  읽을 속성(영역 안 속성 블록의)을 선택하세요: "))
                 (setq pe (cdr (assoc 330 (entget a))))
                 (not (vl-string-search "," (setq nm (ed:SR:bname pe))))
                 (setq r (ed:SR:pickrect fr "\n  그 블록을 찾을 영역 첫 모서리: " nil)))
          (setq g (ed:SR:reg-itset g k (list k "K" (strcat nm "," (cdr (assoc 2 (entget a))) "," (ed:SR:rstr r)))))
          (ed:c1:say "  → 지정하지 않았습니다.")))
      ((listp r)
        (ed:SR:grbox (ed:SR:wbox fr r) 1)
        (setq g (ed:SR:reg-itset g k (list k "R" (ed:SR:rstr r))))))
    ;; 기타 이름 · 축척 배수
    (if (and (ed:SR:reg-item g k) (member k '("e1" "e2" "e3" "e4")) (not (and keep it)))
      (progn
        (setq v (getstring T (strcat "\n  " (ed:SR:kname k) " 이름 (목록표 제목) <" (ed:SR:ename-of g k) ">: ")))
        (if (and (/= v "") (not (ed:SR:badname-p v))) (setq g (ed:SR:reg-opset g (strcat k "n") v)))))
    (if (and (ed:SR:reg-item g k) (member k '("s1" "s2")) (not (and keep it)))
      (progn
        (initget 6)
        (setq v (getreal (strcat "\n  " (ed:SR:kname k) " = 도곽 축척 × 배수 (A3 기준 도곽의 A1 칸이면 0.5) <" (ed:SR:nstr (ed:SR:smul g k)) ">: ")))
        (if v (setq g (ed:SR:reg-opset g (strcat k "m") (ed:SR:nstr v)))))))
  (redraw)
  g
)
;;; 축척 칸 배수로 볼 비율 (A 용지끼리 크기 비 — 같은 용지 1, A3 기준 도곽의 A1 칸 0.5, A2 칸 0.707 …)
(setq ed:SR:*papr* '(0.25 0.3536 0.5 0.7071 1.0 1.4142 2.0 2.8284 4.0))
;;; ---------- 출력 용지 (0.1.6, 관리자 1105.dwg 보고 2026-11-05) ----------
;;;  '기준 축척' 숫자를 적게 하면 도면 축척(60 등)을 적는 오해가 생김 → 출력 용지(A0~A4)를 고르게 함
;;;  기준 축척 = 용지 영역 긴 변 ÷ 출력 용지 긴 변.  예) A1 크기(84100)로 그린 도곽을 A3(420)에 출력 → 200 → 0.3배 삽입이면 1:60
;;;  정수에서 0.2% 안이면 정수로 (A 용지는 정확히 √2 배가 아님: 841 ÷ 420 = 2.0024 → 84100 ÷ 420 = 200.24 → 200)
(defun ed:SR:along (g / a) (setq a (nth 3 g)) (max (- (caddr a) (car a)) (- (cadddr a) (cadr a))))
(defun ed:SR:pap-bs (g p / v r)
  (setq v (/ (ed:SR:along g) (cadr p)) r (float (fix (+ v 0.5))))
  (if (and (> r 0) (< (abs (- v r)) (* 0.002 v))) r v)
)
;;; 기준 축척 → 출력 용지 (용지 영역 긴 변 ÷ 기준 축척 이 A0~A4 긴 변 ±1%) / nil
(defun ed:SR:bs-pap (g bs / r)
  (foreach p ed:SR:*papers*
    (if (and (null r) bs (> bs 0) (< (abs (- (/ (ed:SR:along g) bs (cadr p)) 1.0)) 0.01)) (setq r p)))
  r
)
;;; 등록 목록에 보일 출력 용지 ("A3 출력" / 표준 용지가 아니면 "기준 200")
(defun ed:SR:papdesc (g / p) (if (setq p (ed:SR:bs-pap g (nth 2 g))) (strcat (car p) " 출력") (strcat "기준 " (ed:SR:nstr (nth 2 g)))))
;;; 출력 용지 목록 → (항목들 고른번호).  항목 = A0~A4, 축척 칸 숫자로, (표준 용지가 아니면) 지금 값
(defun ed:SR:paplist (g / p)
  (setq p (ed:SR:bs-pap g (nth 2 g)))
  (list (append (mapcar 'car ed:SR:*papers*) (list "축척 칸 숫자로")
                (if (null p) (list (strcat "지금 값 (기준 " (ed:SR:nstr (nth 2 g)) ")"))))
        (if p (vl-position p ed:SR:*papers*) 6))
)
;;; 소수 셋째 자리까지 문자열
(defun ed:SR:r3 (x) (ed:SR:nstr (/ (fix (+ (* x 1000.0) 0.5)) 1000.0)))
;;; 찾은 도곽들의 도곽 축척 요약 "도곽 축척 1:60 ×5" (서로 다른 값 4가지까지), X·Y 축척이 다른 도곽 수
(defun ed:SR:scinfo (fl / cnt c v nxy)
  (setq nxy 0)
  (foreach fr fl
    (setq v (ed:SR:nstr (nth 8 fr)) c (assoc v cnt)
          cnt (if c (subst (cons v (1+ (cdr c))) c cnt) (cons (cons v 1) cnt)))
    (if (> (abs (- (abs (nth 4 fr)) (abs (nth 5 fr)))) (* 0.001 (abs (nth 4 fr)))) (setq nxy (1+ nxy))))
  (setq cnt (reverse cnt))
  (strcat "도곽 축척 "
          (ed:SR:join (mapcar '(lambda (c) (strcat "1:" (car c) (if (> (cdr c) 1) (strcat " ×" (itoa (cdr c))) ""))) (ed:SR:head cnt 4)) ", ")
          (if (> (length cnt) 4) " …" "")
          (if (> nxy 0) (strcat " (X·Y 축척이 다른 도곽 " (itoa nxy) "개 - 도곽 축척은 X 축척으로 계산)") ""))
)
;;; ---------- 축척 확인 (0.1.3, 0.1.6 고침): 도곽 축척 × 칸 배수 = 축척 칸 숫자 인가 ----------
;;;  fl = 등록 g 로 찾은 도곽들 → 안내 문자열 (앞에 도곽 축척 요약)
;;;  칸마다 '칸 숫자 ÷ 도곽 축척' 비율이 모든 도곽에서 같으면 제안:
;;;   · 맞는 칸이 있으면 출력 용지는 맞음 → 다른 칸의 배수를 그 비율로 (예: A1 칸을 배수 1 로 등록 → 0.5)
;;;   · 맞는 칸이 없고 틀린 정도가 한 가지면 출력 용지가 틀림 → 맞는 출력 용지 (0.1.6 — 0.1.5 까지는 비율이 2·0.5 면 배수를 제안해
;;;     A1 크기로 그려 A3 에 출력하는 도곽(1105 sungang)에 '배수를 2 로' 라고 잘못 안내).
;;;     칸이 하나뿐이고 비율이 용지 크기 비(0.5·2 등)면 둘 다 가능 → 둘 다 안내: 배수를 직접 적은 칸(1 이 아님)은 배수를 먼저, 배수 1 이면 출력 용지를 먼저
(defun ed:SR:sccheck (g fl / n bad ex k v b rs r0 ok rk f np sug)
  (setq n 0 bad 0)
  (foreach fr fl
    (setq b nil v nil)
    (foreach k '("s1" "s2")
      (if (and (ed:SR:reg-item g k) (setq v (ed:SR:cellnum (ed:SR:fval fr k))))
        (progn
          (setq rs (cons (cons k (/ v (nth 8 fr))) rs))
          (if (> (abs (- v (* (nth 8 fr) (ed:SR:smul g k)))) (* 0.01 v))
            (progn (setq b T) (if (null ex) (setq ex (strcat (ed:SR:fdesc fr) " / " (ed:SR:kname k) " 칸 " (ed:SR:nstr v)))))))))
    (if (vl-some '(lambda (k) (and (ed:SR:reg-item g k) (ed:SR:cellnum (ed:SR:fval fr k)))) '("s1" "s2")) (setq n (1+ n)))
    (if b (setq bad (1+ bad))))
  ;; rk = ((키 비율 비율÷배수) …) — 비율÷배수 가 1 이면 맞는 칸
  (foreach k '("s2" "s1")
    (setq r0 nil ok T)
    (foreach x rs (if (= (car x) k) (if r0 (if (> (abs (- (cdr x) r0)) (* 0.01 r0)) (setq ok nil)) (setq r0 (cdr x)))))
    (if (and r0 ok) (setq rk (cons (list k r0 (/ r0 (ed:SR:smul g k))) rk))))
  (if (vl-some '(lambda (x) (< (abs (- (caddr x) 1.0)) 0.01)) rk)
    (foreach x rk
      (if (>= (abs (- (caddr x) 1.0)) 0.01)
        (setq sug (strcat (if sug (strcat sug ", ") "") (ed:SR:kname (car x)) " 배수를 " (ed:SR:r3 (cadr x)) " 로"))))
    (if (and rk (setq f (caddr (car rk))) (not (vl-some '(lambda (x) (>= (abs (- (caddr x) f)) (* 0.01 f))) rk)))
      (progn
        (setq np (ed:SR:bs-pap g (* (nth 2 g) f))
              sug (if np (strcat "출력 용지를 " (car np) " 로") "출력 용지를 '축척 칸 숫자로' 로"))
        (if (and (null (cdr rk)) (vl-some '(lambda (p) (< (abs (- f p)) (* 0.02 p))) ed:SR:*papr*))
          (setq sug (if (> (abs (- (ed:SR:smul g (car (car rk))) 1.0)) 1e-9)
                      (strcat (ed:SR:kname (car (car rk))) " 배수를 " (ed:SR:r3 (cadr (car rk))) " 로 (또는 " sug ")")
                      (strcat sug " (또는 " (ed:SR:kname (car (car rk))) " 칸이 다른 크기 용지의 축척이면 배수를 " (ed:SR:r3 (cadr (car rk))) " 로)")))))))
  (strcat
    (if fl (strcat (ed:SR:scinfo fl) ". ") "")
    (cond
      ((null fl) "출력 축척 확인: 이 도면에서 도곽을 찾지 못했습니다.")
      ((= n 0) "출력 축척 확인: 축척 칸 숫자가 없어 대조하지 못했습니다 - 출력 목록의 축척을 확인하세요.")
      ((= bad 0) (strcat "출력 축척 확인: 축척 칸 숫자가 있는 도곽 " (itoa n) "개 모두 맞음."))
      (T (strcat "출력 축척 확인: " (itoa n) "개 중 " (itoa bad) "개가 축척 칸과 다름 - 예) " ex
                 (if sug (strcat ". " sug " 하면 모두 맞습니다 ([값 적용])") "")))))
)
;;; 등록 g 로 이 도면(모형 + 모든 배치)의 도곽 찾기
(defun ed:SR:wiz-frames (g cfg) (car (ed:SR:scan (list (ed:SR:setnth g 4 T)) cfg "a")))
;;; 축척 칸 숫자로 기준 축척을 정함 (이 도면 도곽들에서 가장 많은 값, 칸 배수 반영) / nil — 0.1.6 부터 새 등록은 이것을 먼저 씀
(defun ed:SR:bs-from-cells (g cfg / fl v c cnt best)
  (setq fl (ed:SR:wiz-frames (ed:SR:setnth g 2 1.0) cfg))
  (foreach fr fl
    (foreach k '("s1" "s2")
      (if (and (ed:SR:reg-item g k) (setq v (ed:SR:cellnum (ed:SR:fval fr k))))
        (progn
          (setq v (/ (fix (+ (* (/ v (* (ed:SR:smul g k) (nth 8 fr))) 1000.0) 0.5)) 1000.0))
          (setq cnt (if (setq c (assoc v cnt)) (subst (cons v (1+ (cdr c))) c cnt) (cons (cons v 1) cnt)))))))
  (foreach c cnt (if (or (null best) (> (cdr c) (cdr best))) (setq best c)))
  (if best (car best))
)
;;; 새 도곽 등록의 기준 축척 (0.1.6, 관리자 결정 2026-11-05 '축척 칸 숫자 우선'): 1. 축척 칸 숫자 (이 도면 도곽들에서 가장 많은 값)
;;;  2. 용지 영역 크기 (A0~A4 × 1·10·100)  3. 그래도 없으면 출력 용지를 물음.  fr = 고른 도곽 → 등록
;;;  0.1.5 까지는 2 를 먼저 써서, A1 크기로 그려 A3 에 출력하는 도곽(1105 sungang)을 1:30 으로 봄 (축척 칸 1/60)
(defun ed:SR:wiz-bs (g fr cfg / bs how k p)
  (cond
    ((setq bs (ed:SR:bs-from-cells g cfg))
      (setq how (if (ed:SR:bs-pap g bs) "축척 칸 숫자로" "축척 칸 숫자로 (표준 용지 크기에 맞지 않음 - 창에서 출력 용지를 확인하세요)")))
    ((setq bs (ed:SR:guess-bs (- (caddr (nth 3 g)) (car (nth 3 g))) (- (cadddr (nth 3 g)) (cadr (nth 3 g)))))
      (setq how "용지 영역 크기로 (축척 칸 숫자 없음)"))
    (T
      (initget "A0 A1 A2 A3 A4")
      (setq k (getkword "\n축척 칸 숫자가 없고 용지 영역이 표준 크기(A0~A4 × 1·10·100)가 아닙니다. 출력 용지 [A0/A1/A2/A3/A4] <A3>: ")
            p (assoc (if k k "A3") ed:SR:*papers*) bs (ed:SR:pap-bs g p) how (strcat "출력 용지 " (car p) " 로"))))
  (setq g (ed:SR:setnth g 2 bs))
  (ed:c1:say (strcat "  출력 용지: " how " 정함 - " (ed:SR:papdesc g) ", 선택한 도곽 1:" (ed:SR:nstr (* (abs (nth 4 fr)) bs))))
  g
)
;;; 새 도곽 등록 → 등록 / nil.  기준 축척은 묻지 않음 (ed:SR:wiz-bs — 축척 칸 숫자 → 용지 영역 크기 → 그래도 없을 때만 출력 용지를 물음)
(defun ed:SR:wiz-new (cfg / es e ed g fr nm r)
  (setq es (entsel "\n등록할 도곽 블록(외부참조 포함) 또는 기준 문자를 선택하세요 <취소>: "))
  (if es
    (progn
      (setq e (car es) ed (entget e))
      (cond
        ((= (cdr (assoc 0 ed)) "INSERT")
          (setq g (list "B" (ed:SR:bname e) 1.0 nil T nil nil)))
        ((member (cdr (assoc 0 ed)) '("TEXT" "MTEXT"))
          (setq nm (ed:SR:clean (ed:SR:raw e) (ed:SR:mtext-p e)))
          (if (or (= nm "") (ed:SR:badname-p nm))
            (ed:c1:say "  → 이 문자는 쓸 수 없습니다 (빈 문자 또는 | ; ~ = 포함).")
            (setq g (list "T" nm 1.0 nil T nil (list (cons "h0" (ed:SR:nstr (cdr (assoc 40 ed))))))))))
      (cond
        ((null g) (if (not (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT"))) (ed:c1:say "  → 블록이나 문자를 선택하세요.")) nil)
        ((ed:SR:badname-p (nth 1 g)) (ed:c1:say "  → 이름에 | ; ~ = 가 있는 블록은 쓸 수 없습니다.") nil)
        ((= (type (setq fr (ed:SR:tmpframe g e))) 'STR) (ed:c1:say (strcat "  → " fr)) nil)
        (T
          (setq g (car fr))
          ;; 용지 영역: Enter = 블록 외곽 (문자 기준이면 꼭 지정)
          (setq r (ed:SR:pickrect fr (strcat "\n용지 영역(출력할 범위) 첫 모서리" (if (and (= (nth 0 g) "B") (nth 3 g)) " <블록 외곽>: " ": ")) nil))
          (if r (setq g (ed:SR:setnth g 3 r)))
          (if (null (nth 3 g))
            (progn (ed:c1:say "  → 용지 영역이 없어 등록하지 않았습니다.") nil)
            (progn
              (setq fr (ed:SR:setnth (ed:SR:setnth fr 0 g) 9 (ed:SR:wbox fr (nth 3 g))))
              (ed:SR:grbox (nth 9 fr) 3)
              ;; 도면 영역 (0.2.0): Enter = 없음
              (setq g (ed:SR:wiz-da g fr nil) fr (ed:SR:setnth fr 0 g))
              (setq g (ed:SR:wiz-items g fr nil))
              (cond
                ((null (nth 5 g)) (ed:c1:say "  → 지정한 칸이 없어 등록하지 않았습니다.") nil)
                (T (ed:SR:wiz-bs g fr cfg)))))))))
)
;;; 등록 g 의 도곽 하나 고르기 (Enter = 지금 공간에서 처음 찾은 것) → 도곽 / nil
(defun ed:SR:wiz-pickframe (g msg / es fr sp lst)
  (setq es (entsel (strcat msg " <지금 공간의 첫 도곽>: ")))
  (if es
    (setq fr (ed:SR:tmpframe g (car es)))
    (progn
      (setq sp (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB"))
            lst (vl-remove 'rot (ed:SR:frames-of g sp (if (= (nth 0 g) "T") (ed:SR:txcache sp)))))
      (setq fr (if lst (car lst) "지금 공간에 이 도곽이 없습니다."))))
  (if (= (type fr) 'STR) (progn (ed:c1:say (strcat "  → " fr)) nil) fr)
)
;;; 영역 보기: 용지(초록)·칸(빨강)·도면 영역(하늘색)을 화면에 잠시 그림
(defun ed:SR:wiz-show (g / fr)
  (if (setq fr (ed:SR:wiz-pickframe g (strcat "\n[" (nth 1 g) "] 영역을 볼 도곽을 선택하세요")))
    (progn
      (ed:SR:grbox (nth 9 fr) 3)
      (foreach it (nth 5 g)
        (if (= (cadr it) "R") (ed:SR:grbox (ed:SR:wbox fr (ed:SR:rect (caddr it))) 1)))
      (if (ed:SR:darea g) (ed:SR:grbox (ed:SR:wbox fr (ed:SR:darea g)) ed:SR:*dacol*))
      (getstring (strcat "\n초록 = 용지 영역, 빨강 = 칸" (if (ed:SR:darea g) ", 하늘색 = 도면 영역" " (도면 영역 없음)") ". Enter = 창으로 돌아감: "))
      (redraw)))
)
;;; 도곽 등록 (ED_SR 명령) → T (저장함) / nil (취소)
(defun ed:SR:shreg (/ r S go st saved g i regs j ck)
  (setq r (ed:SR:sh-load)
        S (list (cons "cfg" (car r)) (cons "regs" (cadr r)) (cons "idx" 0) (cons "msg" "") (cons "err" "")) go T)
  (while go
    (setq r (ed:SR:shdlg S) st (car r) S (cadr r) regs (ed:SR:g S "regs") i (ed:SR:g S "idx") g (ed:SR:at regs i))
    (cond
      ((= st 0) (setq go nil))
      ((= st 1) (ed:SR:sh-save (ed:SR:g S "cfg") regs) (setq go nil saved T))
      ((= st 2)
        (if (setq g (ed:SR:wiz-new (ed:SR:g S "cfg")))
          (progn
            ;; 같은 도곽(종류·이름)이 이미 있으면 새로 더하지 않고 바꿈 — 한 이름은 한 번만 (0.1.3)
            (setq j (vl-position T (mapcar '(lambda (x) (ed:SR:samereg x g)) regs))
                  ck (ed:SR:sccheck g (ed:SR:wiz-frames g (ed:SR:g S "cfg"))))
            (ed:c1:say (strcat "  " ck))
            (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "regs" (if j (ed:SR:setnth regs j g) (append regs (list g))))
                                   "idx" (if j j (length regs))))
            ;; 바로 저장 (0.1.14, 관리자 2026-11-18 '등록이 사라짐') — 창에서 [종료]·닫기를 눌러도 새 등록은 남음
            (ed:SR:sh-save (ed:SR:g S "cfg") (ed:SR:g S "regs"))
            (setq saved T
                  S (ed:c1:cfg-set S "msg" (strcat "[" (nth 1 g) "] " (if j "이미 있던 등록을 바꿔" "등록해") " 저장했습니다. " ck)))))
        (if (null g) (setq S (ed:c1:cfg-set S "msg" "등록하지 않았습니다."))))
      ((and (= st 3) g)
        ;; 칸 다시 지정도 바로 저장 (0.1.14). 도곽을 못 고르면 wiz-pickframe 이 까닭을 알림
        ;;  (0.1.13 까지는 그때 빈 ck 로 strcat 오류가 나 창이 닫히고 고친 것이 모두 사라졌음)
        (if (setq r (ed:SR:wiz-pickframe g (strcat "\n[" (nth 1 g) "] 칸을 다시 지정할 도곽을 선택하세요")))
          (progn
            (setq g (ed:SR:wiz-items g r T)
                  ck (ed:SR:sccheck g (ed:SR:wiz-frames g (ed:SR:g S "cfg")))
                  S (ed:c1:cfg-set S "regs" (ed:SR:setnth regs i g)))
            (ed:SR:sh-save (ed:SR:g S "cfg") (ed:SR:g S "regs"))
            (ed:c1:say (strcat "  " ck))
            (setq saved T S (ed:c1:cfg-set S "msg" (strcat "칸을 고쳐 저장했습니다. " ck))))
          (setq S (ed:c1:cfg-set S "msg" "도곽을 선택하지 않아 칸을 고치지 않았습니다."))))
      ((and (= st 4) g) (ed:SR:wiz-show g))
      ((and (= st 5) g)
        ;; 도면 영역 (0.2.0) — 칸 다시 지정처럼 바로 저장
        (if (setq r (ed:SR:wiz-pickframe g (strcat "\n[" (nth 1 g) "] 도면 영역을 지정할 도곽을 선택하세요")))
          (progn
            (setq g (ed:SR:wiz-da g r T) S (ed:c1:cfg-set S "regs" (ed:SR:setnth regs i g)))
            (redraw)
            (ed:SR:sh-save (ed:SR:g S "cfg") (ed:SR:g S "regs"))
            (setq saved T S (ed:c1:cfg-set S "msg" (if (ed:SR:darea g) "도면 영역을 저장했습니다." "도면 영역이 없습니다 (저장함)."))))
          (setq S (ed:c1:cfg-set S "msg" "도곽을 선택하지 않아 도면 영역을 고치지 않았습니다."))))))
  saved
)
;;; ---------- [도곽 등록 창 SHR 끝] ----------

;;; ---------- ED_SR 도곽 등록 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·2.2 SR (결정 G7-D1, Q-ARCH)
;;;  · 도곽 등록 창(SHR)을 엶. ED_EDN·SL 등 다른 도곽 기능의 [도곽 등록...] 버튼도 이 명령을 부름 (결정 G7-D2)
;;;  · 저장하면 지금 도면에서 등록한 도곽을 찾아 개수와 출력 축척 확인(축척 칸과 대조)을 알려 줌 (도면은 고치지 않음)
;;;  · 도면은 고치지 않지만 다른 명령과 같이 begin~end 묶음을 명령 함수가 듦 — *error* 와 끝에서 닫음 (0.1.5, 지침 4.3)
(defun c:ED_SR (/ *error* ust r sc fl)
  (defun *error* (msg)
    (vl-catch-all-apply 'redraw nil)
    (setq ed:SR:*shtmp* (ed:c1:dcl-delete ed:SR:*shtmp*))
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SR] 오류: " msg)))
    (princ))
  (setq ust (ed:c1:begin '("CMDECHO")))
  (if (ed:SR:shreg)
    (progn
      (setq r (ed:SR:sh-load) sc (ed:SR:scan (cadr r) (car r) "a"))
      (ed:c1:say (strcat "[ED_SR] 저장했습니다 (ED_SHEET). 이 도면(모형 + 모든 배치)에서 찾은 도곽 " (itoa (length (car sc))) "개"
                         (if (> (cadr sc) 0) (strcat ", 회전이 0·90·180·270° 가 아니어서 뺀 도곽 " (itoa (cadr sc)) "개") "")))
      (foreach g (cadr r)
        (setq fl nil)
        (foreach fr (car sc) (if (eq (car fr) g) (setq fl (cons fr fl))))
        (ed:c1:say (strcat "  " (if (nth 4 g) "" "(끔) ") (nth 1 g) " : " (itoa (length fl)) "개"
                           (if (nth 4 g) (strcat "  " (ed:SR:sccheck g fl)) "")))))
    (ed:c1:say "[ED_SR] 종료 - 저장하지 않았습니다."))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 도곽 등록 로드 완료 - 명령: ED_SR")
(princ)
