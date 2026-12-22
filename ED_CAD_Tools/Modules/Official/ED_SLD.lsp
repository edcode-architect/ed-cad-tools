;;;@ID        ED_SLD
;;;@이름      경사선
;;;@분류      Architecture
;;;@명령      ED_SLD
;;;@유형      A
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.7 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.6 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.5 머리말 설명만 다듬음 — 사용설명서에 항목(경사·끝점·선·객체·문자·기호)으로 바로 읽히게 (동작 같음, 2026-11-24) / 0.1.4 기호(S)도 선 선택 뒤 ○:10 의 뒷자리 수 입력(기본 10) → 세로 변 경사×뒷자리 · 가로 변 뒷자리 (관리자 2026-11-24) / 0.1.3 객체 선택(O) 줄에서 바로 선 선택(선택 상자), R·A·P·S 는 방식 바꾸기(기본 비례). 비례는 선 선택 뒤 ○:10 의 뒷자리 수 입력(기본 10) → SLOPE (경사×뒷자리):뒷자리 (관리자 2026-11-24) / 0.1.2 시작 줄·반복 줄 옵션은 [객체 선택(O)] 하나, O 안에서 비례(R)·각도(A)·퍼센트(P)·기호(S)·문자 높이(H) (관리자 2026-11-24) / 0.1.1 시작 줄(경사 입력)에도 객체 옵션을 보임 · 객체 문자(O)·문자 형식(F) 대신 비례(R)·각도(A)·퍼센트(P)를 바로 고름 (관리자 2026-11-24) / 0.1.0 최초 — 경사 입력(숫자 = 각도, 30% = 퍼센트, 1:10 = 비례) → 그 경사로 선 그리기 (둘째 점은 경사 방향 추적). 객체 문자(O) = 기울어진 선을 선택해 각도·%·비례(SLOPE 1:10)를 문자로, 기호(S) = 삼각형에 3:10 처럼 비율 표시 (관리자 2026-11-24, 참고 도면 D:\Temp\SLD.dwg)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 경사를 넣으면 그 경사로 선을 그리고, 기울어진 선의 경사를 문자·기호로 적습니다.
;;; 사용법 : ED_SLD → 경사 입력 또는 [객체 선택(O)] (Enter = 지난 경사)
;;;          → 첫 점 → 끝점 → 반복 (첫 점 줄에서 경사(G)·객체 선택(O)) → Enter = 끝
;;; 경사   : 숫자만 = 각도(도) · 30% = 퍼센트 · 1:10 (또는 1/10) = 비례(높이:길이). 16.7°·16.7도·SLOPE1:10 도 됨 (띄어 쓰지 않음)
;;; 끝점   : 경사 방향 추적이 켜짐(명령이 끝나면 원래대로). 찍은 점의 가로 위치까지 (45도 넘는 경사는 세로 위치까지),
;;;          오른쪽·왼쪽, 위·아래는 찍은 쪽으로. 추적선 위에서 숫자를 넣으면 그 길이(빗변)만큼
;;; 선     : 현재 레이어, ByLayer
;;; 객체   : 객체 선택(O) → 선 선택 또는 [비례(R)/각도(A)/퍼센트(P)/기호(S)/문자 높이(H)] 반복.
;;;          선을 선택하면 지금 방식(처음 비례)으로 적고, R·A·P·S 는 방식 바꾸기, Enter = 첫 점 줄로 돌아감
;;; 문자   : 비례(R)·각도(A)·퍼센트(P) — 선·폴리선(직선 구간)을 선택하면 명령창에 각도·%·비례를 보여 주고 그 형식으로 문자를 놓음.
;;;          비례 SLOPE 3:10 · 각도 16.7° · 퍼센트 30%. 선과 나란히, 찍은 점에 가운데 맞춤 (Enter = 선 가운데 위).
;;;          비례는 선 선택 뒤 ○:10 의 뒷자리 수를 넣음 (기본 10, 100 이면 3:10 경사 → SLOPE 30:100)
;;; 기호   : 기호(S) — 선 선택 → ○:10 의 뒷자리 수(기본 10) → 위나 아래쪽 점 → 선과 나란한 빗변의 직각삼각형.
;;;          세로 변에 경사×뒷자리(3), 가로 변에 뒷자리(10) (Enter = 선 가운데 위)
;;; 레이어 : 기호 선 SYM, 문자 TEX (없으면 7번색으로 만들고, 있으면 색을 바꾸지 않음). 문자 돋움(없으면 현재 스타일) 폭 0.8
;;; 기억   : 경사, 문자 높이(기본 150)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SLD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SLD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 참고 도면 D:\Temp\SLD.dwg (관리자 2026-11-24): 경사선 3:10, 삼각형 가로 1125 · 세로 337.5 (선 SYM),
;;;  문자 "10"·"3" 높이 150 돋움 폭 0.8 레이어 TEX, 빗변은 경사선과 나란히 약 140 떨어짐
;;; 기억하는 설정: slope 경사(입력한 글자 그대로) · th 문자 높이 (0.1.0 의 fmt 문자 형식은 0.1.1 에서 없앰 — 파일에 남아 있어도 읽지 않음)
(setq ed:SLD:*defaults* '(("slope" . "1:10") ("th" . "150")))
(setq ed:SLD:*th* 150.0)     ; 문자 높이 기본값 (도면에 그려지는 높이)
(setq ed:SLD:*tw* 0.8)       ; 문자 폭
(setq ed:SLD:*style* "돋움") ; 문자 스타일 (도면에 없으면 현재 문자 스타일)
(setq ed:SLD:*tlay* "TEX")   ; 문자 레이어
(setq ed:SLD:*slay* "SYM")   ; 기호 선 레이어
(setq ed:SLD:*size* 7.5)     ; 기호 삼각형의 긴 변 = 문자 높이 × 7.5 (150 → 1125)
(setq ed:SLD:*off* 1.0)      ; 기호 빗변과 선 사이 = 문자 높이 × 1.0
(setq ed:SLD:*gap* 0.5)      ; 기호 변과 숫자 사이 = 문자 높이 × 0.5
(setq ed:SLD:*toff* 1.0)     ; 객체 문자를 Enter 로 놓을 때 선에서 문자 가운데까지 = 문자 높이 × 1.0
(setq ed:SLD:*prefix* "SLOPE ") ; 비례 문자 머리말
(setq ed:SLD:*base* 10.0)       ; 비례 뒷자리 수 기본값 (○:10, 0.1.3)
;;; 문자 옵션 키워드 → 문자 형식 (0.1.1)
(setq ed:SLD:*fmt-kw* '(("R" . "ratio") ("A" . "angle") ("P" . "pct")))

(defun ed:SLD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:SLD:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:SLD:wcs (p) (trans (ed:SLD:3 p) 1 0))
(defun ed:SLD:ucs (p) (trans (ed:SLD:3 p) 0 1))
;;; 현재 UCS 의 X 축 방향 (월드 기준 각도) — UCS 기준 각도를 월드 각도로 바꿀 때 더함
(defun ed:SLD:uang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))

;;; 숫자 → 소수 dec 자리까지, 끝 0 없앰 (DIMZIN 은 명령 동안 0)
(defun ed:SLD:num (v dec / s)
  (setq s (rtos v 2 dec))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
(defun ed:SLD:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)

;;; ---------- 경사 읽기·바꾸기 ----------
;;; 글자 s 의 모든 a 를 b 로
(defun ed:SLD:subst-all (a b s / i)
  (while (setq i (vl-string-search a s)) (setq s (strcat (substr s 1 i) b (substr s (+ i 1 (strlen a))))))
  s
)
;;; 경사 글자 → 기울기(높이/길이, 0보다 큼) / nil
;;;  "16.7" "16.7°" "16.7도" "16.7d" = 각도 · "30%" = 퍼센트 · "1:10" "1/10" "SLOPE 1:10" = 비례. 음수는 크기만 씀
(defun ed:SLD:parse (s / i a b v)
  (if s
    (progn
      (setq s (strcase (vl-string-trim " " s)))
      (foreach x '(" " "SLOPE" "S=") (setq s (ed:SLD:subst-all x "" s)))
      (foreach x '("%%D" "°" "도") (setq s (ed:SLD:subst-all x "D" s)))
      (cond
        ((= s "") nil)
        ((setq i (cond ((vl-string-search ":" s)) ((vl-string-search "/" s))))
          (setq a (distof (substr s 1 i) 2) b (distof (substr s (+ i 2)) 2))
          (if (and a b (> (abs a) 1e-12) (> (abs b) 1e-12)) (abs (/ a b))))
        ((wcmatch s "*%")
          (setq v (distof (substr s 1 (1- (strlen s))) 2))
          (if (and v (> (abs v) 1e-12)) (/ (abs v) 100.0)))
        (T
          (if (wcmatch s "*D") (setq s (substr s 1 (1- (strlen s)))))
          (setq v (distof s 2))
          (if (and v (> (abs v) 1e-9) (< (abs v) (- 90.0 1e-9))) (/ (sin (* pi (/ (abs v) 180.0))) (cos (* pi (/ (abs v) 180.0)))))))))
)

(defun ed:SLD:deg (k) (* 180.0 (/ (atan k) pi)))
(defun ed:SLD:rad (k) (atan k))

;;; 정수에 가까운가 (상대 0.1%) → 그 정수 / nil
(defun ed:SLD:near-int (x / k)
  (setq k (fix (+ x 0.5)))
  (if (and (>= k 1) (<= (abs (- x k)) (* 1e-3 k))) k)
)
;;; 기울기 → 비례 (높이 길이) 두 글자
;;;  1:n 이 딱 떨어지면 1:n (1:10, 1:12) → n:1 (2:1) → 1보다 작으면 a:10 (3:10) → 아니면 1:n.nn (1:12.5, 1:6.67) · n.nn:1 (3.5:1)
(defun ed:SLD:ratio (k / n)
  (cond
    ((setq n (ed:SLD:near-int (/ 1.0 k))) (list "1" (itoa n)))
    ((setq n (ed:SLD:near-int k)) (list (itoa n) "1"))
    ((and (< k 1.0) (setq n (ed:SLD:near-int (* 10.0 k)))) (list (itoa n) "10"))
    ((< k 1.0) (list "1" (ed:SLD:num (/ 1.0 k) 2)))
    (T (list (ed:SLD:num k 2) "1")))
)
(defun ed:SLD:ratio-str (k / r) (setq r (ed:SLD:ratio k)) (strcat (car r) ":" (cadr r)))
;;; 명령창에 보이는 글자: 16.7° · 30% · 3:10
(defun ed:SLD:show (k)
  (strcat (ed:SLD:num (ed:SLD:deg k) 2) "° · " (ed:SLD:num (* 100.0 k) 2) "% · " (ed:SLD:ratio-str k))
)
;;; 도면에 넣는 문자 (fmt: ratio 비례 / angle 각도 / pct 퍼센트)
;;;  b = 비례 뒷자리 수 (0.1.3, 기본 10): SLOPE (k×b):b — 0.3 · 10 → SLOPE 3:10, 0.1 · 100 → SLOPE 10:100. nil 이면 자동 비례
(defun ed:SLD:label (k fmt b)
  (cond
    ((= fmt "angle") (strcat (ed:SLD:num (ed:SLD:deg k) 2) "%%d"))
    ((= fmt "pct") (strcat (ed:SLD:num (* 100.0 k) 2) "%%%"))
    (b (strcat ed:SLD:*prefix* (ed:SLD:num (* k b) 2) ":" (ed:SLD:num b 4)))
    (T (strcat ed:SLD:*prefix* (ed:SLD:ratio-str k))))
)

;;; ---------- 설정 ----------
(defun ed:SLD:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_SLD" ed:SLD:*defaults*))
  (if (not (ed:SLD:parse (ed:c1:cfg-get cfg "slope"))) (setq cfg (ed:c1:cfg-set cfg "slope" "1:10")))
  (if (not (ed:SLD:pos (ed:c1:cfg-get cfg "th"))) (setq cfg (ed:c1:cfg-set cfg "th" "150")))
  cfg
)
(defun ed:SLD:th (cfg) (cond ((ed:SLD:pos (ed:c1:cfg-get cfg "th"))) (ed:SLD:*th*)))

;;; ---------- 선 그리기 ----------
;;; 첫 점 p · 찍은 점 q (UCS) · 기울기 k → 끝점 (UCS) / nil (길이 0)
;;;  오른쪽·왼쪽, 위·아래 = 찍은 쪽 (같으면 오른쪽·위)
;;;  45도 이하 = 찍은 점의 가로 위치까지, 45도 넘음 = 세로 위치까지 (경사 추적선 위의 점이면 그 점 그대로)
(defun ed:SLD:end-pt (p q k / dx dy sx sy run rise)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p))
        sx (if (< dx 0.0) -1.0 1.0) sy (if (< dy 0.0) -1.0 1.0))
  (if (<= k 1.0)
    (setq run (abs dx) rise (* run k))
    (setq rise (abs dy) run (/ rise k)))
  (if (> (+ run rise) 1e-9)
    (list (+ (car p) (* sx run)) (+ (cadr p) (* sy rise)) (cond ((caddr p)) (0.0))))
)
(defun ed:SLD:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:SLD:wcs p)) (cons 11 (ed:SLD:wcs q))))
)
;;; 경사 방향 추적: 극좌표 추적 켜고 추가 각도 = 경사 4방향 (명령 끝에 ed:c1:end 가 되돌림)
(defun ed:SLD:track (k / a s)
  (setq a (ed:SLD:rad k)
        s (apply 'strcat
                 (mapcar '(lambda (x) (strcat (angtos x (getvar "AUNITS") 8) ";"))
                         (list a (- pi a) (+ pi a) (- (* 2 pi) a)))))
  ;; LT 는 POLARADDANG 을 각도 정밀도(AUPREC)로 반올림해 저장함 (AUPREC 0 이면 16.7° → 17°, G4 확인) → 명령 동안 8 자리
  (vl-catch-all-apply 'setvar (list "AUPREC" 8))
  (vl-catch-all-apply 'setvar (list "POLARADDANG" (vl-string-right-trim ";" s)))
  (vl-catch-all-apply 'setvar (list "POLARMODE" (logior 4 (logand (getvar "POLARMODE") (~ 1)))))
  (vl-catch-all-apply 'setvar (list "AUTOSNAP" (logior 8 (getvar "AUTOSNAP"))))
  (vl-catch-all-apply 'setvar (list "ORTHOMODE" 0))
)

;;; ---------- 객체 읽기 ----------
;;; entsel 결과 → (p q) 선택한 직선 구간의 두 끝 (UCS) / 'arc (호 구간) / nil (선·폴리선 아님)
(defun ed:SLD:seg (sel / e tp pk par np i a b m)
  (setq e (car sel) tp (cdr (assoc 0 (entget e))))
  (cond
    ((= tp "LINE")
      (list (ed:SLD:ucs (cdr (assoc 10 (entget e)))) (ed:SLD:ucs (cdr (assoc 11 (entget e))))))
    ((member tp '("LWPOLYLINE" "POLYLINE"))
      (setq pk (vlax-curve-getClosestPointTo e (ed:SLD:wcs (cadr sel)) T)
            par (vlax-curve-getParamAtPoint e pk)
            np (vlax-curve-getEndParam e))
      (if (null par) (setq par 0.0))
      (setq i (fix par))
      (if (>= i (fix (+ np 1e-9))) (setq i (1- (fix (+ np 1e-9)))))
      (if (< i 0) (setq i 0))
      (setq a (vlax-curve-getPointAtParam e i) b (vlax-curve-getPointAtParam e (1+ i))
            m (vlax-curve-getPointAtParam e (+ i 0.5)))
      (if (and a b m)
        (if (< (distance m (mapcar '(lambda (x y) (/ (+ x y) 2.0)) a b)) (* 1e-6 (max 1.0 (distance a b))))
          (list (ed:SLD:ucs a) (ed:SLD:ucs b))
          'arc))))
)
;;; 구간 (p q) UCS → 기울기 / 'flat (수평) / 'vert (수직)
(defun ed:SLD:slope-of (sg / dx dy)
  (setq dx (abs (- (car (cadr sg)) (car (car sg)))) dy (abs (- (cadr (cadr sg)) (cadr (car sg)))))
  (cond ((<= dy (* 1e-9 (max 1.0 dx))) 'flat)
        ((<= dx (* 1e-9 (max 1.0 dy))) 'vert)
        (T (/ dy dx)))
)
;;; 선택 결과 sel (entsel) → (구간 기울기) / nil (안 되는 객체 — 안내는 여기서)
(defun ed:SLD:pick (sel / sg k)
  (cond
    ((null sel) nil)
    ((null (setq sg (ed:SLD:seg sel))) (ed:c1:say "  → 선이나 폴리선을 선택하세요.") nil)
    ((= sg 'arc) (ed:c1:say "  → 호 구간입니다. 직선 구간을 선택하세요.") nil)
    ((= (setq k (ed:SLD:slope-of sg)) 'flat) (ed:c1:say "  → 수평선이라 경사가 없습니다.") nil)
    ((= k 'vert) (ed:c1:say "  → 수직선이라 경사를 계산할 수 없습니다.") nil)
    (T (ed:c1:say (strcat "  → 경사 " (ed:SLD:show k))) (list sg k)))
)

;;; ---------- 문자·기호 ----------
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하) — ED_AO 의 ed:AO:read-ang 과 같은 계산
(defun ed:SLD:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; 레이어 (없으면 7번색으로 만듦, 있으면 그대로)
(defun ed:SLD:layer (nm / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:SLD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
(defun ed:SLD:style () (if (tblsearch "STYLE" ed:SLD:*style*) ed:SLD:*style* (getvar "TEXTSTYLE")))
;;; 문자 (점 p·각도 ang 은 UCS 기준), 맞춤 h72 (0 왼쪽 1 가운데 2 오른쪽) · v73 (1 아래 2 중간 3 위)
(defun ed:SLD:text (p s h ang h72 v73 / pw)
  (setq pw (ed:SLD:wcs p))
  (entmakex (list '(0 . "TEXT") (cons 8 (ed:SLD:layer ed:SLD:*tlay*)) (cons 7 (ed:SLD:style))
                  (cons 10 pw) (cons 11 pw) (cons 40 h) (cons 41 ed:SLD:*tw*) (cons 1 s)
                  (cons 50 (+ ang (ed:SLD:uang))) (cons 72 h72) (cons 73 v73)))
)
(defun ed:SLD:mid (a b) (mapcar '(lambda (x y) (/ (+ x y) 2.0)) (ed:SLD:3 a) (ed:SLD:3 b)))
(defun ed:SLD:add (p v s) (mapcar '(lambda (x y) (+ x (* s y))) (ed:SLD:3 p) (ed:SLD:3 v)))

;;; 객체 문자: 구간 sg · 기울기 k · 놓을 점 c (UCS, nil = 선 가운데 위) · 형식 fmt → 문자
(defun ed:SLD:put-label (sg k c fmt b cfg / h ang nv)
  (setq h (ed:SLD:th cfg)
        ang (ed:SLD:read-ang (angle (car sg) (cadr sg))))
  (if (null c)
    (setq nv (list (- (sin ang)) (cos ang) 0.0)
          c (ed:SLD:add (ed:SLD:mid (car sg) (cadr sg)) nv (* h ed:SLD:*toff*))))
  (ed:SLD:text c (ed:SLD:label k fmt b) h ang 1 2)
)

;;; 선 위쪽인가 (점 c 가 구간 sg 를 늘인 선보다 위, 같으면 위)
(defun ed:SLD:above-p (sg c / a b)
  (setq a (car sg) b (cadr sg))
  (>= (cadr c) (- (+ (cadr a) (* (- (car c) (car a)) (/ (- (cadr b) (cadr a)) (- (car b) (car a))))) 1e-9))
)
;;; 기호 꼭짓점 계산: 구간 sg · 기울기 k · 점 c (UCS, nil = 선 가운데 위) · 문자 높이 h
;;;  → (위쪽? 빗변아래끝 빗변위끝 직각 세로길이 가로길이)
;;;  빗변은 선과 나란히 h × *off* 떨어짐, 가운데 = 점 c 를 선에 내린 자리
;;;  위쪽: 직각 = (아래끝 x, 위끝 y) / 아래쪽: 직각 = (위끝 x, 아래끝 y)  — 참고 도면 두 예와 같음
(defun ed:SLD:sym-pts (sg k c h / lo hi u up f nv hw hv hyp hc h1 h2)
  (setq lo (car sg) hi (cadr sg))
  (if (> (cadr lo) (cadr hi)) (setq lo (cadr sg) hi (car sg)))
  (setq u (mapcar '(lambda (x y) (/ (- y x) (distance lo hi))) (ed:SLD:3 lo) (ed:SLD:3 hi)))
  (if (null c) (setq c (ed:SLD:mid lo hi) up T) (setq up (ed:SLD:above-p sg c)))
  ;; c 를 선에 내린 자리
  (setq f (ed:SLD:add lo u (+ (* (- (car c) (car lo)) (car u)) (* (- (cadr c) (cadr lo)) (cadr u)))))
  ;; 고른 쪽 법선 (위쪽이면 y 가 + 인 쪽)
  (setq nv (list (- (cadr u)) (car u) 0.0))
  (if (or (and up (< (cadr nv) 0.0)) (and (not up) (> (cadr nv) 0.0))) (setq nv (mapcar '- nv)))
  (if (<= k 1.0)
    (setq hw (* h ed:SLD:*size*) hv (* hw k))
    (setq hv (* h ed:SLD:*size*) hw (/ hv k)))
  (setq hyp (sqrt (+ (* hw hw) (* hv hv)))
        hc (ed:SLD:add f nv (* h ed:SLD:*off*))
        h1 (ed:SLD:add hc u (* -0.5 hyp))
        h2 (ed:SLD:add hc u (* 0.5 hyp)))
  (list up h1 h2 (if up (list (car h1) (cadr h2) (caddr h1)) (list (car h2) (cadr h1) (caddr h1))) hv hw)
)
;;; 기호 그리기 → (빗변 세로변 가로변 세로문자 가로문자)
;;;  b = 비례 뒷자리 수 (0.1.4, 기본 10): 세로 변 숫자 = 경사×b, 가로 변 숫자 = b (3:10 경사 · 10 → 3 · 10). nil 이면 자동 비례
;;;  삼각형 크기는 뒷자리와 관계없이 경사와 문자 높이로 정함
(defun ed:SLD:put-sym (sg k c b cfg / h r sp up h1 h2 cn vo ho lay g l1 l2 l3 vm hm t1 t2)
  (setq h (ed:SLD:th cfg) g (* h ed:SLD:*gap*)
        r (if b (list (ed:SLD:num (* k b) 2) (ed:SLD:num b 4)) (ed:SLD:ratio k))
        sp (ed:SLD:sym-pts sg k c h)
        up (nth 0 sp) h1 (nth 1 sp) h2 (nth 2 sp) cn (nth 3 sp)
        ;; 세로 변의 다른 끝(vo)·가로 변의 다른 끝(ho)
        vo (if up h1 h2) ho (if up h2 h1)
        lay (ed:SLD:layer ed:SLD:*slay*)
        l1 (ed:SLD:line h1 h2 lay) l2 (ed:SLD:line cn vo lay) l3 (ed:SLD:line cn ho lay)
        vm (ed:SLD:mid cn vo) hm (ed:SLD:mid cn ho))
  ;; 세로 변 숫자 = 높이: 세로 변이 왼쪽이면 그 왼쪽(중간 오른쪽 맞춤), 오른쪽이면 그 오른쪽(중간 왼쪽 맞춤)
  (setq t1 (if (< (car cn) (car ho))
             (ed:SLD:text (list (- (car vm) g) (cadr vm) (caddr vm)) (car r) h 0.0 2 2)
             (ed:SLD:text (list (+ (car vm) g) (cadr vm) (caddr vm)) (car r) h 0.0 0 2)))
  ;; 가로 변 숫자 = 길이: 가로 변이 위면 그 위(아래 가운데), 아래면 그 아래(위 가운데)
  (setq t2 (if up
             (ed:SLD:text (list (car hm) (+ (cadr hm) g) (caddr hm)) (cadr r) h 0.0 1 1)
             (ed:SLD:text (list (car hm) (- (cadr hm) g) (caddr hm)) (cadr r) h 0.0 1 3)))
  (list l1 l2 l3 t1 t2)
)

;;; ---------- 입력 ----------
;;; 경사 묻기 → (cfg 키워드) — cfg 는 바뀐 설정(Enter = 그대로), 키워드는 kws 중 고른 것 / nil
;;;  kws = T 면 [객체 선택(O)] 을 함께 보임 (시작 줄, 0.1.2) / nil 이면 경사만 (경사(G) 다시 넣기)
;;;  getkword + initget 128: 옵션 글자는 키워드로, 나머지 입력은 그대로 경사 글자로 받음
;;;  (공백은 입력 끝으로 읽히므로 'SLOPE 1:10' 처럼 띄운 글자는 쓰지 않음 — 'SLOPE1:10'·'1:10' 은 됨)
(defun ed:SLD:ask-slope (cfg kws / s k done kw)
  (while (not done)
    (initget 128 (if kws "O" ""))
    (setq s (getkword (strcat "\n경사 입력 — 숫자 = 각도, 30% = 퍼센트, 1:10 = 비례"
                              (if kws " 또는 [객체 선택(O)]" "")
                              " <" (ed:c1:cfg-get cfg "slope") ">: ")))
    (cond
      ((or (null s) (= (vl-string-trim " " s) "")) (setq done T))
      ((and kws (= s "O")) (setq kw s done T))
      ((setq k (ed:SLD:parse s))
        (setq cfg (ed:c1:cfg-set cfg "slope" (vl-string-trim " " s)) done T)
        (ed:c1:cfg-save "ED_SLD" cfg))
      (T (ed:c1:say "  → 읽을 수 없는 경사입니다. 예) 16.7  30%  1:10  (각도는 90도 미만, 0 은 안 됨)"))))
  (ed:c1:say (strcat "  → 경사 " (ed:SLD:show (ed:SLD:parse (ed:c1:cfg-get cfg "slope")))))
  (list cfg kw)
)
(defun ed:SLD:ask-th (cfg / v)
  (initget 6)
  (setq v (getreal (strcat "\n문자 높이 <" (ed:SLD:num (ed:SLD:th cfg) 4) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "th" (ed:SLD:num v 6))) (ed:c1:cfg-save "ED_SLD" cfg)))
  cfg
)
;;; 놓을 점 (기준점 b 에서 고무줄), Enter = nil
(defun ed:SLD:place (msg b) (getpoint b msg))

;;; 비례 뒷자리 수 묻기 (0.1.3) — '비례 ○:10 의 뒷자리 수 <10>', Enter = 10 (기억하지 않음)
(defun ed:SLD:ask-base (/ v)
  (initget 6)
  (setq v (getreal (strcat "\n비례 ○:" (ed:SLD:num ed:SLD:*base* 4) " 의 뒷자리 수 <" (ed:SLD:num ed:SLD:*base* 4) ">: ")))
  (cond (v) (ed:SLD:*base*))
)

;;; 선택한 선에 지금 방식 kw 로 하나 (R·A·P = 그 형식 문자, S = 기호) → 'text / 'sym / nil (안 되는 객체)
(defun ed:SLD:obj-opt (kw sel cfg / r q b)
  (if (setq r (ed:SLD:pick sel))
    (if (= kw "S")
      (progn
        (setq b (ed:SLD:ask-base))
        (setq q (ed:SLD:place "\n기호 위치 — 선 위나 아래쪽 점 <선 가운데 위>: " (ed:SLD:mid (car (car r)) (cadr (car r)))))
        (ed:SLD:put-sym (car r) (cadr r) q b cfg)
        'sym)
      (progn
        (if (= kw "R") (setq b (ed:SLD:ask-base)))
        (setq q (ed:SLD:place "\n문자 위치 <선 가운데 위>: " (ed:SLD:mid (car (car r)) (cadr (car r)))))
        (if (ed:SLD:put-label (car r) (cadr r) q (cdr (assoc kw ed:SLD:*fmt-kw*)) b cfg) 'text))))
)

;;; 객체 선택(O) 줄 (0.1.3): 바로 선을 선택(선택 상자) — 지금 방식으로 처리, 옵션으로 방식 바꿈
;;;  '[ED_SLD 객체 · 비례 · 문자 높이 150] 선 선택 또는 [비례(R)/각도(A)/퍼센트(P)/기호(S)/문자 높이(H)] <돌아가기>'
;;;  방식은 O 를 고를 때마다 비례로 시작. 빈 곳 클릭 = 다시 물음, Enter = 첫 점 줄로 돌아감
;;;  → (cfg 문자수 기호수)
(setq ed:SLD:*modes* '(("R" . "비례") ("A" . "각도") ("P" . "퍼센트") ("S" . "기호")))
(defun ed:SLD:obj-menu (cfg / run mode sel r nt ns)
  (setq run T nt 0 ns 0 mode "R")
  (while run
    (setvar "ERRNO" 0)
    (initget "R A P S H")
    (setq sel (entsel (strcat "\n[ED_SLD 객체 · " (cdr (assoc mode ed:SLD:*modes*)) " · 문자 높이 " (ed:SLD:num (ed:SLD:th cfg) 4)
                              "] 선 선택 또는 [비례(R)/각도(A)/퍼센트(P)/기호(S)/문자 높이(H)] <돌아가기>: ")))
    (cond
      ((and (null sel) (= (getvar "ERRNO") 7)) (ed:c1:say "  → 선택한 객체가 없습니다."))
      ((null sel) (setq run nil))
      ((= sel "H") (setq cfg (ed:SLD:ask-th cfg)))
      ((= (type sel) 'STR) (setq mode sel))
      (T (setq r (ed:SLD:obj-opt mode sel cfg))
         (cond ((= r 'text) (setq nt (1+ nt))) ((= r 'sym) (setq ns (1+ ns)))))))
  (list cfg nt ns)
)

;;; ---------- 명령 ----------
(defun c:ED_SLD (/ *error* st cfg k run p q e r n nt ns)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SLD] 오류: " msg)))
    (princ))
  (setq cfg (ed:SLD:load))
  (setq st (ed:c1:begin '("CMDECHO" "DIMZIN" "AUTOSNAP" "POLARMODE" "POLARADDANG" "AUPREC" "ORTHOMODE")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq n 0 nt 0 ns 0 run T)
  ;; 시작 줄: 경사 또는 [객체 선택(O)] (O 를 고르면 지난 경사 그대로 객체 줄부터, 0.1.2)
  (setq r (ed:SLD:ask-slope cfg T) cfg (car r) p (cadr r) k (ed:SLD:parse (ed:c1:cfg-get cfg "slope")))
  (ed:SLD:track k)
  (while run
    (if (null p)
      (progn
        (initget "G O")
        (setq p (getpoint (strcat "\n[ED_SLD 경사 " (ed:c1:cfg-get cfg "slope")
                                  "] 첫 점 또는 [경사(G)/객체 선택(O)] <끝>: ")))
        (if (null p) (setq run nil))))
    (cond
      ((null p) nil)
      ((= p "G") (setq cfg (car (ed:SLD:ask-slope cfg nil)) k (ed:SLD:parse (ed:c1:cfg-get cfg "slope"))) (ed:SLD:track k))
      ((= p "O")
        (setq r (ed:SLD:obj-menu cfg) cfg (car r) nt (+ nt (cadr r)) ns (+ ns (caddr r))))
      (T
        (setq q (getpoint p "\n끝점 (경사 방향 추적, 추적선 위에서 길이 입력 가능): "))
        (cond
          ((null q) nil)
          ((setq e (ed:SLD:end-pt p q k))
            (if (ed:SLD:line p e (getvar "CLAYER")) (setq n (1+ n))))
          (T (ed:c1:say "  → 길이가 0 입니다.")))))
    (setq p nil))
  (ed:c1:say (strcat "[ED_SLD] 경사선 " (itoa n) "개 · 경사 문자 " (itoa nt) "개 · 경사 기호 " (itoa ns) "개"))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 경사선 로드 완료 — 명령: ED_SLD")
(princ)
