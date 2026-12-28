;;;@ID        ED_SX
;;;@이름      도곽 문자·속성 CSV 일괄 수정
;;;@분류      Sheet
;;;@명령      ED_SX
;;;@유형      B
;;;@버전      0.1.20
;;;@기준버전  0.1.19
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.20 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.19 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.18 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.17 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.1.16 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.15 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.14 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.13 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.1.12 (SR 과 같은 블록) SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.1.11 주석만 바꿈 - 다른 기능 이름 GSP·GSN → ESP·EDN (동작 같음, 관리자 2026-11-18) / 0.1.10 머리말만 바꿈 - @상태 CAD 실행 검증 (관리자 화면 확인, 확인표 1 도곽·출력 2026-11-13, 동작 같음) / 0.1.9 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.8 도곽 공통 SH (검증 GSP-3): 배치 이름의 . # [ ] @ 를 글자 그대로 비교 (그 배치 도곽을 놓치거나 다른 배치 도곽을 잡던 결함), 화면 문구 '고르다' → '선택' 꼴·주석의 개인 리습 이름 → 일반 표현 (검증 1단계 Q2·Q3) / 0.1.7 @상태를 '구현 완료' 로 내림 - 0.1.8 등은 문자열만 바뀐 판이라 시험을 거쳐 다시 승격 (관리자 결정 J4 2026-11-06), 코드는 같음
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 도곽의 번호·도면명·기타 칸이나 블록 속성을 CSV 로 내보내 엑셀에서 고친 뒤 한꺼번에 도면에 씁니다.
;;; 사용법 : ED_SX → [CSV 내보내기...] → 엑셀에서 고쳐 저장 → ED_SX → [CSV 가져오기...] → 미리보기 확인 → [적용]
;;; 대상   : 등록한 도곽의 칸 (번호·도면명·기타1~4·축척1·2) / 블록 속성 전체 (등록 없이, 블록 이름 * ? 와일드카드)
;;; 고정 열 : 도면·공간·핸들(·블록)은 고치지 마세요. 줄은 핸들로 찾으므로 엑셀에서 줄 순서를 바꿔도 됩니다
;;; 쓰기   : 칸에 문자가 있으면 내용만 바꿈 (스타일·위치·레이어 그대로), 비어 있으면 TXT 레이어에 새로 씀
;;; 번호 조각 : A- / 406 처럼 나뉜 번호에 S-001 을 주면 S- / 001 로 나눠 씀 (글자·기호·숫자 덩어리 모양대로)
;;; 건너뜀 : 도면에 없는 핸들, 다른 도면의 줄, 잠긴 레이어, 조각 모양을 맞출 수 없는 번호, 빈 값(문자 칸 — 지우려면 도면에서)
;;; 엑셀 보호 : (기본 켬) 001 · 1/40 · 2026. 10 같은 값이 엑셀에서 숫자·날짜로 바뀌지 않게 내보냄
;;; CSV    : 내보내기는 UTF-8(BOM). 가져오기는 엑셀 'CSV UTF-8'·'CSV(쉼표로 분리)' 모두 읽음. 셀 안 줄바꿈은 공백으로
;;; 기억   : 대상·블록 이름·순서·내보낼 곳·엑셀 보호·마지막 CSV (ED_SX.txt), 도곽 등록은 ED_SHEET.txt
;;; 외부참조 도곽 : 칸 값은 외부참조 안의 문자로 읽고, 쓰기는 건너뜀 (원본 파일에서 고치세요)
;;; 도곽 등록 : [도곽 등록...] 버튼은 ED_SR 을 부름 (ED_SR 도 로드해 두세요). 블록 속성 전체는 등록 없이 씀
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [도곽 공통 SH]는 ED_SR·EDN·SL·ESP·SX·SDW 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;; [도곽 등록 창 SHR]은 ED_SR 에만 있습니다. 다른 기능의 [도곽 등록...] 버튼은 ED_SR 을 부릅니다
;;;   (ED_SR 이 로드돼 있지 않으면 "ED_SR 을 먼저 불러오세요" 안내).
;;; 도곽 등록은 ED_SHEET.txt 한 곳에 저장되고 모든 도곽 기능이 함께 씁니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SX: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SX — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:SX:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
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
(setq ed:SX:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:SX:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:SX:*shprev* "ED_SHEET_prev")
(setq ed:SX:*shkeep* nil)
(setq ed:SX:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:SX:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:SX:*txtlay* "TXT")
(setq ed:SX:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:SX:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:SX:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:SX:g (al k) (cdr (assoc k al)))
(defun ed:SX:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:SX:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:SX:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:SX:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:SX:at (lst i) (if lst (nth i lst)))
(defun ed:SX:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:SX:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:SX:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:SX:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:SX:kname (k) (cond ((cdr (assoc k ed:SX:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:SX:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:SX:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:SX:rect (s / v)
  (setq v (mapcar 'ed:SX:num (ed:SX:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:SX:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:SX:rstr (r) (ed:SX:join (mapcar '(lambda (x) (ed:SX:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:SX:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:SX:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:SX:num (nth 2 f)) (> (ed:SX:num (nth 2 f)) 0) (setq pa (ed:SX:rect (nth 3 f))))
    (progn
      (foreach x (ed:SX:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:SX:split x "~"))) 3)
                (member (car it) ed:SX:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:SX:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:SX:tailn f 6))))
)
(defun ed:SX:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:SX:nstr (nth 2 g)) "|" (ed:SX:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:SX:join (append (mapcar '(lambda (it) (ed:SX:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:SX:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:SX:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:SX:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:SX:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:SX:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:SX:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:SX:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:SX:smul (g k / v) (setq v (ed:SX:num (ed:SX:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:SX:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:SX:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:SX:ename-of (g k / v) (setq v (ed:SX:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:SX:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:SX:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:SX:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:SX:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:SX:sh-extra (cfg f / h ln pos key ls)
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
(defun ed:SX:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:SX:*shdef*) i 1)
  (while (and (not ok) (<= i ed:SX:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:SX:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SX:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:SX:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:SX:*shdef*) f) i 1)
  (while (<= i ed:SX:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:SX:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:SX:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:SX:*shkeep* (reverse keep))
  (list (ed:SX:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:SX:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SX:*shprev*))
  (if (and (findfile f) (ed:SX:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:SX:reg-str regs) ed:SX:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:SX:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:SX:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:SX:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:SX:pct (s / i out c3)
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
(defun ed:SX:mclean (s / out i n c d k)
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
            (setq out (strcat out (chr (ed:SX:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:SX:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:SX:clean (s mt) (vl-string-trim " " (ed:SX:pct (if mt (ed:SX:mclean s) s))))
(defun ed:SX:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:SX:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:SX:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:SX:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:SX:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:SX:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:SX:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:SX:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:SX:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:SX:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:SX:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:SX:num (ed:SX:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:SX:clean (ed:SX:raw e) (ed:SX:mtext-p e)) (nth 1 g)))
        (setq ins (ed:SX:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:SX:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:SX:setnth fr 9 (ed:SX:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:SX:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:SX:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:SX:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:SX:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:SX:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:SX:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:SX:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:SX:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:SX:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:SX:clean (ed:SX:raw e) (ed:SX:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:SX:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:SX:xref-p (fr) (if (ed:SX:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:SX:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:SX:clean (ed:SX:raw e) (ed:SX:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:SX:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:SX:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:SX:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:SX:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:SX:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:SX:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:SX:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:SX:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:SX:intexts (fr r txs md / b out)
  (setq b (ed:SX:wbox fr r))
  (foreach tx txs (if (ed:SX:inbox tx b md) (setq out (cons tx out))))
  (ed:SX:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:SX:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:SX:clean (ed:SX:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:SX:kval (fr data / d r b ss i e p v)
  (setq d (ed:SX:split data ","))
  (if (and (= (length d) 6) (setq r (ed:SX:rect (ed:SX:join (cddr d) ","))))
    (progn
      (setq b (ed:SX:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:SX:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:SX:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:SX:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:SX:fread (fr it txs md / r out j)
  (setq j (cond ((ed:SX:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:SX:rect (caddr it)))
        (progn (setq out (ed:SX:intexts fr r txs md))
               (list (ed:SX:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:SX:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:SX:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:SX:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:SX:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:SX:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:SX:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:SX:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:SX:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:SX:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:SX:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:SX:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:SX:nat< (a b / i j ca cb na nb r)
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
            (setq na (ed:SX:digits a i) nb (ed:SX:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:SX:nsort (fl) (ed:SX:sort fl '(lambda (a b) (ed:SX:nat< (ed:SX:fval a "no") (ed:SX:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:SX:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:SX:spaces spm)
    (setq txs (ed:SX:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:SX:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:SX:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:SX:xtxloc xn)) xc)))
                   (setq ftx (ed:SX:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:SX:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:SX:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:SX:fdesc (fr)
  (strcat (if (= (ed:SX:fval fr "no") "") "(번호 없음)" (ed:SX:fval fr "no")) " " (ed:SX:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:SX:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:SX:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:SX:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:SX:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:SX:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:SX:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:SX:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:SX:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:SX:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:SX:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:SX:runs v t2))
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
(defun ed:SX:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:SX:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:SX:join (ed:SX:head strs k) j) post (ed:SX:join (ed:SX:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:SX:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:SX:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:SX:shapecut strs v nil))
        ((ed:SX:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:SX:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:SX:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:SX:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:SX:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:SX:rect (caddr (ed:SX:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:SX:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:SX:rect (caddr pit)))
           (setq pe (car (ed:SX:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:SX:w2l fr (ed:SX:tanchor ed)))
      (list (ed:SX:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:SX:align ed)))
    (progn
      (foreach kk ed:SX:*shkeys* (if (and (null ref) (ed:SX:fents fr kk)) (setq ref (entget (car (ed:SX:fents fr kk))))))
      (list (ed:SX:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:SX:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:SX:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:SX:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:SX:mklay ed:SX:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:SX:*txtlay*))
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
(defun ed:SX:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:SX:xref-p (car p))))
      (progn
        (setq ents (ed:SX:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:SX:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:SX:raw e)) undo))
                  (if (not (ed:SX:settext e s)) (setq fail (strcat (ed:SX:fdesc (car p)) " " (ed:SX:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:SX:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:SX:fdesc (car p)) " " (ed:SX:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:SX:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:SX:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:SX:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:SX:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:SX:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

;;; ---------- ED_SX 도곽 문자·속성 CSV 일괄 수정 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 2.2 SX·6장 Q-SX (CALS + EMTT 합침, 결정 G7-D1)
;;;  · 내보내기: 도곽(또는 속성 블록)마다 한 줄로 CSV(UTF-8 BOM) 저장 → 엑셀에서 고침 → 가져오기
;;;  · 고정 열 도면·공간·핸들(+ 블록)은 고치지 않음. 줄은 핸들로 찾으므로 엑셀에서 줄 순서를 바꿔도 됨
;;;  · 대상 2가지
;;;      r 등록한 도곽의 칸 (번호·도면명·기타1~4·축척1·2) — 도곽 등록(ED_SHEET) 을 씀
;;;      b 블록 속성 전체 — 등록 없이, 이름이 맞는 속성 블록의 모든 속성 (와일드카드 * ?, 쉼표로 여러 개)
;;;  · 가져오기: 바뀐 칸만 미리보기 → [적용]. 칸에 문자가 있으면 내용만 바꾸고, 비어 있으면 TXT 레이어에 새로 씀
;;;    번호가 조각나 있으면(A- / 406) 머리말이 다른 값(S-001)도 덩어리 모양대로 나눠 씀 (0.1.3, 결정 Q-SX1)
;;;    (ED_EDN 과 같은 SH 쓰기 함수). 모두 바꾼 뒤 하나라도 실패하면 모두 되돌림. U 한 번으로 전체 되돌리기
;;;  · 건너뜀: 도면에 없는 핸들, 다른 도면의 줄, 잠긴 레이어(속성은 그 블록의 레이어도), 조각 모양을 맞출 수 없는 번호,
;;;            빈 값(문자 칸 — 문자를 지우려면 도면에서. 속성은 빈 값도 씀)
;;;  · (0.1.5 결함 A) 외부참조 도곽: 내보내기는 외부참조 안 문자로 읽은 값, 가져오기는 그 도곽 칸을 모두 건너뜀
;;;    ('건너뜀 - 외부참조 도곽 (원본 파일에서 고치세요)'). 0.1.4 는 빈 칸으로 읽어 그 위에 TXT 새 문자를 겹쳐 썼음
;;;  · 엑셀 보호(기본 켬): 값을 ="값" 으로 내보내 엑셀이 001 → 1, 1/40 → 날짜처럼 바꾸지 않게 함. 핸들 칸은 늘 보호
;;;  · CSV 읽기: 사용자가 엑셀·메모장으로 고친 파일이므로 인코딩 인자 없이 읽음 (지침 7장, 사전 시험 S5)
;;;    셀 안 줄바꿈은 공백으로 (0.1판 — MTEXT 줄바꿈 쓰기는 다음 판)
;;;  설정 ED_SX.txt (모두 기억함 — 대화창에서 매번 봄): mode r/b, bpat 블록 이름, srt p 위치순 / n 번호순,
;;;       sp a 모형+모든 배치 / c 지금 공간, xq 엑셀 보호 1/0, csv 마지막 CSV 파일
(setq ed:SX:*defaults* '(("mode" . "r") ("bpat" . "*") ("srt" . "p") ("sp" . "a") ("xq" . "1") ("csv" . "")))
(setq ed:SX:*rules* '(("mode" "r" "b") ("srt" "p" "n") ("sp" "a" "c") ("xq" "1" "0")))
;;; 고정 열 이름 (고치지 않는 열)
(setq ed:SX:*fixcols* '("도면" "공간" "핸들"))
(setq ed:SX:*blkcol* "블록")
;;; 엑셀 수식 문자열 한도 — 이보다 긴 값은 보호하지 않음
(setq ed:SX:*xqmax* 250)
;;; 대화창 임시 파일 (*error* 가 지울 수 있게 전역)
(setq ed:SX:*tmp* nil)

(defun ed:SX:fix (cfg)
  (foreach k ed:SX:*rules*
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  (if (= (vl-string-trim " " (ed:c1:cfg-get cfg "bpat")) "") (setq cfg (ed:c1:cfg-set cfg "bpat" "*")))
  cfg
)

;;; ---------- CSV 쓰기 (UTF-8 BOM — 엑셀에서 한글이 바로 열림, 그룹 5 K10) ----------
(defun ed:SX:csvq (s)
  (if (vl-some '(lambda (c) (vl-string-search c s)) '("," "\"" "\n" ";"))
    (strcat "\"" (ed:SX:join (ed:SX:split s "\"") "\"\"") "\"")
    s)
)
;;; 엑셀 보호: 값 → ="값" (값 안의 " 는 "")
(defun ed:SX:xcell (s)
  (if (and (/= s "") (<= (strlen s) ed:SX:*xqmax*))
    (strcat "=\"" (ed:SX:join (ed:SX:split s "\"") "\"\"") "\"")
    s)
)
;;; 줄 하나 → CSV 한 줄. xq = 모든 칸 보호, 아니면 hi 번째(0부터) 칸만 보호
(defun ed:SX:csvline (r xq hi / i)
  (setq i -1)
  (ed:SX:join (mapcar '(lambda (s) (setq i (1+ i)) (ed:SX:csvq (if (or xq (= i hi)) (ed:SX:xcell s) s))) r) ",")
)
;;; 머리줄 hdr 과 줄들 rows 를 path 에 → T / nil (핸들은 셋째 칸)
(defun ed:SX:csv-write (path hdr rows xq / h)
  (if (setq h (ed:c1:open path "w" "utf8-bom"))
    (progn
      (write-line (ed:SX:join (mapcar 'ed:SX:csvq hdr) ",") h)
      (foreach r rows (write-line (ed:SX:csvline r xq 2) h))
      (close h)
      T))
)

;;; ---------- CSV 읽기 ----------
;;; 한 줄 → (칸들 따옴표가-열린-채-끝남).  "" 는 따옴표 하나
(defun ed:SX:fields (s d / out cur i n c inq)
  (setq cur "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      (inq
        (if (= c "\"")
          (if (= (substr s (1+ i) 1) "\"") (setq cur (strcat cur c) i (1+ i)) (setq inq nil))
          (setq cur (strcat cur c))))
      ((= c "\"") (setq inq T))
      ((= c d) (setq out (cons cur out) cur ""))
      (T (setq cur (strcat cur c))))
    (setq i (1+ i)))
  (list (reverse (cons cur out)) inq)
)
;;; 엑셀 보호를 벗김: ="값" → 값
(defun ed:SX:unx (s)
  (if (and (>= (strlen s) 3) (= (substr s 1 2) "=\"") (= (substr s (strlen s)) "\""))
    (ed:SX:join (ed:SX:split (substr s 3 (- (strlen s) 3)) "\"\"") "\"")
    s)
)
;;; 구분 문자: 머리줄에 쉼표가 있으면 쉼표, 없으면 탭, 그다음 세미콜론
(defun ed:SX:delim (s)
  (cond ((vl-string-search "," s) ",") ((vl-string-search "\t" s) "\t") ((vl-string-search ";" s) ";") (T ","))
)
;;; CSV 파일 → 줄들 (줄 = 칸 목록. 보호 벗기고 앞뒤 공백 지움, 빈 줄 뺌) / nil (읽을 수 없음)
;;;  사용자가 엑셀·메모장으로 고친 파일이므로 인코딩 인자 없이 읽음 (지침 7장, 사전 시험 S5)
;;;  따옴표 안 줄바꿈(엑셀 셀 안 줄바꿈)은 공백으로 이어 붙임
(defun ed:SX:csv-load (path / h ln nx d r out)
  (if (and path (/= path "") (findfile path) (setq h (open path "r")))
    (progn
      (while (setq ln (read-line h))
        (if (null d)
          (progn (if (= (substr ln 1 1) (chr 65279)) (setq ln (substr ln 2))) (setq d (ed:SX:delim ln))))
        (setq r (ed:SX:fields ln d))
        (while (and (cadr r) (setq nx (read-line h)))
          (setq ln (strcat ln " " nx) r (ed:SX:fields ln d)))
        (setq r (mapcar '(lambda (x) (vl-string-trim " \t" (ed:SX:unx x))) (car r)))
        (if (vl-some '(lambda (x) (/= x "")) r) (setq out (cons r out))))
      (close h)
      (reverse out)))
)

;;; ---------- 내보낼 표 (도면은 고치지 않음) ----------
;;; 등록 도곽에서 쓸 칸 = 켜진 등록에 있는 칸 (번호·도면명·기타1~4·축척1·2 순서)
(defun ed:SX:rkeys (regs)
  (vl-remove-if-not '(lambda (k) (vl-some '(lambda (g) (and (nth 4 g) (ed:SX:reg-item g k))) regs)) ed:SX:*shkeys*)
)
;;; 열 이름 (기타는 처음 등록한 이름)
(defun ed:SX:colname (k regs / g)
  (setq g (vl-some '(lambda (x) (if (and (nth 4 x) (ed:SX:reg-item x k)) x)) regs))
  (if (and g (member k '("e1" "e2" "e3" "e4"))) (ed:SX:ename-of g k) (ed:SX:kname k))
)
;;; 칸 키의 표시 이름 (속성은 태그)
(defun ed:SX:cname (k regs) (if (= (substr k 1 1) "@") (substr k 2) (ed:SX:colname k regs)))
(defun ed:SX:handle (e) (cdr (assoc 5 (entget e))))
;;; 고정 열 값 (도면 공간 핸들)
(defun ed:SX:fixvals (fr) (list (getvar "DWGNAME") (nth 2 fr) (ed:SX:handle (nth 1 fr))))

;;; ---------- 블록 속성 (등록 없이 — CALS 방식) ----------
;;; 속성 블록 e (공간 sp) → 도곽과 같은 모양의 목록. 칸 키 = "@" + 태그, 번호 칸 no 는 설명용 (블록 <핸들>)
(defun ed:SX:aframe (e sp / ed a ad its tg p nm)
  (setq ed (entget e) nm (ed:SX:bname e) p (cdr (assoc 10 ed)) a (entnext e))
  (while (and a (= (cdr (assoc 0 (setq ad (entget a)))) "ATTRIB"))
    (setq tg (strcat "@" (strcase (cdr (assoc 2 ad)))))
    (if (not (assoc tg its)) (setq its (cons (list tg (ed:SX:clean (ed:SX:raw a) nil) (list a)) its)))
    (setq a (entnext a)))
  (list (list "B" nm 1.0 nil T nil nil) e sp p 1.0 1.0 0.0 '(0.0 0.0 0.0) 1.0 (list (car p) (cadr p) (car p) (cadr p))
        (cons (list "no" (strcat nm " <" (ed:SX:handle e) ">") nil) (reverse its)))
)
;;; 공간들에서 이름이 pat 에 맞는 속성 블록들 (공간마다 위치순, scfg = 도곽 등록의 순서 설정)
(defun ed:SX:aframes (pat spm scfg / ss i e out fl)
  (foreach sp (ed:SX:spaces spm)
    (setq ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:SX:wesc sp)))) i 0 fl nil)
    (while (and ss (< i (sslength ss)))
      (setq e (ssname ss i) i (1+ i))
      (if (wcmatch (strcase (ed:SX:bname e)) (strcase pat)) (setq fl (cons (ed:SX:aframe e sp) fl))))
    (setq out (append out (ed:SX:order (reverse fl) scfg))))
  out
)
;;; 줄 설명 (속성 블록은 블록 <핸들> [공간])
(defun ed:SX:rdesc (fr)
  (if (nth 3 (car fr)) (ed:SX:fdesc fr) (strcat (ed:SX:fval fr "no") "  [" (nth 2 fr) "]"))
)
;;; → (머리 줄들)  줄 = 칸 값 목록 (보호 전)
(defun ed:SX:exp-table (S / cfg fl regs ks tags)
  (setq cfg (ed:SX:g S "cfg") regs (ed:SX:g S "regs"))
  (if (= (ed:c1:cfg-get cfg "mode") "b")
    (progn
      (setq fl (ed:SX:g S "afl"))
      (foreach fr fl (foreach it (cdr (nth 10 fr)) (if (not (member (car it) tags)) (setq tags (cons (car it) tags)))))
      (setq tags (reverse tags))
      (list (append ed:SX:*fixcols* (list ed:SX:*blkcol*) (mapcar '(lambda (tg) (substr tg 2)) tags))
            (mapcar '(lambda (fr) (append (ed:SX:fixvals fr) (list (nth 1 (car fr))) (mapcar '(lambda (tg) (ed:SX:fval fr tg)) tags))) fl)))
    (progn
      (setq fl (ed:SX:g S "fl") ks (ed:SX:rkeys regs))
      (if (= (ed:c1:cfg-get cfg "srt") "n") (setq fl (ed:SX:nsort fl)))
      (list (append ed:SX:*fixcols* (mapcar '(lambda (k) (ed:SX:colname k regs)) ks))
            (mapcar '(lambda (fr) (append (ed:SX:fixvals fr) (mapcar '(lambda (k) (ed:SX:fval fr k)) ks))) fl))))
)

;;; ---------- 가져오기 계획 (도면은 고치지 않음 — 대화창 안에서도 부름) ----------
;;; 칸 종류: R·A·K (등록 칸) / "A" (속성 블록의 @태그) / nil (없음)
(defun ed:SX:itype (fr k)
  (if (= (substr k 1 1) "@")
    (if (assoc k (nth 10 fr)) "A")
    (cadr (ed:SX:reg-item (car fr) k)))
)
;;; 잠긴 레이어: 문자 자신, 속성이면 그 블록도
(defun ed:SX:lock-p (e / o)
  (or (ed:c1:locked-p e)
      (and (= (cdr (assoc 0 (entget e))) "ATTRIB") (setq o (cdr (assoc 330 (entget e)))) (ed:c1:locked-p o)))
)
(defun ed:SX:clean-list (fr k) (mapcar '(lambda (e) (ed:SX:clean (ed:SX:raw e) (ed:SX:mtext-p e))) (ed:SX:fents fr k)))
;;; 칸 k 에 값 v 를 쓰는 계획 하나 → (fr k 새조각들) / 건너뜀 까닭 문자열 / nil (같음)
(defun ed:SX:put (fr k v / ents ty new)
  (setq ents (ed:SX:fents fr k) ty (ed:SX:itype fr k))
  (cond
    ((= (ed:SX:fval fr k) v) nil)
    ((null ty) (if (= (substr k 1 1) "@") "이 블록에 없는 속성" "이 도곽에 등록되지 않은 칸"))
    ((ed:SX:xref-p fr) ed:SX:*xrefwhy*)
    ((vl-some 'ed:SX:lock-p ents) "잠긴 레이어")
    ((and (= v "") (= ty "R")) "빈 값은 쓰지 않음 (문자를 지우려면 도면에서)")
    ((null ents) (if (= ty "R") (list fr k (list v)) "속성이 없음"))
    ((setq new (ed:SX:resplit (ed:SX:clean-list fr k) v (cond ((ed:SX:reg-op (car fr) "j")) (""))))
      (list fr k new))
    (T "조각 모양이 달라 쓸 수 없음 (글자·숫자 덩어리가 지금 문자 조각과 맞지 않음 - 도면에서 고치세요)"))
)
;;; 머리줄 → 열마다 키 (고정 열 = "#도면" "#공간" "#핸들" "#블록", 모르는 열 = nil)
(defun ed:SX:hmap (hdr mode regs / ks)
  (setq ks (ed:SX:rkeys regs))
  (mapcar
    '(lambda (h / k)
       (cond
         ((member h ed:SX:*fixcols*) (strcat "#" h))
         ((= mode "b") (cond ((= h ed:SX:*blkcol*) "#블록") ((/= h "") (strcat "@" (strcase h)))))
         ((setq k (vl-some '(lambda (x) (if (= (strcase (ed:SX:colname x regs)) (strcase h)) x)) ks)) k)
         ((setq k (vl-some '(lambda (x) (if (= (strcase (ed:SX:kname x)) (strcase h)) x)) ks)) k)))
    hdr)
)
;;; 모르는 열 이름들 (무시함)
(defun ed:SX:unknown (hdr mode regs / out)
  (mapcar '(lambda (h k) (if (and (null k) (/= h "")) (setq out (cons h out)))) hdr (ed:SX:hmap hdr mode regs))
  (reverse out)
)
;;; 미리보기용: 빈 값은 (빈 칸)
(defun ed:SX:bl (s) (if (= s "") "(빈 칸)" s))
;;; 표 (머리줄 + 줄들) → (계획 미리보기줄들 바꿀칸수 건너뜀수 CSV줄수)
;;;  등록 도곽은 fmap ((핸들 . 도곽) …) 에서, 속성 블록은 핸들로 도면에서 바로 찾음
;;;  미리보기에는 바뀌는 칸·건너뛰는 칸이 있는 줄만 보임 (줄 번호 = CSV 줄 번호, 머리줄이 1)
(defun ed:SX:plan (tbl mode regs fmap / hm ih idw plan lines nch nsk fr h e ed why its p v k n seen)
  (setq hm (ed:SX:hmap (car tbl) mode regs) ih (vl-position "#핸들" hm) idw (vl-position "#도면" hm)
        nch 0 nsk 0 n 1)
  (foreach r (cdr tbl)
    (setq n (1+ n) h (if ih (strcase (cond ((nth ih r)) (""))) "") fr nil why nil its nil)
    (cond
      ((= h "") (setq why "핸들 칸이 비어 있음"))
      ((member h seen) (setq why "같은 핸들이 앞 줄에 있음"))
      ((and idw (nth idw r) (/= (nth idw r) "") (/= (strcase (nth idw r)) (strcase (getvar "DWGNAME"))))
        (setq why (strcat "다른 도면의 줄 (" (nth idw r) ") - 그 도면에서 가져오세요")))
      ((= mode "b")
        (if (and (setq e (handent h)) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT") (= (cdr (assoc 66 ed)) 1)
                 (assoc 410 ed))
          (setq fr (ed:SX:aframe e (cdr (assoc 410 ed))))
          (setq why "도면에 없는 핸들 (지웠거나 속성 블록이 아님)")))
      ((null (setq fr (cdr (assoc h fmap)))) (setq why "도면에 없는 핸들 (지웠거나 등록한 도곽이 아님)")))
    (if (/= h "") (setq seen (cons h seen)))
    (if fr
      (progn
        (setq k 0)
        (foreach hk hm
          (setq v (cond ((nth k r)) ("")) k (1+ k))
          (if (and hk (/= (substr hk 1 1) "#"))
            (progn
              (setq p (ed:SX:put fr hk v))
              (cond
                ((= (type p) 'STR) (setq its (cons (strcat (ed:SX:cname hk regs) ": 건너뜀 - " p) its) nsk (1+ nsk)))
                (p (setq plan (cons p plan) nch (1+ nch)
                         its (cons (strcat (ed:SX:cname hk regs) ": " (ed:SX:bl (ed:SX:fval fr hk)) " → " (ed:SX:bl v)) its)))))))
        (if its (setq lines (cons (strcat "줄 " (itoa n) ". " (ed:SX:rdesc fr) "   " (ed:SX:join (reverse its) ", ")) lines))))
      (setq nsk (1+ nsk) lines (cons (strcat "줄 " (itoa n) ". 핸들 " h "   건너뜀 - " why) lines))))
  (list (reverse plan) (reverse lines) nch nsk (length (cdr tbl)))
)

;;; ---------- 대화창 ----------
(setq ed:SX:*dcl*
  '("ed_sx : dialog {"
    "  label = \"도곽 문자·속성 CSV 일괄 수정 (ED_SX)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"대상\";"
    "    : radio_button { key = \"mr\"; label = \"등록한 도곽의 칸 - 번호·도면명·기타·축척 (도곽 등록을 씀)\"; }"
    "    : radio_button { key = \"mb\"; label = \"블록 속성 전체 - 등록 없이, 이름이 맞는 속성 블록의 모든 속성\"; }"
    "  }"
    "  : edit_box { key = \"bpat\"; label = \"블록 이름 (* ? 와일드카드, 쉼표로 여러 개)\"; edit_width = 30; }"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"srt\"; label = \"내보낼 순서\";"
    "      : radio_button { key = \"rp\"; label = \"위치순\"; }"
    "      : radio_button { key = \"rn\"; label = \"번호순\"; }"
    "    }"
    "    : boxed_radio_row {"
    "      key = \"sp\"; label = \"내보낼 곳\";"
    "      : radio_button { key = \"spa\"; label = \"모형 + 모든 배치\"; }"
    "      : radio_button { key = \"spc\"; label = \"지금 공간만\"; }"
    "    }"
    "  }"
    "  : toggle { key = \"xq\"; label = \"엑셀 보호 - 001 · 1/40 · 2026. 10 같은 값이 엑셀에서 숫자·날짜로 바뀌지 않게 내보냄\"; }"
    "  : boxed_column {"
    "    label = \"미리보기 (내보낼 줄 / 가져오면 바뀔 칸)\";"
    "    : list_box { key = \"pv\"; height = 14; width = 100; }"
    "    : text { key = \"sum\"; width = 100; }"
    "    : text { key = \"csvt\"; width = 100; }"
    "  }"
    "  : text { key = \"msg\"; width = 100; }"
    "  : row {"
    "    : button { key = \"reg\"; label = \"도곽 등록...\"; }"
    "    : button { key = \"exp\"; label = \"CSV 내보내기...\"; }"
    "    : button { key = \"imp\"; label = \"CSV 가져오기...\"; }"
    "    : button { key = \"ok\"; label = \"적용\"; is_default = true; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
(defun ed:SX:dlg-read (cfg / v)
  (if (member (setq v (get_tile "mode")) '("mr" "mb")) (setq cfg (ed:c1:cfg-set cfg "mode" (substr v 2))))
  (if (member (setq v (get_tile "srt")) '("rp" "rn")) (setq cfg (ed:c1:cfg-set cfg "srt" (substr v 2))))
  (if (member (setq v (get_tile "sp")) '("spa" "spc")) (setq cfg (ed:c1:cfg-set cfg "sp" (substr v 3))))
  (setq cfg (ed:c1:cfg-set cfg "bpat" (get_tile "bpat")))
  (ed:c1:cfg-set cfg "xq" (if (= (get_tile "xq") "1") "1" "0"))
)
;;; 내보내기 기본 파일 이름 (마지막 CSV 폴더 또는 도면 폴더 + 도면 이름_도곽.csv / _속성.csv)
(defun ed:SX:exppath (cfg / c)
  (setq c (ed:c1:cfg-get cfg "csv"))
  (strcat (if (/= c "") (strcat (vl-filename-directory c) "\\") (getvar "DWGPREFIX"))
          (vl-filename-base (getvar "DWGNAME")) (if (= (ed:c1:cfg-get cfg "mode") "b") "_속성.csv" "_도곽.csv"))
)
(defun ed:SX:render (S / cfg mode er rw pl tbl un info)
  (setq cfg (ed:SX:fix (ed:SX:g S "cfg")) mode (ed:c1:cfg-get cfg "mode") S (ed:c1:cfg-set S "cfg" cfg))
  (set_tile "mode" (strcat "m" mode))
  (set_tile "srt" (strcat "r" (ed:c1:cfg-get cfg "srt")))
  (set_tile "sp" (strcat "sp" (ed:c1:cfg-get cfg "sp")))
  (set_tile "bpat" (ed:c1:cfg-get cfg "bpat"))
  (set_tile "xq" (ed:c1:cfg-get cfg "xq"))
  (mode_tile "bpat" (if (= mode "b") 0 1))
  (mode_tile "srt" (if (= mode "r") 0 1))
  (if (= mode "b")
    (setq S (ed:c1:cfg-set S "afl" (ed:SX:aframes (ed:c1:cfg-get cfg "bpat") (ed:c1:cfg-get cfg "sp") (ed:SX:g S "scfg")))))
  (setq rw (ed:SX:exp-table S))
  (if (null (cadr rw))
    (setq info (cond ((= mode "b") "이름이 맞는 속성 블록이 없습니다 - 블록 이름·내보낼 곳을 확인하세요.")
                     ((ed:SX:g S "regs") "찾은 도곽이 없습니다 - 내보낼 곳·도곽 등록을 확인하세요.")
                     (T "등록된 도곽이 없습니다 - [도곽 등록...] 을 누르거나 '블록 속성 전체'를 선택하세요."))))
  (if (= (ed:SX:g S "imp") "1")
    (progn
      ;; 가져오기 계획
      (setq tbl (ed:SX:csv-load (ed:c1:cfg-get cfg "csv")))
      (cond
        ((null tbl) (setq er "CSV 파일을 읽을 수 없습니다 - [CSV 가져오기...] 로 다시 선택하세요 (엑셀에서 열려 있으면 닫고)."))
        ((not (member "#핸들" (ed:SX:hmap (car tbl) mode (ed:SX:g S "regs"))))
          (setq er "CSV 첫 줄에 '핸들' 열이 없습니다 - ED_SX 로 내보낸 CSV 인지, 한글이 깨졌다면 엑셀에서 'CSV UTF-8' 로 저장했는지 확인하세요."))
        (T
          (if (and (= mode "r") (null (ed:SX:g S "fmap"))) (setq S (ed:SX:load-fmap S)))
          (setq pl (ed:SX:plan tbl mode (ed:SX:g S "regs") (ed:SX:g S "fmap"))
                un (ed:SX:unknown (car tbl) mode (ed:SX:g S "regs")))))
      (ed:SX:set-list "pv" (cadr pl) nil)
      (set_tile "sum" (if pl (strcat "가져오기: CSV " (itoa (nth 4 pl)) "줄 / 바꿀 칸 " (itoa (caddr pl)) " / 건너뜀 " (itoa (cadddr pl))
                                     (if un (strcat " / 모르는 열 무시: " (ed:SX:join un ", ")) ""))
                        ""))
      (set_tile "csvt" (strcat "가져올 CSV: " (ed:c1:cfg-get cfg "csv"))))
    (progn
      ;; 내보내기 미리보기
      (ed:SX:set-list "pv" (if (cadr rw) (cons (ed:SX:join (car rw) " | ") (mapcar '(lambda (r) (ed:SX:join r " | ")) (cadr rw)))) nil)
      (set_tile "sum" (strcat "내보내기: " (itoa (length (cadr rw))) "줄"
                              (if (and (= mode "r") (> (ed:SX:g S "rot") 0)) (strcat " / 회전 도곽(0·90·180·270° 아님) " (itoa (ed:SX:g S "rot")) "개 뺌") "")))
      (set_tile "csvt" "")))
  (set_tile "msg" (cond (er) ((/= (ed:SX:g S "msg") "") (ed:SX:g S "msg")) (info) ("")))
  (mode_tile "exp" (if (cadr rw) 0 1))
  (mode_tile "ok" (if (and (null er) pl (> (caddr pl) 0)) 0 1))
  (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "rw" rw) "plan" (if (and (null er) pl) (car pl))) "err" (if er er ""))
)
(defun ed:SX:on1 (key S)
  (ed:SX:render (ed:c1:cfg-set (ed:c1:cfg-set S "cfg" (ed:SX:dlg-read (ed:SX:g S "cfg"))) "msg" ""))
)
(defun ed:SX:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:SX:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      (ed:c1:cfg-set S "err" "x"))
    r)
)
;;; 대화창 한 번 → (상태 S)  1 적용, 0 취소, 2 내보내기, 3 도곽 등록, 4 가져올 파일 고르기, 5 내보낼 곳 바뀜(다시 찾기)
(defun ed:SX:dialog (S / id st)
  (setq st 0 ed:SX:*tmp* (ed:c1:dcl-write ed:SX:*dcl*))
  (if ed:SX:*tmp*
    (progn
      (setq id (load_dialog ed:SX:*tmp*))
      (if (and (>= id 0) (new_dialog "ed_sx" id))
        (progn
          (setq S (ed:SX:render S))
          (foreach k '("mode" "srt" "bpat" "xq")
            (action_tile k (strcat "(setq S (ed:SX:on \"" k "\" S))")))
          (action_tile "sp" "(setq S (ed:SX:on \"sp\" S)) (done_dialog 5)")
          (action_tile "reg" "(setq S (ed:SX:on \"reg\" S)) (done_dialog 3)")
          (action_tile "exp" "(setq S (ed:SX:on \"exp\" S)) (if (cadr (ed:SX:g S \"rw\")) (done_dialog 2))")
          (action_tile "imp" "(setq S (ed:SX:on \"imp\" S)) (done_dialog 4)")
          (action_tile "ok" "(setq S (ed:SX:on \"ok\" S)) (if (and (= (ed:SX:g S \"err\") \"\") (ed:SX:g S \"plan\")) (done_dialog 1))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED_SX] 대화창을 열 수 없습니다.")))))
  (setq ed:SX:*tmp* (ed:c1:dcl-delete ed:SX:*tmp*))
  (list st S)
)

;;; ---------- 실행 ----------
;;; 도곽 등록 읽기 + 내보낼 곳의 도곽 찾기 → S 에 regs·scfg·fl·rot (가져오기용 fmap 은 비움)
(defun ed:SX:load-frames (S / r sc)
  (setq r (ed:SX:sh-load)
        S (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "regs" (vl-remove-if-not '(lambda (g) (nth 4 g)) (cadr r)))
                                        "scfg" (car r))
                         "fmap" nil))
  (if (ed:SX:g S "regs")
    (progn
      (setq sc (ed:SX:scan (ed:SX:g S "regs") (car r) (ed:c1:cfg-get (ed:SX:g S "cfg") "sp")))
      (ed:c1:cfg-set (ed:c1:cfg-set S "fl" (car sc)) "rot" (cadr sc)))
    (ed:c1:cfg-set (ed:c1:cfg-set S "fl" nil) "rot" 0))
)
;;; 가져오기용: 모형 + 모든 배치의 등록 도곽 → S 에 fmap ((핸들 . 도곽) …)
(defun ed:SX:load-fmap (S / sc)
  (setq sc (ed:SX:scan (ed:SX:g S "regs") (ed:SX:g S "scfg") "a"))
  (ed:c1:cfg-set S "fmap" (mapcar '(lambda (fr) (cons (ed:SX:handle (nth 1 fr)) fr)) (car sc)))
)
;;; 계획 적용은 명령 함수에서: begin → ed:SX:apply → end (U 한 번). 묶음 상태 ust 는 명령 함수가 들고 있어
;;;  적용 도중 오류·ESC 여도 *error* 가 묶음을 닫음 (0.1.4, 지침 4.3 — 0.1.3 까지는 보조 함수 ed:SX:run 안에 있었음)
(defun c:ED_SX (/ *error* ust S go r st f cfg rw)
  (defun *error* (msg)
    (setq ed:SX:*tmp* (ed:c1:dcl-delete ed:SX:*tmp*))
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SX] 오류: " msg)))
    (princ))
  (setq S (list (cons "cfg" (ed:SX:fix (ed:c1:cfg-load "ED_SX" ed:SX:*defaults*))) (cons "msg" "") (cons "err" "")
                (cons "imp" "") (cons "plan" nil) (cons "rw" nil) (cons "afl" nil) (cons "fmap" nil)))
  (setq S (ed:SX:load-frames S) go T)
  (while go
    (setq r (ed:SX:dialog S) st (car r) S (cadr r) cfg (ed:SX:g S "cfg"))
    (cond
      ((= st 0) (setq go nil) (ed:c1:say "[ED_SX] 종료 - 도면을 바꾸지 않았습니다."))
      ((= st 1)
        (setq go nil)
        (ed:c1:cfg-save "ED_SX" cfg)
        (setq ust (ed:c1:begin '("CMDECHO")))
        (setvar "CMDECHO" 0)
        (setq r (ed:SX:apply (ed:SX:g S "plan")))
        (setq ust (ed:c1:end ust))
        (if (cadr r)
          (ed:c1:say (strcat "[ED_SX] 실패 - 모두 되돌렸습니다: " (cadr r)))
          (ed:c1:say (strcat "[ED_SX] 칸 " (itoa (car r)) "곳을 바꿨습니다. U 한 번으로 모두 되돌립니다."))))
      ((= st 2)
        (setq go nil rw (ed:SX:g S "rw"))
        (if (setq f (getfiled "도곽 CSV 내보내기" (ed:SX:exppath cfg) "csv" 1))
          (progn
            (ed:c1:cfg-save "ED_SX" (ed:c1:cfg-set cfg "csv" f))
            (if (ed:SX:csv-write f (car rw) (cadr rw) (= (ed:c1:cfg-get cfg "xq") "1"))
              (ed:c1:say (strcat "[ED_SX] CSV 저장: " f " (" (itoa (length (cadr rw))) "줄, UTF-8) - 엑셀에서 고쳐 저장한 뒤 ED_SX → [CSV 가져오기...]"))
              (ed:c1:say (strcat "[ED_SX] CSV 를 쓸 수 없습니다 (엑셀에서 열려 있는지 확인): " f))))
          (ed:c1:say "[ED_SX] 내보내기 취소 - 파일을 쓰지 않았습니다.")))
      ((= st 3)
        (if (not (ed:SX:sr-open))
          (setq S (ed:c1:cfg-set S "msg" "도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).")))
        (setq S (ed:SX:load-frames S)))
      ((= st 4)
        (if (setq f (getfiled "가져올 도곽 CSV" (if (and (/= (ed:c1:cfg-get cfg "csv") "") (findfile (ed:c1:cfg-get cfg "csv")))
                                                  (ed:c1:cfg-get cfg "csv") (ed:SX:exppath cfg)) "csv" 0))
          (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "cfg" (ed:c1:cfg-set cfg "csv" f)) "imp" "1"))))
      ((= st 5) (setq S (ed:SX:load-frames S)))))
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 도곽 문자·속성 CSV 일괄 수정 로드 완료 - 명령: ED_SX")
(princ)
