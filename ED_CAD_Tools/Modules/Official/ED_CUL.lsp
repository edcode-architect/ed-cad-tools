;;;@ID        ED_CUL
;;;@이름      계산기
;;;@분류      Utility
;;;@명령      ED_CUL
;;;@유형      A
;;;@버전      0.3.14
;;;@기준버전  0.3.13
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 CUL)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.14 여러 문자에 같은 식(F) 더함 - 선택한 문자마다 자기 숫자에 같은 식(/3.3, *1.1, (값+100)*2 등)을 계산해 제자리에서 바꿈, 소수 자리·단위를 정하고 바꾸기 전에 미리 보임 (관리자 요청 2026-12-24) / 0.3.13 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.12 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.11 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.3.10 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.9 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.3.8 대화창의 [기존 문자 고치기 <] 는 고친 뒤 대화창으로 돌아옴 - 여러 문자를 이어 고치고 [닫기] 로 끝, 고친 문자가 값 목록에 있으면 그 값을 다시 읽음 ([새 문자 쓰기 <] 는 전처럼 쓰고 끝) · 대화창 '하나씩 선택' 버튼을 '순서대로 선택' 으로 (관리자 2026-12-09) / 0.3.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.5 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-26 '확인했음. 올린다.') / 0.3.4 식 안의 [ ] { } 를 ( ) 와 같은 괄호로 읽음 - 전에는 단위로 읽어 고친 문자에 ]} 가 붙고 [1+2]x3 을 7 로 셈, 짝이 안 맞으면 식 잘못 · 대화창 '값 선택' 버튼을 '문자 선택' 으로 (관리자 2026-11-26) / 0.3.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.3.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.3.1 주석·안내 문구만 바꿈 - 다른 도구 이름 빼기, 꺼짐·동결 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.3.0 검증 결함 고침 - 식 값은 반올림 전 값으로 검산·계산(10/3 = 3.333, 100/3 × 3 = 100), \X 는 공백, 쌓은 분수·필드·여러 줄·이름 숫자(CH2400) 문자는 고치지 않음, 숨은 속성 뺌, 여러 값 중 식 문자 알림 (관리자 2026-11-06) / 0.2.2 단위 규칙 하나로 - 단위 없는 값은 단위 있는 값을 따름, 둘 다 단위가 있고 다르면 단위 다름 (합·차·평균·식·고치기, 관리자 2026-11-06 14:52)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 문자·치수의 숫자를 읽어 합·차·평균·곱·나누기를 하고, 결과를 새 문자로 쓰거나 기존 문자의 숫자를 바꿉니다.
;;; 사용법 : ED_CUL → 연산 [합(S)/차(M)/평균(A)/곱(P)/나누기(D)/여러 문자에 같은 식(F)/대화창(L)] <합>
;;;          합·평균 = 창 선택 가능 / 차·곱·나누기 = 하나씩 클릭 (차 = 첫 값 - 나머지, 곱·나누기 = 두 값)
;;;          → 계산식 → 쓸 위치 클릭 = 새 문자 (Enter 도 새 문자) 또는 [새 문자(T)/기존 문자 고치기(E)/끝(X)]
;;; 같은 식: F = 여러 문자 선택 → 식 (/3.3 · *1.1 · (값+100)*2 — '값' 또는 V 자리에 문자마다 자기 숫자) → 소수 자리 → 단위
;;;          → 미리 보기 확인 → 문자마다 제자리에서 바꿈. 숫자가 하나인 문자만 (식 문자·치수·필드·잠긴 레이어는 그대로)
;;; 대화창 : 값 목록(문자 선택 = 창 선택 · 순서대로 선택 = 클릭한 순서 · 순서 바꾸기·빼기) · 산출식 직접 고치기 · 소수 자리 · 쉼표 · 단위 → 새 문자 쓰기 = 쓰고 끝,
;;;          기존 문자 고치기 = 고친 뒤 대화창으로 돌아옴 (이어 고치기, [닫기] = 끝)
;;; 읽기   : 숫자 하나 = 그 숫자. 숫자 앞 글자는 무시, 숫자 뒤 글자 = 단위. 1,200 = 1200
;;;          '-' 앞에 한글·영문이 있으면 글자(EL-300 = 300), 맨 앞·공백·기호 뒤면 음수(-300, EL=-300)
;;; 식     : 괄호는 ( ) [ ] { } 모두 같음 (짝이 맞아야 함). 숫자 사이마다 연산 기호(+ - x × * / ÷)가 하나면 사이 글자는 무시하고 계산 (폭 5.0 * 너비 2.0 = 10.0,
;;;          3-1층 = 2층, 5x3 = 15). 기호 없이 숫자 여럿이면 멈춤. = 가 있으면 = 앞 식을 계산하고 = 뒤 값과 검산
;;; 단위   : 단위 없는 값은 단위 있는 값을 따름, 서로 다른 단위는 알리고 계산하지 않음 (합·차·평균·식 안)
;;;          곱·나누기는 한쪽만 단위 (나누는 수에는 단위 없이)
;;; 대상   : 문자·여러 줄 문자·다중지시선·블록 속성·치수(화면에 보이는 값). 잠긴 레이어는 뺌. 새 문자는 TXT 레이어
;;; 고치기 : 고칠 문자의 숫자 하나를 결과로 - 단위 없는 쪽은 단위 있는 쪽을 따름, 둘 다 단위가 있고 다르면 고치지 않음
;;;          = 가 있으면 = 뒤 값만. 숫자가 없는 문자는 문자 전체를 결과로 (끝의 단위 기호 ㎡ % ° 등은 남김)
;;; 1 미만 : 결과가 1 보다 작으면 소수 자리 [자동/2~6] - 결과 질문의 1 미만 자리(D) 또는 대화창, 기억함
;;; 끝난 뒤 U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CUL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CUL — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_CUL 계산기 ----------
;;; 근거: 관리자 기록 ED_8C_CUL_계산기_결정_2026-11-06.md (결정 C-1~C-5, 2장 동작)
;;;       관리자 기록 ED_8C_사전시험결과_2026-11-06.md (발견 F1~F8, 5장 결정 J1~J5·D1~D3)
;;;       관리자 기록 ED_인수인계_CUL_020_2026-11-06.md (0.1.1 · 0.2.0 결정 Q3'·Q4 · 3장 설계)
;;;  · 대상 = 문자(TEXT)·여러 줄 문자(MTEXT)·다중지시선 문자·블록 속성·치수 (객체 길이·면적은 넣지 않음)
;;;  · 치수 = 치수 블록 안에 그려진 글자 (화면에 보이는 값 그대로 - 측정값으로 다시 계산하지 않음, F1)
;;;      치수 소수점 글자(DIMDSEP)가 '.' 가 아니면 '.' 로 바꿔 읽음 (D1 - 재지정 글자가 없을 때만) · 맨 앞 R(반지름) 뺌 (D2)
;;;  · 숫자 읽기 (결정 2.2): 숫자 앞 글자는 무시 / 숫자 뒤 글자 = 단위
;;;      천 단위 쉼표 1,200 = 1200 · 한글·영문 바로 뒤에 붙은 숫자는 이름 (B1·m2·A3 - 숫자로 세지 않음)
;;;        단 숫자 바로 뒤 x·X 바로 뒤의 숫자는 숫자 (5x3 · 100x200 - 0.2.0 관리자 12:52). D13x2 의 2 는 이름
;;;      '-' 바로 앞이 한글·영문 → 글자 (EL-300 = 300), 맨 앞·공백·기호 뒤 → 음수 (-300, EL=-300)
;;;      수학 빼기 기호 U+2212 도 '-' 와 같게 (J3), 줄표 U+2013 은 글자 · .5 = 0.5 (D3)
;;;      숫자 판단은 글자 번호 48~57 (wcmatch "#" 은 위첨자 2 도 숫자로 봄 - F2)
;;;      단위 끝의 , . 은 빼고, 끝 ) ] 는 숫자 앞에 짝 ( [ 가 있을 때만 뺌 (J1 - 공급면적(84.92㎡) 의 단위 = ㎡)
;;;      %%d %%p %%c %%% %%nnn = 보이는 글자 (도 ± 지름 % - 0.1.0 시험표 J5, 0.2.0 관리자 결정). 쓸 때는 %% 코드로
;;;  · 식 문자 (0.2.0 - 관리자 2026-11-06 12:48 Q3' '식 계산 방식'): 숫자가 둘 이상이고 이웃한 숫자 사이마다
;;;      연산 기호(+ - x X × * / ÷)가 꼭 하나 → 사이·앞의 글자는 무시하고 계산 (폭 5.0 * 너비 2.0 = 10.0, 3-1층 = 2층)
;;;      기호 없이 숫자 여럿 = 멈춤 (84.92 (25.69평)) · 기호 둘 이상·괄호 짝 틀림·2(3) = 식 잘못 · 0 으로 나누기 = 멈춤
;;;      x·X 는 앞뒤가 영문·한글이 아닐 때만 곱하기 (5 max 3 의 x 는 글자) · '-' 는 앞이 숫자·) 면 빼기, 앞이나 뒤가 한글·영문이면 글자 (25-A-205),
;;;      그 밖은 다른 기호 뒤면 음수 부호 (6 x -3 = -18) · 곱·나누기 먼저 · 괄호
;;;      단위 (관리자 결정 '단위 하나만 받음'): 숫자마다 단위(숫자 뒤 ~ 다음 기호 앞, 끝 숫자는 J1) → 단위가 있는 숫자의
;;;        마지막 단위 (3.5m x 4 = 14.0 m, 6 x 3 /2㎡ = 9 ㎡). 서로 다른 단위가 둘 이상이면 알림만
;;;      자릿수 = 식 안 가장 긴 소수 자리 (나누기가 있으면 최소 2). 1 보다 작은 결과는 '1 미만 자리' 설정 (아래)
;;;      숫자 사이에 붙은 '-' 를 빼기로 읽으면 알림 (3-1층 → 3 - 1 - 지번 등을 잘못 고른 것을 알아채게)
;;;  · '=' 가 있는 문자 (Q3-②'): 첫 '=' 앞이 식이면 그 값 (= 뒤 숫자 하나와 다르면 알림 - 검산). 자릿수 = = 뒤 숫자의 소수 자리 (123.05 / 200 = 0.62 → 0.62)
;;;      = 앞이 숫자 하나면 = 뒤 값 (1층 = 3,600 → 3,600), = 앞이 연산 기호 없는 숫자 여럿이면 = 뒤 값 (알림)
;;;      단위 = = 뒤 숫자의 단위, 없으면 = 앞 식의 단위 · = 앞에 숫자가 없으면 '=' 를 글자로 봄 (EL=-300)
;;;  · 연산 (결정 2.3): 합(기본)·차(첫 값 - 나머지)·평균 = 단위가 모두 같아야 / 곱·나누기 = 두 값, 한쪽만 단위
;;;      나누기는 나누는 수(둘째 값)에 단위가 있으면 멈춤 (J5) · 0 으로 나누기 멈춤
;;;      자릿수 = 입력 중 가장 긴 소수 자리 (평균·나누기는 최소 2) · 입력에 쉼표가 있으면 결과에도
;;;  · 1 미만 자리 (0.2.1 - 관리자 2026-11-06 14:21 요청 1, 14:2x 결정): 결과가 1 보다 작으면 (0 빼고) 모든 결과에
;;;      [자동/2/3/4/5/6] 자리 - 자동 = 4 자리까지 늘리고 딱 맞으면 멈춤 (1/80 = 0.0125, 0.1 x 0.1 = 0.01), 숫자 = 그 자리로 고정
;;;      명령창 결과 질문에 '1 미만 자리(D)' (결과가 1 보다 작을 때만), 대화창 '1 미만 자리' 칸. 기억 (settings ED_CUL.txt sub1)
;;;  · 선택: 합·평균은 창 선택 (순서 무관), 차·곱·나누기는 하나씩 클릭 (nentsel - 순서대로, 속성은 속성 글자)
;;;      블록을 창으로 고르면 숫자가 든 속성이 하나일 때만 그 값 (둘 이상이면 멈춤)
;;;  · 결과 (결정 2.4 + 0.1.1 관리자 11-06 12:31): 명령창에 계산식 → 위치 클릭 = 새 문자 / [새 문자(T)/기존 문자 고치기(E)/끝(X)]
;;;      기본(Enter) = 새 문자, 한 번 쓴 뒤의 기본 = 끝
;;;      새 문자 = TXT 레이어(없으면 7번색으로 만듦), 첫 번째 문자의 높이·글꼴 스타일 (치수만이면 치수 글자 높이 × 축척)
;;;      기존 문자 고치기 = 숫자가 하나인 문자의 그 숫자를 바꿈 (앞뒤 글자 그대로). 단위는 상관없음 -
;;;        결과에 단위가 있으면 고칠 문자의 단위를 결과 단위로 바꾸고(없으면 숫자 뒤에 붙임), 결과에 단위가 없으면 고칠 문자의 단위 그대로
;;;        '=' 가 있고 = 앞에 숫자가 있으면 = 뒤 숫자만 바꿈, = 뒤에 숫자가 없으면 = 뒤에 붙임 (0.2.0 관리자 결정)
;;;        숫자가 없는 문자는 보이는 글자 전체를 결과로 바꿈 - 서식 코드(글꼴·색 등)는 남김 (0.2.1 관리자 14:21 요청 2)
;;;  · 대화창 (0.2.0 - 관리자 Q4 '명령창 + 대화창(L)'): 연산 질문에서 L. 값 목록(순서 바꾸기·빼기, 창 선택·순서대로 선택)
;;;      · 산출식 칸 (고치면 식 계산기로 다시 계산, 목록보다 우선) · 소수 자리 · 천 단위 쉼표 · 단위 칸
;;;      → [새 문자 쓰기 <] / [기존 문자 고치기 <] - 쓴 뒤에는 명령 끝 (관리자 결정). 소수 자리·쉼표만 기억
;;;  · 잠긴 레이어 객체는 빼고 개수 안내. 명령창 흐름은 설정 기억 없음 (연산은 늘 합이 기본)
(setq ed:CUL:*filter*
  '((-4 . "<OR")
      (0 . "TEXT,MTEXT,MULTILEADER,*DIMENSION")
      (-4 . "<AND") (0 . "INSERT") (66 . 1) (-4 . "AND>")
    (-4 . "OR>")))
(setq ed:CUL:*layer* "TXT")       ; 새 문자 레이어 (관리자 결정 2026-11-02: ED 문자는 TXT, 7번색)
(setq ed:CUL:*show-max* 8)        ; 계산식에 하나하나 보일 값 개수 (넘으면 '합 (n개)')
(setq ed:CUL:*opname* '((SUM . "합") (DIF . "차") (AVG . "평균") (MUL . "곱") (DIV . "나누기")))
(setq ed:CUL:*defaults* '(("dec" . "auto") ("cm" . "auto") ("sub1" . "auto")))   ; 기억 (대화창 소수 자리·쉼표, 1 미만 자리)
(setq ed:CUL:*sub1s* '("auto" "2" "3" "4" "5" "6"))
(setq ed:CUL:*sub1* "auto")       ; 1 미만 자리 - 명령 시작 때 설정 파일에서 읽음
(setq ed:CUL:*dhl* nil)           ; 대화창에서 강조한 객체 (ESC 때 *error* 가 풂)
(setq ed:CUL:*fu* nil)            ; 여러 문자에 같은 식(F)에서 바꿀 단위 (nil = 그대로)
(setq ed:CUL:*prev-max* 5)        ; 같은 식(F) 미리 보기 줄 수

;;; ---------- 글자 나누기 (ED_TN 방식) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드
(defun ed:CUL:tok-single (s / out i n c len)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (setq len
      (cond
        ((and (= c "%") (= (substr s (1+ i) 1) "%") (< (1+ i) n))
          (if (wcmatch (substr s (+ i 2) 3) "###") 5 3))
        ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "U+")) 7)
        ((and (= c "\\") (= (strcase (substr s (1+ i) 2)) "M+")) 8)
        (T 1)))
    (setq out (cons (cons (if (member c '(" " "　")) 'SP 'CH) (substr s i len)) out)
          i (+ i len)))
  (reverse out)
)
(defun ed:CUL:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)
(defun ed:CUL:tok-mtext (s / out i n c d len kind)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1) d (substr s (1+ i) 1))
    (cond
      ((and (= c "\\") (< i n))
        (cond
          ((= d "P") (setq kind 'BR len 2))
          ((= d "~") (setq kind 'SP len 2))
          ((member d '("\\" "{" "}")) (setq kind 'CH len 2))
          ((= (strcase (substr s (1+ i) 2)) "U+") (setq kind 'CH len 7))
          ((= (strcase (substr s (1+ i) 2)) "M+") (setq kind 'CH len 8))
          ;; (0.3.0 검증 CUL-4) \X = 치수 글자 위·아래 나눔 → 줄바꿈처럼 공백 (앞뒤 숫자가 붙지 않게)
          ((= d "X") (setq kind 'BR len 2))
          ((member d '("S" "F" "f" "H" "h" "C" "c" "T" "t" "Q" "q" "W" "w" "A" "a" "p"))
            (setq kind 'CODE len (ed:CUL:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)
(defun ed:CUL:toks (s mt) (if mt (ed:CUL:tok-mtext s) (ed:CUL:tok-single s)))
(defun ed:CUL:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)
;;; 목록의 i ~ j-1 번째
(defun ed:CUL:sub (v i j / out k)
  (setq out nil k i)
  (while (< k j) (setq out (cons (nth k v) out) k (1+ k)))
  (reverse out)
)

;;; ---------- 보이는 글자 ----------
;;; MTEXT 위첨자 2 (\S2^;)
(defun ed:CUL:sup2-p (tk)
  (and tk (eq (car tk) 'CODE) (>= (strlen (cdr tk)) 4) (= (strcase (substr (cdr tk) 1 4)) "\\S2^"))
)
(defun ed:CUL:hexval (s / n k)
  (setq n 0)
  (foreach c (vl-string->list (strcase s))
    (setq k (vl-string-search (chr c) "0123456789ABCDEF"))
    (if (and n k) (setq n (+ (* n 16) k)) (setq n nil)))
  n
)
;;; 글자 하나 (chr 이 한 글자를 돌려줄 때만) / nil
(defun ed:CUL:chr1 (n / c)
  (setq c (if (and n (> n 0)) (vl-catch-all-apply 'chr (list n))))
  (if (and c (not (vl-catch-all-error-p c)) (= (type c) 'STR) (= (strlen c) 1)) c)
)
;;; 보이는 글자로: 유니코드 코드(역슬래시 U+ 네 자리) → 그 글자
;;;  %%d → 도 · %%p → ± · %%c → 지름(Ø) · %%% → % · %%nnn → 글자 번호 nnn (J5) · %%o %%u (윗줄·밑줄 켬끔) → nil (안 보임)
(defun ed:CUL:norm (tk / s n c)
  (setq s (cdr tk))
  (cond
    ((and (= (strlen s) 7) (= (strcase (substr s 1 3)) "\\U+") (setq n (ed:CUL:hexval (substr s 4))))
      (if (setq c (ed:CUL:chr1 n)) (cons 'CH c) tk))
    ((and (= (strlen s) 3) (= (substr s 1 2) "%%"))
      (setq c (strcase (substr s 3 1)))
      (cond ((= c "D") (cons 'CH (chr 176)))
            ((= c "P") (cons 'CH (chr 177)))
            ((= c "C") (cons 'CH (chr 216)))
            ((= c "%") '(CH . "%"))
            ((member c '("O" "U")) nil)
            (T tk)))
    ((and (= (strlen s) 5) (= (substr s 1 2) "%%") (wcmatch (substr s 3) "###"))
      (if (setq c (ed:CUL:chr1 (atoi (substr s 3)))) (cons 'CH c) tk))
    (T tk))
)
;;; 쓸 글자로 (보이는 글자 → %% 코드): 도 → %%d · ± → %%p · Ø → %%c (TEXT·MTEXT 모두 되는 코드)
(defun ed:CUL:outs (s)
  (ed:CUL:repl (ed:CUL:repl (ed:CUL:repl s (chr 176) "%%d") (chr 177) "%%p") (chr 216) "%%c")
)
;;; 보이는 토큰과 원래 토큰 번호: ((토큰 . 원래번호) ...) - 서식 코드 뺌, 줄바꿈 = 공백, 위첨자 2 = ²
(defun ed:CUL:vis2 (raw / out k x)
  (setq k 0)
  (foreach tk raw
    (cond ((eq (car tk) 'CH) (if (setq x (ed:CUL:norm tk)) (setq out (cons (cons x k) out))))
          ((member (car tk) '(SP BR)) (setq out (cons (cons '(SP . " ") k) out)))
          ((ed:CUL:sup2-p tk) (setq out (cons (cons (cons 'CH (chr 178)) k) out))))
    (setq k (1+ k)))
  (reverse out)
)
(defun ed:CUL:vis (s mt) (mapcar 'car (ed:CUL:vis2 (ed:CUL:toks s mt))))
;;; 보이는 글자 (안내용)
(defun ed:CUL:vstr (s mt) (vl-string-trim " " (ed:CUL:join (ed:CUL:vis s mt))))

;;; ---------- 글자 종류 ----------
(defun ed:CUL:code (tk) (if (and tk (eq (car tk) 'CH) (= (strlen (cdr tk)) 1)) (ascii (cdr tk))))
;;; 한글(완성형·자모)·영문 한 글자
(defun ed:CUL:alpha-p (tk / n)
  (setq n (ed:CUL:code tk))
  (and n (or (<= 65 n 90) (<= 97 n 122) (<= 44032 n 55203) (<= 12593 n 12686)))
)
;;; k번째가 숫자 0~9 한 글자 (글자 번호로 - 위첨자 2 등을 숫자로 보지 않게)
(defun ed:CUL:dig-p (v k / n)
  (and (>= k 0) (< k (length v)) (setq n (ed:CUL:code (nth k v))) (<= 48 n 57))
)
;;; 빼기 부호 '-' 또는 수학 빼기 기호 U+2212 (J3)
(defun ed:CUL:minus-p (tk)
  (and tk (eq (car tk) 'CH) (or (= (cdr tk) "-") (= (cdr tk) (chr 8722))))
)
(defun ed:CUL:ch-p (tk c) (and tk (eq (car tk) 'CH) (= (cdr tk) c)))
;;; (0.3.4) 여는·닫는 괄호 ( [ {  ) ] } → 그 글자 / nil
(defun ed:CUL:lp-p (tk) (if (and tk (eq (car tk) 'CH) (member (cdr tk) '("(" "[" "{"))) (cdr tk)))
(defun ed:CUL:rp-p (tk) (if (and tk (eq (car tk) 'CH) (member (cdr tk) '(")" "]" "}"))) (cdr tk)))
;;; (0.3.4) 식 토큰의 괄호 짝이 맞는가 - ( ) [ ] { } 종류까지
(defun ed:CUL:pairs-ok (tks / st ok)
  (setq ok T)
  (foreach tk tks
    (cond ((eq (car tk) 'LP) (setq st (cons (cdr (assoc (cdr tk) '(("(" . ")") ("[" . "]") ("{" . "}")))) st)))
          ((eq (car tk) 'RP) (if (and st (= (car st) (cdr tk))) (setq st (cdr st)) (setq ok nil)))))
  (and ok (null st))
)

;;; ---------- 숫자 찾기 ----------
;;; → ((시작 끝 숫자문자열 음수? '-'글자?) ...)  끝은 포함하지 않음, 음수면 시작 = '-' 자리
;;;  영문·한글 바로 뒤 숫자 = 이름 (B1·m2) - 단 바로 앞이 x·X 이고 그 앞이 방금 센 숫자의 끝이거나 ) 이면 숫자 (5x3 · (3+4)x2, 0.2.0)
(defun ed:CUL:scan (v / out i j n dot go s st neg dash)
  (setq out nil i 0 n (length v))
  (while (< i n)
    (cond
      ((not (ed:CUL:dig-p v i)) (setq i (1+ i)))
      ((and (> i 0) (ed:CUL:alpha-p (nth (1- i) v))
            (not (and out (member (cdr (nth (1- i) v)) '("x" "X"))
                      (or (= (cadr (car out)) (1- i)) (ed:CUL:rp-p (nth (- i 2) v))))))
        (while (ed:CUL:dig-p v i) (setq i (1+ i))))
      (T
        (setq st i j i dot nil go T)
        (if (and (> i 0) (equal (nth (1- i) v) '(CH . "."))
                 (not (and (> i 1) (or (ed:CUL:dig-p v (- i 2)) (ed:CUL:alpha-p (nth (- i 2) v))))))
          (setq st (1- i) dot T))
        (while go
          (cond
            ((ed:CUL:dig-p v j) (setq j (1+ j)))
            ((and (< j n) (equal (nth j v) '(CH . ",")) (not dot)
                  (ed:CUL:dig-p v (+ j 1)) (ed:CUL:dig-p v (+ j 2)) (ed:CUL:dig-p v (+ j 3))
                  (not (ed:CUL:dig-p v (+ j 4))))
              (setq j (+ j 4)))
            ((and (< j n) (equal (nth j v) '(CH . ".")) (not dot) (ed:CUL:dig-p v (1+ j)))
              (setq dot T j (1+ j)))
            (T (setq go nil))))
        (setq s (ed:CUL:join (ed:CUL:sub v st j)) neg nil dash nil)
        (if (= (substr s 1 1) ".") (setq s (strcat "0" s)))
        (if (and (> st 0) (ed:CUL:minus-p (nth (1- st) v)))
          (if (and (> st 1) (or (ed:CUL:alpha-p (nth (- st 2) v)) (ed:CUL:dig-p v (- st 2))))
            (if (ed:CUL:alpha-p (nth (- st 2) v)) (setq dash T))
            (setq neg T)))
        (setq out (cons (list (if neg (1- st) st) j s neg dash) out) i j))))
  (reverse out)
)
(defun ed:CUL:decs (s / p)
  (setq p (vl-string-search "." s))
  (if p (- (strlen s) p 1) 0)
)
(defun ed:CUL:commas (s / out n)
  (setq out "")
  (while (> (setq n (strlen s)) 3)
    (setq out (strcat "," (substr s (- n 2)) out) s (substr s 1 (- n 3))))
  (strcat s out)
)
;;; 문자열 s 안의 글자 c 개수
(defun ed:CUL:cnt (s c / n p)
  (setq n 0 p 0)
  (while (setq p (vl-string-search c s p)) (setq n (1+ n) p (1+ p)))
  n
)
;;; 단위 (J1): 숫자 뒤 글자 → 앞뒤 공백 뺌 → 끝의 , . 뺌 → 끝 ) ] } 는 숫자 앞쪽에 짝 ( [ { 가 남아 있을 때만 뺌 (되풀이)
;;;  v = 보이는 토큰, st = 숫자 시작(음수면 '-' 자리), j = 숫자 끝
(defun ed:CUL:unit (v st j / u pre op ob oc go c)
  (setq u (vl-string-trim " " (ed:CUL:join (ed:CUL:sub v j (length v))))
        pre (ed:CUL:join (ed:CUL:sub v 0 st))
        op (- (ed:CUL:cnt pre "(") (ed:CUL:cnt pre ")"))
        ob (- (ed:CUL:cnt pre "[") (ed:CUL:cnt pre "]"))
        oc (- (ed:CUL:cnt pre "{") (ed:CUL:cnt pre "}"))
        go T)
  (while (and go (> (strlen u) 0))
    (setq c (substr u (strlen u) 1))
    (cond ((member c '("," "." " ")) (setq u (substr u 1 (1- (strlen u)))))
          ((and (= c ")") (> op 0)) (setq u (substr u 1 (1- (strlen u))) op (1- op)))
          ((and (= c "]") (> ob 0)) (setq u (substr u 1 (1- (strlen u))) ob (1- ob)))
          ((and (= c "}") (> oc 0)) (setq u (substr u 1 (1- (strlen u))) oc (1- oc)))
          (T (setq go nil))))
  u
)
;;; 식 중간 숫자의 단위: 앞뒤 공백·끝의 , . 뺌
(defun ed:CUL:utrim (u / go c)
  (setq u (vl-string-trim " " u) go T)
  (while (and go (> (strlen u) 0))
    (setq c (substr u (strlen u) 1))
    (if (member c '("," "." " ")) (setq u (substr u 1 (1- (strlen u)))) (setq go nil)))
  u
)

;;; ---------- 식 (0.2.0) ----------
;;; g 번째 보이는 토큰이 연산 기호이면 ADD SUB MUL DIV / 아니면 nil
;;;  '-'·U+2212 : 바로 앞이나 바로 뒤가 한글·영문이면 글자 (EL-300 · 도면 번호 25-A-205) · x X : 앞이나 뒤가 한글·영문이면 글자 (5 max 3)
(defun ed:CUL:opk (v g / tk c)
  (setq tk (nth g v) c (if (and tk (eq (car tk) 'CH)) (cdr tk)))
  (cond
    ((null c) nil)
    ((= c "+") 'ADD)
    ((ed:CUL:minus-p tk) (if (or (and (> g 0) (ed:CUL:alpha-p (nth (1- g) v))) (ed:CUL:alpha-p (nth (1+ g) v))) nil 'SUB))
    ((member c (list "*" (chr 215))) 'MUL)
    ((member c '("x" "X"))
      (if (or (and (> g 0) (ed:CUL:alpha-p (nth (1- g) v))) (ed:CUL:alpha-p (nth (1+ g) v))) nil 'MUL))
    ((member c (list "/" (chr 247))) 'DIV))
)
;;; 식 토큰 보이기: 6 × 3 ÷ 2
(defun ed:CUL:ex-str (tks / s prev)
  (setq s "")
  (foreach tk tks
    (setq s (strcat s
              (cond ((eq (car tk) 'N) (strcat (if (member prev '(N RP)) " " "") (caddr tk)))
                    ((eq (car tk) 'OP)
                      (strcat " " (cdr (assoc (cdr tk) (list '(ADD . "+") '(SUB . "-") (cons 'MUL (chr 215)) (cons 'DIV (chr 247))))) " "))
                    ((eq (car tk) 'LP) (if (cdr tk) (cdr tk) "("))
                    (T (if (cdr tk) (cdr tk) ")"))))
          prev (car tk)))
  (vl-string-trim " " s)
)
;;; 숫자 여럿 → 식 / 'MULTI (어느 이웃 사이에 연산 기호 없음) / 'BADEXPR (기호 둘 이상)
;;;  식 = (EX 토큰들 단위 다른단위들 빼기? '-'글자? 소수자리 쉼표?)
;;;  토큰 = (N 값 보인글자) · (OP . ADD) · (LP . "(") · (RP . ")")   (0.3.4: 괄호는 ( [ { 모두, 짝 글자 기억)
(defun ed:CUL:ex-build (v nums / n out k pj st j ds neg g seq ops u udone tk o us unit dmax cm minus dash dep st0 e bad)
  (setq n (length v) k 0 dmax 0)
  (foreach nm nums
    (if (not bad)
      (progn
        (setq st (car nm) j (cadr nm) neg (nth 3 nm) ds (if neg (1+ st) st))
        (if (nth 4 nm) (setq dash T))
        (if (vl-string-search "," (caddr nm)) (setq cm T))
        (setq dmax (max dmax (ed:CUL:decs (caddr nm))))
        (if (= k 0)
          ;; 첫 숫자: 바로 앞의 ( [ { 들 (공백 건넘) - 뒤에서 앞으로 읽으므로 모은 뒤 순서를 맞춤 ([( = [ 다음 ()
          (progn
            (setq g (1- st) seq nil)
            (while (and (>= g 0) (or (eq (car (nth g v)) 'SP) (ed:CUL:lp-p (nth g v))))
              (if (ed:CUL:lp-p (nth g v)) (setq seq (cons (cons 'LP (ed:CUL:lp-p (nth g v))) seq)))
              (setq g (1- g)))
            (setq out (append (reverse seq) out) st0 (1+ g)))
          ;; 이웃 사이 [pj, ds): 연산 기호·괄호, 첫 기호·괄호 앞 글자 = 앞 숫자의 단위
          (progn
            (setq g pj seq nil ops nil u "" udone nil)
            (while (< g ds)
              (setq tk (nth g v))
              (cond
                ((setq o (ed:CUL:opk v g))
                  (setq seq (cons (cons 'OP o) seq) ops (cons g ops) udone T)
                  (if (and (eq o 'SUB) (ed:CUL:dig-p v (1- g)) (or (ed:CUL:dig-p v (1+ g)) (ed:CUL:ch-p (nth (1+ g) v) "."))) (setq minus T)))
                ((ed:CUL:lp-p tk) (setq seq (cons (cons 'LP (ed:CUL:lp-p tk)) seq) udone T))
                ((ed:CUL:rp-p tk) (setq seq (cons (cons 'RP (ed:CUL:rp-p tk)) seq) udone T))
                ((not udone) (setq u (strcat u (cdr tk)))))
              (setq g (1+ g)))
            (setq us (cons (ed:CUL:utrim u) us))
            (cond
              ((null ops) (setq bad 'MULTI))
              ;; '-' 하나뿐 = 빼기 (음수로 읽은 '-' 도)
              ((null (cdr ops)) (setq neg nil))
              ;; 기호 둘: 뒤의 것이 이 숫자 바로 앞 '-' 면 음수 부호 (6 x -3)
              ((and neg (null (cddr ops)) (= (car ops) st)) (setq seq (cdr seq)))
              (T (setq bad 'BADEXPR)))
            (if (not bad) (setq out (append seq out)))))
        (if (not bad)
          (setq out (cons (list 'N (* (if neg -1.0 1.0) (atof (vl-list->string (vl-remove 44 (vl-string->list (caddr nm))))))
                                (strcat (if neg "-" "") (caddr nm)))
                          out)
                pj j k (1+ k))))))
  (cond
    (bad bad)
    (T
      ;; 끝 숫자 바로 뒤의 ) ] } 들 (열린 괄호만큼)
      (setq dep (- (length (vl-remove-if-not '(lambda (x) (eq (car x) 'LP)) out))
                   (length (vl-remove-if-not '(lambda (x) (eq (car x) 'RP)) out)))
            g pj e pj)
      (while (and (< g n) (> dep 0) (or (eq (car (nth g v)) 'SP) (ed:CUL:rp-p (nth g v))))
        (if (ed:CUL:rp-p (nth g v)) (setq out (cons (cons 'RP (ed:CUL:rp-p (nth g v))) out) dep (1- dep) e (1+ g)))
        (setq g (1+ g)))
      ;; (0.3.4) 괄호 종류 짝이 안 맞거나 닫히지 않음 ( [1+2) · (1+2] · (1+2 ) → 식 잘못
      (if (not (ed:CUL:pairs-ok (reverse out)))
        'BADEXPR
        (progn
          (setq us (cons (ed:CUL:unit v st0 e) us))
          ;; 단위: 단위가 있는 숫자의 마지막 단위, 서로 다른 단위 목록
          (setq unit "" k nil)
          (foreach x (reverse us)
            (if (/= x "") (progn (setq unit x) (if (not (member x k)) (setq k (append k (list x)))))))
          (list 'EX (reverse out) unit (if (cdr k) k) minus dash dmax cm)))))
)
;;; 식 계산: 곱·나누기 먼저, 괄호 → 값 / 'BAD / 'ZERO   (중간 결과 = (값 . 남은 토큰))
(defun ed:CUL:ev-fac (tks / tk r)
  (setq tk (car tks))
  (cond
    ((null tk) 'BAD)
    ((eq (car tk) 'N) (cons (cadr tk) (cdr tks)))
    ((eq (car tk) 'LP)
      (setq r (ed:CUL:ev-sum (cdr tks)))
      (cond ((atom r) r)
            ((eq (car (cadr r)) 'RP) (cons (car r) (cddr r)))
            (T 'BAD)))
    (T 'BAD))
)
(defun ed:CUL:ev-mul (tks / r o b)
  (setq r (ed:CUL:ev-fac tks))
  (while (and (not (atom r)) (eq (car (cadr r)) 'OP) (member (cdr (cadr r)) '(MUL DIV)))
    (setq o (cdr (cadr r)) b (ed:CUL:ev-fac (cddr r)))
    (setq r (cond ((atom b) b)
                  ((eq o 'MUL) (cons (* (car r) (car b)) (cdr b)))
                  ((equal (car b) 0.0 1e-12) 'ZERO)
                  (T (cons (/ (car r) (car b)) (cdr b))))))
  r
)
(defun ed:CUL:ev-sum (tks / r o b)
  (setq r (ed:CUL:ev-mul tks))
  (while (and (not (atom r)) (eq (car (cadr r)) 'OP) (member (cdr (cadr r)) '(ADD SUB)))
    (setq o (cdr (cadr r)) b (ed:CUL:ev-mul (cddr r)))
    (setq r (cond ((atom b) b)
                  ((eq o 'ADD) (cons (+ (car r) (car b)) (cdr b)))
                  (T (cons (- (car r) (car b)) (cdr b))))))
  r
)
(defun ed:CUL:ev (tks / r)
  (setq r (ed:CUL:ev-sum tks))
  (cond ((atom r) r) ((cdr r) 'BAD) (T (car r)))
)
;;; 1 미만 자리 (0.2.1): 결과 r 이 1 보다 작으면 (0 빼고) 설정 ed:CUL:*sub1* 대로 - 자동 = 4 자리까지 늘림 (딱 맞으면 멈춤), 숫자 = 고정
(defun ed:CUL:small-p (r) (and (numberp r) (< (abs r) 1.0) (not (equal r 0.0 1e-12))))
(defun ed:CUL:sub1 (r dec / n)
  (cond
    ((not (ed:CUL:small-p r)) dec)
    ((setq n (vl-position ed:CUL:*sub1* '("2" "3" "4" "5" "6"))) (+ n 2))
    (T (while (and (< dec 4) (not (equal (atof (rtos r 2 dec)) r (* 1e-9 (abs r))))) (setq dec (1+ dec))) dec))
)
(defun ed:CUL:sub1-show () (if (= ed:CUL:*sub1* "auto") "자동" ed:CUL:*sub1*))
;;; 식 결과 자릿수: 나누기가 있으면 최소 2, 1 보다 작으면 1 미만 자리
(defun ed:CUL:ex-dec (r dec tks)
  (if (vl-some '(lambda (x) (equal x '(OP . DIV))) tks) (setq dec (max dec 2)))
  (ed:CUL:sub1 r dec)
)

;;; ---------- 읽기 ----------
;;; 기록 앞 7개 = (상태 값 단위 정보 쉼표? 소수자리 보인숫자)
;;;  상태 OK / NONUM(숫자 없음) / MULTI(숫자 여럿 - 7번째 = 숫자들) / BADEXPR(식 잘못) / EXZERO(식 안 0 으로 나누기) / EXUNIT(식 안 단위 다름 - 7번째 = 단위들)
;;;  정보 = nil · T('-' 를 글자로 봄) · 연관 목록 ((EX . 식) (DASH . T) (MINUS . T) (EQ = 뒤 계산) (EQFB . T))
(defun ed:CUL:info (r / x) (setq x (nth 3 r)) (cond ((null x) nil) ((listp x) x) (T (list (cons 'DASH T)))))
(defun ed:CUL:iget (r k) (cdr (assoc k (ed:CUL:info r))))
;;; (0.3.0 검증 CUL-1·2) 기록의 값 - 식이면 반올림 전 값(RAW), 아니면 값 글자
(defun ed:CUL:rawv (r) (cond ((ed:CUL:iget r 'RAW)) (T (atof (cadr r)))))
(defun ed:CUL:put (r k x / i)
  (setq i (vl-remove-if '(lambda (p) (eq (car p) k)) (ed:CUL:info r)))
  (append (list (car r) (cadr r) (caddr r) (append i (list (cons k x)))) (cdddr (cdr r)))
)
;;; 숫자 여럿 → 식 계산 기록 / MULTI · BADEXPR · EXZERO · EXUNIT
(defun ed:CUL:read-ex (v nums / b r dec s info)
  (setq b (ed:CUL:ex-build v nums))
  (cond
    ((member b '(MULTI BADEXPR)) (list b nil nil nil nil 0 (mapcar 'caddr nums)))
    ((eq (setq r (ed:CUL:ev (nth 1 b))) 'ZERO) (list 'EXZERO nil nil nil nil 0 (mapcar 'caddr nums)))
    ((not (numberp r)) (list 'BADEXPR nil nil nil nil 0 (mapcar 'caddr nums)))
    ;; 0.2.2 (관리자 14:52): 식 안에 서로 다른 단위 → 단위 다름 (7번째 = 단위들)
    ((nth 3 b) (list 'EXUNIT nil nil nil nil 0 (nth 3 b)))
    (T
      (setq dec (ed:CUL:ex-dec r (nth 6 b) (nth 1 b))
            s (ed:CUL:fmt r dec (nth 7 b))
            ;; (0.3.0 검증 CUL-1·2) RAW = 반올림 전 값 - '=' 검산과 다음 계산은 이 값으로
            info (list (cons 'EX (ed:CUL:ex-str (nth 1 b))) (cons 'RAW r)))
      (if (nth 5 b) (setq info (append info (list (cons 'DASH T)))))
      (if (nth 4 b) (setq info (append info (list (cons 'MINUS T)))))
      (list 'OK (vl-list->string (vl-remove 44 (vl-string->list s))) (nth 2 b) info (nth 7 b) dec s)))
)
;;; '=' 를 보지 않고 읽기: 숫자 하나 = 그 숫자, 여럿 = 식
(defun ed:CUL:read-x (v / nums nm s)
  (setq nums (ed:CUL:scan v))
  (cond
    ((null nums) (list 'NONUM nil nil nil nil 0 nil))
    ((cdr nums) (ed:CUL:read-ex v nums))
    (T
      (setq nm (car nums) s (caddr nm))
      (list 'OK
            (strcat (if (nth 3 nm) "-" "") (vl-list->string (vl-remove 44 (vl-string->list s))))
            (ed:CUL:unit v (car nm) (cadr nm))
            (nth 4 nm)
            (if (vl-string-search "," s) T nil)
            (ed:CUL:decs s)
            (strcat (if (nth 3 nm) "-" "") s))))
)
(defun ed:CUL:eqpos (v / k q)
  (setq k 0)
  (foreach tk v (if (and (null q) (ed:CUL:ch-p tk "=")) (setq q k)) (setq k (1+ k)))
  q
)
;;; '=' 앞에 숫자가 있는 문자: 앞 = 식(숫자 둘 이상) → 그 값 + = 뒤와 검산 / 앞 = 숫자 하나 → = 뒤 값 (없으면 앞 숫자)
;;;  앞 = 연산 기호 없는 숫자 여럿 → = 뒤 값 (EQFB 알림) / 앞 = 식 잘못·0 나누기 → 그 상태
(defun ed:CUL:read-eq (v q / rb ra one dec cm s x r rv)
  (setq rb (ed:CUL:read-x (ed:CUL:sub v 0 q))
        ra (ed:CUL:read-x (ed:CUL:sub v (1+ q) (length v)))
        one (and (eq (car ra) 'OK) (not (ed:CUL:iget ra 'EX))))
  (cond
    ((and (eq (car rb) 'OK) (ed:CUL:iget rb 'EX))
      (if one
        (progn
          ;; (0.3.0 검증 CUL-1) 반올림 전 값(RAW)으로 = 뒤 자리 수에 맞춤 (10/3 = 3.333 이 3.330 이 되지 않게)
          (setq rv (ed:CUL:rawv rb)
                dec (if (= ed:CUL:*sub1* "auto") (nth 5 ra) (ed:CUL:sub1 rv (nth 5 ra))) cm (or (nth 4 rb) (nth 4 ra))
                x (ed:CUL:fmt rv (nth 5 ra) nil)
                s (ed:CUL:fmt rv dec cm)
                r (list 'OK (vl-list->string (vl-remove 44 (vl-string->list s))) (if (/= (caddr ra) "") (caddr ra) (caddr rb))
                        (nth 3 rb) cm dec s))
          (if (not (equal (atof x) (atof (cadr ra)) 1e-9))
            (setq r (ed:CUL:put r 'EQ (list (nth 6 ra) (ed:CUL:fmt (atof x) (nth 5 ra) (nth 4 ra))))))
          r)
        rb))
    ((eq (car rb) 'OK) (if one ra rb))
    ((and (eq (car rb) 'MULTI) one) (ed:CUL:put ra 'EQFB T))
    (T rb))
)
;;; 보이는 토큰 → 기록 앞 7개
(defun ed:CUL:read-v (v / q)
  (setq q (ed:CUL:eqpos v))
  (if (and q (ed:CUL:scan (ed:CUL:sub v 0 q)))
    (ed:CUL:read-eq v q)
    (ed:CUL:read-x v))
)
;;; (0.3.0 검증 CUL-5) 쌓은 분수(\S1/2; 등 - 위첨자 2 \S2^; 는 빼고)가 있는 MTEXT 인가
(defun ed:CUL:frac-p (s mt)
  (and mt (vl-some '(lambda (tk) (and (eq (car tk) 'CODE) (> (strlen (cdr tk)) 2) (= (substr (cdr tk) 1 2) "\\S")
                                      (not (ed:CUL:sup2-p tk))))
                   (ed:CUL:tok-mtext s)))
)
;;; 쌓은 분수가 있으면 상태 FRAC (분수를 버리고 1½ 을 1 로 읽지 않게 - 계산하지 않음)
(defun ed:CUL:read (s mt)
  (if (ed:CUL:frac-p s mt)
    (list 'FRAC nil nil nil nil 0 nil)
    (ed:CUL:read-v (ed:CUL:vis s mt)))
)
;;; 1 미만 자리를 바꾼 뒤: 식 기록만 보인 글자로 다시 읽음 (값이 이미 반올림되어 있으므로)
(defun ed:CUL:reread (rs)
  (mapcar '(lambda (r) (if (and (eq (car r) 'OK) (ed:CUL:iget r 'EX))
                         (append (ed:CUL:read (nth 7 r) nil) (list (nth 7 r) (nth 8 r) (nth 9 r)))
                         r))
          rs)
)

;;; 결과 글자: 소수 dec 자리 그대로 (DIMZIN 이 끝 0·앞 0 을 지워도 다시 채움). 음수 0 (-0.0) 은 0
(defun ed:CUL:fmt (v dec comma / r p ri rf neg)
  (setq r (rtos (abs v) 2 dec)
        p (vl-string-search "." r)
        ri (if p (substr r 1 p) r)
        rf (if p (substr r (+ p 2)) ""))
  (if (= ri "") (setq ri "0"))
  (while (< (strlen rf) dec) (setq rf (strcat rf "0")))
  (setq neg (and (< v 0) (/= (atof (strcat ri "." rf)) 0.0)))
  (if comma (setq ri (ed:CUL:commas ri)))
  (strcat (if neg "-" "") ri (if (> dec 0) (strcat "." rf) ""))
)

;;; ---------- 연산 ----------
;;; rs = 기록들 (선택 순서) → (OK 결과글자 단위 값) / (문제상태 i [j]) - i·j = 문제 값 순번 (1부터)
;;;  문제상태 NONUM · MULTI · BADEXPR · EXZERO · EXUNIT · UNIT(단위 다름 - 단위 없는 값은 따라감) · UNIT2(곱·나누기 둘 다 단위) · UNITDIV(나누는 수에 단위) · ZERO · COUNT · EMPTY
(defun ed:CUL:calc (op rs / k n bad us vals dec cm r i f)
  (setq k 0 n (length rs))
  (foreach x rs
    (setq k (1+ k))
    (if (and (null bad) (not (eq (car x) 'OK))) (setq bad (list (car x) k))))
  (cond
    (bad bad)
    ((= n 0) (list 'EMPTY))
    ((and (member op '(MUL DIV)) (/= n 2)) (list 'COUNT))
    ((and (eq op 'DIF) (< n 2)) (list 'COUNT))
    (T
      (setq us (mapcar 'caddr rs)
            vals (mapcar 'ed:CUL:rawv rs)   ; (0.3.0 검증 CUL-2) 식 값은 반올림 전 값으로 (100/3 × 3 = 100)
            dec (apply 'max (mapcar '(lambda (x) (nth 5 x)) rs))
            cm (vl-some '(lambda (x) (nth 4 x)) rs))
      (if (member op '(SUM DIF AVG))
        (progn
          ;; 0.2.2 (관리자 14:52): 단위 없는 값은 단위 있는 값을 따름, 서로 다른 단위 = 단위 다름 (f = 첫 단위 값, i = 다른 단위 값)
          (setq k 0 i nil f nil)
          (foreach u us
            (setq k (1+ k))
            (cond ((= u ""))
                  ((null f) (setq f k))
                  ((and (null i) (/= u (nth (1- f) us))) (setq i k))))
          (if i
            (list 'UNIT f i)
            (progn
              (setq r (cond ((eq op 'SUM) (apply '+ vals))
                            ((eq op 'DIF) (- (car vals) (apply '+ (cdr vals))))
                            (T (/ (apply '+ vals) (float n)))))
              (if (eq op 'AVG) (setq dec (max dec 2)))
              (setq dec (ed:CUL:sub1 r dec))
              (list 'OK (ed:CUL:fmt r dec cm) (if f (nth (1- f) us) "") r))))
        (cond
          ((and (/= (car us) "") (/= (cadr us) "")) (list 'UNIT2 1 2))
          ((and (eq op 'DIV) (/= (cadr us) "")) (list 'UNITDIV 2))
          ((and (eq op 'DIV) (= (cadr vals) 0.0)) (list 'ZERO 2))
          (T
            (setq r (if (eq op 'MUL) (* (car vals) (cadr vals)) (/ (car vals) (cadr vals))))
            (if (eq op 'DIV) (setq dec (max dec 2)))
            (setq dec (ed:CUL:sub1 r dec))
            (list 'OK (ed:CUL:fmt r dec cm) (if (/= (car us) "") (car us) (cadr us)) r))))))
)

;;; ---------- 객체 읽기 ----------
;;; 기록 = (상태 값 단위 정보 쉼표? 소수자리 보인숫자 보인글자 종류 객체이름)
;;;  종류 TEXT · MTEXT · ATT(속성) · ML(다중지시선) · DIM(치수) · BLK(블록 - 속성 여럿·없음)
(defun ed:CUL:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:CUL:ml-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)
(defun ed:CUL:mt-p (typ obj)
  (or (member typ '("MTEXT" "MULTILEADER"))
      (and (= typ "ATTRIB") obj (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list obj)) :vlax-true)))
)
;;; 문자 객체 (TEXT·MTEXT·다중지시선·속성) → 기록 / nil (문자가 없는 다중지시선 등)
(defun ed:CUL:rd-text (e / typ obj s mt)
  (setq typ (cdr (assoc 0 (entget e))) obj (ed:CUL:obj e))
  (cond
    ((null obj) nil)
    ((and (= typ "MULTILEADER") (not (ed:CUL:ml-text-p obj))) nil)
    (T
      (setq s (vl-catch-all-apply 'vla-get-TextString (list obj)))
      (if (= (type s) 'STR)
        (progn
          (setq mt (ed:CUL:mt-p typ obj))
          (append (ed:CUL:read s mt)
                  (list (ed:CUL:vstr s mt)
                        (cdr (assoc typ '(("TEXT" . TEXT) ("MTEXT" . MTEXT) ("MULTILEADER" . ML) ("ATTRIB" . ATT))))
                        e))))))
)
;;; 치수 블록(코드 2) 안 MTEXT·TEXT → ((MTEXT? 내용) ...)
(defun ed:CUL:mtc (d / s)
  (setq s "")
  (foreach p d (if (= (car p) 3) (setq s (strcat s (cdr p)))))
  (strcat s (cdr (assoc 1 d)))
)
(defun ed:CUL:blktext (bn / e d tp out go)
  (setq e (if bn (tblobjname "BLOCK" bn)) go T)
  (if e (setq e (entnext e)))
  (while (and e go)
    (setq d (entget e) tp (cdr (assoc 0 d)))
    (cond ((= tp "ENDBLK") (setq go nil))
          ((= tp "MTEXT") (setq out (cons (list T (ed:CUL:mtc d)) out)))
          ((= tp "TEXT") (setq out (cons (list nil (cdr (assoc 1 d))) out))))
    (setq e (entnext e)))
  (reverse out)
)
;;; s 안의 a 를 모두 b 로
(defun ed:CUL:repl (s a b / p st)
  (setq st 0)
  (while (setq p (vl-string-search a s st))
    (setq s (strcat (substr s 1 p) b (substr s (+ p 1 (strlen a)))) st (+ p (strlen b))))
  s
)
;;; 치수 글자 고쳐 읽기: 소수점 글자 ds → '.' (D1) · 맨 앞 R + 숫자면 R 뺌 (D2)
;;;  D1 은 측정값이 글자에 들어갈 때만 (재지정 ov 가 없거나 <> 가 있을 때) - 손으로 친 재지정 '1,200' 의 쉼표는 그대로
(defun ed:CUL:dimnorm (s ds ov / n)
  (if (and (= (type ds) 'STR) (/= ds "") (/= ds ".") (or (null ov) (= ov "") (vl-string-search "<>" ov)))
    (setq s (ed:CUL:repl s ds ".")))
  (if (and (> (strlen s) 1) (= (substr s 1 1) "R")
           (setq n (ascii (substr s 2 1))) (or (<= 48 n 57) (= n 46)))
    (setq s (substr s 2)))
  s
)
;;; 치수 → 기록 (글자를 못 찾으면 상태 NOBLK)
(defun ed:CUL:rd-dim (e / d o bt s ds)
  (setq d (entget e) o (ed:CUL:obj e) bt (ed:CUL:blktext (cdr (assoc 2 d))))
  (if (null bt)
    (list 'NOBLK nil nil nil nil 0 nil "" 'DIM e)
    (progn
      (setq s "")
      (foreach x bt (setq s (strcat s (if (= s "") "" " ") (ed:CUL:vstr (cadr x) (car x)))))
      (setq ds (if o (vl-catch-all-apply 'vla-get-DecimalSeparator (list o))))
      (if (vl-catch-all-error-p ds) (setq ds nil))
      (append (ed:CUL:read (ed:CUL:dimnorm s ds (cdr (assoc 1 d))) nil) (list s 'DIM e))))
)
;;; 블록 (창 선택) → 숫자가 든 속성이 하나면 그 속성의 기록, 없으면 NONUM, 둘 이상이면 MULTI
(defun ed:CUL:rd-blk (e / o nm atts r hits)
  (setq o (ed:CUL:obj e) nm (cdr (assoc 2 (entget e)))
        atts (if o (vl-catch-all-apply 'vlax-invoke (list o 'GetAttributes))))
  (if (vl-catch-all-error-p atts) (setq atts nil))
  (foreach a atts
    ;; (0.3.0 검증 CUL-6) 숨은 속성(그룹 70 의 1)은 화면에 보이지 않으므로 읽지 않음 (숨은 실번호가 합에 들어가지 않게)
    (if (/= 1 (logand 1 (cond ((cdr (assoc 70 (entget (vlax-vla-object->ename a))))) (0))))
      (progn
        (setq r (ed:CUL:rd-text (vlax-vla-object->ename a)))
        (if (and r (not (eq (car r) 'NONUM))) (setq hits (cons r hits))))))
  (cond
    ((null hits) (list 'NONUM nil nil nil nil 0 nil (strcat "블록 " nm " 의 속성") 'BLK e))
    ((cdr hits) (list 'MULTI nil nil nil nil 0 (mapcar '(lambda (x) (nth 7 x)) (reverse hits))
                      (strcat "블록 " nm " 의 속성") 'BLK e))
    (T (car hits)))
)
;;; 객체 하나 → 기록 / 'LOCK(잠긴 레이어) / 'NO(읽을 수 없는 객체)
(defun ed:CUL:rd-ent (e / d typ own)
  (setq d (entget e) typ (cdr (assoc 0 d)))
  (if (= typ "ATTRIB") (setq own (cdr (assoc 330 d))))
  (cond
    ((or (ed:c1:locked-p e) (and own (ed:c1:locked-p own))) 'LOCK)
    ((member typ '("TEXT" "MTEXT" "ATTRIB" "MULTILEADER")) (cond ((ed:CUL:rd-text e)) ('NO)))
    ((wcmatch typ "*DIMENSION") (ed:CUL:rd-dim e))
    ((and (= typ "INSERT") (= (cdr (assoc 66 d)) 1)) (ed:CUL:rd-blk e))
    (T 'NO))
)

;;; ---------- 선택 ----------
;;; nentsel 결과 → 읽을 객체 (치수·블록·다중지시선 안을 찍으면 맨 바깥 객체, 속성은 속성)
(defun ed:CUL:pick-top (r / c)
  (setq c (if (= (length r) 4) (cadddr r)))
  (if c (last c) (car r))
)
;;; 선택 세트 → (기록들 잠김수 읽을수없음수 글자없는치수수)
(defun ed:CUL:ss-recs (ss / i r out lk sk nb)
  (setq i 0 lk 0 sk 0 nb 0)
  (repeat (sslength ss)
    (setq r (ed:CUL:rd-ent (ssname ss i)) i (1+ i))
    (cond ((eq r 'LOCK) (setq lk (1+ lk)))
          ((eq r 'NO) (setq sk (1+ sk)))
          ((eq (car r) 'NOBLK) (setq nb (1+ nb)))
          (T (setq out (cons r out)))))
  (list (reverse out) lk sk nb)
)
;;; 합·평균: 미리 선택한 것 또는 창 선택 → (기록들 잠김 읽을수없음 글자없는치수 nil) / nil
(defun ed:CUL:get-ss (pre / ss)
  (setq ss pre)
  (if (null ss)
    (progn
      (ed:c1:say "[ED_CUL] 숫자가 든 문자·치수를 선택하세요 (창 선택 가능, Enter = 선택 끝)")
      (setq ss (ssget ed:CUL:*filter*))))
  (if ss (append (ed:CUL:ss-recs ss) (list nil)))
)
(defun ed:CUL:pick-msg (op k)
  (strcat "\n[ED_CUL] "
          (cond ((eq op 'DIV) (if (= k 1) "나뉘는 수 (첫째 값)" "나누는 수 (둘째 값)"))
                ((eq op 'MUL) (strcat (itoa k) "번째 값"))
                ((eq op 'LST) (strcat "값 " (itoa k) " (Enter = 대화창으로)"))
                (T (if (= k 1) "첫 값 (빼일 수)" (strcat "빼는 값 " (itoa (1- k)) " (Enter = 계산)"))))
          " - 문자·치수 클릭: ")
)
;;; 차·곱·나누기: 하나씩 클릭 → (기록들 0 0 0 강조한객체들)
(defun ed:CUL:get-picks (op / out hl k n r top rec run)
  (setq k 1 run T n (if (eq op 'DIF) 0 2))
  (while run
    (setvar "ERRNO" 0)
    (setq r (nentsel (ed:CUL:pick-msg op k)))
    (cond
      ((null r)
        (if (= (getvar "ERRNO") 7) (ed:c1:say "  → 빈 곳입니다. 다시 클릭하세요.") (setq run nil)))
      ((member (setq top (ed:CUL:pick-top r)) hl) (ed:c1:say "  → 이미 선택한 객체입니다."))
      ((eq (setq rec (ed:CUL:rd-ent top)) 'LOCK) (ed:c1:say "  → 잠긴 레이어의 객체는 쓰지 않습니다."))
      ((eq rec 'NO) (ed:c1:say "  → 문자·치수·블록 속성이 아닙니다."))
      ((eq (car rec) 'NOBLK) (ed:c1:say "  → 이 치수의 글자를 찾지 못했습니다."))
      (T
        (vl-catch-all-apply 'redraw (list top 3))
        (setq out (cons rec out) hl (cons top hl))
        (ed:c1:say (strcat "  " (itoa k) ") " (ed:CUL:item rec)))
        (setq k (1+ k))
        (if (and (> n 0) (> k n)) (setq run nil)))))
  (list (reverse out) 0 0 0 hl)
)
;;; 대화창 [순서대로 선택 <] (0.3.8 전 이름 '하나씩 선택'): 목록에 이어 붙일 기록들 (hl0 = 이미 목록에 있는 객체, k0 = 그 개수 - 번호를 이어 셈)
(defun ed:CUL:pick-more (hl0 k0 / out hl k r top rec run)
  (setq k (1+ k0) run T hl hl0)
  (while run
    (setvar "ERRNO" 0)
    (setq r (nentsel (ed:CUL:pick-msg 'LST k)))
    (cond
      ((null r)
        (if (= (getvar "ERRNO") 7) (ed:c1:say "  → 빈 곳입니다. 다시 클릭하세요.") (setq run nil)))
      ((member (setq top (ed:CUL:pick-top r)) hl) (ed:c1:say "  → 이미 목록에 있는 객체입니다."))
      ((eq (setq rec (ed:CUL:rd-ent top)) 'LOCK) (ed:c1:say "  → 잠긴 레이어의 객체는 쓰지 않습니다."))
      ((eq rec 'NO) (ed:c1:say "  → 문자·치수·블록 속성이 아닙니다."))
      ((eq (car rec) 'NOBLK) (ed:c1:say "  → 이 치수의 글자를 찾지 못했습니다."))
      (T
        (vl-catch-all-apply 'redraw (list top 3))
        (setq out (cons rec out) hl (cons top hl))
        (ed:c1:say (strcat "  " (itoa k) ") " (ed:CUL:item rec)))
        (setq k (1+ k)))))
  (reverse out)
)
(defun ed:CUL:unhi (lst)
  (foreach e lst (vl-catch-all-apply 'redraw (list e 4)))
  nil
)

;;; ---------- 안내 문구 ----------
(defun ed:CUL:list-str (l / s)
  (setq s "")
  (foreach x l (setq s (strcat s (if (= s "") "" ", ") (if (= (type x) 'STR) x "?"))))
  s
)
(defun ed:CUL:num (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:CUL:kname (r)
  (cond ((cdr (assoc (nth 8 r) '((TEXT . "문자") (MTEXT . "문자") (ATT . "속성") (ML . "다중지시선") (DIM . "치수") (BLK . "블록")))))
        ("객체"))
)
(defun ed:CUL:ushow (u) (if (= u "") "(단위 없음)" u))
;;; 기록 한 줄: 문자 '1,200mm' → 1,200 [mm] / 문자 '6 x 3 /2' → 9 (식 6 × 3 ÷ 2)
(defun ed:CUL:item (r / x)
  (strcat (ed:CUL:kname r) " '" (nth 7 r) "' → "
          (cond ((eq (car r) 'OK)
                  (strcat (nth 6 r) (if (/= (caddr r) "") (strcat " [" (caddr r) "]") "")
                          (if (setq x (ed:CUL:iget r 'EX)) (strcat " (식 " x ")") "")
                          (if (ed:CUL:iget r 'DASH) " ('-' 는 글자로 봄)" "")))
                ((eq (car r) 'MULTI) (strcat "숫자 여럿 (" (ed:CUL:list-str (nth 6 r)) ")"))
                ((eq (car r) 'BADEXPR) "식을 읽을 수 없음")
                ((eq (car r) 'EXZERO) "식 안에서 0 으로 나눔")
                ((eq (car r) 'EXUNIT) (strcat "식 안 단위 다름 (" (ed:CUL:list-str (nth 6 r)) ")"))
                ((eq (car r) 'FRAC) "쌓은 분수가 있음")
                (T "숫자 없음")))
)
(defun ed:CUL:nlabel (rs k / r)
  (setq r (nth (1- k) rs))
  (strcat (itoa k) "번째 " (ed:CUL:kname r) " '" (nth 7 r) "'")
)
(defun ed:CUL:uval (r) (strcat (nth 6 r) (if (= (caddr r) "") " (단위 없음)" (caddr r))))
;;; 계산식 안의 값 (둘째부터 음수는 괄호)
(defun ed:CUL:term (r first)
  (if (and (not first) (= (substr (nth 6 r) 1 1) "-")) (strcat "(" (nth 6 r) ")") (nth 6 r))
)
(defun ed:CUL:joinv (rs sep / s k)
  (setq s "" k 0)
  (foreach r rs (setq s (strcat s (if (> k 0) sep "") (ed:CUL:term r (= k 0))) k (1+ k)))
  s
)
;;; 계산식: 1,200 + 1,500 + 900 = 3,600 mm  (식 문자 하나만이면 6 × 3 ÷ 2 = 9)
(defun ed:CUL:expr (op rs res / n u big)
  (setq n (length rs) u (caddr res) big (> n ed:CUL:*show-max*))
  (strcat
    (cond ((and (= n 1) (member op '(SUM AVG)) (ed:CUL:iget (car rs) 'EX)) (ed:CUL:iget (car rs) 'EX))
          ((eq op 'SUM) (if big (strcat "값 " (itoa n) "개의 합") (ed:CUL:joinv rs " + ")))
          ((eq op 'DIF) (if big (strcat (ed:CUL:term (car rs) T) " - 나머지 " (itoa (1- n)) "개") (ed:CUL:joinv rs " - ")))
          ((eq op 'AVG) (if big (strcat "값 " (itoa n) "개의 평균") (strcat "(" (ed:CUL:joinv rs " + ") ") ÷ " (itoa n))))
          ((eq op 'MUL) (ed:CUL:joinv rs " × "))
          (T (ed:CUL:joinv rs " ÷ ")))
    " = " (cadr res) (if (/= u "") (strcat " " u) ""))
)
;;; 계산하지 않은 까닭
(defun ed:CUL:errmsg (op rs res / st a b)
  (setq st (car res))
  (if (cadr res) (setq a (nth (1- (cadr res)) rs)))
  (if (and (caddr res) (numberp (caddr res))) (setq b (nth (1- (caddr res)) rs)))
  (strcat "[ED_CUL] "
    (cond
      ((eq st 'NONUM) (strcat "숫자가 없습니다: " (ed:CUL:nlabel rs (cadr res))))
      ((eq st 'MULTI) (strcat "숫자가 둘 이상입니다: " (ed:CUL:nlabel rs (cadr res))
                              " (" (ed:CUL:list-str (nth 6 a)) ") - 연산 기호로 이어지지 않아 어느 숫자인지 정할 수 없습니다"))
      ((eq st 'BADEXPR) (strcat "식을 읽을 수 없습니다: " (ed:CUL:nlabel rs (cadr res))
                                " - 연산 기호가 겹치거나 괄호 짝이 맞지 않습니다"))
      ((eq st 'EXZERO) (strcat "식 안에서 0 으로 나눕니다: " (ed:CUL:nlabel rs (cadr res))))
      ((eq st 'EXUNIT) (strcat "식 안의 단위가 서로 다릅니다: " (ed:CUL:nlabel rs (cadr res)) " (" (ed:CUL:list-str (nth 6 a)) ")"))
      ((eq st 'FRAC) (strcat "쌓은 분수(1½ 같은)가 있어 값을 정할 수 없습니다: " (ed:CUL:nlabel rs (cadr res))))
      ((eq st 'UNIT) (strcat "단위가 다릅니다: " (ed:CUL:uval a) " (" (ed:CUL:nlabel rs (cadr res)) ") / "
                             (ed:CUL:uval b) " (" (ed:CUL:nlabel rs (caddr res)) ")"))
      ((eq st 'UNIT2) (strcat "두 값 모두 단위가 있습니다: " (nth 6 (car rs)) (caddr (car rs))
                              (if (eq op 'MUL) " × " " ÷ ") (nth 6 (cadr rs)) (caddr (cadr rs))
                              " - 결과 단위를 정할 수 없습니다 (곱·나누기는 한쪽만 단위)"))
      ((eq st 'UNITDIV) (strcat "나누는 수(둘째 값)에 단위가 있습니다: " (nth 6 (car rs)) (caddr (car rs)) " ÷ "
                                (nth 6 (cadr rs)) (caddr (cadr rs)) " - 결과 단위가 맞지 않습니다 (나뉘는 수에만 단위)"))
      ((eq st 'ZERO) "0 으로 나눌 수 없습니다 (나누는 수가 0)")
      ((eq st 'COUNT) (if (eq op 'DIF) "차는 값이 두 개 이상 필요합니다" "곱·나누기는 값이 꼭 두 개여야 합니다"))
      (T "계산할 값이 없습니다"))
    " - 계산하지 않았습니다.")
)
;;; 읽은 값 알림: '-' 를 글자로 봄 (결정 2.2 의 7) · 숫자 사이 '-' = 빼기 · = 검산 · = 뒤 값 (0.2.0 - 단위 여럿은 0.2.2 부터 멈춤)
(defun ed:CUL:notes (rs / x)
  (foreach r rs
    (if (eq (car r) 'OK)
      (progn
        (if (ed:CUL:iget r 'DASH)
          (ed:c1:say (strcat "  ※ '" (nth 7 r) "' → " (nth 6 r) " ('-' 앞에 글자가 있어 부호로 보지 않았습니다)")))
        (if (ed:CUL:iget r 'MINUS)
          (ed:c1:say (strcat "  ※ '" (nth 7 r) "' 을(를) " (ed:CUL:iget r 'EX) " 로 계산했습니다 (숫자 사이 '-' = 빼기)")))
        (if (setq x (ed:CUL:iget r 'EQ))
          (ed:c1:say (strcat "  ※ '" (nth 7 r) "' 은 = 뒤 " (car x) " 과 계산 " (cadr x) " 이 다릅니다 (계산 값을 씀)")))
        (if (ed:CUL:iget r 'EQFB)
          (ed:c1:say (strcat "  ※ '" (nth 7 r) "' 은 = 앞을 식으로 읽지 못해 = 뒤 값 " (nth 6 r) " 을 씁니다")))
        ;; (0.3.0 검증 CUL-8) 값이 여럿일 때 식으로 읽은 문자 (2026/11/06 · S=1/100 · H-400x200 이 조용히 계산돼 들어가지 않게 알림)
        (if (and (cdr rs) (setq x (ed:CUL:iget r 'EX)) (not (ed:CUL:iget r 'MINUS)))
          (ed:c1:say (strcat "  ※ '" (nth 7 r) "' 을(를) 식 " x " = " (nth 6 r) " 으로 계산해 넣었습니다 (식이 아니면 빼고 다시 계산하세요)"))))))
)
;;; 뺀 것 알림
(defun ed:CUL:skipped (got / s)
  (setq s "")
  (if (> (nth 1 got) 0) (setq s (strcat s ", 잠긴 레이어 " (itoa (nth 1 got)) "개")))
  (if (> (nth 2 got) 0) (setq s (strcat s ", 문자가 없는 다중지시선 " (itoa (nth 2 got)) "개")))
  (if (> (nth 3 got) 0) (setq s (strcat s ", 글자를 찾지 못한 치수 " (itoa (nth 3 got)) "개")))
  (if (/= s "") (ed:c1:say (strcat "  → 뺀 것: " (substr s 3))))
)

;;; ---------- 결과 쓰기 ----------
;;; 새 문자 높이·글꼴 스타일 → (높이 스타일): 첫 번째 문자(문자·속성·다중지시선)의 것, 치수만이면 치수 글자 높이 × 축척
;;;  값 목록이 없으면 (대화창 산출식만) 현재 TEXTSIZE·TEXTSTYLE
(defun ed:CUL:style (rs / x e d o h st sc)
  (setq x (vl-some '(lambda (r) (if (member (nth 8 r) '(TEXT MTEXT ATT ML)) r)) rs))
  (if (null x) (setq x (car rs)))
  (setq e (if x (nth 9 x)) d (if e (entget e)) o (if e (ed:CUL:obj e)))
  (cond
    ((null d))
    ((member (nth 8 x) '(TEXT MTEXT ATT)) (setq h (cdr (assoc 40 d)) st (cdr (assoc 7 d))))
    ((and o (eq (nth 8 x) 'ML))
      (setq h (vl-catch-all-apply 'vla-get-TextHeight (list o))
            sc (vl-catch-all-apply 'vla-get-ScaleFactor (list o))
            st (vl-catch-all-apply 'vla-get-TextStyleName (list o))))
    (o
      (setq h (vl-catch-all-apply 'vla-get-TextHeight (list o))
            sc (vl-catch-all-apply 'vla-get-ScaleFactor (list o))
            st (vl-catch-all-apply 'vla-get-TextStyle (list o)))))
  (if (not (and (numberp sc) (> sc 0.0))) (setq sc 1.0))
  (setq h (if (and (numberp h) (> h 0.0)) (* h sc) (getvar "TEXTSIZE")))
  (if (not (and (= (type st) 'STR) (tblsearch "STYLE" st))) (setq st (getvar "TEXTSTYLE")))
  (list h st)
)
;;; TXT 레이어 (없으면 7번색으로 만듦) → 레이어 표 항목 / nil
(defun ed:CUL:layer (nm / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (tblsearch "LAYER" nm)
)
;;; 새 문자(T): 위치 p (nil 이면 물음) 에 TXT 레이어로 결과 글자 s → 만든 객체 / nil
;;;  s 의 도·±·지름 글자는 %% 코드로 씀 (J5)
(defun ed:CUL:write-new (s rs p / ly sty ang e)
  (setq ly (ed:CUL:layer ed:CUL:*layer*))
  (cond
    ((null ly) (ed:c1:say (strcat "  → " ed:CUL:*layer* " 레이어를 만들지 못했습니다.")) nil)
    ((= 4 (logand 4 (cdr (assoc 70 ly))))
      (ed:c1:say (strcat "  → " ed:CUL:*layer* " 레이어가 잠겨 있어 새 문자를 쓸 수 없습니다.")) nil)
    ((null (cond (p) ((setq p (getpoint (strcat "\n[ED_CUL] 새 문자 '" s "' 위치: ")))))) nil)
    (T
      (setq sty (ed:CUL:style rs)
            ang (angle (trans '(0.0 0.0 0.0) 1 0) (trans '(1.0 0.0 0.0) 1 0))
            e (entmakex (list '(0 . "TEXT") (cons 8 ed:CUL:*layer*) (cons 7 (cadr sty)) (cons 10 (trans p 1 0))
                              (cons 40 (car sty)) (cons 1 (ed:CUL:outs s)) (cons 50 ang))))
      (if e
        (progn
          (ed:c1:say (strcat "  → 새 문자 '" s "' (" ed:CUL:*layer* " 레이어, 높이 " (ed:CUL:num (car sty)) ")"))
          (if (or (minusp (cdr (assoc 62 ly))) (= 1 (logand 1 (cdr (assoc 70 ly)))))
            (ed:c1:say (strcat "    ※ " ed:CUL:*layer* " 레이어가 꺼짐·동결 상태라 화면에 나타나지 않습니다."))))
        (ed:c1:say "  → 새 문자를 만들지 못했습니다."))
      e))
)
;;; 고칠 문자 내용 s 의 숫자 하나를 결과 글자 res 로 → (OK 새내용 고칠문자단위 단위처리) / (NONUM) / (MULTI 숫자들)
;;;  단위처리 = SAME(그대로) · KEEP(결과에 단위 없음 - 그대로) · ADD(붙임) · WHOLE(숫자 없음 - 전체를 결과로, 3번째 = 남긴 끝 단위)
;;;  (UDIFF 문자단위) = 둘 다 단위가 있고 다름 → 고치지 않음 (0.2.2 - 0.1.1 의 CHANGE 없앰)
;;;  숫자 앞뒤 글자·서식 코드는 그대로 둠. 고칠 문자의 '단위 자리' = 숫자 뒤 공백을 건너 다음 공백 전까지
;;;   (끝의 , . 와 짝 있는 ) ] 는 뺌 - J1) - '합계 0원 (VAT 별도)' 의 단위 자리는 '원'
;;;  '=' 가 있고 = 앞에 숫자가 있으면 = 뒤만 봄 (0.2.0): = 뒤 숫자 하나 → 그 숫자, 없음 → = 뒤에 붙임, 여럿 → MULTI
;;;   = 앞뒤 모두 숫자가 없으면 (면적 =) 도 = 뒤에 붙임 (0.2.1)
;;;  숫자가 없는 문자 (0.2.1) → 보이는 글자 전체를 결과로, 서식 코드는 남김 → (OK 새내용 "" WHOLE)
;;;  쓰는 단위의 도·±·지름 글자는 %% 코드로 (J5)
;;; 끝 단위 기호 (0.2.2 - 숫자 없는 문자의 단위): 한글·영문·숫자·공백이 아니고, ASCII 기호는 % 만, 빼기·곱·나누기·문장 부호 뺌
(defun ed:CUL:sym-p (tk / n)
  (setq n (ed:CUL:code tk))
  (and n (not (ed:CUL:alpha-p tk)) (or (= n 37) (>= n 128))
       (not (member n '(183 215 247 8211 8212 8216 8217 8220 8221 8230 8722 12289 12290 12291 65288 65289)))
       (not (<= 12296 n 12305)))
)
;;; 보이는 토큰 v 의 [i, j) 끝 단위 기호 자리 → 시작 번호 (없으면 j). 위첨자 ²·³ 앞의 영문은 함께 (m²)
(defun ed:CUL:tail (v i j / k n)
  (while (and (> j i) (eq (car (nth (1- j) v)) 'SP)) (setq j (1- j)))
  (setq k j)
  (while (and (> k i) (ed:CUL:sym-p (nth (1- k) v))) (setq k (1- k)))
  (if (and (< k j) (member (ed:CUL:code (nth k v)) '(178 179)))
    (while (and (> k i) (setq n (ed:CUL:code (nth (1- k) v))) (or (<= 65 n 90) (<= 97 n 122))) (setq k (1- k))))
  (list k j)
)
(defun ed:CUL:replace (s mt res unit / raw v2 v nums nm st j a b n us ue pre op ob oc go c u0 ra rb k out q off wu tl)
  (setq raw (ed:CUL:toks s mt) v2 (ed:CUL:vis2 raw) v (mapcar 'car v2) n (length v)
        q (ed:CUL:eqpos v) wu (ed:CUL:outs unit))
  (if (and q (or (ed:CUL:scan (ed:CUL:sub v 0 q)) (null (ed:CUL:scan (ed:CUL:sub v (1+ q) n)))))
    (setq off (1+ q)
          nums (mapcar '(lambda (x) (append (list (+ off (car x)) (+ off (cadr x))) (cddr x)))
                       (ed:CUL:scan (ed:CUL:sub v off n))))
    (setq q nil nums (ed:CUL:scan v)))
  (cond
    ;; (0.3.0 검증 CUL-5) 쌓은 분수가 있으면 고치지 않음 (5\S1/2; 처럼 분수가 남지 않게)
    ((ed:CUL:frac-p s mt) (list 'REFUSE "쌓은 분수(1½ 같은)가 있음"))
    ;; = 뒤에 숫자 없음 → = 뒤에 붙임 (바로 뒤가 공백이면 그 뒤에, 아니면 공백 하나 넣고)
    ;;  0.2.2: = 뒤가 단위 기호뿐이면 (면적 = ㎡) 그것을 단위로 - 결과 단위 없음·같음 = 그대로, 다름 = 고치지 않음
    ((and q (null nums))
      (setq tl (ed:CUL:tail v (1+ q) n)
            u0 (if (and (< (car tl) (cadr tl)) (null (vl-remove-if '(lambda (x) (eq (car x) 'SP)) (ed:CUL:sub v (1+ q) (car tl)))))
                 (ed:CUL:join (ed:CUL:sub v (car tl) (cadr tl))) ""))
      (if (and (/= u0 "") (/= unit "") (/= u0 unit))
        (list 'UDIFF u0)
        (progn
          (if (and (< (1+ q) n) (eq (car (nth (1+ q) v)) 'SP))
            (setq a (1+ (cdr (nth (1+ q) v2))) c "")
            (setq a (1+ (cdr (nth q v2))) c " "))
          (list 'OK (strcat (ed:CUL:join (ed:CUL:sub raw 0 a)) c res (if (= u0 "") wu "") (ed:CUL:join (ed:CUL:sub raw a (length raw))))
                u0 (cond ((= unit "") 'KEEP) ((= u0 "") 'ADD) (T 'SAME))))))
    ;; 숫자 없음 → 보이는 글자 전체를 결과로 (서식 코드는 그대로, 위첨자 2 는 보이는 글자로 봄)
    ;;  0.2.2 (관리자 14:52): 끝의 단위 기호(㎡ % ° 등)는 단위로 남김 - 결과 단위 없음·같음 = 남김, 다름 = 고치지 않음
    ((null nums)
      (setq tl (ed:CUL:tail v 0 n)
            u0 (ed:CUL:join (ed:CUL:sub v (car tl) (cadr tl)))
            ra (if (/= u0 "") (cdr (nth (car tl) v2))))
      (cond
        ;; (0.3.0 검증 CUL-3) 통째로 바꾸면 안 되는 문자: 여러 줄 주기 · 이름에 붙은 숫자(CH2400 · 지하1층 · B1 창고)
        ((vl-some '(lambda (tk) (eq (car tk) 'BR)) raw) (list 'REFUSE "여러 줄 문자 - 문자 전체가 결과 하나로 바뀜"))
        ((vl-some '(lambda (c) (<= 48 c 57)) (vl-string->list (ed:CUL:join v)))
          (list 'REFUSE "숫자가 이름(CH2400·B1·지하1층 같은)에 붙어 있음 - 문자 전체가 결과 하나로 바뀜"))
        ((and (/= u0 "") (/= unit "") (/= u0 unit)) (list 'UDIFF u0))
        (T
          (setq out "" c T k 0)
          (foreach tk raw
            (cond ((and ra (>= k ra)) (if c (setq out (strcat out res) c nil)) (setq out (strcat out (cdr tk))))
                  ((and (eq (car tk) 'CODE) (not (ed:CUL:sup2-p tk))) (setq out (strcat out (cdr tk))))
                  (c (setq out (strcat out res (if ra "" wu)) c nil)))
            (setq k (1+ k)))
          (if c (setq out (strcat out res (if ra "" wu))))
          (list 'OK out u0 'WHOLE))))
    ((cdr nums) (list 'MULTI (mapcar 'caddr nums)))
    (T
      (setq nm (car nums) st (car nm) j (cadr nm)
            a (cdr (nth st v2))
            b (1+ (cdr (nth (1- j) v2))))
      ;; 단위 자리 [us, ue) - 보이는 토큰 번호
      (setq us j)
      (while (and (< us n) (eq (car (nth us v)) 'SP)) (setq us (1+ us)))
      (setq ue us)
      (while (and (< ue n) (not (eq (car (nth ue v)) 'SP))) (setq ue (1+ ue)))
      (setq pre (ed:CUL:join (ed:CUL:sub v 0 st))
            op (- (ed:CUL:cnt pre "(") (ed:CUL:cnt pre ")"))
            ob (- (ed:CUL:cnt pre "[") (ed:CUL:cnt pre "]"))
            oc (- (ed:CUL:cnt pre "{") (ed:CUL:cnt pre "}"))
            go T)
      (while (and go (> ue us))
        (setq c (cdr (nth (1- ue) v)))
        (cond ((member c '("," ".")) (setq ue (1- ue)))
              ((and (= c ")") (> op 0)) (setq ue (1- ue) op (1- op)))
              ((and (= c "]") (> ob 0)) (setq ue (1- ue) ob (1- ob)))
              ((and (= c "}") (> oc 0)) (setq ue (1- ue) oc (1- oc)))
              (T (setq go nil))))
      (setq u0 (ed:CUL:join (ed:CUL:sub v us ue)))
      (cond
        ;; 0.3.14 여러 문자에 같은 식: 단위를 정한 글자로 바꿈 ("" = 단위 빼기)
        ((and ed:CUL:*fu* (/= u0 ed:CUL:*fu*))
          (list 'OK (strcat (ed:CUL:join (ed:CUL:sub raw 0 a)) res
                            (if (and (> ue us) (/= ed:CUL:*fu* "")) (ed:CUL:join (ed:CUL:sub raw b (cdr (nth us v2)))) "")
                            (ed:CUL:outs ed:CUL:*fu*)
                            (ed:CUL:join (ed:CUL:sub raw (if (> ue us) (1+ (cdr (nth (1- ue) v2))) b) (length raw))))
                u0 'SET))
        ;; 단위를 건드리지 않음: 결과 단위 없음 · 같은 단위
        ((or (= unit "") (= u0 unit))
          (list 'OK (strcat (ed:CUL:join (ed:CUL:sub raw 0 a)) res (ed:CUL:join (ed:CUL:sub raw b (length raw))))
                u0 (if (= unit "") 'KEEP 'SAME)))
        ;; 고칠 문자에 단위 없음 → 숫자 바로 뒤에 결과 단위
        ((= u0 "")
          (list 'OK (strcat (ed:CUL:join (ed:CUL:sub raw 0 a)) res wu (ed:CUL:join (ed:CUL:sub raw b (length raw))))
                u0 'ADD))
        ;; 0.2.2 (관리자 14:52): 둘 다 단위가 있고 다름 → 고치지 않음 (0.1.1 은 결과 단위로 바꿨음)
        (T (list 'UDIFF u0)))))
)
;;; (0.3.0 검증 CUL-7) 필드가 든 문자인가 (확장 사전에 ACAD_FIELD)
(defun ed:CUL:field-p (e / x)
  (setq x (cdr (assoc 360 (entget e))))
  (if (and x (dictsearch x "ACAD_FIELD")) T)
)
;;; 기존 문자 고치기(E): 고칠 문자를 클릭 → 숫자 하나를 바꿈 (단위는 replace 규칙). 바꿨으면 ("'전' → '뒤'" 고친객체), 아니면 nil
(defun ed:CUL:write-edit (res unit / run done r top typ d own o s mt rp)
  (setq run T)
  (while run
    (setvar "ERRNO" 0)
    (setq r (nentsel (strcat "\n[ED_CUL] 숫자를 " res unit " (으)로 바꿀 문자 선택 (Enter = 그만): ")))
    (cond
      ((null r)
        (if (= (getvar "ERRNO") 7) (ed:c1:say "  → 빈 곳입니다. 다시 클릭하세요.") (setq run nil)))
      (T
        (setq top (ed:CUL:pick-top r) d (entget top) typ (cdr (assoc 0 d))
              own (if (= typ "ATTRIB") (cdr (assoc 330 d))) o (ed:CUL:obj top))
        (cond
          ((wcmatch typ "*DIMENSION") (ed:c1:say "  → 치수 글자는 고치지 않습니다 (문자·속성·다중지시선만)."))
          ((= typ "INSERT") (ed:c1:say "  → 블록 안 글자는 고칠 수 없습니다 (속성은 속성 글자를 직접 클릭)."))
          ((not (member typ '("TEXT" "MTEXT" "ATTRIB" "MULTILEADER"))) (ed:c1:say "  → 문자·속성·다중지시선이 아닙니다."))
          ((or (ed:c1:locked-p top) (and own (ed:c1:locked-p own))) (ed:c1:say "  → 잠긴 레이어의 문자는 고칠 수 없습니다."))
          ((or (null o) (and (= typ "MULTILEADER") (not (ed:CUL:ml-text-p o)))) (ed:c1:say "  → 문자가 없는 다중지시선입니다."))
          ;; (0.3.0 검증 CUL-7) 필드(면적 필드 등)가 든 문자를 고치면 필드 연결이 끊기므로 고치지 않음
          ((ed:CUL:field-p top) (ed:c1:say "  → 필드가 든 문자는 고치지 않습니다 (고치면 필드 연결이 끊김)."))
          (T
            (setq s (vl-catch-all-apply 'vla-get-TextString (list o)) mt (ed:CUL:mt-p typ o)
                  rp (if (= (type s) 'STR) (ed:CUL:replace s mt res unit) (list 'FAIL)))
            (cond
              ((eq (car rp) 'OK)
                (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list o (cadr rp))))
                  (ed:c1:say "  → 고치지 못했습니다.")
                  (progn
                    (if own (vl-catch-all-apply 'vla-Update (list (ed:CUL:obj own))))
                    (setq done (list (strcat "'" (ed:CUL:vstr s mt) "' → '" (ed:CUL:vstr (cadr rp) mt) "'") top))
                    (ed:c1:say (strcat "  → " (car done)
                                       (cond ((eq (nth 3 rp) 'WHOLE) (strcat " (숫자가 없어 문자 전체를 바꿈" (if (/= (caddr rp) "") (strcat ", 단위 " (caddr rp) " 남김") "") ")"))
                                             ((eq (nth 3 rp) 'ADD) (strcat " (단위 " unit " 붙임)"))
                                             ("")))))))
              ((eq (car rp) 'REFUSE)
                (ed:c1:say (strcat "  → '" (ed:CUL:vstr s mt) "' 은 " (cadr rp) " - 고치지 않았습니다.")))
              ((eq (car rp) 'UDIFF)
                (ed:c1:say (strcat "  → '" (ed:CUL:vstr s mt) "' 의 단위 " (cadr rp) " 와 결과 단위 " unit " 가 다릅니다 - 고치지 않았습니다.")))
              ((eq (car rp) 'NONUM)
                (ed:c1:say (strcat "  → '" (ed:CUL:vstr s mt) "' 에 숫자가 없습니다 - 고치지 않았습니다.")))
              ((eq (car rp) 'MULTI)
                (ed:c1:say (strcat "  → '" (ed:CUL:vstr s mt) "' 에 숫자가 둘 이상입니다 (" (ed:CUL:list-str (cadr rp))
                                   ") - 고치지 않았습니다.")))
              (T (ed:c1:say "  → 문자 내용을 읽지 못했습니다.")))
            (setq run nil))))))
  done
)

;;; ---------- 여러 문자에 같은 식 (0.3.14) ----------
;;; 입력한 식 → '값' 이 든 식 / nil (값 자리가 없음). 연산 기호로 시작하면 앞에 '값' 을 붙임 (/3.3 → 값/3.3)
(defun ed:CUL:fx-norm (f)
  (setq f (ed:CUL:repl (ed:CUL:repl (vl-string-trim " " f) "V" "값") "v" "값"))
  (if (and (/= f "") (member (substr f 1 1) '("+" "-" "*" "/" "x" "X" "×" "÷"))) (setq f (strcat "값" f)))
  (if (vl-string-search "값" f) f)
)
;;; 식 f 의 '값' 자리에 숫자 val 을 넣어 계산 → 기록 (상태 OK 면 rawv 로 값)
(defun ed:CUL:fx-calc (f val) (ed:CUL:read-x (ed:CUL:vis (ed:CUL:repl f "값" (strcat "(" val ")")) nil)))
;;; 식이 잘못된 이유 / nil
(defun ed:CUL:fx-err (r)
  (cond ((eq (car r) 'EXZERO) "0 으로 나눕니다")
        ((not (eq (car r) 'OK)) "식을 읽을 수 없습니다 (예: /3.3, *1.1, (값+100)*2)")
        ((/= (caddr r) "") (strcat "식에 '" (caddr r) "' 글자가 있습니다 — 단위는 뒤에서 따로 정합니다")))
)
;;; 고칠 수 있는 기록인가: 문자 종류 · 숫자 하나 · 필드 아님
(defun ed:CUL:fx-ok-p (r)
  (and (eq (car r) 'OK) (member (nth 8 r) '(TEXT MTEXT ATT ML)) (null (ed:CUL:iget r 'EX)) (not (ed:CUL:field-p (nth 9 r))))
)
;;; 기록 하나 → (객체 새글자 전 뒤) / nil. dec = 소수 자리 (nil 자동), fu = 바꿀 단위 (nil 그대로)
(defun ed:CUL:fx-one (r f dec fu / e o s mt x rp)
  (setq e (nth 9 r) o (ed:CUL:obj e) s (vl-catch-all-apply 'vla-get-TextString (list o))
        mt (ed:CUL:mt-p (cdr (assoc 0 (entget e))) o) x (ed:CUL:fx-calc f (cadr r)))
  (if (and (= (type s) 'STR) (null (ed:CUL:fx-err x)))
    (progn
      (setq ed:CUL:*fu* fu
            rp (ed:CUL:replace s mt (ed:CUL:fmt (ed:CUL:rawv x) (if dec dec (nth 5 x)) (nth 4 r)) "")
            ed:CUL:*fu* nil)
      (if (eq (car rp) 'OK) (list e (cadr rp) (ed:CUL:vstr s mt) (ed:CUL:vstr (cadr rp) mt)))))
)
;;; 바꾸기 → T / nil
(defun ed:CUL:fx-put (it / own)
  (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (ed:CUL:obj (car it)) (cadr it))))
    nil
    (progn
      (if (= (cdr (assoc 0 (entget (car it)))) "ATTRIB")
        (if (setq own (cdr (assoc 330 (entget (car it))))) (vl-catch-all-apply 'vla-Update (list (ed:CUL:obj own)))))
      T))
)
;;; 식 묻기 → 식 / nil(그만)
(defun ed:CUL:fx-ask (val / s f go why)
  (setq go T)
  (while go
    (setq s (getstring T "\n[ED_CUL] 식 입력 — '값' 또는 V 자리에 문자마다 자기 숫자 (예: /3.3, *1.1, (값+100)*2) <그만>: ") f nil)
    (cond
      ((= (vl-string-trim " " s) "") (setq go nil))
      ((null (setq f (ed:CUL:fx-norm s))) (ed:c1:say "  → 식에 '값' 자리가 없습니다 (예: /3.3 또는 값/3.3)."))
      ((setq why (ed:CUL:fx-err (ed:CUL:fx-calc f val))) (ed:c1:say (strcat "  → " why ".")))
      (T (setq go nil))))
  f
)
;;; 실행 → 바꾼 수
(defun ed:CUL:fx-run (pre / got rs ng f dec u its bad k n kw)
  (setq got (ed:CUL:get-ss pre) n 0)
  (if got (ed:CUL:skipped got))
  (setq rs (vl-remove-if-not 'ed:CUL:fx-ok-p (car got)) ng (- (length (car got)) (length rs)))
  (if (> ng 0) (ed:c1:say (strcat "  → 숫자가 하나가 아니거나 고칠 수 없는 것(치수·필드) " (itoa ng) "개는 그대로 둡니다.")))
  (cond
    ((null rs) (if got (ed:c1:say "[ED_CUL] 바꿀 문자가 없습니다.")))
    ((null (setq f (ed:CUL:fx-ask (cadr (car rs))))) (ed:c1:say "[ED_CUL] 바꾸지 않았습니다."))
    (T
      (initget 4)
      (setq dec (getint "\n소수 자리 (0~6) <자동>: "))
      (if (and dec (> dec 6)) (setq dec 6))
      (setq u (vl-string-trim " " (getstring "\n단위 — 새 단위 입력, - = 단위 빼기 <그대로>: "))
            u (cond ((= u "") nil) ((= u "-") "") (T u)) bad 0)
      (foreach r rs (if (setq k (ed:CUL:fx-one r f dec u)) (setq its (cons k its)) (setq bad (1+ bad))))
      (setq its (reverse its) k 0)
      (if (> bad 0) (ed:c1:say (strcat "  → 계산할 수 없는 문자 " (itoa bad) "개는 그대로 둡니다.")))
      (foreach it its
        (if (< k ed:CUL:*prev-max*) (ed:c1:say (strcat "  " (nth 2 it) "  →  " (nth 3 it))))
        (setq k (1+ k)))
      (if (> k ed:CUL:*prev-max*) (ed:c1:say (strcat "  … 외 " (itoa (- k ed:CUL:*prev-max*)) "개")))
      (if its
        (progn
          (initget "Y N")
          (setq kw (getkword (strcat "\n문자 " (itoa k) "개를 바꿀까요? [바꾸기(Y)/취소(N)] <바꾸기>: ")))
          (if (= kw "N")
            (ed:c1:say "[ED_CUL] 바꾸지 않았습니다.")
            (progn
              (foreach it its (if (ed:CUL:fx-put it) (setq n (1+ n)) (setq bad (1+ bad))))
              (ed:c1:say (strcat "[ED_CUL 같은 식] " f " — 바꿈 " (itoa n) "개" (if (> bad 0) (strcat ", 못 바꿈 " (itoa bad) "개") "")))))))))
  n
)
;;; ---------- 대화창 (0.2.0 - 관리자 Q4) ----------
;;; 창 안에서는 값만 읽고 도면은 고치지 않음 (지침 대화창 철칙). 도면 찍기·쓰기 버튼은 창을 닫고(done_dialog) 한 뒤 다시 엶
(setq ed:CUL:*dcl*
  '("ed_cul : dialog {"
    "  label = \"ED_CUL 계산기\";"
    "  : boxed_radio_row {"
    "    key = \"op\"; label = \"연산\";"
    "    : radio_button { key = \"oS\"; label = \"합\"; }"
    "    : radio_button { key = \"oM\"; label = \"차\"; }"
    "    : radio_button { key = \"oA\"; label = \"평균\"; }"
    "    : radio_button { key = \"oP\"; label = \"곱\"; }"
    "    : radio_button { key = \"oD\"; label = \"나누기\"; }"
    "  }"
    "  : boxed_column {"
    "    label = \"값 목록 (번호 · 종류 · 보인 글자 · 값 · 단위) - 차·곱·나누기는 위에서부터 순서\";"
    "    : list_box { key = \"lst\"; height = 8; width = 76; tabs = \"4 14 44 58\"; }"
    "    : text { key = \"why\"; width = 76; }"
    "    : row {"
    "      : button { key = \"selw\"; label = \"문자 선택 <\"; }"
    "      : button { key = \"pick1\"; label = \"순서대로 선택 <\"; }"
    "      : button { key = \"up\"; label = \"위로\"; }"
    "      : button { key = \"dn\"; label = \"아래로\"; }"
    "      : button { key = \"del\"; label = \"빼기\"; }"
    "      : button { key = \"clr\"; label = \"모두 빼기\"; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"산출식 - 고치면 이 식으로 다시 계산 (Enter 또는 다른 칸으로 옮길 때)\";"
    "    : edit_box { key = \"frm\"; edit_width = 70; edit_limit = 250; }"
    "    : text { key = \"res\"; width = 76; }"
    "  }"
    "  : row {"
    "    : popup_list { key = \"dec\"; label = \"소수 자리\"; edit_width = 8; }"
    "    : popup_list { key = \"cm\"; label = \"천 단위 쉼표\"; edit_width = 8; }"
    "    : popup_list { key = \"s1\"; label = \"1 미만 자리\"; edit_width = 6; }"
    "    : edit_box { key = \"unit\"; label = \"단위\"; edit_width = 10; }"
    "  }"
    "  : text { key = \"msg\"; width = 76; }"
    "  : row {"
    "    : button { key = \"wnew\"; label = \"새 문자 쓰기 <\"; }"
    "    : button { key = \"wedit\"; label = \"기존 문자 고치기 <\"; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; }"
    "  }"
    "}"))
(setq ed:CUL:*decs* '("auto" "0" "1" "2" "3" "4"))
(setq ed:CUL:*cms* '("auto" "1" "0"))
(setq ed:CUL:*opkeys* '((SUM . "oS") (DIF . "oM") (AVG . "oA") (MUL . "oP") (DIV . "oD")))
;;; 상태 S = (("op" . SUM) ("recs" . 기록들) ("frm" . 직접 고친 산출식/nil) ("dec" . "auto"/"0"~"4")
;;;           ("cm" . "auto"/"1"/"0") ("uov" . 직접 쓴 단위/nil) ("ush" . 보인 단위) ("sel" . 번호) ("msg" . 글자))
(defun ed:CUL:g (S k) (cdr (assoc k S)))
(defun ed:CUL:s (S k x) (ed:c1:cfg-set S k x))
(defun ed:CUL:dl-new (recs cfg)
  (list (cons "op" 'SUM) (cons "recs" recs) (cons "frm" nil) (cons "dec" (ed:c1:cfg-get cfg "dec"))
        (cons "cm" (ed:c1:cfg-get cfg "cm")) (cons "sub1" ed:CUL:*sub1*) (cons "uov" nil) (cons "ush" "") (cons "sel" 0) (cons "msg" ""))
)
;;; 값 목록 → 산출식 글자 (식 계산기가 다시 읽을 수 있게). 문제 값이 있으면 ""
(defun ed:CUL:dl-formula (op rs)
  (cond
    ((null rs) "")
    ((vl-some '(lambda (r) (not (eq (car r) 'OK))) rs) "")
    ((eq op 'SUM) (ed:CUL:joinv rs " + "))
    ((eq op 'DIF) (ed:CUL:joinv rs " - "))
    ((eq op 'AVG) (strcat "(" (ed:CUL:joinv rs " + ") ") " (chr 247) " " (itoa (length rs))))
    ((eq op 'MUL) (ed:CUL:joinv rs (strcat " " (chr 215) " ")))
    (T (ed:CUL:joinv rs (strcat " " (chr 247) " "))))
)
;;; 산출식을 직접 고쳤는지
(defun ed:CUL:dl-own (S / fu)
  (setq fu (ed:CUL:g S "frm"))
  (and fu (/= (vl-string-trim " " fu) "") (/= fu (ed:CUL:dl-formula (ed:CUL:g S "op") (ed:CUL:g S "recs"))))
)
;;; 대화창 결과 → (OK 결과글자 단위 값 직접고친식?) / (ERR 까닭)
;;;  직접 고친 산출식이 있으면 그 식 (단위 = 식의 단위, 없으면 목록 계산의 단위), 없으면 목록 계산
;;;  소수 자리·쉼표 설정 (auto = 계산 규칙 그대로) · 단위 칸에 직접 쓴 단위가 있으면 그것
(defun ed:CUL:dl-result (S / op rs own r lc res dec cm v txt)
  (setq op (ed:CUL:g S "op") rs (ed:CUL:g S "recs") own (ed:CUL:dl-own S)
        lc (if rs (ed:CUL:calc op rs)))
  (cond
    (own
      (setq r (ed:CUL:read (ed:CUL:g S "frm") nil))
      (setq res (if (eq (car r) 'OK)
                  (list 'OK (nth 6 r) (if (/= (caddr r) "") (caddr r) (if (eq (car lc) 'OK) (caddr lc) "")) (ed:CUL:rawv r))
                  (list 'ERR (strcat "[ED_CUL] 산출식을 계산할 수 없습니다 - "
                                     (cdr (assoc (car r) '((NONUM . "숫자가 없습니다") (MULTI . "숫자 사이에 연산 기호가 없습니다")
                                                           (BADEXPR . "연산 기호가 겹치거나 괄호 짝이 맞지 않습니다")
                                                           (EXZERO . "0 으로 나눕니다")
                                                           (EXUNIT . "식 안의 단위가 서로 다릅니다")
                                                           (FRAC . "쌓은 분수가 있습니다")))))))))
    ((null rs) (setq res (list 'ERR "값을 선택하거나 (문자 선택 < · 순서대로 선택 <) 산출식을 입력하세요.")))
    ((eq (car lc) 'OK) (setq res lc))
    (T (setq res (list 'ERR (ed:CUL:errmsg op rs lc)))))
  (if (eq (car res) 'OK)
    (progn
      (setq v (nth 3 res) txt (cadr res)
            dec (if (= (ed:CUL:g S "dec") "auto") (ed:CUL:decs txt) (atoi (ed:CUL:g S "dec")))
            cm (cond ((= (ed:CUL:g S "cm") "1") T) ((= (ed:CUL:g S "cm") "0") nil) (T (if (vl-string-search "," txt) T nil))))
      (if (or (/= (ed:CUL:g S "dec") "auto") (/= (ed:CUL:g S "cm") "auto"))
        (setq txt (ed:CUL:fmt v dec cm)))
      (list 'OK txt (if (ed:CUL:g S "uov") (ed:CUL:g S "uov") (caddr res)) v own))
    res)
)
;;; 두 이웃 바꾸기 (i 와 i+1)
(defun ed:CUL:swap (l i / k out)
  (setq k 0)
  (foreach x l
    (setq out (cons (cond ((= k i) (nth (1+ i) l)) ((= k (1+ i)) (nth i l)) (T x)) out) k (1+ k)))
  (reverse out)
)
;;; 목록 고치기 (위로·아래로·빼기·모두 빼기) → 새 S. 목록이 바뀌면 직접 고친 산출식·단위는 버림
(defun ed:CUL:dl-edit (S key / rs i n k out)
  (setq rs (ed:CUL:g S "recs") n (length rs) i (ed:CUL:g S "sel"))
  (if (not (and (numberp i) (< -1 i n))) (setq i 0))
  (cond
    ((= n 0))
    ((= key "up") (if (> i 0) (setq rs (ed:CUL:swap rs (1- i)) i (1- i))))
    ((= key "dn") (if (< i (1- n)) (setq rs (ed:CUL:swap rs i) i (1+ i))))
    ((= key "del")
      (setq k 0)
      (foreach x rs (if (/= k i) (setq out (cons x out))) (setq k (1+ k)))
      (setq rs (reverse out) i (min i (max 0 (- n 2)))))
    ((= key "clr") (setq rs nil i 0)))
  (ed:CUL:dl-reset (ed:CUL:s (ed:CUL:s S "recs" rs) "sel" i))
)
(defun ed:CUL:dl-reset (S) (ed:CUL:s (ed:CUL:s S "frm" nil) "uov" nil))
;;; 목록에 더하기 (이미 있는 객체는 빼고) → 새 S
(defun ed:CUL:dl-add (S new / rs ens)
  (setq rs (ed:CUL:g S "recs") ens (mapcar '(lambda (r) (nth 9 r)) rs))
  (foreach r new (if (not (and (nth 9 r) (member (nth 9 r) ens))) (setq rs (append rs (list r)) ens (cons (nth 9 r) ens))))
  (ed:CUL:dl-reset (ed:CUL:s (ed:CUL:s S "recs" rs) "sel" (max 0 (1- (length rs)))))
)
(defun ed:CUL:clip (s n) (if (> (strlen s) n) (strcat (substr s 1 n) "...") s))
;;; 목록 칸 줄: 1  문자  '1,200mm'  1,200  mm
(defun ed:CUL:dl-items (rs / k)
  (setq k 0)
  (mapcar '(lambda (r)
             (setq k (1+ k))
             (strcat (itoa k) "\t" (ed:CUL:kname r) "\t'" (ed:CUL:clip (nth 7 r) 26) "'\t"
                     (cond ((eq (car r) 'OK) (strcat (nth 6 r) (if (ed:CUL:iget r 'EX) " (식)" "")))
                           ((eq (car r) 'MULTI) "숫자 여럿")
                           ((eq (car r) 'BADEXPR) "식 잘못")
                           ((eq (car r) 'EXZERO) "0 으로 나눔")
                           ((eq (car r) 'EXUNIT) "단위 다름")
                           (T "숫자 없음"))
                     "\t" (if (eq (car r) 'OK) (caddr r) "")))
          rs)
)
;;; 창 → S (소수 자리·쉼표·산출식·단위 칸)
(defun ed:CUL:dl-read (S / x)
  (if (setq x (nth (atoi (get_tile "dec")) ed:CUL:*decs*)) (setq S (ed:CUL:s S "dec" x)))
  (if (setq x (nth (atoi (get_tile "cm")) ed:CUL:*cms*)) (setq S (ed:CUL:s S "cm" x)))
  (if (setq x (nth (atoi (get_tile "s1")) ed:CUL:*sub1s*)) (setq S (ed:CUL:s S "sub1" x)))
  (setq x (get_tile "frm"))
  (setq S (ed:CUL:s S "frm" (if (/= (vl-string-trim " " x) "") x)))
  (setq x (vl-string-trim " " (get_tile "unit")))
  (if (/= x (ed:CUL:g S "ush")) (setq S (ed:CUL:s S "uov" x)))
  S
)
(defun ed:CUL:dl-fill (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 창 다시 그리기 (타일 값만) → S (보인 단위 ush 기록)
(defun ed:CUL:dl-render (S / rs res i ok)
  (setq rs (ed:CUL:g S "recs") i (ed:CUL:g S "sel") res (ed:CUL:dl-result S) ok (eq (car res) 'OK))
  (set_tile "op" (cdr (assoc (ed:CUL:g S "op") ed:CUL:*opkeys*)))
  (ed:CUL:dl-fill "lst" (ed:CUL:dl-items rs) (if rs (itoa i)))
  (set_tile "why" (if (and rs (nth i rs)) (strcat (itoa (1+ i)) ") " (ed:CUL:item (nth i rs))) ""))
  (set_tile "frm" (if (ed:CUL:dl-own S) (ed:CUL:g S "frm") (ed:CUL:dl-formula (ed:CUL:g S "op") rs)))
  (set_tile "res" (if ok
                    (strcat "결과 = " (cadr res) (if (/= (caddr res) "") (strcat " " (caddr res)) "")
                            (if (nth 4 res) "   (직접 고친 식)" ""))
                    (cadr res)))
  (ed:CUL:dl-fill "dec" '("자동" "0" "1" "2" "3" "4") (itoa (cond ((vl-position (ed:CUL:g S "dec") ed:CUL:*decs*)) (0))))
  (ed:CUL:dl-fill "cm" '("자동" "넣음" "뺌") (itoa (cond ((vl-position (ed:CUL:g S "cm") ed:CUL:*cms*)) (0))))
  (ed:CUL:dl-fill "s1" '("자동" "2" "3" "4" "5" "6") (itoa (cond ((vl-position (ed:CUL:g S "sub1") ed:CUL:*sub1s*)) (0))))
  (set_tile "unit" (if ok (caddr res) ""))
  (foreach k '("wnew" "wedit" "unit") (mode_tile k (if ok 0 1)))
  (foreach k '("up" "dn" "del" "clr") (mode_tile k (if rs 0 1)))
  (set_tile "msg" (ed:CUL:g S "msg"))
  (ed:CUL:s S "ush" (if ok (caddr res) ""))
)
;;; 칸·버튼 하나 → 새 S  (init = 처음 그리기 - 빈 타일을 읽지 않고 안내 글자도 그대로)
(defun ed:CUL:dl-on1 (key S / x)
  (if (/= key "init") (setq S (ed:CUL:dl-read (ed:CUL:s S "msg" ""))))
  (cond
    ((= key "op")
      (setq x (car (vl-some '(lambda (p) (if (= (cdr p) (get_tile "op")) (list (car p)))) ed:CUL:*opkeys*)))
      (if x (setq S (ed:CUL:dl-reset (ed:CUL:s S "op" x)))))
    ((= key "lst") (setq S (ed:CUL:s S "sel" (atoi (get_tile "lst")))))
    ;; 1 미만 자리 (0.2.1): 전역 설정을 바꾸고 식 기록을 다시 읽음 (창 안에서 도면은 건드리지 않음)
    ;;  산출식이 목록 그대로였으면 새 목록 식으로 (직접 고친 식만 남김)
    ((= key "s1")
      (if (not (ed:CUL:dl-own S)) (setq S (ed:CUL:s S "frm" nil)))
      (setq ed:CUL:*sub1* (ed:CUL:g S "sub1")
            S (ed:CUL:s S "recs" (ed:CUL:reread (ed:CUL:g S "recs")))))
    ((member key '("up" "dn" "del" "clr")) (setq S (ed:CUL:dl-edit S key))))
  (ed:CUL:dl-render S)
)
;;; 버튼 처리 감싸기: 오류가 나도 창이 닫히지 않고 안내 칸에 보임 (지침 4.2)
(defun ed:CUL:dl-on (key S / r)
  (setq r (vl-catch-all-apply 'ed:CUL:dl-on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      S)
    r)
)
;;; 창 열기 → (상태 S)  상태 2 = 값 선택, 3 = 순서대로 선택, 4 = 새 문자 쓰기, 5 = 기존 문자 고치기, 0 = 닫기, -1 = 못 엶
;;;  auto (자동 시험만): 숫자 = 열자마자 done_dialog / (숫자 . 함수) = 함수에 S 를 주어 타일을 다룬 뒤 done_dialog
;;;   LT 2027 은 start_dialog 전에 done_dialog 를 부르면 창이 바로 닫히고 start_dialog 가 0 을 돌려줌 (사전 시험 CULD)
(defun ed:CUL:dlg-open (S auto / path id st r2)
  (setq st -1 path (ed:c1:dcl-write ed:CUL:*dcl*))
  (cond
    ((null path) (ed:c1:say "[ED_CUL] 대화창 파일을 만들 수 없습니다."))
    ((< (setq id (load_dialog path)) 0) (ed:c1:say "[ED_CUL] 대화창 파일을 읽을 수 없습니다."))
    ((not (new_dialog "ed_cul" id)) (unload_dialog id) (ed:c1:say "[ED_CUL] 대화창을 열 수 없습니다."))
    (T
      (setq S (ed:CUL:dl-on "init" S))
      (foreach k '("op" "lst" "up" "dn" "del" "clr" "frm" "dec" "cm" "s1" "unit")
        (action_tile k (strcat "(setq S (ed:CUL:dl-on \"" k "\" S))")))
      (action_tile "selw" "(setq S (ed:CUL:dl-on \"keep\" S)) (done_dialog 2)")
      (action_tile "pick1" "(setq S (ed:CUL:dl-on \"keep\" S)) (done_dialog 3)")
      (action_tile "wnew" "(setq S (ed:CUL:dl-on \"keep\" S)) (done_dialog 4)")
      (action_tile "wedit" "(setq S (ed:CUL:dl-on \"keep\" S)) (done_dialog 5)")
      (action_tile "cancel" "(setq S (ed:CUL:dl-on \"keep\" S)) (done_dialog 0)")
      (cond ((numberp auto) (done_dialog auto))
            (auto
              (setq r2 (vl-catch-all-apply (cdr auto) (list S)))
              (if (not (vl-catch-all-error-p r2)) (setq S r2))
              (done_dialog (car auto))))
      (setq st (start_dialog))
      (unload_dialog id)))
  (ed:c1:dcl-delete path)
  (list st S)
)
;;; 자동 시험만: ed:CUL:*dauto* = dlg-open 에 차례로 줄 auto 값 목록 (평소 nil = 창을 그대로 엶)
(defun ed:CUL:dauto (/ a)
  (if ed:CUL:*dauto* (setq a (car ed:CUL:*dauto*) ed:CUL:*dauto* (cdr ed:CUL:*dauto*)))
  a
)
;;; 기존 문자를 고친 뒤 (0.3.8): 고친 객체가 값 목록에 있으면 그 값을 다시 읽음 → 새 S
;;;  산출식이 목록 그대로였으면 새 목록 식으로 (직접 고친 식만 남김)
(defun ed:CUL:dl-fresh (S e / rs new hit r2)
  (setq rs (ed:CUL:g S "recs"))
  (foreach r rs
    (if (and e (equal (nth 9 r) e) (listp (setq r2 (ed:CUL:rd-ent e))) (not (eq (car r2) 'NOBLK)))
      (setq new (cons r2 new) hit T)
      (setq new (cons r new))))
  (if hit
    (progn
      (if (not (ed:CUL:dl-own S)) (setq S (ed:CUL:s S "frm" nil)))
      (ed:CUL:s S "recs" (reverse new)))
    S)
)
;;; 대화창 흐름: 열기 → 문자 선택·순서대로 선택은 도면에서 선택한 뒤 다시 엶 → 새 문자 쓰기 한 번이면 끝 (관리자 결정) / 닫기 = 끝
;;;  기존 문자 고치기는 고친 뒤 다시 엶 - 여러 문자를 이어 고침 (0.3.8 관리자 2026-12-09)
;;;  pre = 미리 선택한 객체. 끝나면 소수 자리·쉼표 기억
(defun ed:CUL:dlg-run (pre / cfg S r st run got res wrote ed n a)
  (setq cfg (ed:c1:cfg-load "ED_CUL" ed:CUL:*defaults*)
        got (if pre (ed:CUL:ss-recs pre))
        S (ed:CUL:dl-new (car got) cfg) run T n 0)
  (if got (ed:CUL:skipped got))
  (setq ed:CUL:*dhl* (vl-remove nil (mapcar '(lambda (x) (nth 9 x)) (car got))))
  (foreach e ed:CUL:*dhl* (vl-catch-all-apply 'redraw (list e 3)))
  (while run
    ;; 자동 시험은 auto 의 상태를 씀 (LT 는 열기 전에 닫으면 start_dialog 가 0)
    (setq a (ed:CUL:dauto) r (ed:CUL:dlg-open S a) st (cond ((numberp a) a) (a (car a)) ((car r))) S (ed:CUL:s (cadr r) "msg" ""))
    ;; 목록에서 뺀 객체 강조 풀기
    (setq got (vl-remove nil (mapcar '(lambda (x) (nth 9 x)) (ed:CUL:g S "recs"))))
    (foreach e ed:CUL:*dhl* (if (not (member e got)) (vl-catch-all-apply 'redraw (list e 4))))
    (setq ed:CUL:*dhl* got)
    (cond
      ((= st 2)
        (setq got (ed:CUL:get-ss nil))
        (if got
          (progn
            (ed:CUL:skipped got)
            (setq S (ed:CUL:dl-add S (car got)))
            (foreach x (car got) (if (nth 9 x) (vl-catch-all-apply 'redraw (list (nth 9 x) 3))))
            (if (null (car got)) (setq S (ed:CUL:s S "msg" "숫자가 든 문자·치수를 찾지 못했습니다."))))))
      ((= st 3)
        (setq got (ed:CUL:pick-more ed:CUL:*dhl* (length (ed:CUL:g S "recs"))))
        (setq S (ed:CUL:dl-add S got)))
      ((member st '(4 5))
        (setq res (ed:CUL:dl-result S))
        (cond
          ((not (eq (car res) 'OK)) (setq S (ed:CUL:s S "msg" (cadr res))))
          ((= st 4)
            (if (ed:CUL:write-new (strcat (cadr res) (caddr res)) (ed:CUL:g S "recs") nil)
              (setq wrote T run nil)
              (setq S (ed:CUL:s S "msg" "위치를 주지 않아 새 문자를 쓰지 않았습니다."))))
          ;; 기존 문자 고치기 (0.3.8): 고친 뒤 대화창으로 돌아옴 - 닫기 = 끝
          (T
            (if (setq ed (ed:CUL:write-edit (cadr res) (caddr res)))
              (progn
                (setq wrote T n (1+ n) S (ed:CUL:dl-fresh S (cadr ed)))
                (foreach x (ed:CUL:g S "recs") (if (nth 9 x) (vl-catch-all-apply 'redraw (list (nth 9 x) 3))))
                (setq S (ed:CUL:s S "msg" (strcat "고쳤습니다 " (car ed) " - 이어서 고치거나 [닫기]"))))
              (setq S (ed:CUL:s S "msg" "고친 문자가 없습니다."))))))
      (T (setq run nil)))
    (setq ed:CUL:*dhl* (vl-remove nil (mapcar '(lambda (x) (nth 9 x)) (ed:CUL:g S "recs")))))
  (ed:c1:cfg-save "ED_CUL" (list (cons "dec" (ed:CUL:g S "dec")) (cons "cm" (ed:CUL:g S "cm")) (cons "sub1" ed:CUL:*sub1*)))
  (setq ed:CUL:*dhl* (ed:CUL:unhi ed:CUL:*dhl*) ed:CUL:*dauto* nil)
  (if (= st 0)
    (ed:c1:say (if (> n 0) (strcat "[ED_CUL] 대화창을 닫았습니다 (고친 문자 " (itoa n) "개).")
                           (if (null wrote) "[ED_CUL] 대화창을 닫았습니다 (쓴 것 없음)."))))
  wrote
)

;;; 명령창 '1 미만 자리(D)' (0.2.1) → 바꿨으면 T (설정 파일에 기억)
(defun ed:CUL:ask-sub1 (/ v)
  (initget 4 "A")
  (setq v (getint (strcat "\n[ED_CUL] 1 보다 작은 결과의 소수 자리 [자동(A)/2~6] <" (ed:CUL:sub1-show) ">: ")))
  (cond
    ((null v) nil)
    ((and (= (type v) 'STR) (= v "A")) (setq ed:CUL:*sub1* "auto"))
    ((and (= (type v) 'INT) (<= 2 v 6)) (setq ed:CUL:*sub1* (itoa v)))
    (T (ed:c1:say "  → 2~6 사이 숫자나 A(자동)를 넣으세요.") (setq v nil)))
  (if v (ed:c1:cfg-save "ED_CUL" (ed:c1:cfg-set (ed:c1:cfg-load "ED_CUL" ed:CUL:*defaults*) "sub1" ed:CUL:*sub1*)))
  (if v T)
)
(defun ed:CUL:load-sub1 (/ x)
  (setq x (ed:c1:cfg-get (ed:c1:cfg-load "ED_CUL" ed:CUL:*defaults*) "sub1"))
  (setq ed:CUL:*sub1* (if (member x ed:CUL:*sub1s*) x "auto"))
)

;;; ---------- 명령 ----------
(defun c:ED_CUL (/ *error* ust hl pre kw op got recs res txt run wrote sm dk)
  (defun *error* (msg)
    (ed:CUL:unhi hl)
    (setq ed:CUL:*dhl* (ed:CUL:unhi ed:CUL:*dhl*) ed:CUL:*fu* nil)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CUL] 오류: " msg)))
    (princ))
  ;; 미리 선택한 객체 (합·평균·대화창에서 씀)
  (setq pre (ssget "_I" ed:CUL:*filter*))
  (if pre (sssetfirst nil nil))
  (setq ust (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)   ; rtos 가 소수 끝의 0 을 지우지 않게 (끝나면 원래대로)
  (ed:CUL:load-sub1)    ; 1 미만 자리 (0.2.1)
  ;; ① 연산 (L = 대화창, 0.2.0)
  (initget "S M A P D F L")
  (setq kw (getkword "\n[ED_CUL 계산기] 연산 [합(S)/차(M)/평균(A)/곱(P)/나누기(D)/여러 문자에 같은 식(F)/대화창(L)] <합>: ")
        op (cdr (assoc (cond (kw) ("S")) '(("S" . SUM) ("M" . DIF) ("A" . AVG) ("P" . MUL) ("D" . DIV) ("F" . FX) ("L" . DLG)))))
  (cond
    ((eq op 'DLG) (ed:CUL:dlg-run pre))
    ((eq op 'FX) (ed:CUL:fx-run pre))
    (T
      ;; ② 값 선택
      (if (member op '(SUM AVG))
        (setq got (ed:CUL:get-ss pre))
        (progn
          (if pre (ed:c1:say "  → 차·곱·나누기는 순서가 중요해 미리 선택한 객체를 쓰지 않습니다 - 하나씩 클릭하세요 (대화창(L)에서는 순서를 바꿀 수 있습니다)."))
          (setq got (ed:CUL:get-picks op))))
      (setq recs (car got) hl (nth 4 got))
      (if got (ed:CUL:skipped got))
      ;; ③ 계산 → ④ 결과 쓰기
      (cond
        ((null recs) (ed:c1:say "[ED_CUL] 계산할 값이 없습니다."))
        ((not (eq (car (setq res (ed:CUL:calc op recs))) 'OK)) (ed:c1:say (ed:CUL:errmsg op recs res)))
        (T
          (ed:CUL:notes recs)
          (ed:c1:say (strcat "[ED_CUL " (cdr (assoc op ed:CUL:*opname*)) "] " (ed:CUL:expr op recs res)))
          ;; 위치 클릭 = 바로 새 문자. 기본(Enter) = 새 문자, 한 번 쓴 뒤의 기본 = 끝 (0.1.1)
          (setq txt (strcat (cadr res) (caddr res)) run T wrote nil)
          (while run
            ;; 결과가 1 보다 작으면 '1 미만 자리(D)' 키워드 (0.2.1)
            (setq sm (ed:CUL:small-p (nth 3 res)) dk (if sm (strcat "1 미만 자리 " (ed:CUL:sub1-show) "(D)/") ""))
            (initget (if sm "T E D X" "T E X"))
            (setq kw (getpoint (if wrote
                                 (strcat "\n[ED_CUL] 위치 클릭 = 새 문자 하나 더 또는 [새 문자(T)/기존 문자 고치기(E)/" dk "끝(X)] <끝>: ")
                                 (strcat "\n[ED_CUL] '" txt "' 쓸 위치 클릭 또는 [새 문자(T)/기존 문자 고치기(E)/" dk "끝(X)] <새 문자>: "))))
            (cond ((= (type kw) 'LIST) (if (ed:CUL:write-new txt recs kw) (setq wrote T)))
                  ((= kw "D")
                    (if (ed:CUL:ask-sub1)
                      (progn
                        (setq recs (ed:CUL:reread recs) res (ed:CUL:calc op recs))
                        (if (eq (car res) 'OK)
                          (progn
                            (ed:c1:say (strcat "[ED_CUL " (cdr (assoc op ed:CUL:*opname*)) "] " (ed:CUL:expr op recs res)))
                            (setq txt (strcat (cadr res) (caddr res))))
                          (progn (ed:c1:say (ed:CUL:errmsg op recs res)) (setq run nil))))))
                  ((or (= kw "T") (and (null kw) (not wrote)))
                    (if (ed:CUL:write-new txt recs nil) (setq wrote T) (setq run nil)))
                  ((= kw "E") (if (ed:CUL:write-edit (cadr res) (caddr res)) (setq wrote T)))
                  (T (setq run nil))))))))
  (ed:CUL:unhi hl)
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 계산기 로드 완료 - 명령: ED_CUL")
(princ)
