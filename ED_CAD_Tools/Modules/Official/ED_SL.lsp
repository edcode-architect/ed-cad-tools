;;;@ID        ED_SL
;;;@이름      도면 목록표
;;;@분류      Sheet
;;;@명령      ED_SL
;;;@유형      B
;;;@버전      0.1.22
;;;@기준버전  0.1.21
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.22 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.21 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.20 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.19 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.1.18 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.17 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.16 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.15 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.1.14 (SR 과 같은 블록) SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.1.13 주석만 바꿈 - 다른 기능 이름 GSP·GSN → ESP·EDN (동작 같음, 관리자 2026-11-18) / 0.1.12 표 문자 높이 한 칸(기본 300) 직접 입력 — 문자 높이(mm)·× 축척 칸 뺌, 기억한 값은 높이 × 축척으로 옮김 / 표 제목 직접 입력(기본 도면 목록) (관리자 2026-11-18) / 0.1.11 머리말만 바꿈 - @상태 CAD 실행 검증 (관리자 화면 확인, 확인표 1 도곽·출력 2026-11-13, 동작 같음) / 0.1.10 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.9 도곽 공통 SH (검증 GSP-3): 배치 이름의 . # [ ] @ 를 글자 그대로 비교 (그 배치 도곽을 놓치거나 다른 배치 도곽을 잡던 결함), 화면 문구 '고르다' → '선택' 꼴·주석의 개인 리습 이름 → 일반 표현 (검증 1단계 Q2·Q3) / 0.1.8 @상태를 '구현 완료' 로 내림 - 0.1.8 등은 문자열만 바뀐 판이라 시험을 거쳐 다시 승격 (관리자 결정 J4 2026-11-06), 코드는 같음
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 등록한 도곽의 번호·도면명·기타 칸을 읽어 도면 목록을 표나 CSV 로 만듭니다.
;;; 사용법 : ED_SL → 대화창(순서·열·미리보기) → [표 그리기] → 표 왼쪽 위 점 / [CSV 저장] → 파일 이름
;;; 순서   : 위치순(도곽 등록의 순서 설정) / 번호순(A-9 < A-10)
;;; 열     : 번호·도면명·기타1~4(등록한 칸만)·축척. 축척 = 축척 칸 값(숫자면 1/값), 칸이 비면 도곽 축척
;;; 표     : TABLE 객체, FOM 레이어(없으면 7번색), 제목(직접 입력, 기본 도면 목록)·문자 높이(기본 300, 직접 입력), 모든 칸 가운데 맞춤
;;; CSV    : UTF-8(BOM) — 엑셀에서 바로 한글로 열림
;;; 기억   : 순서·찾을 곳·열·표 제목·문자 높이·CSV 폴더 (ED_SL.txt), 도곽 등록은 ED_SHEET.txt
;;; 도곽 등록 : [도곽 등록...] 버튼과 등록이 없을 때는 ED_SR 을 부름 (ED_SR 도 로드해 두세요)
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
;;;  2. 새 함수 이름은 반드시 ed:SL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SL — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:SL:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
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
(setq ed:SL:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:SL:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:SL:*shprev* "ED_SHEET_prev")
(setq ed:SL:*shkeep* nil)
(setq ed:SL:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:SL:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:SL:*txtlay* "TXT")
(setq ed:SL:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:SL:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:SL:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:SL:g (al k) (cdr (assoc k al)))
(defun ed:SL:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:SL:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:SL:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:SL:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:SL:at (lst i) (if lst (nth i lst)))
(defun ed:SL:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:SL:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:SL:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:SL:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:SL:kname (k) (cond ((cdr (assoc k ed:SL:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:SL:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:SL:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:SL:rect (s / v)
  (setq v (mapcar 'ed:SL:num (ed:SL:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:SL:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:SL:rstr (r) (ed:SL:join (mapcar '(lambda (x) (ed:SL:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:SL:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:SL:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:SL:num (nth 2 f)) (> (ed:SL:num (nth 2 f)) 0) (setq pa (ed:SL:rect (nth 3 f))))
    (progn
      (foreach x (ed:SL:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:SL:split x "~"))) 3)
                (member (car it) ed:SL:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:SL:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:SL:tailn f 6))))
)
(defun ed:SL:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:SL:nstr (nth 2 g)) "|" (ed:SL:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:SL:join (append (mapcar '(lambda (it) (ed:SL:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:SL:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:SL:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:SL:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:SL:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:SL:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:SL:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:SL:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:SL:smul (g k / v) (setq v (ed:SL:num (ed:SL:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:SL:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:SL:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:SL:ename-of (g k / v) (setq v (ed:SL:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:SL:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:SL:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:SL:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:SL:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:SL:sh-extra (cfg f / h ln pos key ls)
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
(defun ed:SL:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:SL:*shdef*) i 1)
  (while (and (not ok) (<= i ed:SL:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:SL:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SL:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:SL:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:SL:*shdef*) f) i 1)
  (while (<= i ed:SL:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:SL:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:SL:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:SL:*shkeep* (reverse keep))
  (list (ed:SL:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:SL:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SL:*shprev*))
  (if (and (findfile f) (ed:SL:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:SL:reg-str regs) ed:SL:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:SL:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:SL:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:SL:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:SL:pct (s / i out c3)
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
(defun ed:SL:mclean (s / out i n c d k)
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
            (setq out (strcat out (chr (ed:SL:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:SL:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:SL:clean (s mt) (vl-string-trim " " (ed:SL:pct (if mt (ed:SL:mclean s) s))))
(defun ed:SL:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:SL:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:SL:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:SL:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:SL:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:SL:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:SL:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:SL:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:SL:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:SL:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:SL:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:SL:num (ed:SL:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:SL:clean (ed:SL:raw e) (ed:SL:mtext-p e)) (nth 1 g)))
        (setq ins (ed:SL:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:SL:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:SL:setnth fr 9 (ed:SL:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:SL:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:SL:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:SL:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:SL:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:SL:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:SL:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:SL:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:SL:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:SL:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:SL:clean (ed:SL:raw e) (ed:SL:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:SL:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:SL:xref-p (fr) (if (ed:SL:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:SL:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:SL:clean (ed:SL:raw e) (ed:SL:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:SL:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:SL:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:SL:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:SL:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:SL:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:SL:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:SL:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:SL:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:SL:intexts (fr r txs md / b out)
  (setq b (ed:SL:wbox fr r))
  (foreach tx txs (if (ed:SL:inbox tx b md) (setq out (cons tx out))))
  (ed:SL:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:SL:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:SL:clean (ed:SL:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:SL:kval (fr data / d r b ss i e p v)
  (setq d (ed:SL:split data ","))
  (if (and (= (length d) 6) (setq r (ed:SL:rect (ed:SL:join (cddr d) ","))))
    (progn
      (setq b (ed:SL:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:SL:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:SL:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:SL:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:SL:fread (fr it txs md / r out j)
  (setq j (cond ((ed:SL:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:SL:rect (caddr it)))
        (progn (setq out (ed:SL:intexts fr r txs md))
               (list (ed:SL:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:SL:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:SL:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:SL:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:SL:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:SL:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:SL:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:SL:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:SL:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:SL:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:SL:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:SL:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:SL:nat< (a b / i j ca cb na nb r)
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
            (setq na (ed:SL:digits a i) nb (ed:SL:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:SL:nsort (fl) (ed:SL:sort fl '(lambda (a b) (ed:SL:nat< (ed:SL:fval a "no") (ed:SL:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:SL:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:SL:spaces spm)
    (setq txs (ed:SL:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:SL:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:SL:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:SL:xtxloc xn)) xc)))
                   (setq ftx (ed:SL:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:SL:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:SL:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:SL:fdesc (fr)
  (strcat (if (= (ed:SL:fval fr "no") "") "(번호 없음)" (ed:SL:fval fr "no")) " " (ed:SL:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:SL:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:SL:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:SL:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:SL:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:SL:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:SL:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:SL:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:SL:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:SL:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:SL:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:SL:runs v t2))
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
(defun ed:SL:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:SL:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:SL:join (ed:SL:head strs k) j) post (ed:SL:join (ed:SL:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:SL:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:SL:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:SL:shapecut strs v nil))
        ((ed:SL:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:SL:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:SL:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:SL:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:SL:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:SL:rect (caddr (ed:SL:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:SL:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:SL:rect (caddr pit)))
           (setq pe (car (ed:SL:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:SL:w2l fr (ed:SL:tanchor ed)))
      (list (ed:SL:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:SL:align ed)))
    (progn
      (foreach kk ed:SL:*shkeys* (if (and (null ref) (ed:SL:fents fr kk)) (setq ref (entget (car (ed:SL:fents fr kk))))))
      (list (ed:SL:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:SL:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:SL:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:SL:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:SL:mklay ed:SL:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:SL:*txtlay*))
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
(defun ed:SL:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:SL:xref-p (car p))))
      (progn
        (setq ents (ed:SL:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:SL:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:SL:raw e)) undo))
                  (if (not (ed:SL:settext e s)) (setq fail (strcat (ed:SL:fdesc (car p)) " " (ed:SL:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:SL:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:SL:fdesc (car p)) " " (ed:SL:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:SL:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:SL:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:SL:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:SL:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:SL:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

;;; ---------- ED_SL 도면 목록표 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 2.2 SL·9장 (결정 G7-D1)
;;;  · 등록한 도곽(ED_SHEET)의 번호·도면명·기타 칸을 읽어 목록을 만듦
;;;  · 순서: 위치순(등록 창의 순서 설정) / 번호순(A-9 < A-10 자연 순서)
;;;  · 열: 번호·도면명·기타1~4(등록한 칸만)·축척(선택). 축척 열 = 축척 칸 값(숫자면 1/값), 칸이 없거나 비면 도곽 축척
;;;  · 출력: 표(TABLE, FOM 레이어 7번색, 모든 칸 가운데 맞춤) / CSV (UTF-8 BOM — 엑셀에서 한글이 바로 열림)
;;;  설정 ED_SL.txt (모두 기억함 — 대화창에서 매번 봄): srt p/n, sp a/c, cols 열 (no,nm,e1,e2,e3,e4,sc),
;;;       tht 표 문자 높이 (도면에 그려지는 높이, 기본 300, 관리자 2026-11-18), ttl 표 제목 (비우면 도면 목록), last 마지막 CSV 폴더
;;;       th·scl 옛 기억값 — tht 가 비어 있을 때 한 번 th × scl 로 옮김
(setq ed:SL:*defaults* '(("srt" . "p") ("sp" . "a") ("cols" . "no,nm,sc") ("th" . "3") ("scl" . "100") ("tht" . "") ("ttl" . "도면 목록") ("last" . "")))
(setq ed:SL:*rules* '(("srt" "p" "n") ("sp" "a" "c")))
(setq ed:SL:*tbl-layer* "FOM")
(setq ed:SL:*colkeys* '("no" "nm" "e1" "e2" "e3" "e4" "sc"))
(setq ed:SL:*tmp* nil)

(defun ed:SL:fix (cfg / v)
  (foreach k ed:SL:*rules*
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  (foreach k '(("th" . "3") ("scl" . "100"))
    (setq v (ed:SL:num (ed:c1:cfg-get cfg (car k))))
    (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg (car k) (cdr k)))))
  ;; 문자 높이가 비어 있으면 옛 기억값 문자 크기 × 축척으로 옮김 (3 × 100 → 300)
  (if (not (ed:SL:num (ed:c1:cfg-get cfg "tht")))
    (setq cfg (ed:c1:cfg-set cfg "tht" (ed:SL:nstr (* (ed:SL:num (ed:c1:cfg-get cfg "th")) (ed:SL:num (ed:c1:cfg-get cfg "scl")))))))
  cfg
)
;;; 표 제목 (비우면 도면 목록)
(defun ed:SL:title (cfg / s)
  (setq s (vl-string-trim " " (cond ((ed:c1:cfg-get cfg "ttl")) (""))))
  (if (= s "") "도면 목록" s)
)
(defun ed:SL:cols (cfg) (vl-remove-if-not '(lambda (k) (member k ed:SL:*colkeys*)) (ed:SL:split (ed:c1:cfg-get cfg "cols") ",")))

;;; ---------- 목록 만들기 (도면은 고치지 않음) ----------
;;; 열 머리 이름 (기타는 처음 등록한 이름)
(defun ed:SL:colname (k regs / g)
  (cond
    ((= k "sc") "축척")
    ((member k '("e1" "e2" "e3" "e4"))
      (setq g (vl-some '(lambda (x) (if (ed:SL:reg-item x k) x)) regs))
      (if g (ed:SL:ename-of g k) (ed:SL:kname k)))
    (T (ed:SL:kname k)))
)
;;; 축척 열 값: 값이 있는 축척 칸 중 배수가 1에 가장 가까운 칸 (A3 도곽의 A3 칸), 없으면 도곽 축척
(defun ed:SL:scval (fr / v ks)
  (setq ks (ed:SL:sort (vl-remove-if '(lambda (k) (= (ed:SL:fval fr k) "")) '("s1" "s2"))
                      '(lambda (a b) (< (abs (- (ed:SL:smul (car fr) a) 1.0)) (abs (- (ed:SL:smul (car fr) b) 1.0))))))
  (if ks (setq v (ed:SL:fval fr (car ks))))
  (cond ((null v) (strcat "1/" (ed:SL:nstr (nth 8 fr))))
        ((and (ed:SL:num v) (not (vl-string-search "/" v))) (strcat "1/" v))
        (T v))
)
;;; 쓸 열: 설정에서 고른 것 중 등록에 있는 것 (번호·도면명·축척은 늘 가능)
(defun ed:SL:usecols (cfg regs)
  (vl-remove-if-not '(lambda (k) (or (member k '("no" "nm" "sc")) (vl-some '(lambda (g) (ed:SL:reg-item g k)) regs))) (ed:SL:cols cfg))
)
;;; → (머리 줄들) 머리 = 열 이름 목록, 줄 = 값 목록
(defun ed:SL:rows (fl cfg regs / cols)
  (setq cols (ed:SL:usecols cfg regs))
  (if (= (ed:c1:cfg-get cfg "srt") "n") (setq fl (ed:SL:nsort fl)))
  (list (mapcar '(lambda (k) (ed:SL:colname k regs)) cols)
        (mapcar '(lambda (fr) (mapcar '(lambda (k) (if (= k "sc") (ed:SL:scval fr) (ed:SL:fval fr k))) cols)) fl))
)

;;; ---------- 표 ----------
(defun ed:SL:space (/ doc)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)))
  (if (and (= (getvar "TILEMODE") 0) (= (getvar "CVPORT") 1)) (vla-get-PaperSpace doc) (vla-get-ModelSpace doc))
)
(defun ed:SL:colw (nm) (cond ((cdr (assoc nm '(("번호" . 8.0) ("도면명" . 26.0) ("축척" . 8.0))))) (T 16.0)))
;;; 표(TABLE) 왼쪽 위 at(월드), 문자 높이 h → 표 객체 (FOM 레이어, 모든 칸 가운데 맞춤 — ED_QAT·QD 와 같은 방식)
(defun ed:SL:table (hdr rows at h ttl / nc nr tb i j)
  (setq nc (length hdr) nr (+ 2 (length rows)))
  (setq tb (vla-AddTable (ed:SL:space) (vlax-3d-point at) nr nc (* 2.0 h) (* 10.0 h)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-true))
  (vl-catch-all-apply 'vla-put-Layer (list tb (ed:SL:mklay ed:SL:*tbl-layer* 7)))
  (setq j 0)
  (foreach c hdr
    (vla-SetColumnWidth tb j (* (ed:SL:colw c) h))
    (vla-SetText tb 1 j c)
    (setq j (1+ j)))
  (vla-SetText tb 0 0 ttl)
  (setq i 2)
  (foreach r rows
    (setq j 0)
    (foreach c r (vla-SetText tb i j c) (setq j (1+ j)))
    (setq i (1+ i)))
  (setq i 0)
  (while (< i nr)
    (setq j 0)
    (while (< j nc)
      (vl-catch-all-apply 'vla-SetCellTextHeight (list tb i j h))
      (vl-catch-all-apply 'vla-SetCellAlignment (list tb i j 5))
      (setq j (1+ j)))
    (setq i (1+ i)))
  (vl-catch-all-apply 'vla-put-RegenerateTableSuppressed (list tb :vlax-false))
  tb
)

;;; ---------- CSV (UTF-8 BOM) ----------
(defun ed:SL:csvq (s)
  (if (vl-some '(lambda (c) (vl-string-search c s)) '("," "\"" "\n"))
    (strcat "\"" (ed:SL:join (ed:SL:split s "\"") "\"\"") "\"")
    s)
)
(defun ed:SL:csv-write (path hdr rows / h)
  (if (setq h (ed:c1:open path "w" "utf8-bom"))
    (progn
      (write-line (ed:SL:join (mapcar 'ed:SL:csvq hdr) ",") h)
      (foreach r rows (write-line (ed:SL:join (mapcar 'ed:SL:csvq r) ",") h))
      (close h)
      T))
)

;;; ---------- 대화창 ----------
(setq ed:SL:*dcl*
  '("ed_sl : dialog {"
    "  label = \"도면 목록표 (ED_SL)\";"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"srt\"; label = \"순서\";"
    "      : radio_button { key = \"rp\"; label = \"위치순\"; }"
    "      : radio_button { key = \"rn\"; label = \"번호순\"; }"
    "    }"
    "    : boxed_radio_row {"
    "      key = \"sp\"; label = \"찾을 곳\";"
    "      : radio_button { key = \"spa\"; label = \"모형 + 모든 배치\"; }"
    "      : radio_button { key = \"spc\"; label = \"지금 공간만\"; }"
    "    }"
    "  }"
    "  : boxed_row {"
    "    label = \"열 (기타 이름은 도곽 등록에서 정함)\";"
    "    : toggle { key = \"c_no\"; label = \"번호\"; }"
    "    : toggle { key = \"c_nm\"; label = \"도면명\"; }"
    "    : toggle { key = \"c_e1\"; label = \"기타1\"; }"
    "    : toggle { key = \"c_e2\"; label = \"기타2\"; }"
    "    : toggle { key = \"c_e3\"; label = \"기타3\"; }"
    "    : toggle { key = \"c_e4\"; label = \"기타4\"; }"
    "    : toggle { key = \"c_sc\"; label = \"축척\"; }"
    "  }"
    "  : boxed_column {"
    "    label = \"미리보기\";"
    "    : list_box { key = \"pv\"; height = 15; width = 96; tabs = \"10 40 60 80\"; }"
    "    : text { key = \"sum\"; width = 96; }"
    "  }"
    "  : row {"
    "    : edit_box { key = \"ttl\"; label = \"표 제목\"; edit_width = 24; }"
    "    : edit_box { key = \"tht\"; label = \"문자 높이\"; edit_width = 8; }"
    "  }"
    "  : text { key = \"msg\"; width = 96; }"
    "  : row {"
    "    : button { key = \"reg\"; label = \"도곽 등록...\"; }"
    "    : button { key = \"tbl\"; label = \"표 그리기\"; is_default = true; }"
    "    : button { key = \"csv\"; label = \"CSV 저장\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
(defun ed:SL:dlg-read (cfg / v)
  (if (member (setq v (get_tile "srt")) '("rp" "rn")) (setq cfg (ed:c1:cfg-set cfg "srt" (substr v 2))))
  (if (member (setq v (get_tile "sp")) '("spa" "spc")) (setq cfg (ed:c1:cfg-set cfg "sp" (substr v 3))))
  (setq cfg (ed:c1:cfg-set cfg "cols" (ed:SL:join (vl-remove-if-not '(lambda (k) (= (get_tile (strcat "c_" k)) "1")) ed:SL:*colkeys*) ",")))
  (foreach k '("ttl" "tht") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  cfg
)
(defun ed:SL:render (S / cfg rw er v regs)
  (setq cfg (ed:SL:g S "cfg") regs (ed:SL:g S "regs"))
  (set_tile "srt" (strcat "r" (ed:c1:cfg-get cfg "srt")))
  (set_tile "sp" (strcat "sp" (ed:c1:cfg-get cfg "sp")))
  (foreach k ed:SL:*colkeys*
    (set_tile (strcat "c_" k) (if (member k (ed:SL:cols cfg)) "1" "0"))
    (mode_tile (strcat "c_" k) (if (or (member k '("no" "nm" "sc")) (vl-some '(lambda (g) (ed:SL:reg-item g k)) regs)) 0 1)))
  (foreach k '("ttl" "tht") (set_tile k (ed:c1:cfg-get cfg k)))
  (setq er (cond ((not (and (setq v (ed:SL:num (ed:c1:cfg-get cfg "tht"))) (> v 0))) "문자 높이는 0보다 큰 숫자로 적으세요.")
                 ((null (ed:SL:usecols cfg regs)) "열을 하나 이상 선택하세요.")))
  (setq rw (ed:SL:rows (ed:SL:g S "fl") cfg regs))
  (ed:SL:set-list "pv" (cons (ed:SL:join (car rw) "\t") (mapcar '(lambda (r) (ed:SL:join r "\t")) (cadr rw))) nil)
  (set_tile "sum" (strcat "도곽 " (itoa (length (cadr rw))) "개"
                          (if (> (ed:SL:g S "rot") 0) (strcat " / 회전 도곽(0·90·180·270° 아님) " (itoa (ed:SL:g S "rot")) "개 뺌") "")))
  (set_tile "msg" (cond (er) ((ed:SL:g S "msg")) ("")))
  (foreach k '("tbl" "csv") (mode_tile k (if (and (null er) (cadr rw)) 0 1)))
  (ed:c1:cfg-set (ed:c1:cfg-set S "rw" rw) "err" (if er er ""))
)
(defun ed:SL:on1 (key S) (ed:SL:render (ed:c1:cfg-set (ed:c1:cfg-set S "cfg" (ed:SL:dlg-read (ed:SL:g S "cfg"))) "msg" "")))
(defun ed:SL:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:SL:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      (ed:c1:cfg-set S "err" "x"))
    r)
)
;;; 대화창 한 번 → (상태 S)  1 표 그리기, 2 CSV 저장, 3 도곽 등록, 5 찾을 곳 바뀜, 0 취소
(defun ed:SL:dialog (S / id st)
  (setq st 0 ed:SL:*tmp* (ed:c1:dcl-write ed:SL:*dcl*))
  (if ed:SL:*tmp*
    (progn
      (setq id (load_dialog ed:SL:*tmp*))
      (if (and (>= id 0) (new_dialog "ed_sl" id))
        (progn
          (setq S (ed:SL:render S))
          (foreach k '("srt" "c_no" "c_nm" "c_e1" "c_e2" "c_e3" "c_e4" "c_sc" "ttl" "tht")
            (action_tile k (strcat "(setq S (ed:SL:on \"" k "\" S))")))
          (action_tile "sp" "(setq S (ed:SL:on \"sp\" S)) (done_dialog 5)")
          (action_tile "reg" "(setq S (ed:SL:on \"reg\" S)) (done_dialog 3)")
          (action_tile "tbl" "(setq S (ed:SL:on \"tbl\" S)) (if (= (ed:SL:g S \"err\") \"\") (done_dialog 1))")
          (action_tile "csv" "(setq S (ed:SL:on \"csv\" S)) (if (= (ed:SL:g S \"err\") \"\") (done_dialog 2))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED_SL] 대화창을 열 수 없습니다.")))))
  (setq ed:SL:*tmp* (ed:c1:dcl-delete ed:SL:*tmp*))
  (list st S)
)

;;; ---------- 실행 ----------
(defun ed:SL:load-frames (S / r sc)
  (setq r (ed:SL:sh-load))
  (if (null (vl-remove-if-not '(lambda (g) (nth 4 g)) (cadr r)))
    nil
    (progn
      (setq sc (ed:SL:scan (cadr r) (car r) (ed:c1:cfg-get (ed:SL:g S "cfg") "sp")))
      (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "fl" (car sc)) "rot" (cadr sc)) "regs" (cadr r))))
)
;;; 표 그리기 → 표 객체 / nil.  U 한 번 묶음(begin~end)은 명령 함수가 이 함수 앞뒤로 듦 (0.1.5, 지침 4.3)
(defun ed:SL:draw (rw at cfg / tb)
  (setq tb (vl-catch-all-apply 'ed:SL:table
                               (list (car rw) (cadr rw) at (ed:SL:num (ed:c1:cfg-get cfg "tht")) (ed:SL:title cfg))))
  (if (vl-catch-all-error-p tb) (progn (ed:c1:say (strcat "  → 표를 만들지 못했습니다: " (vl-catch-all-error-message tb))) nil) tb)
)
(defun c:ED_SL (/ *error* ust S go r st p f cfg tb)
  (defun *error* (msg)
    (setq ed:SL:*tmp* (ed:c1:dcl-delete ed:SL:*tmp*))
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SL] 오류: " msg)))
    (princ))
  (setq S (list (cons "cfg" (ed:SL:fix (ed:c1:cfg-load "ED_SL" ed:SL:*defaults*))) (cons "msg" "") (cons "err" "")
                (cons "fl" nil) (cons "rot" 0) (cons "regs" nil) (cons "rw" nil)))
  (setq go T)
  (if (null (setq r (ed:SL:load-frames S)))
    (progn
      (ed:c1:say "[ED_SL] 등록된 도곽이 없습니다.")
      (if (and (ed:SL:sr-open) (setq r (ed:SL:load-frames S))) (setq S r) (setq go nil)))
    (setq S r))
  (while go
    (setq r (ed:SL:dialog S) st (car r) S (cadr r) cfg (ed:SL:g S "cfg"))
    (cond
      ((= st 0) (setq go nil) (ed:c1:say "[ED_SL] 종료 - 도면과 설정을 바꾸지 않았습니다."))
      ((= st 1)
        (setq go nil)
        (ed:c1:cfg-save "ED_SL" cfg)
        (if (setq p (getpoint "\n표의 왼쪽 위 점: "))
          (progn
            (setq ust (ed:c1:begin '("CMDECHO")))
            (setq tb (ed:SL:draw (ed:SL:g S "rw") (trans p 1 0) cfg))
            (setq ust (ed:c1:end ust))
            (if tb
              (ed:c1:say (strcat "[ED_SL] 도면 목록표 " (itoa (length (cadr (ed:SL:g S "rw")))) "줄 (FOM 레이어). U 한 번으로 지웁니다."))))))
      ((= st 2)
        (setq go nil)
        (setq f (getfiled "도면 목록 CSV 저장"
                          (strcat (if (/= (ed:c1:cfg-get cfg "last") "") (strcat (ed:c1:cfg-get cfg "last") "\\") (getvar "DWGPREFIX"))
                                  (vl-filename-base (getvar "DWGNAME")) "_도면목록.csv")
                          "csv" 1))
        (if f
          (progn
            (ed:c1:cfg-save "ED_SL" (ed:c1:cfg-set cfg "last" (vl-filename-directory f)))
            (if (ed:SL:csv-write f (car (ed:SL:g S "rw")) (cadr (ed:SL:g S "rw")))
              (ed:c1:say (strcat "[ED_SL] CSV 저장: " f " (" (itoa (length (cadr (ed:SL:g S "rw")))) "줄, UTF-8)"))
              (ed:c1:say (strcat "[ED_SL] CSV 를 쓸 수 없습니다 (엑셀에서 열려 있는지 확인): " f))))))
      ((= st 3)
        (if (not (ed:SL:sr-open))
          (setq S (ed:c1:cfg-set S "msg" "도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).")))
        (if (setq r (ed:SL:load-frames S)) (setq S r) (setq S (ed:c1:cfg-set S "fl" nil))))
      ((= st 5) (if (setq r (ed:SL:load-frames S)) (setq S r)))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 도면 목록표 로드 완료 - 명령: ED_SL")
(princ)
