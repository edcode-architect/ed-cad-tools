;;;@ID        ED_TJ
;;;@이름      문자 합치기
;;;@분류      Text
;;;@명령      ED_TJ
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 승인 2026-11-18 '지금 모두 올림' — 자동 시험 통과, 화면은 쓰면서 확인)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 SMK)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.1.3 주석만 바꿈 - ED_LX → ED_LFF (기능 ID 변경, 동작 같음, 관리자 2026-11-08) / 0.1.2 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 선택 질문에 현재 사이 글자 표시 (지침 4.4, 설정 기억은 그대로)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 여러 문자를 클릭한 순서대로 하나로 합칩니다.
;;; 사용법 : ED_TJ → 문자를 하나씩 클릭(점선 표시) → Enter = 합치기 → 다음 묶음 …
;;;          합친 뒤 빈 상태 Enter = 끝. 아무것도 합치지 않고 Enter → [설정 변경(S)/종료(X)] 메뉴
;;; 결과   : 첫 번째 문자에 내용을 합치고 나머지 문자는 지웁니다.
;;;          첫 문자의 위치·특성·자리맞추기를 그대로 씁니다.
;;; 사이 글자: 설정에서 공백 한 칸(기본) / 붙이기 / 직접 입력(예: - , / 등)
;;; 대상   : TEXT, MTEXT (블록 안 문자·속성·치수는 제외)
;;; 서식   : 첫 문자가 MTEXT면 다른 MTEXT의 서식은 그대로, TEXT를 합치면 서식 기호가 글자로 들어감.
;;;          첫 문자가 TEXT면 MTEXT의 서식을 지우고 여러 줄은 공백으로 이어 붙입니다.
;;; 기억   : 사이 글자는 다음 실행 때도 유지되고, 선택 질문에 항상 보입니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TJ: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TJ — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;  sep   : 문자 사이에 넣을 글자 (빈 값 = 붙이기)
;;;  lines : 여러 줄 MTEXT를 한 줄 문자에 넣을 때 — "join" 공백으로 이어 붙이기 (ED_TC 함수가 씀)
(setq ed:TJ:*defaults* '(("sep" . " ") ("lines" . "join")))

;;; 명령창에 내용을 보여 줄 최대 글자 수
(setq ed:TJ:*show-max* 40)

;;; ---------- ED_TC 0.2.0에서 복사한 보조 함수 (함수 이름의 ed:TC: 를 ed:TJ: 로만 바꿈) ----------

;;; s 안의 old 를 모두 new 로 바꾼다
(defun ed:TJ:replace (s old new / pos out)
  (setq out "")
  (while (setq pos (vl-string-search old s))
    (setq out (strcat out (substr s 1 pos) new)
          s (substr s (+ pos 1 (strlen old)))))
  (strcat out s)
)

;;; 긴 내용은 줄여서 보여 준다
(defun ed:TJ:short (s)
  (if (> (strlen s) ed:TJ:*show-max*)
    (strcat (substr s 1 ed:TJ:*show-max*) "…")
    s)
)

;;; MTEXT 서식 코드를 지우고 보이는 글자만 남긴다.
;;; 줄바꿈(\P, 단 나누기 \N)은 sep 로 바꾼다. \U+XXXX 같은 글자 코드는 그대로 둔다
;;; (한 줄 문자 TEXT도 같은 코드를 알아듣기 때문).
(defun ed:TJ:plain (s sep / out i n c d j)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "\\") (< i n))
        (setq d (substr s (1+ i) 1))
        (cond
          ;; \\ \{ \} → 글자 그대로
          ((member d '("\\" "{" "}")) (setq out (strcat out d) i (+ i 2)))
          ;; 줄바꿈
          ((member d '("P" "N")) (setq out (strcat out sep) i (+ i 2)))
          ;; 줄바꿈 없는 공백
          ((= d "~") (setq out (strcat out " ") i (+ i 2)))
          ;; 밑줄·윗줄·취소선 켜기/끄기
          ((member d '("L" "l" "O" "o" "K" "k")) (setq i (+ i 2)))
          ;; 겹쳐 쓰기 \S위^아래; → 위/아래
          ((= d "S")
            (setq j (vl-string-search ";" s i))
            (if j
              (setq out (strcat out (vl-string-translate "^#" "//" (substr s (+ i 2) (- j i 1))))
                    i (+ j 2))
              (setq i (1+ n))))
          ;; 글꼴·높이·색·자간·기울기·폭·정렬·문단 서식 — ; 까지 지운다
          ((member d '("F" "f" "H" "h" "C" "c" "T" "t" "Q" "q" "W" "w" "A" "a" "p"))
            (setq j (vl-string-search ";" s i))
            (setq i (if j (+ j 2) (1+ n))))
          ;; 그 밖(\U+ 등)은 그대로 둔다
          (T (setq out (strcat out c d) i (+ i 2)))))
      ;; 서식 묶음 괄호는 지운다
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)

;;; 한 줄 문자 내용을 MTEXT에 넣을 때: \ { } 가 서식으로 읽히지 않게 막는다
;;; (\U+XXXX, \M+ 글자 코드는 두 쪽 모두 같은 뜻이므로 그대로 둔다)
(defun ed:TJ:esc (s / out i n c)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((= c "\\")
        (if (member (substr s (1+ i) 2) '("U+" "u+" "M+" "m+"))
          (setq out (strcat out c))
          (setq out (strcat out "\\\\"))))
      ((= c "{") (setq out (strcat out "\\{")))
      ((= c "}") (setq out (strcat out "\\}")))
      (T (setq out (strcat out c))))
    (setq i (1+ i)))
  out
)

(defun ed:TJ:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; 여러 줄 속성(MText 속성)인가
(defun ed:TJ:mtext-attrib-p (obj)
  (and obj (eq (vl-catch-all-apply 'vla-get-MTextAttribute (list obj)) :vlax-true))
)

;;; 다중지시선이 문자 내용(블록 내용이 아님)인가  (acMTextContent = 2)
(defun ed:TJ:mleader-text-p (obj / r)
  (setq r (if obj (vl-catch-all-apply 'vla-get-ContentType (list obj))))
  (and r (not (vl-catch-all-error-p r)) (= r 2))
)

;;; 문자 내용 읽기: 객체 속성(TextString)이 우선, 안 되면 도면 자료(그룹 3·1)에서 읽는다
;;; (250자가 넘는 MTEXT는 그룹 3에 앞부분이 나뉘어 들어 있음)
(defun ed:TJ:get-str (obj ed / r out)
  (setq r (if obj (vl-catch-all-apply 'vla-get-TextString (list obj))))
  (if (and r (not (vl-catch-all-error-p r)) (= (type r) 'STR))
    r
    (progn
      (setq out "")
      (foreach p ed (if (= (car p) 3) (setq out (strcat out (cdr p)))))
      (strcat out (cond ((cdr (assoc 1 ed))) (""))))))

;;; 대상 종류에 맞춰 넣을 내용을 만든다
(defun ed:TJ:text-for (src tkind cfg / s pos)
  (cond
    ((eq tkind 'MTEXT)
      (if (eq (car src) 'MTEXT) (cadr src) (ed:TJ:esc (cadr src))))
    ((eq (car src) 'SINGLE) (cadr src))
    (T
      (setq s (ed:TJ:plain (cadr src) "\n"))
      (if (= (ed:c1:cfg-get cfg "lines") "first")
        (if (setq pos (vl-string-search "\n" s)) (substr s 1 pos) s)
        (ed:TJ:replace s "\n" " "))))
)

;;; ---------- 점선 표시 ----------
;;; 고른 문자를 점선(하이라이트)으로 표시(mode 3)하거나 지운다(mode 4). 항상 nil을 돌려줌
;;;  블록·외부참조 안 문자와 속성은 도면에 놓인 바깥 블록을 표시합니다 (ED_LFF와 같은 방식)
(defun ed:TJ:hl (e mode)
  (if (and e (entget e)) (redraw e mode))
  nil
)


;;; ---------- 설정 ----------

(defun ed:TJ:sep-label (cfg / s)
  (setq s (ed:c1:cfg-get cfg "sep"))
  (cond ((= s "") "붙이기") ((= s " ") "공백 한 칸") (T (strcat "'" s "'")))
)

(defun ed:TJ:settings (cfg / kw s)
  (initget "S N I")
  (setq kw (getkword (strcat "\n문자 사이 글자 [공백 한 칸(S)/붙이기(N)/직접 입력(I)] <"
                             (ed:TJ:sep-label cfg) ">: ")))
  (cond
    ((= kw "S") (setq cfg (ed:c1:cfg-set cfg "sep" " ")))
    ((= kw "N") (setq cfg (ed:c1:cfg-set cfg "sep" "")))
    ((= kw "I")
      (setq s (getstring T "\n사이에 넣을 글자 (공백 포함 가능): "))
      (if (and s (/= s "")) (setq cfg (ed:c1:cfg-set cfg "sep" s)))))
  (ed:c1:cfg-save "ED_TJ" cfg)
  (ed:c1:say (strcat "  사이 글자: " (ed:TJ:sep-label cfg)))
  cfg
)

;;; ---------- 문자 고르기 ----------
;;; 돌려주는 값: ename / 'ENTER(빈 상태 Enter) / nil(다시 고르기)
(defun ed:TJ:pick (msg picked / sel e typ)
  (setvar "ERRNO" 0)
  (setq sel (entsel msg))
  (cond
    ((null sel)
      (if (= (getvar "ERRNO") 52)
        'ENTER
        (progn (ed:c1:say "  선택된 객체가 없습니다. 다시 선택하세요.") nil)))
    ((not (member (setq typ (cdr (assoc 0 (entget (setq e (car sel)))))) '("TEXT" "MTEXT")))
      (ed:c1:say (strcat "  TEXT·MTEXT만 합칠 수 있습니다 (" typ ")."))
      nil)
    ((member e picked)
      (ed:c1:say "  이미 선택한 문자입니다.")
      nil)
    ((ed:c1:locked-p e)
      (ed:c1:say "  잠긴 레이어의 문자입니다. 다른 문자를 선택하세요.")
      nil)
    (T e))
)

;;; ---------- 합치기 ----------
;;; lst = 고른 순서의 ename 목록 (2개 이상). 'done / 'fail
(defun ed:TJ:join-list (lst cfg / first fk out sep o r)
  (setq first (car lst)
        fk (if (= (cdr (assoc 0 (entget first))) "MTEXT") 'MTEXT 'SINGLE)
        sep (ed:c1:cfg-get cfg "sep")
        out "")
  (foreach e lst
    (setq o (ed:TJ:obj e)
          out (strcat out
                      (if (eq e first) "" (if (eq fk 'MTEXT) (ed:TJ:esc sep) sep))
                      (ed:TJ:text-for
                        (list (if (= (cdr (assoc 0 (entget e))) "MTEXT") 'MTEXT 'SINGLE)
                              (ed:TJ:get-str o (entget e)))
                        fk cfg))))
  ;; 첫 문자에 쓰고, 써졌을 때만 나머지를 지운다
  (setq r (vl-catch-all-apply 'vla-put-TextString (list (ed:TJ:obj first) out)))
  (if (vl-catch-all-error-p r)
    'fail
    (progn
      (foreach e (cdr lst) (entdel e))
      (ed:c1:say (strcat "  → \"" (ed:TJ:short (ed:TJ:plain out " ")) "\" (" (itoa (length lst)) "개 합침)"))
      'done))
)

;;; ---------- 명령 ----------
(defun c:ED_TJ (/ *error* st cfg run picked p kw r done fail)
  (defun *error* (msg)
    (foreach e picked (ed:TJ:hl e 4))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TJ] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_TJ" ed:TJ:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "ERRNO")))
  (setvar "CMDECHO" 0)
  (setq done 0 fail 0 run T picked nil)
  (ed:c1:say (strcat "[ED_TJ] 문자 합치기 — 사이 글자: " (ed:TJ:sep-label cfg)))
  (while run
    (setq p (ed:TJ:pick
              (strcat "\n[ED_TJ] " (itoa (1+ (length picked))) "번째 문자 선택 (사이 글자: " (ed:TJ:sep-label cfg) ") (Enter = "
                      (cond ((> (length picked) 1) "합치기")
                            ((= (length picked) 1) "선택한 것 취소")
                            ((> done 0) "끝내기")
                            (T "설정·종료 메뉴"))
                      "): ")
              picked))
    (cond
      ((null p) nil)
      ((/= p 'ENTER)
        (setq picked (append picked (list p)))
        (ed:TJ:hl p 3))
      ;; Enter
      ((> (length picked) 1)
        (foreach e picked (ed:TJ:hl e 4))
        (setq r (ed:TJ:join-list picked cfg) picked nil)
        (if (eq r 'done) (setq done (1+ done)) (setq fail (1+ fail))))
      ((= (length picked) 1)
        (ed:TJ:hl (car picked) 4)
        (setq picked nil)
        (ed:c1:say "  하나만 선택해 합치지 않았습니다. 다시 선택하세요."))
      ((> done 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S") (setq cfg (ed:TJ:settings cfg)) (setq run nil)))))
  (ed:c1:report "ED_TJ" done 0 fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 문자 합치기 로드 완료 — 명령: ED_TJ")
(princ)
