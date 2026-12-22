;;;@ID        ED_TSE
;;;@이름      문자 공백 제거
;;;@분류      Text
;;;@명령      ED_TSE
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.2 설정 재분류(지침 4.4) — 지우는 방식은 이번 실행에만(실행마다 모두 지우기), 선택 질문에 현재 설정 표시
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 문자의 공백을 지웁니다. (관리자 TSE 리습 대체)
;;; 사용법 : ED_TSE → 문자 선택 (미리 골라 두어도 됨) → 바로 처리 → 계속 선택 …
;;;          처리한 뒤 빈 상태 Enter = 끝. 아무것도 처리하지 않고 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 지우는 방식(설정): 모두 지우기(기본) / 앞뒤만 지우기 / 여러 칸 공백을 한 칸으로
;;;          반각 공백, 전각 공백(　), MTEXT의 줄바꿈 없는 공백을 모두 공백으로 봅니다.
;;;          MTEXT·다중지시선은 글꼴 이름 같은 서식 코드 안의 공백은 건드리지 않습니다.
;;;          앞뒤만 지우기는 여러 줄 문자의 줄마다 적용합니다.
;;; 대상   : TEXT, MTEXT, 다중지시선 문자, 블록 속성(블록을 하나씩 클릭하면 그 블록의 모든 속성)
;;;          창으로 선택된 블록은 제외합니다 (표제란 속성이 한꺼번에 바뀌는 것을 막기 위해).
;;; 기억   : 기억하지 않음 — 실행마다 모두 지우기로 시작 (바꾼 방식은 그 실행 동안만)
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TSE: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TSE — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  mode : all = 모두 지우기 / trim = 앞뒤만 지우기 / one = 여러 칸 공백을 한 칸으로
(setq ed:TSE:*defaults* '(("mode" . "all")))

;;; 공백으로 보는 글자: 반각, 전각(U+3000)
(setq ed:TSE:*spaces* '(" " "　"))

;;; 대상 선택 필터: 문자·다중행 문자·다중지시선, 그리고 속성이 있는 블록
(setq ed:TSE:*filter*
  '((-4 . "<OR")
      (0 . "TEXT,MTEXT,MULTILEADER")
      (-4 . "<AND") (0 . "INSERT") (66 . 1) (-4 . "AND>")
    (-4 . "OR>")))

;;; ---------- 글자 나누기 ----------
;;; 결과: ((종류 . 글자) ...)  종류 CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; 한 줄 문자(TEXT·한 줄 속성): 글자마다 나눈다
(defun ed:TSE:tok-single (s / out i c)
  (setq out nil i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i)
          out (cons (cons (if (member c ed:TSE:*spaces*) 'SP 'CH) c) out)))
  (reverse out)
)

;;; ; 까지의 길이 (i 위치의 \ 부터). 없으면 끝까지
(defun ed:TSE:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 한 덩어리(CODE)로 묶어 공백을 건드리지 않게 한다
(defun ed:TSE:tok-mtext (s / out i n c d len kind)
  (setq out nil i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1) d (substr s (1+ i) 1))
    (cond
      ((and (= c "\\") (< i n))
        (cond
          ((= d "P") (setq kind 'BR len 2))
          ((= d "~") (setq kind 'SP len 2))
          ((member d '("\\" "{" "}")) (setq kind 'CH len 2))
          ((member (strcase (substr s (1+ i) 2)) '("U+")) (setq kind 'CH len 7))
          ((member (strcase (substr s (1+ i) 2)) '("M+")) (setq kind 'CH len 8))
          ((= d "S") (setq kind 'CH len (ed:TSE:to-semi s i)))
          ((member d '("F" "f" "H" "h" "C" "c" "T" "t" "Q" "q" "W" "w" "A" "a" "p"))
            (setq kind 'CODE len (ed:TSE:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c ed:TSE:*spaces*) (setq kind 'SP len 1))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

;;; ---------- 공백 지우기 ----------

;;; 한 줄(줄바꿈 없는 토막)의 앞뒤 공백 지우기. 서식 코드는 건너뛰며 본다
(defun ed:TSE:trim-line (toks / out i fi la)
  ;; 처음·마지막 보이는 글자의 위치
  (setq i 0 fi nil la nil)
  (foreach tk toks
    (if (eq (car tk) 'CH) (progn (if (null fi) (setq fi i)) (setq la i)))
    (setq i (1+ i)))
  (setq out nil i 0)
  (foreach tk toks
    (if (not (and (eq (car tk) 'SP) (or (null fi) (< i fi) (> i la))))
      (setq out (cons tk out)))
    (setq i (1+ i)))
  (reverse out)
)

;;; 토큰 목록에 지우는 방식 적용
(defun ed:TSE:clean (toks mode / out line prev)
  (cond
    ((= mode "all")
      (vl-remove-if '(lambda (tk) (eq (car tk) 'SP)) toks))
    ((= mode "one")
      ;; 공백이 이어지면 첫 공백만 남긴다 (서식 코드는 사이에 있어도 이어진 것으로 봄)
      (setq out nil prev nil)
      (foreach tk toks
        (cond
          ((and (eq (car tk) 'SP) prev) nil)
          (T (setq out (cons tk out))
             (cond ((eq (car tk) 'SP) (setq prev T))
                   ((eq (car tk) 'CODE) nil)
                   (T (setq prev nil))))))
      (reverse out))
    (T
      ;; 앞뒤만: 줄바꿈으로 나눠 줄마다 적용
      (setq out nil line nil)
      (foreach tk toks
        (if (eq (car tk) 'BR)
          (setq out (append out (ed:TSE:trim-line (reverse line)) (list tk)) line nil)
          (setq line (cons tk line))))
      (append out (ed:TSE:trim-line (reverse line)))))
)

(defun ed:TSE:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)

;;; ---------- 객체 보조 (ED_TC와 같은 방식) ----------

(defun ed:TSE:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

(defun ed:TSE:mtext-attrib-p (obj)
  (and obj (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list obj)) :vlax-true))
)

;;; 다중지시선이 문자 내용인가 (acMTextContent = 2)
(defun ed:TSE:mleader-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)

;;; ---------- 처리 ----------

;;; 객체 1개: 'done(바뀜) / 'same(공백 없음) / 'skip(잠긴 레이어) / 'fail.  owner = 속성의 블록
(defun ed:TSE:apply-one (e owner mode / obj typ old new mt r)
  (setq typ (cdr (assoc 0 (entget e))) obj (ed:TSE:obj e))
  (cond
    ((or (ed:c1:locked-p e) (and owner (ed:c1:locked-p owner))) 'skip)
    ((null obj) 'fail)
    ((and (= typ "MULTILEADER") (not (ed:TSE:mleader-text-p obj))) 'same)
    (T
      (setq old (vl-catch-all-apply 'vla-get-TextString (list obj)))
      (if (or (vl-catch-all-error-p old) (/= (type old) 'STR))
        'fail
        (progn
          (setq mt (or (member typ '("MTEXT" "MULTILEADER"))
                       (and (= typ "ATTRIB") (ed:TSE:mtext-attrib-p obj)))
                new (ed:TSE:join (ed:TSE:clean (if mt (ed:TSE:tok-mtext old) (ed:TSE:tok-single old)) mode)))
          (cond
            ((= new old) 'same)
            ((= (vl-string-trim " " new) "") 'same)   ; 내용이 모두 공백이면 지우지 않음 (보이지 않는 문자 방지)
            ((vl-catch-all-error-p (setq r (vl-catch-all-apply 'vla-put-TextString (list obj new)))) 'fail)
            (T
              (if owner (vl-catch-all-apply 'vla-Update (list (ed:TSE:obj owner))))
              'done))))))
)

;;; 선택 세트의 i번째가 '클릭'으로 선택됐는가
(defun ed:TSE:picked-p (ss i / info)
  (setq info (car (ssnamex ss i)))
  (and info (= (car info) 1))
)

;;; 건수 더하기: cnt = (처리 건너뜀 실패 공백없음 제외)
(defun ed:TSE:count (cnt r)
  (mapcar '+ cnt
    (cond ((eq r 'done) '(1 0 0 0 0))
          ((eq r 'skip) '(0 1 0 0 0))
          ((eq r 'fail) '(0 0 1 0 0))
          ((eq r 'same) '(0 0 0 1 0))
          (T '(0 0 0 0 1))))
)

;;; 선택 세트 처리
(defun ed:TSE:apply-ss (ss mode / i e cnt atts)
  (setq i 0 cnt (list 0 0 0 0 0))
  (repeat (sslength ss)
    (setq e (ssname ss i))
    (if (= (cdr (assoc 0 (entget e))) "INSERT")
      ;; 블록: 클릭한 경우에만 그 블록의 모든 속성. 창 선택이면 제외
      (if (ed:TSE:picked-p ss i)
        (progn
          (setq atts (vl-catch-all-apply 'vlax-invoke (list (ed:TSE:obj e) 'GetAttributes)))
          (if (vl-catch-all-error-p atts) (setq atts nil))
          (foreach a atts
            (setq cnt (ed:TSE:count cnt (ed:TSE:apply-one (vlax-vla-object->ename a) e mode)))))
        (setq cnt (ed:TSE:count cnt 'out)))
      (setq cnt (ed:TSE:count cnt (ed:TSE:apply-one e nil mode))))
    (setq i (1+ i)))
  cnt
)

;;; ---------- 설정 ----------

(defun ed:TSE:mode-label (cfg / m)
  (setq m (ed:c1:cfg-get cfg "mode"))
  (cond ((= m "trim") "앞뒤만 지우기") ((= m "one") "여러 칸 공백을 한 칸으로") (T "모두 지우기"))
)

(defun ed:TSE:settings (cfg / kw)
  (initget "A T O")
  (setq kw (getkword (strcat "\n공백 지우는 방식 [모두(A)/앞뒤만(T)/여러 칸 공백을 한 칸으로(O)] <"
                             (ed:TSE:mode-label cfg) ">: ")))
  (if kw
    (progn
      (setq cfg (ed:c1:cfg-set cfg "mode" (cond ((= kw "T") "trim") ((= kw "O") "one") (T "all"))))))
  (ed:c1:say (strcat "  지우는 방식: " (ed:TSE:mode-label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TSE (/ *error* st cfg run ss first kw cnt tot)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TSE] 오류: " msg)))
    (princ))
  (setq cfg ed:TSE:*defaults*)   ; 지우는 방식은 이번 실행에만 — 실행마다 모두 지우기 (지침 4.4)
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq tot (list 0 0 0 0 0) run T first T)
  (ed:c1:say (strcat "[ED_TSE] 문자 공백 제거 — " (ed:TSE:mode-label cfg)))
  (while run
    ;; 처음 한 번은 미리 골라 둔 선택을 쓴다
    (setq ss (if first (ssget "_I" ed:TSE:*filter*)))
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say (strcat "[ED_TSE] 문자 선택 (" (ed:TSE:mode-label cfg) ") — 블록 속성은 블록을 하나씩 클릭 (빈 상태 Enter = "
                           (if (> (car tot) 0) "끝내기" "설정·종료 메뉴") ")"))
        (setq ss (ssget ed:TSE:*filter*))))
    (setq first nil)
    (cond
      (ss
        (setq cnt (ed:TSE:apply-ss ss (ed:c1:cfg-get cfg "mode"))
              tot (mapcar '+ tot cnt))
        (ed:c1:say (strcat "  → 바꿈 " (itoa (car cnt))
                           (if (> (nth 3 cnt) 0) (strcat ", 공백 없음 " (itoa (nth 3 cnt))) "")
                           (if (> (cadr cnt) 0) (strcat ", 잠긴 레이어 " (itoa (cadr cnt))) "")
                           (if (> (caddr cnt) 0) (strcat ", 실패 " (itoa (caddr cnt))) "")))
        (if (> (nth 4 cnt) 0)
          (ed:c1:say (strcat "  창 선택에 걸린 블록 " (itoa (nth 4 cnt))
                             "개는 제외했습니다 (속성은 블록을 하나씩 클릭)"))))
      ((> (car tot) 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TSE:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TSE" (car tot) (cadr tot) (caddr tot))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 공백 제거 로드 완료 — 명령: ED_TSE")
(princ)
