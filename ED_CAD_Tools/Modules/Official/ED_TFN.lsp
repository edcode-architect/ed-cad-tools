;;;@ID        ED_TFN
;;;@이름      빠진 글꼴 바꾸기
;;;@분류      Text
;;;@명령      ED_TFN
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-28)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 기능 이름만 바꿈 - '없는 글꼴 일괄 수정' → '빠진 글꼴 바꾸기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성 — 없는 글꼴 스타일만 SHX→romans+whgtxt, TTF→malgun.ttf, 큰글꼴만 없으면 whgtxt, MTEXT 안 없는 \F 코드 삭제
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 이 PC에 없는 글꼴을 쓴 문자 스타일을 찾아 대체 글꼴로 한꺼번에 바꿉니다 (다른 사무소 도면을 열었을 때).
;;; 사용법 : ED_TFN → 없는 글꼴 목록 표시 → 고칠까요? [예(Y)/아니오(N)/설정(S)] <예> → 바뀜
;;; 바꾸는 규칙 (설정 S에서 바꾸면 기억)
;;;   글꼴이 없는 SHX 스타일  → romans.shx + 큰글꼴 whgtxt.shx
;;;   글꼴이 없는 TTF 스타일  → malgun.ttf (맑은 고딕), 큰글꼴 없음
;;;   큰글꼴만 없는 스타일    → 큰글꼴만 whgtxt.shx
;;;   글꼴이 있는 스타일은 건드리지 않습니다.
;;; MTEXT  : 도면의 MTEXT·다중지시선 안에 따로 지정된 SHX 글꼴 코드(\F이름;) 중 없는 글꼴 코드만 지웁니다.
;;;          지운 부분은 스타일 글꼴로 보입니다. TTF 글꼴 이름 코드(\f이름|…;)는 파일로 확인할 수 없어 그대로 둡니다.
;;;          잠긴 레이어와 블록 안의 MTEXT는 고치지 않습니다.
;;; 찾는 곳: SHX = CAD 지원 경로(findfile) / TTF = Windows\Fonts, 사용자 글꼴 폴더, CAD 지원 경로
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TFN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TFN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  shx : 없는 SHX 대체 / big : 큰글꼴 대체 / ttf : 없는 TTF 대체
(setq ed:TFN:*defaults* '(("shx" . "romans.shx") ("big" . "whgtxt.shx") ("ttf" . "malgun.ttf")))
;;; ---------- 글자 나누기 (ED_TN에서 복사, 접두사만 바꿈) ----------
;;; 결과: ((종류 . 글자) ...)  CH=보이는 글자, SP=공백, BR=줄바꿈, CODE=서식 코드

;;; 한 줄 문자(TEXT·한 줄 속성): %%c·%%d·%%p·%%nnn, \U+XXXX 는 한 덩어리
(defun ed:TFN:tok-single (s / out i n c len)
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

;;; ; 까지의 길이 (i 위치의 \ 부터). 없으면 끝까지
(defun ed:TFN:to-semi (s i / j)
  (setq j (vl-string-search ";" s i))
  (if j (- (+ j 2) i) (- (1+ (strlen s)) i))
)

;;; MTEXT·다중지시선: 서식 코드는 CODE 한 덩어리
(defun ed:TFN:tok-mtext (s / out i n c d len kind)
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
          ((member d '("S" "F" "f" "H" "h" "C" "c" "T" "t" "Q" "q" "W" "w" "A" "a" "p"))
            (setq kind 'CODE len (ed:TFN:to-semi s i)))
          (T (setq kind 'CODE len 2))))
      ((member c '("{" "}")) (setq kind 'CODE len 1))
      ((member c '(" " "　")) (setq kind 'SP len 1))
      ((and (= c "%") (= d "%") (< (1+ i) n))
        (setq kind 'CH len (if (wcmatch (substr s (+ i 2) 3) "###") 5 3)))
      (T (setq kind 'CH len 1)))
    (setq out (cons (cons kind (substr s i len)) out) i (+ i len)))
  (reverse out)
)

(defun ed:TFN:join (toks / s)
  (setq s "")
  (foreach tk toks (setq s (strcat s (cdr tk))))
  s
)


;;; ---------- 글꼴 파일 찾기 ----------
(defun ed:TFN:ext-of (f / p)
  (setq p (vl-filename-extension f))
  (if p (strcase p) "")
)

(defun ed:TFN:ttf-p (f) (member (ed:TFN:ext-of f) '(".TTF" ".TTC" ".OTF")))

;;; 글꼴 파일이 이 PC에 있는가 (빈 이름은 '있음'으로 봄)
(defun ed:TFN:have (f / win loc)
  (cond
    ((or (null f) (= f "")) T)
    ((ed:TFN:ttf-p f)
      (setq win (getenv "WINDIR") loc (getenv "LOCALAPPDATA"))
      (or (findfile f)
          (and win (findfile (strcat win "\\Fonts\\" (vl-filename-base f) (vl-filename-extension f))))
          (and loc (findfile (strcat loc "\\Microsoft\\Windows\\Fonts\\" (vl-filename-base f) (vl-filename-extension f))))))
    ((= (ed:TFN:ext-of f) "") (or (findfile f) (findfile (strcat f ".shx"))))
    (T (findfile f)))
)

;;; ---------- 문자 스타일 ----------
;;; 고칠 스타일 목록: ((이름 글꼴 큰글꼴 글꼴없음 큰글꼴없음) ...)
(defun ed:TFN:scan-styles (/ r out nm f b)
  (setq out nil r (tblnext "STYLE" T))
  (while r
    (setq nm (cdr (assoc 2 r)) f (cdr (assoc 3 r)) b (cdr (assoc 4 r)))
    ;; 모양 파일(선종류용) 스타일은 제외
    (if (and nm (/= nm "") (= 0 (logand 1 (cdr (assoc 70 r)))))
      (if (or (not (ed:TFN:have f)) (not (ed:TFN:have b)))
        (setq out (cons (list nm f b (not (ed:TFN:have f)) (not (ed:TFN:have b))) out))))
    (setq r (tblnext "STYLE")))
  (reverse out)
)

;;; 스타일 하나 고치기 → T / nil
(defun ed:TFN:fix-style (it cfg / nm f b nf nb ed o r)
  (setq nm (nth 0 it) f (nth 1 it) b (nth 2 it))
  (cond
    ((and (nth 3 it) (ed:TFN:ttf-p f)) (setq nf (ed:c1:cfg-get cfg "ttf") nb ""))
    ((nth 3 it) (setq nf (ed:c1:cfg-get cfg "shx")
                      nb (if (or (= b "") (nth 4 it)) (ed:c1:cfg-get cfg "big") b)))
    (T (setq nf f nb (ed:c1:cfg-get cfg "big"))))
  ;; TTF 대체에는 큰글꼴을 붙이지 않음
  (if (ed:TFN:ttf-p nf) (setq nb ""))
  ;; 1차: 문자 스타일 표 직접 수정 (entmod)
  (setq ed (entget (tblobjname "STYLE" nm)))
  (setq ed (subst (cons 3 nf) (assoc 3 ed) ed))
  (setq ed (if (assoc 4 ed) (subst (cons 4 nb) (assoc 4 ed) ed) (append ed (list (cons 4 nb)))))
  (setq r (entmod ed))
  ;; 2차: 안 되면 ActiveX
  (if (not r)
    (progn
      (setq o (vl-catch-all-apply 'vla-Item
                (list (vla-get-TextStyles (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p o))
        (setq r (and (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-FontFile (list o nf))))
                     (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-BigFontFile (list o nb))))))))
  )
  (if r (list nm f b nf nb))
)

;;; ---------- MTEXT 안 SHX 글꼴 코드 ----------
;;; \F이름; 또는 \F이름,큰글꼴; (| 뒤는 옵션) 코드에 없는 파일이 있으면 T
(defun ed:TFN:bad-fcode-p (c / s p parts ok)
  (if (and (> (strlen c) 2) (= (substr c 1 2) "\\F"))
    (progn
      (setq s (substr c 3) s (vl-string-right-trim ";" s)
            p (vl-string-search "|" s))
      (if p (setq s (substr s 1 p)))
      (setq ok T)
      (foreach nm (ed:TFN:split s ",") (if (not (ed:TFN:have nm)) (setq ok nil)))
      (not ok)))
)

(defun ed:TFN:split (s d / out p)
  (setq out nil)
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 2))))
  (reverse (cons s out))
)

;;; 문자열에서 없는 \F 코드 지우기 → (새 문자열 지운개수)
(defun ed:TFN:clean (s / out n)
  (setq out "" n 0)
  (foreach tk (ed:TFN:tok-mtext s)
    (if (and (eq (car tk) 'CODE) (ed:TFN:bad-fcode-p (cdr tk)))
      (setq n (1+ n))
      (setq out (strcat out (cdr tk)))))
  (list out n)
)

;;; 도면의 MTEXT·다중지시선 훑기 → ((ename 새문자열 지운개수) ...) / 잠긴 레이어 개수는 ed:TFN:*locked*
(defun ed:TFN:scan-mtext (/ ss i e o s r out)
  (setq out nil ed:TFN:*locked* 0
        ss (ssget "_X" '((0 . "MTEXT,MULTILEADER"))) i 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e))
      (if (and (= (cdr (assoc 0 (entget e))) "MULTILEADER")
               (/= 2 (vl-catch-all-apply 'vla-get-ContentType (list o))))
        nil
        (progn
          (setq s (vl-catch-all-apply 'vla-get-TextString (list o)))
          (if (and (= (type s) 'STR) (vl-string-search "\\F" s))
            (progn
              (setq r (ed:TFN:clean s))
              (if (> (cadr r) 0)
                (if (ed:c1:locked-p e)
                  (setq ed:TFN:*locked* (1+ ed:TFN:*locked*))
                  (setq out (cons (list e (car r) (cadr r)) out))))))))))
  out
)

;;; ---------- 설정 ----------
(defun ed:TFN:load (/ cfg)
  (ed:c1:cfg-load "ED_TFN" ed:TFN:*defaults*)
)

(defun ed:TFN:label (cfg)
  (strcat "SHX → " (ed:c1:cfg-get cfg "shx") " + " (ed:c1:cfg-get cfg "big")
          ", TTF → " (ed:c1:cfg-get cfg "ttf"))
)

;;; 글꼴 파일 이름 묻기 — Enter = 그대로. 이 PC에 없으면 다시
(defun ed:TFN:ask-font (cfg key name / v)
  (setq v (getstring T (strcat "\n" name " <" (ed:c1:cfg-get cfg key) ">: ")))
  (cond
    ((= v "") cfg)
    ((ed:TFN:have v) (ed:c1:cfg-set cfg key v))
    (T (ed:c1:say (strcat "  '" v "' 글꼴 파일을 이 PC에서 찾지 못했습니다. 그대로 둡니다.")) cfg))
)

(defun ed:TFN:settings (cfg / kw)
  (initget "H B T")
  (setq kw (getkword "\n설정 [SHX 대체(H)/큰글꼴 대체(B)/TTF 대체(T)] <SHX 대체>: "))
  (setq cfg (cond ((= kw "B") (ed:TFN:ask-font cfg "big" "큰글꼴 대체 (예: whgtxt.shx)"))
                  ((= kw "T") (ed:TFN:ask-font cfg "ttf" "TTF 대체 (예: malgun.ttf)"))
                  (T (ed:TFN:ask-font cfg "shx" "SHX 대체 (예: romans.shx)"))))
  (ed:c1:cfg-save "ED_TFN" cfg)
  (ed:c1:say (strcat "  " (ed:TFN:label cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_TFN (/ *error* st cfg sty mt kw run done fixed n o)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TFN] 오류: " msg)))
    (princ))
  (setq cfg (ed:TFN:load))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (ed:c1:say (strcat "[ED_TFN] 빠진 글꼴 바꾸기 — " (ed:TFN:label cfg)))
  (setq sty (ed:TFN:scan-styles) mt (ed:TFN:scan-mtext) run T done nil)
  (if (and (null sty) (null mt))
    (progn
      (ed:c1:say "  이 도면에는 없는 글꼴을 쓴 문자 스타일·MTEXT 글꼴 코드가 없습니다.")
      (if (> ed:TFN:*locked* 0)
        (ed:c1:say (strcat "  (잠긴 레이어 MTEXT " (itoa ed:TFN:*locked*) "개에 없는 글꼴 코드 — 잠금을 풀고 다시 실행)")))
      (setq run nil)))
  (while run
    ;; 목록 보여 주기
    (foreach it sty
      (ed:c1:say (strcat "  스타일 " (nth 0 it) " : "
                         (if (nth 3 it) (strcat "글꼴 " (nth 1 it) " 없음") "")
                         (if (and (nth 3 it) (nth 4 it)) ", " "")
                         (if (nth 4 it) (strcat "큰글꼴 " (nth 2 it) " 없음") ""))))
    (if mt (ed:c1:say (strcat "  MTEXT·다중지시선 " (itoa (length mt)) "개 안에 없는 SHX 글꼴 코드")))
    (if (> ed:TFN:*locked* 0)
      (ed:c1:say (strcat "  잠긴 레이어 MTEXT " (itoa ed:TFN:*locked*) "개는 고치지 않습니다.")))
    (ed:c1:say (strcat "  바꿀 글꼴: " (ed:TFN:label cfg)))
    (initget "Y N S")
    (setq kw (getkword "\n고칠까요? [예(Y)/아니오(N)/설정(S)] <예>: "))
    (cond
      ((= kw "S") (setq cfg (ed:TFN:settings cfg)))
      ((= kw "N") (setq run nil))
      (T (setq done T run nil))))
  (if done
    (progn
      (setq fixed 0 n 0)
      (foreach it sty
        (if (setq o (ed:TFN:fix-style it cfg))
          (progn
            (setq fixed (1+ fixed))
            (ed:c1:say (strcat "  " (nth 0 o) " : " (nth 1 o) (if (/= (nth 2 o) "") (strcat " + " (nth 2 o)) "")
                               " → " (nth 3 o) (if (/= (nth 4 o) "") (strcat " + " (nth 4 o)) ""))))
          (ed:c1:say (strcat "  " (nth 0 it) " : 바꾸지 못했습니다."))))
      (foreach it mt
        (if (not (vl-catch-all-error-p
                   (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object (car it)) (cadr it)))))
          (setq n (1+ n))))
      ;; 화면 다시 그리기
      (vl-catch-all-apply 'vla-Regen (list (vla-get-ActiveDocument (vlax-get-acad-object)) acAllViewports))
      (ed:c1:say (strcat "  → 스타일 " (itoa fixed) "개, MTEXT·다중지시선 " (itoa n) "개 고침"))
      (ed:c1:report "ED_TFN" (+ fixed n) ed:TFN:*locked* (- (+ (length sty) (length mt)) fixed n))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 빠진 글꼴 바꾸기 로드 완료 — 명령: ED_TFN")
(princ)
