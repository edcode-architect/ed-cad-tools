;;;@ID        ED_M2F
;;;@이름      도곽 가운데로 옮기기
;;;@분류      Sheet
;;;@명령      ED_M2F
;;;@유형      A
;;;@버전      0.2.6
;;;@기준버전  0.2.5
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-12-03)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.2.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 (@상태 CAD 실행 검증 - 관리자 화면 확인 2026-12-03) 도곽 선택 단계에 [정확한 가운데(C)] 옵션 - C 를 누르면 왼쪽 위 거리 10 단위 맞춤 없이 외곽 가운데를 도면 영역 가운데에 그대로 맞추고 다시 도곽 선택으로 감. 한 번 더 C = 왼쪽 위 맞춤으로 돌아감, 이번 명령 동안 유지 (관리자 2026-12-03) / 0.1.4 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.1.3 (SR 과 같은 블록) SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.1.2 가운데로 옮긴 뒤 도면 영역 왼쪽 위 모서리에서 기준점까지 가로·세로 거리를 10 단위로 올림 (978.25 → 980). 기준점 = 맨 위·맨 왼쪽 구조 버블(원 바깥 끝), 버블이 하나도 없을 때만 치수 화살표 중심 — 버블 우선. 가운데 맞출 외곽도 회전·정렬 치수는 화살표 중심(치수선 끝)으로 셈 — 치수 문자·보조선 내민 길이는 뺌 (관리자 2026-11-26) / 0.1.1 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-21, 동작 같음) / 0.1.0 최초 작성 — 치수·구조 버블을 포함해 선택한 도면 전체의 외곽 가운데를 도곽의 도면 영역(표제란을 뺀 그림 영역, ED_SR 0.2.0 에서 등록) 가운데로 옮김 (관리자 2026-11-21)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 도면(치수·구조 버블 포함)을 도곽의 도면 영역 가운데로 옮깁니다.
;;; 사용법 : ED_M2F → 옮길 객체 선택 (미리 선택해 두어도 됨, 도곽까지 창으로 함께 선택해도 됨)
;;;          → 옮겨 넣을 도곽 선택 → 바로 옮김 → 다음 객체 선택 … 빈 Enter = 끝. 설정 없음
;;;          도곽 선택 때 C = 정확한 가운데 (왼쪽 위 거리 맞춤 안 함) ↔ 다시 C = 왼쪽 위 맞춤. 선택한 방식은 이번 명령 동안 유지 (0.2.0)
;;; 기준   : 선택한 객체 모두(위·왼쪽 구조 버블, 오른쪽·아래 치수 포함)의 외곽 상자 가운데 → 도곽 도면 영역의 가운데.
;;;          회전·정렬 치수는 화살표 중심(치수선 끝 두 점)으로만 셈 — 치수 문자·보조선 내민 길이는 넣지 않음 (0.1.2).
;;;          그 밖의 치수(반지름·각도 등)는 외곽 상자
;;;          바로 놓인 문자는 실제 글자 범위로 셈 (가운데 공통 CT). 묶음째 옮겨 서로 간격·축척은 그대로
;;; 거리 맞춤: 가운데로 보낸 뒤 도면 영역 왼쪽 위 모서리에서 기준점까지 가로·세로 거리를 10 단위로 올림 (도면 단위, 978.25 → 980,
;;;          오른쪽·아래로 10 미만 더 옮김). 기준점 = 맨 위 버블의 위 끝 / 맨 왼쪽 버블의 왼 끝 (버블 = 안에 문자가 있는 원,
;;;          원과 문자·속성이 든 블록). 버블이 있으면 치수보다 안쪽이어도 버블 (버블 우선), 버블이 하나도 없으면
;;;          치수 화살표 중심 (회전·정렬 치수의 치수선 끝).
;;;          둘 다 없으면 외곽 끝. 정확한 가운데(C)를 선택하면 이 맞춤을 하지 않음 (0.2.0)
;;; 도면 영역 : 도곽 등록(ED_SR)에서 등록한 표제란을 뺀 그림 영역 (등록 한 줄의 da=).
;;;          등록하지 않은 도곽은 이번에만 두 모서리로 정함 (Enter = 용지 영역 전체)
;;;          도면 영역은 이 명령만 씀 — 출력(ESP)·파일 분리(SDW) 등은 전처럼 용지 영역을 씀
;;; 빼는 것: 등록된 도곽 객체(블록·기준 문자), 도면 영역이 등록된 도곽의 표제란 안 객체(칸 문자 등 — 용지 영역 안에 있고
;;;          도면 영역에 닿지 않는 것), 잠긴 레이어 객체. 범위를 알 수 없는 무한선(XLINE·RAY)은 함께 옮기기만 합니다.
;;; 알림   : 도면이 도면 영역보다 크면 크기를 알려 줌 (그래도 옮김)
;;; 도곽   : ED_SHEET.txt 의 등록을 씀 (켬·끔 모두). 회전 0·90·180·270° 도곽만
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; [도곽 공통 SH]는 ED_SR·EDN·SL·ESP·SX·SDW·M2F 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;; [가운데 공통 CT]는 ED_M2C·TCE·M2F 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:M2F: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_M2F — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:M2F:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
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
(setq ed:M2F:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:M2F:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:M2F:*shprev* "ED_SHEET_prev")
(setq ed:M2F:*shkeep* nil)
(setq ed:M2F:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:M2F:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:M2F:*txtlay* "TXT")
(setq ed:M2F:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:M2F:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:M2F:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:M2F:g (al k) (cdr (assoc k al)))
(defun ed:M2F:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:M2F:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:M2F:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:M2F:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:M2F:at (lst i) (if lst (nth i lst)))
(defun ed:M2F:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:M2F:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:M2F:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:M2F:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:M2F:kname (k) (cond ((cdr (assoc k ed:M2F:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:M2F:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:M2F:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:M2F:rect (s / v)
  (setq v (mapcar 'ed:M2F:num (ed:M2F:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:M2F:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:M2F:rstr (r) (ed:M2F:join (mapcar '(lambda (x) (ed:M2F:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:M2F:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:M2F:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:M2F:num (nth 2 f)) (> (ed:M2F:num (nth 2 f)) 0) (setq pa (ed:M2F:rect (nth 3 f))))
    (progn
      (foreach x (ed:M2F:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:M2F:split x "~"))) 3)
                (member (car it) ed:M2F:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:M2F:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:M2F:tailn f 6))))
)
(defun ed:M2F:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:M2F:nstr (nth 2 g)) "|" (ed:M2F:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:M2F:join (append (mapcar '(lambda (it) (ed:M2F:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:M2F:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:M2F:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:M2F:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:M2F:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:M2F:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:M2F:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:M2F:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:M2F:smul (g k / v) (setq v (ed:M2F:num (ed:M2F:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:M2F:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:M2F:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:M2F:ename-of (g k / v) (setq v (ed:M2F:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:M2F:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:M2F:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:M2F:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:M2F:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:M2F:sh-extra (cfg f / h ln pos key ls)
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
(defun ed:M2F:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:M2F:*shdef*) i 1)
  (while (and (not ok) (<= i ed:M2F:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:M2F:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:M2F:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:M2F:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:M2F:*shdef*) f) i 1)
  (while (<= i ed:M2F:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:M2F:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:M2F:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:M2F:*shkeep* (reverse keep))
  (list (ed:M2F:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:M2F:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:M2F:*shprev*))
  (if (and (findfile f) (ed:M2F:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:M2F:reg-str regs) ed:M2F:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:M2F:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:M2F:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:M2F:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:M2F:pct (s / i out c3)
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
(defun ed:M2F:mclean (s / out i n c d k)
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
            (setq out (strcat out (chr (ed:M2F:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:M2F:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:M2F:clean (s mt) (vl-string-trim " " (ed:M2F:pct (if mt (ed:M2F:mclean s) s))))
(defun ed:M2F:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:M2F:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:M2F:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:M2F:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:M2F:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:M2F:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:M2F:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:M2F:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:M2F:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:M2F:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:M2F:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:M2F:num (ed:M2F:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:M2F:clean (ed:M2F:raw e) (ed:M2F:mtext-p e)) (nth 1 g)))
        (setq ins (ed:M2F:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:M2F:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:M2F:setnth fr 9 (ed:M2F:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:M2F:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:M2F:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:M2F:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:M2F:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:M2F:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:M2F:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:M2F:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:M2F:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:M2F:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:M2F:clean (ed:M2F:raw e) (ed:M2F:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:M2F:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:M2F:xref-p (fr) (if (ed:M2F:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:M2F:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:M2F:clean (ed:M2F:raw e) (ed:M2F:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:M2F:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:M2F:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:M2F:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:M2F:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:M2F:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:M2F:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:M2F:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:M2F:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:M2F:intexts (fr r txs md / b out)
  (setq b (ed:M2F:wbox fr r))
  (foreach tx txs (if (ed:M2F:inbox tx b md) (setq out (cons tx out))))
  (ed:M2F:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:M2F:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:M2F:clean (ed:M2F:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:M2F:kval (fr data / d r b ss i e p v)
  (setq d (ed:M2F:split data ","))
  (if (and (= (length d) 6) (setq r (ed:M2F:rect (ed:M2F:join (cddr d) ","))))
    (progn
      (setq b (ed:M2F:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:M2F:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:M2F:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:M2F:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:M2F:fread (fr it txs md / r out j)
  (setq j (cond ((ed:M2F:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:M2F:rect (caddr it)))
        (progn (setq out (ed:M2F:intexts fr r txs md))
               (list (ed:M2F:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:M2F:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:M2F:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:M2F:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:M2F:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:M2F:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:M2F:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:M2F:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:M2F:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:M2F:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:M2F:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:M2F:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:M2F:nat< (a b / i j ca cb na nb r)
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
            (setq na (ed:M2F:digits a i) nb (ed:M2F:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:M2F:nsort (fl) (ed:M2F:sort fl '(lambda (a b) (ed:M2F:nat< (ed:M2F:fval a "no") (ed:M2F:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:M2F:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:M2F:spaces spm)
    (setq txs (ed:M2F:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:M2F:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:M2F:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:M2F:xtxloc xn)) xc)))
                   (setq ftx (ed:M2F:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:M2F:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:M2F:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:M2F:fdesc (fr)
  (strcat (if (= (ed:M2F:fval fr "no") "") "(번호 없음)" (ed:M2F:fval fr "no")) " " (ed:M2F:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:M2F:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:M2F:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:M2F:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:M2F:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:M2F:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:M2F:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:M2F:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:M2F:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:M2F:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:M2F:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:M2F:runs v t2))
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
(defun ed:M2F:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:M2F:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:M2F:join (ed:M2F:head strs k) j) post (ed:M2F:join (ed:M2F:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:M2F:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:M2F:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:M2F:shapecut strs v nil))
        ((ed:M2F:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:M2F:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:M2F:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:M2F:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:M2F:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:M2F:rect (caddr (ed:M2F:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:M2F:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:M2F:rect (caddr pit)))
           (setq pe (car (ed:M2F:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:M2F:w2l fr (ed:M2F:tanchor ed)))
      (list (ed:M2F:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:M2F:align ed)))
    (progn
      (foreach kk ed:M2F:*shkeys* (if (and (null ref) (ed:M2F:fents fr kk)) (setq ref (entget (car (ed:M2F:fents fr kk))))))
      (list (ed:M2F:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:M2F:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:M2F:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:M2F:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:M2F:mklay ed:M2F:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:M2F:*txtlay*))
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
(defun ed:M2F:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:M2F:xref-p (car p))))
      (progn
        (setq ents (ed:M2F:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:M2F:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:M2F:raw e)) undo))
                  (if (not (ed:M2F:settext e s)) (setq fail (strcat (ed:M2F:fdesc (car p)) " " (ed:M2F:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:M2F:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:M2F:fdesc (car p)) " " (ed:M2F:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:M2F:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:M2F:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:M2F:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:M2F:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:M2F:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

;;; ---------- [가운데 공통 CT] ED_M2C·ED_TCE·ED_M2F 같은 코드 (고칠 때 함께, 함수 접두사만 다름) ----------
(defun ed:M2F:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 회전·뒤집힘 없이 바로 놓인 문자(TEXT·MTEXT)인가
(defun ed:M2F:flat-p (e / ed r z)
  (setq ed (entget e))
  (if (wcmatch (cdr (assoc 0 ed)) "TEXT,MTEXT")
    (progn
      (setq r (vl-catch-all-apply 'vla-get-Rotation (list (ed:M2F:obj e)))
            z (cdr (assoc 210 ed)))
      (and (numberp r)
           (or (< (abs r) 1e-6) (< (abs (- r (* 2 pi))) 1e-6))
           (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
           (or (= (cdr (assoc 0 ed)) "MTEXT") (= 0 (cond ((cdr (assoc 71 ed))) (0)))))))
)

;;; 바로 놓인 문자의 외곽 (xmin ymin xmax ymax), WCS
;;;  TEXT : 그룹 10 + textbox / MTEXT: 붙임점(10) + 붙임 위치(71) + 실제 글자 폭(42)·높이(43)
(defun ed:M2F:text-ext (e / ed p tb a col row w h l top)
  (setq ed (entget e) p (cdr (assoc 10 ed)))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (progn
      (setq a (cdr (assoc 71 ed)) col (rem (1- a) 3) row (/ (1- a) 3)
            w (cond ((cdr (assoc 42 ed))) (0.0)) h (cond ((cdr (assoc 43 ed))) (0.0))
            l (- (car p) (* w col 0.5)) top (+ (cadr p) (* h row 0.5)))
      (list l (- top h) (+ l w) top))
    (progn
      (setq tb (textbox ed))
      (list (+ (car p) (car (car tb))) (+ (cadr p) (cadr (car tb)))
            (+ (car p) (car (cadr tb))) (+ (cadr p) (cadr (cadr tb))))))
)

;;; 객체 하나의 외곽 (xmin ymin xmax ymax), WCS / nil (무한선 등 범위를 알 수 없음)
;;;  바로 놓인 문자는 실제 글자 범위, 그 밖은 외곽 상자
(defun ed:M2F:ext (e / o mn mx)
  (if (ed:M2F:flat-p e)
    (ed:M2F:text-ext e)
    (progn
      (setq o (ed:M2F:obj e))
      (if (and o (not (wcmatch (cdr (assoc 0 (entget e))) "XLINE,RAY"))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))))
        (progn
          (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
          (list (car mn) (cadr mn) (car mx) (cadr mx))))))
)

;;; 여러 객체 외곽의 합 → (xmin ymin xmax ymax) / nil
(defun ed:M2F:box (lst / b ex)
  (foreach en lst
    (if (setq ex (ed:M2F:ext en))
      (setq b (if b
                (list (min (nth 0 b) (nth 0 ex)) (min (nth 1 b) (nth 1 ex))
                      (max (nth 2 b) (nth 2 ex)) (max (nth 3 b) (nth 3 ex)))
                ex))))
  b
)

;;; 외곽 b 의 가운데를 점 c 로 보내는 이동량 (Z 는 그대로)
(defun ed:M2F:delta (b c)
  (list (- (car c) (/ (+ (nth 0 b) (nth 2 b)) 2.0)) (- (cadr c) (/ (+ (nth 1 b) (nth 3 b)) 2.0)) 0.0)
)

;;; 객체들을 d 만큼 옮김 → (옮김 실패)
(defun ed:M2F:move (lst d / n f)
  (setq n 0 f 0)
  (foreach en lst
    (if (vl-catch-all-error-p
          (vl-catch-all-apply 'vla-Move
            (list (ed:M2F:obj en) (vlax-3d-point '(0.0 0.0 0.0)) (vlax-3d-point d))))
      (setq f (1+ f))
      (setq n (1+ n))))
  (list n f)
)

;;; 두 점 또는 객체 하나 → 가운데 점 (WCS) / 취소 nil
(defun ed:M2F:target (title / p1 p2 r o c mn mx)
  (initget "E")
  (setq p1 (getpoint (strcat "\n[" title "] 첫 번째 구석 지정 또는 [객체 선택(E)] <다시 선택>: ")))
  (cond
    ((= p1 "E")
      (setq r (entsel "\n  기준 객체 선택: "))
      (if r
        (progn
          (setq o (ed:M2F:obj (car r))
                c (vl-catch-all-apply 'vla-get-Center (list o)))
          (if (and c (not (vl-catch-all-error-p c)))
            (vlax-safearray->list (vlax-variant-value c))
            (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx))))
              (progn
                (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
                (mapcar '(lambda (a b) (/ (+ a b) 2.0)) mn mx)))))))
    ((= (type p1) 'LIST)
      (setq p2 (getcorner p1 "\n  반대 구석 지정: "))
      (if p2 (trans (mapcar '(lambda (a b) (/ (+ a b) 2.0)) p1 p2) 1 0))))
)
;;; ---------- [가운데 공통 CT 끝] ----------

;;; ---------- ED_M2F 도곽 가운데로 옮기기 (관리자 2026-11-21) ----------
;;; 기본 설정
;;;  용지 영역 미리 보기 색 3(초록)·도면 영역 4(하늘색) — ED_SR 영역 보기와 같은 색
(setq ed:M2F:*papcol* 3)
(setq ed:M2F:*dacol* 4)
;;;  상자 비교 오차 (도면 단위)
(setq ed:M2F:*eps* 1e-6)
;;;  왼쪽 위 모서리 거리 맞춤 단위 (도면 단위, 올림) — 978.25 → 980 (관리자 2026-11-26)
(setq ed:M2F:*step* 10.0)

;;; 등록 g 의 도면 영역 (지역 좌표 x1 y1 x2 y2) / nil — ED_SR 0.2.0 의 설정 da=
(defun ed:M2F:darea (g) (ed:M2F:rect (ed:M2F:reg-op g "da")))

;;; 상자 (xmin ymin xmax ymax): a 가 b 안에 모두 드는가 / 서로 닿는가
(defun ed:M2F:inside-p (a b)
  (and (>= (car a) (- (car b) ed:M2F:*eps*)) (>= (cadr a) (- (cadr b) ed:M2F:*eps*))
       (<= (caddr a) (+ (caddr b) ed:M2F:*eps*)) (<= (cadddr a) (+ (cadddr b) ed:M2F:*eps*)))
)
(defun ed:M2F:touch-p (a b)
  (and (<= (car a) (caddr b)) (>= (caddr a) (car b)) (<= (cadr a) (cadddr b)) (>= (cadddr a) (cadr b)))
)
(defun ed:M2F:bw (b) (- (caddr b) (car b)))
(defun ed:M2F:bh (b) (- (cadddr b) (cadr b)))
(defun ed:M2F:bc (b) (list (/ (+ (car b) (caddr b)) 2.0) (/ (+ (cadr b) (cadddr b)) 2.0) 0.0))
(defun ed:M2F:n0 (x) (rtos x 2 0))

;;; 도면 상자 b(월드)를 화면에 임시 사각형으로
(defun ed:M2F:grbox (b col / p)
  (setq p (mapcar '(lambda (q) (trans q 0 1))
                  (list (list (car b) (cadr b) 0.0) (list (caddr b) (cadr b) 0.0) (list (caddr b) (cadddr b) 0.0) (list (car b) (cadddr b) 0.0))))
  (grdraw (car p) (cadr p) col 0) (grdraw (cadr p) (caddr p) col 0)
  (grdraw (caddr p) (cadddr p) col 0) (grdraw (cadddr p) (car p) col 0)
)

;;; 객체 e 가 등록된 도곽이면 도곽 (등록 순서로 처음 맞는 것, 켬·끔 모두) / 'rot (90° 배수가 아닌 회전) / nil
(defun ed:M2F:frame-of (regs e / sp r x)
  (if (wcmatch (cdr (assoc 0 (entget e))) "INSERT,TEXT,MTEXT")
    (progn
      (setq sp (cdr (assoc 410 (entget e))))
      (foreach g regs
        (if (and (null r) (setq x (ed:M2F:mkframe g e sp))) (setq r x)))))
  r
)

;;; 선택 → (옮길 목록 잠김수 도곽수 표제란수)
;;;  · 등록된 도곽 객체는 뺌 (창으로 도곽까지 함께 선택해도 됨)
;;;  · 도면 영역이 등록된 도곽(선택에 든 도곽 + 옮겨 넣을 도곽 tfr)의 표제란 안 객체도 뺌:
;;;    외곽이 용지 영역 안에 모두 들고 도면 영역에는 닿지 않는 것 (칸 문자·도장 등)
(defun ed:M2F:sort-sel (ss regs tfr / i e fr lst frs tbs ex out nlock nfr ntb)
  (setq i 0 nlock 0 nfr 0 ntb 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) fr (ed:M2F:frame-of regs e))
    (cond
      ((null fr) (setq lst (cons e lst)))
      (T (setq nfr (1+ nfr)) (if (listp fr) (setq frs (cons fr frs))))))
  (foreach fr (cons tfr frs)
    (if (ed:M2F:darea (car fr))
      (setq tbs (cons (cons (nth 9 fr) (ed:M2F:wbox fr (ed:M2F:darea (car fr)))) tbs))))
  (foreach e (reverse lst)
    (cond
      ((and tbs (setq ex (ed:M2F:ext e))
            (vl-some '(lambda (tb) (and (ed:M2F:inside-p ex (car tb)) (not (ed:M2F:touch-p ex (cdr tb))))) tbs))
        (setq ntb (1+ ntb)))
      ((ed:c1:locked-p e) (setq nlock (1+ nlock)))
      (T (setq out (cons e out)))))
  (list (reverse out) nlock nfr ntb)
)

;;; 옮겨 넣을 도곽 선택 → (도곽 정확한가운데) — 도곽 nil = 취소 (Enter). 빗나가거나 도곽이 아니면 다시 물음
;;;  ctr T = 정확한 가운데 (왼쪽 위 거리 맞춤 안 함). C 를 누르면 바꾸고 다시 도곽을 물음 (0.2.0)
(defun ed:M2F:pick-frame (regs ctr / es fr go)
  (setq go T)
  (while go
    (setq fr nil)
    (setvar "ERRNO" 0)
    (initget "C")
    (setq es (entsel (if ctr
                       "\n옮겨 넣을 도곽 선택 (지금: 정확한 가운데) 또는 [왼쪽 위 맞춤(C)] <취소>: "
                       "\n옮겨 넣을 도곽 선택 (도곽 블록 또는 기준 문자) 또는 [정확한 가운데(C)] <취소>: ")))
    (cond
      ((= es "C")
        (setq ctr (not ctr))
        (ed:c1:say (if ctr
                     "  → 정확한 가운데로 옮깁니다 (왼쪽 위 거리 10 단위 맞춤 안 함). 다시 C = 왼쪽 위 맞춤"
                     "  → 왼쪽 위 거리를 10 단위로 맞춥니다.")))
      ((null es)
        (if (= (getvar "ERRNO") 7) (ed:c1:say "  → 선택한 것이 없습니다. 도곽을 선택하세요.") (setq go nil)))
      ((= (setq fr (ed:M2F:frame-of regs (car es))) 'rot)
        (ed:c1:say "  → 회전이 0·90·180·270° 가 아닌 도곽은 쓸 수 없습니다."))
      ((null fr)
        (ed:c1:say "  → 등록된 도곽이 아닙니다 (도곽 등록 ED_SR 에서 등록한 블록·기준 문자를 선택하세요)."))
      (T (setq go nil))))
  (list (if (and fr (listp fr)) fr) ctr)
)

;;; 도곽 fr 의 도면 영역 (도면 좌표 상자) / nil (취소)
;;;  등록에 없으면 이번만 두 모서리 (Enter = 용지 영역 전체). 등록은 ED_SR [도면 영역...] 에서
(defun ed:M2F:target-box (fr / da p q)
  (if (setq da (ed:M2F:darea (car fr)))
    (ed:M2F:wbox fr da)
    (progn
      (ed:c1:say (strcat "  [" (nth 1 (car fr)) "] 도면 영역이 등록되지 않았습니다 - 도곽 등록(ED_SR) [도면 영역...] 에서 등록하면 다음부터 묻지 않습니다."))
      (ed:M2F:grbox (nth 9 fr) ed:M2F:*papcol*)
      (setq p (getpoint "\n  이번에 쓸 도면 영역 첫 모서리 <용지 영역 전체>: "))
      (cond
        ((null p) (nth 9 fr))
        ((setq q (getcorner p "\n  맞은편 모서리: "))
          (ed:M2F:norm (trans p 1 0) (trans q 1 0))))))
)

;;; ---------- 왼쪽 위 거리 맞춤 기준점 (0.1.2, 관리자 2026-11-26) ----------
;;; 삽입 ed 의 블록 지역 점 p → 월드 (기준점 base, 축척·회전, Z 방향 0,0,1 만)
(defun ed:M2F:ins-w (ed base p / ins x y r)
  (setq ins (cdr (assoc 10 ed)) r (cond ((cdr (assoc 50 ed))) (0.0))
        x (* (cond ((cdr (assoc 41 ed))) (1.0)) (- (car p) (car base)))
        y (* (cond ((cdr (assoc 42 ed))) (1.0)) (- (cadr p) (cadr base))))
  (list (+ (car ins) (- (* x (cos r)) (* y (sin r)))) (+ (cadr ins) (* x (sin r)) (* y (cos r))))
)

;;; Z 방향이 0,0,1 인가 (없으면 그렇다고 봄)
(defun ed:M2F:upz-p (ed / z) (setq z (cdr (assoc 210 ed))) (or (null z) (equal z '(0.0 0.0 1.0) 1e-9)))

;;; 블록 정의 이름 nm → (기준점 원목록 문자있음) — 원목록 ((x y r) ...) 은 정의 바로 안의 원, 문자있음 = 문자·속성 정의가 있음
(defun ed:M2F:blkcir (nm / b e ed cs tx)
  (setq b (tblobjname "BLOCK" nm) e (if b (entnext b)))
  (while (and e (/= (cdr (assoc 0 (setq ed (entget e)))) "ENDBLK"))
    (cond
      ((and (= (cdr (assoc 0 ed)) "CIRCLE") (ed:M2F:upz-p ed))
        (setq cs (cons (list (car (cdr (assoc 10 ed))) (cadr (cdr (assoc 10 ed))) (cdr (assoc 40 ed))) cs)))
      ((wcmatch (cdr (assoc 0 ed)) "TEXT,MTEXT,ATTDEF") (setq tx T)))
    (setq e (entnext e)))
  (list (if b (cdr (assoc 10 (entget b))) '(0.0 0.0 0.0)) cs tx)
)

;;; 치수 ed 의 화살표 중심 두 점 (회전·정렬 치수: 치수선 위로 내린 13·14) / nil
(defun ed:M2F:dimpts (ed / ty o q1 q2 u l a)
  (setq ty (logand (cond ((cdr (assoc 70 ed))) (0)) 7)
        o (cdr (assoc 10 ed)) q1 (cdr (assoc 13 ed)) q2 (cdr (assoc 14 ed)))
  (if (and (member ty '(0 1)) o q1 q2 (ed:M2F:upz-p ed))
    (progn
      (if (= ty 0)
        (setq a (cond ((cdr (assoc 50 ed))) (0.0)) u (list (cos a) (sin a)))
        (progn
          (setq u (list (- (car q2) (car q1)) (- (cadr q2) (cadr q1))) l (distance '(0.0 0.0) u))
          (setq u (if (> l ed:M2F:*eps*) (list (/ (car u) l) (/ (cadr u) l))))))
      (if u
        (mapcar '(lambda (q / t1)
                   (setq t1 (+ (* (- (car q) (car o)) (car u)) (* (- (cadr q) (cadr o)) (cadr u))))
                   (list (+ (car o) (* t1 (car u))) (+ (cadr o) (* t1 (cadr u)))))
                (list q1 q2)))))
)

;;; 가운데 맞출 외곽 (0.1.2): 회전·정렬 치수는 화살표 중심 두 점의 상자, 그 밖은 가운데 공통 CT 의 ed:M2F:ext
(defun ed:M2F:ext2 (e / ed p)
  (setq ed (entget e))
  (if (and (= (cdr (assoc 0 ed)) "DIMENSION") (setq p (ed:M2F:dimpts ed)))
    (list (min (car (car p)) (car (cadr p))) (min (cadr (car p)) (cadr (cadr p)))
          (max (car (car p)) (car (cadr p))) (max (cadr (car p)) (cadr (cadr p))))
    (ed:M2F:ext e))
)
;;; 여러 객체 외곽의 합 (ed:M2F:ext2 로) → (xmin ymin xmax ymax) / nil
(defun ed:M2F:box2 (lst / b ex)
  (foreach en lst
    (if (setq ex (ed:M2F:ext2 en))
      (setq b (if b
                (list (min (nth 0 b) (nth 0 ex)) (min (nth 1 b) (nth 1 ex))
                      (max (nth 2 b) (nth 2 ex)) (max (nth 3 b) (nth 3 ex)))
                ex))))
  b
)

;;; 원 q (x y r 블록원) 가 버블인가 — 블록 원은 이미 버블, 낱 원은 문자 가운데(txs 중 하나)가 반지름 안에 있으면
(defun ed:M2F:bub-p (q txs)
  (or (cadddr q)
      (vl-some '(lambda (p) (< (distance (list (car q) (cadr q)) (list (car p) (cadr p))) (caddr q))) txs))
)

;;; 옮길 객체 lst → (위y 위종류 왼x 왼종류) / 종류 "버블"·"치수 화살표" (없는 쪽은 nil nil)
;;;  버블 = 안(가운데에서 반지름 안)에 문자가 있는 원, 또는 원과 문자·속성(정의)이 든 블록의 원 (축척 가로=세로)
;;;  위 = 맨 위 버블의 위 끝 / 왼 = 맨 왼쪽 버블의 왼 끝. 버블이 하나도 없을 때만 맨 위·맨 왼쪽 치수 화살표 중심 (버블 우선, 관리자 2026-11-26)
(defun ed:M2F:refs (lst / ed ty cir txs dps bc c x ok tb lb ty1 lx1 ty2 lx2 sx sy)
  (foreach en lst
    (setq ed (entget en) ty (cdr (assoc 0 ed)))
    (cond
      ((and (= ty "CIRCLE") (ed:M2F:upz-p ed))
        (setq cir (cons (list (car (cdr (assoc 10 ed))) (cadr (cdr (assoc 10 ed))) (cdr (assoc 40 ed)) nil) cir)))
      ((and (= ty "INSERT") (ed:M2F:upz-p ed))
        (setq sx (abs (cond ((cdr (assoc 41 ed))) (1.0))) sy (abs (cond ((cdr (assoc 42 ed))) (1.0))))
        (if (equal sx sy (* 1e-9 (max sx 1.0)))
          (progn
            (if (not (setq x (assoc (cdr (assoc 2 ed)) bc)))
              (setq x (cons (cdr (assoc 2 ed)) (ed:M2F:blkcir (cdr (assoc 2 ed)))) bc (cons x bc)))
            (if (and (caddr x) (or (cadddr x) (= (cdr (assoc 66 ed)) 1)))
              (foreach q (caddr x)
                (setq c (ed:M2F:ins-w ed (cadr x) q)
                      cir (cons (list (car c) (cadr c) (* (caddr q) sx) T) cir)))))))
      ((wcmatch ty "TEXT,MTEXT")
        (if (setq x (ed:M2F:ext en)) (setq txs (cons (ed:M2F:bc x) txs))))
      ((= ty "DIMENSION")
        (setq dps (append (ed:M2F:dimpts ed) dps)))))
  ;; 맨 위 버블 / 맨 왼쪽 버블 — 바깥 순으로 보며 처음 버블인 것
  (foreach q (vl-sort cir '(lambda (a b) (> (+ (cadr a) (caddr a)) (+ (cadr b) (caddr b)))))
    (if (and (null ok) (ed:M2F:bub-p q txs)) (setq ok T tb (+ (cadr q) (caddr q)))))
  (setq ok nil)
  (foreach q (vl-sort cir '(lambda (a b) (< (- (car a) (caddr a)) (- (car b) (caddr b)))))
    (if (and (null ok) (ed:M2F:bub-p q txs)) (setq ok T lb (- (car q) (caddr q)))))
  (foreach p dps
    (if (or (null ty2) (> (cadr p) ty2)) (setq ty2 (cadr p)))
    (if (or (null lx2) (< (car p) lx2)) (setq lx2 (car p))))
  (setq ty1 (cond (tb (list tb "버블")) (ty2 (list ty2 "치수 화살표")))
        lx1 (cond (lb (list lb "버블")) (lx2 (list lx2 "치수 화살표"))))
  (append (if ty1 ty1 (list nil nil)) (if lx1 lx1 (list nil nil)))
)

;;; 거리 d 를 *step* 단위로 올림 (978.25 → 980, 980 → 980)
(defun ed:M2F:up (d / q n)
  (setq q (/ d ed:M2F:*step*) n (fix q))
  (if (> (- q n) ed:M2F:*eps*) (setq n (1+ n)))
  (* n ed:M2F:*step*)
)

;;; 가운데로 보내는 이동량 d0 에 왼쪽 위 거리 맞춤을 더함 → (이동량 가로거리 세로거리 왼종류 위종류)
;;;  b 옮기기 전 외곽, tb 도면 영역, rf ed:M2F:refs 결과 (없는 쪽은 외곽 끝)
(defun ed:M2F:snap (d0 b tb rf / y x dx dy)
  (setq y (+ (cond ((car rf)) ((cadddr b))) (cadr d0))
        x (+ (cond ((caddr rf)) ((car b))) (car d0))
        dx (ed:M2F:up (- x (car tb)))
        dy (ed:M2F:up (- (cadddr tb) y)))
  (list (list (+ (car d0) (- dx (- x (car tb)))) (- (cadr d0) (- dy (- (cadddr tb) y))) 0.0)
        dx dy (cond ((cadddr rf)) ("외곽")) (cond ((cadr rf)) ("외곽")))
)

;;; 선택 하나 처리 → ((옮김 잠김 실패) 정확한가운데) — ctr 는 도곽 선택에서 C 로 바뀔 수 있음 (0.2.0)
(defun ed:M2F:run1 (ss regs ctr / i fr sel lst b tb r msg sn d0)
  (setq i 0)
  (repeat (sslength ss) (redraw (ssname ss i) 3) (setq i (1+ i)))
  (setq fr (ed:M2F:pick-frame regs ctr) ctr (cadr fr) fr (car fr) i 0)
  (repeat (sslength ss) (redraw (ssname ss i) 4) (setq i (1+ i)))
  (list
   (cond
    ((null fr) (ed:c1:say "  도곽을 선택하지 않아 옮기지 않았습니다.") (list 0 0 0))
    (T
      (setq sel (ed:M2F:sort-sel ss regs fr) lst (car sel))
      (if (> (caddr sel) 0) (ed:c1:say (strcat "  도곽 " (itoa (caddr sel)) "개는 옮기지 않음")))
      (if (> (cadddr sel) 0) (ed:c1:say (strcat "  표제란 안 객체 " (itoa (cadddr sel)) "개는 옮기지 않음 (칸 문자 등)")))
      (cond
        ((null lst) (ed:c1:say "  옮길 객체가 없습니다.") (list 0 (cadr sel) 0))
        ((null (setq b (ed:M2F:box2 lst)))
          (ed:c1:say "  선택한 객체의 범위를 알 수 없어 옮기지 않았습니다 (무한선만 선택됨).")
          (list 0 (cadr sel) 0))
        ((null (setq tb (ed:M2F:target-box fr)))
          (redraw)
          (ed:c1:say "  도면 영역을 정하지 않아 옮기지 않았습니다.")
          (list 0 (cadr sel) 0))
        (T
          (redraw)
          (setq d0 (ed:M2F:delta b (ed:M2F:bc tb))
                sn (if (not ctr) (ed:M2F:snap d0 b tb (ed:M2F:refs lst)))
                r (ed:M2F:move lst (if sn (car sn) d0)))
          (setq msg (strcat "  → 옮김 " (itoa (car r)) " - 도면 가로 " (ed:M2F:n0 (ed:M2F:bw b)) " × 세로 " (ed:M2F:n0 (ed:M2F:bh b))
                            " / 도면 영역 가로 " (ed:M2F:n0 (ed:M2F:bw tb)) " × 세로 " (ed:M2F:n0 (ed:M2F:bh tb))))
          (ed:c1:say msg)
          (ed:c1:say (if sn
                       (strcat "    도면 영역 왼쪽 위 모서리에서 가로 " (ed:M2F:n0 (cadr sn)) " (" (nth 3 sn) ") · 세로 "
                               (ed:M2F:n0 (caddr sn)) " (" (nth 4 sn) ")")
                       "    정확한 가운데로 맞춤 (왼쪽 위 거리 맞춤 안 함)"))
          (if (or (> (ed:M2F:bw b) (+ (ed:M2F:bw tb) ed:M2F:*eps*)) (> (ed:M2F:bh b) (+ (ed:M2F:bh tb) ed:M2F:*eps*)))
            (ed:c1:say "  ※ 도면이 도면 영역보다 큽니다 - 도곽 축척 또는 도면을 확인하세요 (가운데로는 옮겼습니다)."))
          (list (car r) (cadr sel) (cadr r))))))
   ctr)
)

;;; ---------- 명령 ----------
(defun c:ED_M2F (/ *error* st run ss first cnt tot regs ctr)
  (defun *error* (msg)
    (vl-catch-all-apply 'redraw nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_M2F] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0) run T first T regs (cadr (ed:M2F:sh-load)))
  (ed:c1:say "[ED_M2F] 도곽 가운데로 옮기기")
  (if (null regs)
    (progn
      (ed:c1:say "[ED_M2F] 등록된 도곽이 없습니다 - 먼저 도곽 등록(ED_SR)에서 도곽을 등록하세요.")
      (setq run nil)))
  (while run
    (setq ss (if first (ssget "_I")))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say "[ED_M2F] 도곽으로 옮길 객체 선택 - 치수·구조 버블 포함, 도곽을 함께 선택해도 도곽은 빠짐 (빈 Enter = 끝)")
        (setq ss (ssget))))
    (setq first nil)
    (if ss
      (progn
        (setq cnt (ed:M2F:run1 ss regs ctr) ctr (cadr cnt) cnt (car cnt) tot (mapcar '+ tot cnt))
        (if (> (cadr cnt) 0) (ed:c1:say (strcat "  잠긴 레이어 " (itoa (cadr cnt)) "개는 건너뜀"))))
      (setq run nil)))
  (ed:c1:report "ED_M2F" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 도곽 가운데로 옮기기 로드 완료 — 명령: ED_M2F")
(princ)
