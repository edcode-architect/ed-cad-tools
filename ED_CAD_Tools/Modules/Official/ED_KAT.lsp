;;;@ID        ED_KAT
;;;@이름      속성을 문자로 분해
;;;@분류      Block
;;;@명령      ED_KAT
;;;@유형      A
;;;@버전      0.1.0
;;;@기준버전  (없음 - 최초)
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 KLH)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.0 처음 만듦 - 속성이 있는 블록을 분해하면서 화면에 보이던 속성 값을 일반 문자로 남김 (관리자 2026-12-24)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 속성이 있는 블록을 분해하면서, 화면에 보이던 속성 값을 일반 문자로 남깁니다.
;;; (CAD 의 EXPLODE 로 분해하면 속성 값이 사라지고 속성 이름(태그)이 나타납니다)
;;; 사용법 : ED_KAT → 블록 선택 (미리 선택해 두어도 됨) → 바로 분해 → 다음 블록 …  빈 상태 Enter = 끝
;;; 문자   : 한 줄 속성 = 단일 행 문자, 여러 줄 속성 = 여러 줄 문자. 글꼴·높이·폭·기울기·정렬·레이어·색은 속성 그대로
;;;          상수 속성도 문자로 남김. 숨은 속성과 빈 값은 남기지 않음
;;; 모양   : 0 레이어 객체는 블록이 놓인 레이어로, ByBlock 색·선종류·선가중치는 블록의 값으로 바꿔 보이던 모양을 지킴
;;; 대상   : 속성이 있는 블록만 (속성 없는 블록은 선택되지 않음). 안에 든 블록은 블록 그대로 남음
;;; 건너뜀 : 잠긴 레이어(블록·속성), 외부참조, 분해 금지 블록(ED_KCH 에서 허용으로 바꿀 수 있음), 배열로 삽입한 블록(MINSERT)
;;; 기억   : 없음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:KAT: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_KAT — 이 아래만 수정합니다
;;; ==========================================================================

;;; 문자로 옮길 때 속성에서 그대로 가져올 공통 값 (레이어·색·선종류·선가중치·선종류 축척·투명도)
(setq ed:KAT:*common* '(8 6 62 420 430 370 48 440))
;;; 단일 행 문자로 옮길 값 (삽입점·높이·회전·폭·기울기·글꼴·뒤집기·정렬·정렬점·방향)
(setq ed:KAT:*text* '(10 40 50 41 51 7 71 72 11 210))
;;; 여러 줄 문자로 옮길 값 (삽입점·높이·폭·자리·방향·글꼴·평면·기울기·줄 간격)
(setq ed:KAT:*mtext* '(10 40 41 71 72 7 210 11 73 44))
;;; 대상: 속성이 있는 블록
(setq ed:KAT:*filter* '((0 . "INSERT") (66 . 1)))

;;; ---------- 보조 ----------
(defun ed:KAT:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:KAT:val (f args / r)
  (setq r (vl-catch-all-apply f args))
  (if (vl-catch-all-error-p r) nil r)
)
;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:KAT:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND")) (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)
(defun ed:KAT:ss-list (ss / i out)
  (if ss (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out
)
(defun ed:KAT:lay-locked-p (nm / r)
  (and (setq r (tblsearch "LAYER" nm)) (= 4 (logand 4 (cdr (assoc 70 r)))))
)
;;; 블록 정의 (이름) / nil
(defun ed:KAT:def (nm)
  (ed:KAT:val 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm))
)
;;; 분해해도 되는 정의인가 (동적 블록은 원래 이름의 정의도 봄)
;;;  vla-Explode 는 분해 금지 설정을 지키지 않으므로 직접 확인 (LT 2027 사전 시험 2026-12-24)
(defun ed:KAT:explodable-p (e / ok nm d)
  (setq ok T)
  (foreach nm (list (cdr (assoc 2 (entget e))) (ed:KAT:val 'vla-get-EffectiveName (list (ed:KAT:obj e))))
    (if (and nm (setq d (ed:KAT:def nm)) (eq (ed:KAT:val 'vla-get-Explodable (list d)) :vlax-false)) (setq ok nil)))
  ok
)
;;; 삽입에 붙은 속성 객체 목록
(defun ed:KAT:atts (e / x d out go)
  (setq x (entnext e) go T)
  (while (and x go)
    (setq d (entget x))
    (cond ((= (cdr (assoc 0 d)) "ATTRIB") (setq out (cons x out)))
          (T (setq go nil)))
    (setq x (entnext x)))
  (reverse out)
)
;;; 속성·속성 정의가 놓인 레이어 가운데 잠긴 것이 있는가 (있으면 태그를 지우지 못함)
(defun ed:KAT:att-locked-p (e / x d hit)
  (foreach x (ed:KAT:atts e) (if (ed:KAT:lay-locked-p (cdr (assoc 8 (entget x)))) (setq hit T)))
  (setq x (tblobjname "BLOCK" (cdr (assoc 2 (entget e)))))
  (while (and x (setq x (entnext x)))
    (setq d (entget x))
    (if (and (= (cdr (assoc 0 d)) "ATTDEF") (ed:KAT:lay-locked-p (cdr (assoc 8 d)))) (setq hit T)))
  hit
)
;;; 분해하지 않을 이유 → 'lock / 'xref / 'deny / 'array / nil(분해함)
(defun ed:KAT:why (e / d b)
  (setq d (entget e) b (tblsearch "BLOCK" (cdr (assoc 2 d))))
  (cond
    ((or (ed:c1:locked-p e) (ed:KAT:att-locked-p e)) 'lock)
    ((and b (/= 0 (logand 4 (cdr (assoc 70 b))))) 'xref)
    ((or (> (cond ((cdr (assoc 70 d))) (1)) 1) (> (cond ((cdr (assoc 71 d))) (1)) 1)) 'array)
    ((not (ed:KAT:explodable-p e)) 'deny))
)

;;; ---------- 보이던 모양 지키기 ----------
;;; 객체 자료 d 에서 0 레이어 → 블록 레이어, ByBlock → 블록 값 (블록 자료 b). 바뀐 자료 (바꿀 것이 없으면 그대로)
(defun ed:KAT:look (d b / x)
  (if (= (cdr (assoc 8 d)) "0") (setq d (subst (assoc 8 b) (assoc 8 d) d)))
  (if (= (cdr (assoc 62 d)) 0)
    (progn
      (setq x (vl-remove-if-not '(lambda (p) (member (car p) '(62 420 430))) b))
      (setq d (vl-remove-if '(lambda (p) (member (car p) '(420 430))) d)
            d (subst (if (assoc 62 x) (assoc 62 x) (cons 62 256)) (assoc 62 d) d))
      (if (assoc 420 x) (setq d (ed:KAT:ins-after d 62 (assoc 420 x))))))
  (if (and (assoc 6 d) (= (strcase (cdr (assoc 6 d))) "BYBLOCK"))
    (setq d (subst (if (assoc 6 b) (assoc 6 b) (cons 6 "ByLayer")) (assoc 6 d) d)))
  (if (= (cdr (assoc 370 d)) -2)
    (setq d (subst (if (assoc 370 b) (assoc 370 b) (cons 370 -1)) (assoc 370 d) d)))
  d
)
;;; 첫 code 항목 바로 뒤에 새 항목 넣기
(defun ed:KAT:ins-after (d code new / out did)
  (foreach p d
    (setq out (cons p out))
    (if (and (not did) (= (car p) code)) (setq out (cons new out) did T)))
  (reverse out)
)

;;; ---------- 속성 → 문자 ----------
;;; 목록에서 codes 의 첫 값들만
(defun ed:KAT:take (d codes / out c)
  (foreach c codes (if (assoc c d) (setq out (cons (assoc c d) out))))
  (reverse out)
)
;;; 여러 줄 문자 내용 나누기 (250 글자마다 3번, 나머지 1번)
(defun ed:KAT:chunks (s / out)
  (while (> (strlen s) 250) (setq out (cons (cons 3 (substr s 1 250)) out) s (substr s 251)))
  (reverse (cons (cons 1 s) out))
)
;;; 속성(또는 상수 속성 정의) e 를 같은 자리의 문자로. b = 블록 자료
;;;  → 새 객체 / 'hide(숨은 속성·빈 값) / nil(실패)
(defun ed:KAT:text (e b / d m s r)
  (setq d (entget e) m (member '(101 . "Embedded Object") d)
        s (ed:KAT:val 'vla-get-TextString (list (ed:KAT:obj e))))
  (if (/= (type s) 'STR) (setq s (cond ((cdr (assoc 1 d))) (""))))
  (cond
    ((or (= 1 (logand 1 (cdr (assoc 70 (member '(100 . "AcDbAttribute") (ed:KAT:att-part d)))))) (= (vl-string-trim " " s) "")) 'hide)
    (m
      (entmakex (append '((0 . "MTEXT") (100 . "AcDbEntity")) (ed:KAT:look (ed:KAT:take d ed:KAT:*common*) b)
                        '((100 . "AcDbMText")) (ed:KAT:take m ed:KAT:*mtext*) (ed:KAT:chunks s))))
    (T
      (setq r (member '(100 . "AcDbText") d))
      (entmakex (append '((0 . "TEXT") (100 . "AcDbEntity")) (ed:KAT:look (ed:KAT:take d ed:KAT:*common*) b)
                        '((100 . "AcDbText")) (list (cons 1 s)) (ed:KAT:take r ed:KAT:*text*)
                        '((100 . "AcDbText")) (list (cons 73 (cond ((cdr (assoc 74 r))) (0))))))))
)
;;; 속성 정의의 갈래 이름을 속성과 같게 (AcDbAttributeDefinition → AcDbAttribute)
(defun ed:KAT:att-part (d)
  (subst '(100 . "AcDbAttribute") '(100 . "AcDbAttributeDefinition") d)
)

;;; ---------- 분해 ----------
;;; 블록 분해 → 새 객체 목록 / nil. 원래 블록은 지움
;;;  가로·세로 축척이 다른 블록은 vla-Explode 가 오류를 내면서 객체 일부를 도면에 남김 → 지우고 EXPLODE 명령으로 (시험 2026-12-24)
(defun ed:KAT:explode (e / o r e0 out)
  (setq o (ed:KAT:obj e) e0 (entlast) r (ed:KAT:val 'vlax-invoke (list o 'Explode)))
  (if r
    (progn (setq out (mapcar 'vlax-vla-object->ename r)) (entdel e) out)
    (progn
      (foreach x (ed:KAT:after e0) (entdel x))
      (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.EXPLODE" e)))
      (if (null (entget e)) (ed:KAT:after e0))))
)
;;; 블록 하나 → (문자수 숨은수) / 'fail
(defun ed:KAT:one (e / b txt n h r x d flag)
  (setq b (entget e) n 0 h 0)
  ;; 1) 속성 값을 문자로 (분해가 안 되면 지움)
  (foreach x (ed:KAT:atts e)
    (setq r (ed:KAT:text x b))
    (cond ((eq r 'hide) (setq h (1+ h)))
          (r (setq txt (cons r txt) n (1+ n)))
          (T (setq flag T))))
  (if (or flag (null (setq r (ed:KAT:explode e))))
    (progn (foreach x txt (entdel x)) 'fail)
    (progn
      ;; 2) 분해로 생긴 것 정리: 속성 정의(태그) 지움 · 상수 속성은 문자로 · 숨은 객체(동적 블록) 지움 · 모양 지키기
      (foreach x r
        (setq d (entget x))
        (cond
          ((null d))
          ((= (cdr (assoc 0 d)) "ATTDEF")
            (if (= 2 (logand 2 (cdr (assoc 70 (member '(100 . "AcDbAttribute") (ed:KAT:att-part d))))))
              (if (eq (setq flag (ed:KAT:text x b)) 'hide) (setq h (1+ h)) (if flag (setq n (1+ n)))))
            (entdel x))
          ((= (cdr (assoc 60 d)) 1) (entdel x))
          ((not (equal (setq flag (ed:KAT:look d b)) d)) (entmod flag))))
      ;; 3) 문자가 도형 위에 보이게 맨 앞으로
      (if txt
        (progn
          (setq flag (ssadd))
          (foreach x txt (ssadd x flag))
          (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.DRAWORDER" flag "" "_F")))))
      (list n h)))
)

;;; ---------- 명령 ----------
(defun c:ED_KAT (/ *error* st run first ss e r w done nt nh fail lk dn ar xr)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_KAT] 오류: " msg)))
    (princ))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 nt 0 nh 0 fail 0 lk 0 dn 0 ar 0 xr 0 run T first T)
  (ed:c1:say "[ED_KAT] 속성을 문자로 분해 — 속성 값은 일반 문자로 남깁니다")
  (while run
    (setq ss (if first (ssget "_I" ed:KAT:*filter*)) )
    (if ss
      (sssetfirst nil nil)
      (progn
        (ed:c1:say "[ED_KAT] 속성이 있는 블록 선택 (빈 상태 Enter = 끝)")
        (setq ss (ssget ed:KAT:*filter*))))
    (setq first nil)
    (if (null ss)
      (setq run nil)
      (foreach e (ed:KAT:ss-list ss)
        (setq w (ed:KAT:why e))
        (cond
          ((eq w 'lock) (setq lk (1+ lk)))
          ((eq w 'deny) (setq dn (1+ dn)))
          ((eq w 'array) (setq ar (1+ ar)))
          ((eq w 'xref) (setq xr (1+ xr)))
          ((eq (setq r (ed:KAT:one e)) 'fail) (setq fail (1+ fail)))
          (T (setq done (1+ done) nt (+ nt (car r)) nh (+ nh (cadr r))))))))
  (if (> done 0)
    (ed:c1:say (strcat "[ED_KAT] 문자로 남긴 속성 " (itoa nt) "개" (if (> nh 0) (strcat " · 숨은 속성·빈 값 " (itoa nh) "개는 남기지 않음") ""))))
  (if (> dn 0) (ed:c1:say (strcat "[ED_KAT] 분해 금지 블록 " (itoa dn) "개 — ED_KCH 에서 '분해 허용' 으로 바꾼 뒤 다시 하세요")))
  (if (> ar 0) (ed:c1:say (strcat "[ED_KAT] 배열로 삽입한 블록(MINSERT) " (itoa ar) "개는 분해할 수 없습니다")))
  (ed:c1:report "ED_KAT" done (+ lk dn ar xr) fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 속성을 문자로 분해 로드 완료 — 명령: ED_KAT")
(princ)
