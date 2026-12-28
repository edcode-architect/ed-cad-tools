;;;@ID        ED_BOV
;;;@이름      건축개요 면적표
;;;@분류      Quantity
;;;@명령      ED_BOV
;;;@유형      B
;;;@버전      0.1.0
;;;@기준버전  없음
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 BOV)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.0 새로 만듦
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 대지와 층별 바닥면적을 넣으면 건축개요 표를 그립니다. 합계·층수·건폐율·용적률과 계산식은 자동으로 씁니다.
;;; 사용법 : ED_BOV → (표가 있으면) 고칠 표 선택, Enter = 새 표 → 대화창 → [표 그리기] → 왼쪽 위 위치
;;;          고칠 표를 선택하면 넣었던 내용이 그대로 나오고, 같은 자리에 다시 그림 (표의 글자를 손으로 고친 것은 사라짐)
;;; 표 형식: 층별형 - 층마다 한 줄 (면적+비고, 또는 기존 면적+변경후) / 동별형 - 동마다 한 칸 + 아래에 동마다 층별 면적표.
;;;          동별형에서 한 동에 비고 '기존' 인 줄과 아닌 줄이 섞여 있으면 기존·금회신청 두 칸으로 나눔
;;; 면적   : 숫자로 넣거나 [경계 선택 <] (닫힌 폴리선·원·영역·해치, 여러 개면 더함). ㎡ 소수 2자리 반올림 뒤 더함
;;;          [선택했던 경계 다시 재기] = 경계로 넣은 면적을 지금 도면에서 다시 잼 (바뀐 값을 보여 줌)
;;;          도면 단위 mm / m 는 면적 명령(ED_QO·ED_QAT) 설정을 따름
;;; 계산   : 신청면적 = 공부상 합 - 신청 외 합 / 연면적 = 바닥면적 합 / 용적률산정연면적 = 연면적 - '제외' 줄 합
;;;          건폐율 = 건축면적 ÷ 신청면적, 용적률 = 용적률산정연면적 ÷ 신청면적. 수평투영면적은 건축면적에 들어 있는 값이라 보여 주기만 함
;;;          용적률 제외는 지하층이면 처음에 켜 두고, 그 밖은 사용자가 정함 (법령 판정은 하지 않음)
;;; 모양   : 사무소 예시(개요01~03) 치수 — 폭 14400, 줄 600, 문자 200. 문자 높이를 바꾸면 모두 같은 비율로
;;;          선 FOM, 글자 TXT (없으면 7번색), 문자 스타일 '돋움' (없으면 만듦). 값 하늘색, 기존과 달라진 값 빨간색,
;;;          동별형의 합계·금회신청 노란색. 칸보다 긴 글자는 폭을 줄이고 (0.5 까지), 많이 긴 용도는 두 줄로
;;; 저장   : 넣은 내용은 표 바깥 테두리 폴리선에 확장 데이터(ED_BOV)로 저장 — 복사·이동·회전한 표도 고칠 수 있음. 테두리를 지우면 고칠 수 없음
;;;          취소한 내용은 도면을 닫기 전까지 남아 다음 새 표에서 불러올 수 있음
;;; 기억   : 표 형식·면적 칸·소계·층별 면적표·제목·문자 높이
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:BOV: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_BOV — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;; 기억하는 설정 (설정 파일): fmt 표 형식 (F 층별형 / D 동별형) · col 면적 칸 (N 면적+비고 / C 기존 면적+변경후, 층별형만)
;;;   sub 같은 층 소계 (1/0) · det 동별 층별 면적표 (1/0, 동별형만) · ttl 제목 글자 (1/0) · tht 문자 높이
(setq ed:BOV:*defaults* '(("fmt" . "F") ("col" . "N") ("sub" . "1") ("det" . "1") ("ttl" . "1") ("tht" . "200")))
(setq ed:BOV:*rule* '(("fmt" "F" "D") ("col" "N" "C") ("sub" "1" "0") ("det" "1" "0") ("ttl" "1" "0")))
;;; 모양 (사무소 예시 개요01~03 에서 잰 값, 문자 높이 200 기준 — 문자 높이를 바꾸면 모두 같은 비율로)
(setq ed:BOV:*th* 200.0)       ; 문자 높이
(setq ed:BOV:*rh* 600.0)       ; 줄 높이
(setq ed:BOV:*dbl* 50.0)       ; 머리 줄 아래 두 줄 선 사이
(setq ed:BOV:*x1* 1500.0 ed:BOV:*x2* 3900.0 ed:BOV:*x3* 5400.0 ed:BOV:*x4* 6900.0)   ; 칸 경계
(setq ed:BOV:*x5* 11200.0 ed:BOV:*x6* 12900.0 ed:BOV:*x7* 14400.0)
(setq ed:BOV:*lotx* 8400.0)    ; 대지면적 줄의 면적 칸 끝
(setq ed:BOV:*bmin* 1100.0)    ; 동별형 동 칸의 가장 좁은 폭 (동이 많으면 표가 넓어짐)
(setq ed:BOV:*gap* 600.0 ed:BOV:*gapx* 500.0)   ; 아래 층별 면적표까지 거리, 표 사이 거리
(setq ed:BOV:*ml* 200.0 ed:BOV:*mr* 75.0)       ; 왼쪽 맞춤 여백, 오른쪽 맞춤 여백
(setq ed:BOV:*wrap* 0.7)       ; 폭을 이보다 더 줄여야 하면 두 줄로 (용도 등 가운데 맞춤 글)
(setq ed:BOV:*wmin* 0.5)       ; 칸보다 긴 글자를 줄이는 폭 비율의 한계
(setq ed:BOV:*lay-l* "FOM" ed:BOV:*lay-t* "TXT")   ; 선·글자 레이어 (없으면 7번색으로 만듦)
(setq ed:BOV:*style* "돋움" ed:BOV:*font* "Dotum.ttf")
(setq ed:BOV:*c-val* 4 ed:BOV:*c-chg* 1 ed:BOV:*c-new* 2)   ; 값 하늘색 / 달라진 값 빨간색 / 동별형 합계·금회 신청 노란색
(setq ed:BOV:*slen* 80)        ; 글자 칸 하나의 최대 글자 수 (표 안에 저장하는 확장 데이터 한 칸 한도)
(setq ed:BOV:*app* "ED_BOV")   ; 표에 저장하는 확장 데이터 이름
(setq ed:BOV:*notes* '("신축" "기존" "금회증축" "증축" "개축" "대수선" "용도변경"))
(setq ed:BOV:*ref* "바닥면적산출표 참조" ed:BOV:*refsum* "바닥면적의 합계")

;;; ---------- 작은 보조 ----------
(defun ed:BOV:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:BOV:g (k al) (cdr (assoc k al)))
(defun ed:BOV:p (k v al) (if (assoc k al) (subst (cons k v) (assoc k al) al) (append al (list (cons k v)))))
(defun ed:BOV:nset (i v l / k) (setq k -1) (mapcar '(lambda (x) (setq k (1+ k)) (if (= k i) v x)) l))
(defun ed:BOV:ndel (i l / k out)
  (setq k -1)
  (foreach x l (setq k (1+ k)) (if (/= k i) (setq out (cons x out))))
  (reverse out))
;;; i 번째 뒤에 끼움 (i 가 nil 이면 맨 뒤)
(defun ed:BOV:nins (i v l / k out)
  (if (null i) (append l (list v))
    (progn
      (setq k -1)
      (foreach x l (setq k (1+ k) out (cons x out)) (if (= k i) (setq out (cons v out))))
      (reverse out))))
(defun ed:BOV:trim (s) (vl-string-trim " \t" (if s s "")))
(defun ed:BOV:sub (a b s / n)      ; s 안의 a 를 모두 b 로
  (setq n 0)
  (while (and (< n 200) (vl-string-search a s)) (setq s (vl-string-subst b a s) n (1+ n)))
  s)
(defun ed:BOV:join (l sep / out)
  (foreach x l (setq out (if out (strcat out sep x) x)))
  (if out out ""))
(defun ed:BOV:split (s / out w)      ; 빈칸으로 나눔
  (setq w "")
  (foreach c (vl-string->list s)
    (if (= c 32) (progn (if (/= w "") (setq out (cons w out))) (setq w "")) (setq w (strcat w (chr c)))))
  (if (/= w "") (setq out (cons w out)))
  (reverse out))

;;; ---------- 숫자 ----------
(defun ed:BOV:flr (x) (- x (rem x 1.0)))
;;; 소수 2자리 반올림
(defun ed:BOV:r2 (v) (/ (ed:BOV:flr (+ (* v 100.0) 0.5 1e-6)) 100.0))
(defun ed:BOV:commas (s / out)
  (setq out "")
  (while (> (strlen s) 3)
    (setq out (strcat "," (substr s (- (strlen s) 2)) out) s (substr s 1 (- (strlen s) 3))))
  (strcat s out))
;;; 1234.5 → "1,234.50" (cm 이 nil 이면 쉼표 없이). nil → ""
(defun ed:BOV:fmt (v cm / n ip fp)
  (if (null v) ""
    (progn
      (setq n (ed:BOV:flr (+ (* v 100.0) 0.5 1e-6)) ip (ed:BOV:flr (/ (+ n 0.001) 100.0))
            fp (fix (+ 0.5 (- n (* ip 100.0)))) ip (rtos ip 2 0))
      (strcat (if cm (ed:BOV:commas ip) ip) "." (if (< fp 10) "0" "") (itoa fp)))))
(defun ed:BOV:show (v) (if v (ed:BOV:fmt v T) "-"))
;;; 문자 높이처럼 끝 0 없는 숫자 글
(defun ed:BOV:str (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s) (vl-string-right-trim "." (vl-string-right-trim "0" s)) s))
;;; 면적 글자 → 숫자 / nil (빈칸) / 'bad. 쉼표·빈칸·㎡ 는 무시
(defun ed:BOV:num (s / v)
  (setq s (ed:BOV:sub "㎡" "" (ed:BOV:sub " " "" (ed:BOV:sub "," "" (ed:BOV:trim s)))))
  (cond
    ((or (= s "") (= s "-")) nil)
    ((and (setq v (distof s 2)) (>= v 0.0)) (ed:BOV:r2 v))
    (T 'bad)))
;;; nil 은 빼고 더함. 모두 nil 이면 nil
(defun ed:BOV:sum (l / s)
  (foreach v l (if v (setq s (+ (if s s 0.0) v))))
  (if s (ed:BOV:r2 s)))
(defun ed:BOV:same (a b) (or (and (null a) (null b)) (and a b (equal a b 0.001))))

;;; ---------- 층 ----------
;;; "지하 1층"·"B1" → -1, "지상2층"·"2층"·"2F"·"2" → 2, 그 밖(옥탑·1~3층) → nil
(defun ed:BOV:fnum (s / b)
  (setq s (strcase (ed:BOV:sub " " "" (ed:BOV:trim s))))
  (if (vl-string-search "지하" s) (setq b T s (ed:BOV:sub "지하" "" s)))
  (setq s (ed:BOV:sub "층" "" (ed:BOV:sub "지상" "" s)))
  (if (= (substr s 1 1) "B") (setq b T s (substr s 2)))
  (setq s (vl-string-right-trim "F" s))
  (if (and b (= s "")) (setq s "1"))
  (if (and (/= s "") (< (strlen s) 4) (vl-every '(lambda (c) (< 47 c 58)) (vl-string->list s)) (> (atoi s) 0))
    (if b (- (atoi s)) (atoi s))))
;;; 표에 쓰는 층 이름. ug = 지하층이 있는 건물 (지상1층 / 1층)
(defun ed:BOV:fname (s ug / n)
  (setq n (ed:BOV:fnum s))
  (cond
    ((null n) (ed:BOV:trim s))
    ((< n 0) (strcat "지하" (itoa (- n)) "층"))
    (T (strcat (if ug "지상" "") (itoa n) "층"))))
(defun ed:BOV:fnext (s / n)
  (setq n (ed:BOV:fnum s))
  (cond ((null n) "") ((= n -1) "1층") ((< n 0) (strcat "지하" (itoa (- (1+ n))) "층")) (T (strcat (itoa (1+ n)) "층"))))

;;; ---------- 자료 ----------
;;; 자료 = (("name" . 공사명) ("loc" . 대지위치) ("zone" . 지역지구) ("use" . 건물용도) ("flr" . 층수) ("bcr" . 법정건폐율) ("far" . 법정용적률)
;;;         ("lots" (지번 공부상 신청외 핸들들 핸들들) …)
;;;         ("rows" (동 층 용도 구조 면적 기존면적 제외"1"/"0" 비고 핸들들 핸들들) …)
;;;         ("blds" (동 갈래 건축면적 기존건축면적 수평투영 기존수평투영 핸들들×4) …))   갈래 = "" / "E" 기존 / "N" 금회신청 (한 동에 둘 다 있을 때)
(setq ed:BOV:*keys* '("name" "loc" "zone" "use" "flr" "bcr" "far"))
(defun ed:BOV:new () (append (mapcar '(lambda (k) (cons k "")) ed:BOV:*keys*) (list (list "lots") (list "rows") (list "blds"))))
(defun ed:BOV:empty-p (d)
  (and (null (ed:BOV:g "lots" d)) (null (ed:BOV:g "rows" d))
       (vl-every '(lambda (k) (= (ed:BOV:g k d) "")) ed:BOV:*keys*)))
(defun ed:BOV:old-p (row) (= (vl-string-search "기존" (ed:BOV:trim (nth 7 row))) 0))   ; 비고가 '기존' 으로 시작
(defun ed:BOV:ug-p (rows) (vl-some '(lambda (r) (and (ed:BOV:fnum (nth 1 r)) (< (ed:BOV:fnum (nth 1 r)) 0))) rows))
(defun ed:BOV:bds (rows / out)      ; 동 이름 (나온 차례)
  (foreach r rows (if (not (member (car r) out)) (setq out (cons (car r) out))))
  (reverse out))
(defun ed:BOV:of (bd kind rows)      ; 그 동(갈래)의 줄
  (vl-remove-if-not
    '(lambda (r) (and (= (car r) bd) (cond ((= kind "E") (ed:BOV:old-p r)) ((= kind "N") (not (ed:BOV:old-p r))) (T T)))) rows))
;;; 건축면적을 넣을 칸 (동 갈래) … 동별형이고 한 동에 기존과 신청이 섞여 있으면 둘로
(defun ed:BOV:ents (d cfg / rows out)
  (setq rows (ed:BOV:g "rows" d))
  (foreach b (ed:BOV:bds rows)
    (setq out
      (if (and (= (ed:c1:cfg-get cfg "fmt") "D") (ed:BOV:of b "E" rows) (ed:BOV:of b "N" rows))
        (cons (list b "N") (cons (list b "E") out))
        (cons (list b "") out))))
  (reverse out))
(defun ed:BOV:bld (d ent / r)      ; 그 칸의 건축면적 자료 (없으면 빈 것)
  (setq r (vl-some '(lambda (x) (if (and (= (car x) (car ent)) (= (cadr x) (cadr ent))) x)) (ed:BOV:g "blds" d)))
  (if r r (list (car ent) (cadr ent) nil nil nil nil nil nil nil nil)))
(defun ed:BOV:bld-set (d v / l hit)
  (setq l (mapcar '(lambda (x) (if (and (= (car x) (car v)) (= (cadr x) (cadr v))) (progn (setq hit T) v) x)) (ed:BOV:g "blds" d)))
  (ed:BOV:p "blds" (if hit l (append l (list v))) d))
(defun ed:BOV:ex-sum (rows i)      ; 용적률에서 빼는 면적 (i = 4 면적 / 5 기존 면적)
  (ed:BOV:sum (mapcar '(lambda (r) (if (= (nth 6 r) "1") (nth i r))) rows)))
(defun ed:BOV:less (a b) (if a (ed:BOV:r2 (- a (if b b 0.0)))))
(defun ed:BOV:pct (a s) (if (and a s (> s 0.0)) (ed:BOV:r2 (* 100.0 (/ a s)))))
(defun ed:BOV:cap (d) (ed:BOV:sum (mapcar 'cadr (ed:BOV:g "lots" d))))
;;; 계산 결과: site 신청면적 · tot/tot0 연면적(변경후/기존) · ex/ex0 제외 · fa/fa0 용적률산정 · ba/ba0 건축 · pa/pa0 수평투영 · bcr/bcr0 · far/far0
(defun ed:BOV:calc (d cfg / rows bl site tot tot0 ex ex0 ba ba0)
  (setq rows (ed:BOV:g "rows" d)
        bl (mapcar '(lambda (e) (ed:BOV:bld d e)) (ed:BOV:ents d cfg))
        site (ed:BOV:less (ed:BOV:cap d) (ed:BOV:sum (mapcar 'caddr (ed:BOV:g "lots" d))))
        tot (ed:BOV:sum (mapcar '(lambda (r) (nth 4 r)) rows)) tot0 (ed:BOV:sum (mapcar '(lambda (r) (nth 5 r)) rows))
        ex (ed:BOV:ex-sum rows 4) ex0 (ed:BOV:ex-sum rows 5)
        ba (ed:BOV:sum (mapcar '(lambda (b) (nth 2 b)) bl)) ba0 (ed:BOV:sum (mapcar '(lambda (b) (nth 3 b)) bl)))
  (list (cons "site" site) (cons "tot" tot) (cons "tot0" tot0) (cons "ex" ex) (cons "ex0" ex0)
        (cons "fa" (ed:BOV:less tot ex)) (cons "fa0" (ed:BOV:less tot0 ex0)) (cons "ba" ba) (cons "ba0" ba0)
        (cons "pa" (ed:BOV:sum (mapcar '(lambda (b) (nth 4 b)) bl))) (cons "pa0" (ed:BOV:sum (mapcar '(lambda (b) (nth 5 b)) bl)))
        (cons "bcr" (ed:BOV:pct ba site)) (cons "bcr0" (ed:BOV:pct ba0 site))
        (cons "far" (ed:BOV:pct (ed:BOV:less tot ex) site)) (cons "far0" (ed:BOV:pct (ed:BOV:less tot0 ex0) site)))
)
;;; 층수 글 (비워 두면 줄에서): 지하1층, 지상3층 / 2층
(defun ed:BOV:flr-txt (d / hi lo n)
  (if (/= (ed:BOV:trim (ed:BOV:g "flr" d)) "") (ed:BOV:trim (ed:BOV:g "flr" d))
    (progn
      (foreach r (ed:BOV:g "rows" d)
        (if (setq n (ed:BOV:fnum (nth 1 r)))
          (if (< n 0) (setq lo (if lo (min lo n) n)) (setq hi (if hi (max hi n) n)))))
      (ed:BOV:join (append (if lo (list (strcat "지하" (itoa (- lo)) "층")))
                           (if hi (list (strcat (if lo "지상" "") (itoa hi) "층")))) ", "))))
;;; 건물용도 글 (비워 두면 줄의 용도에서 괄호 앞까지, 겹치지 않게)
(defun ed:BOV:use-txt (d / out u p)
  (if (/= (ed:BOV:trim (ed:BOV:g "use" d)) "") (ed:BOV:trim (ed:BOV:g "use" d))
    (progn
      (foreach r (ed:BOV:g "rows" d)
        (setq u (nth 2 r) p (vl-string-search "(" u) u (ed:BOV:trim (if p (substr u 1 p) u)))
        (if (and (/= u "") (not (member u out))) (setq out (cons u out))))
      (ed:BOV:join (reverse out) ", "))))

;;; ---------- 자료 ↔ 표의 확장 데이터 (글 목록) ----------
;;; 글마다 앞에 '=' 를 붙임 (빈 글도 남게). 갈래 표시: S 이름 값 / C 설정 값 / L 대지 5칸 / R 층 10칸 / B 건축면적 10칸
(defun ed:BOV:q (v) (strcat "=" (cond ((null v) "") ((= (type v) 'STR) v) ((listp v) (ed:BOV:join v " ")) (T (ed:BOV:fmt v nil)))))
(defun ed:BOV:pack (d cfg / out)
  (setq out (list "ED_BOV1"))
  (foreach k ed:BOV:*keys* (setq out (append out (list "S" (ed:BOV:q k) (ed:BOV:q (ed:BOV:g k d))))))
  (foreach p ed:BOV:*defaults* (setq out (append out (list "C" (ed:BOV:q (car p)) (ed:BOV:q (ed:c1:cfg-get cfg (car p)))))))
  (foreach x (ed:BOV:g "lots" d) (setq out (append out (cons "L" (mapcar 'ed:BOV:q x)))))
  (foreach x (ed:BOV:g "rows" d) (setq out (append out (cons "R" (mapcar 'ed:BOV:q x)))))
  (foreach x (ed:BOV:g "blds" d) (setq out (append out (cons "B" (mapcar 'ed:BOV:q x)))))
  out)
(defun ed:BOV:take (l n / out) (repeat n (setq out (cons (if (car l) (substr (car l) 2) "") out) l (cdr l))) (reverse out))
(defun ed:BOV:drop (l n) (repeat n (setq l (cdr l))) l)
;;; 칸 종류 목록 tp (s 글 / n 숫자 / h 핸들) 대로 바꿈
(defun ed:BOV:cast (l tp / v)
  (mapcar '(lambda (x k) (cond ((= k 'n) (setq v (ed:BOV:num x)) (if (numberp v) v)) ((= k 'h) (ed:BOV:split x)) (T x))) l tp))
;;; 글 목록 → (자료 설정) / nil (읽을 수 없음)
(defun ed:BOV:unpack (l / d cfg k lots rows blds)
  (if (= (car l) "ED_BOV1")
    (progn
      (setq d (ed:BOV:new) cfg ed:BOV:*defaults* l (cdr l))
      (while l
        (setq k (car l) l (cdr l))
        (cond
          ((= k "S") (setq d (ed:BOV:p (car (ed:BOV:take l 1)) (cadr (ed:BOV:take l 2)) d) l (ed:BOV:drop l 2)))
          ((= k "C") (setq cfg (ed:c1:cfg-set cfg (car (ed:BOV:take l 1)) (cadr (ed:BOV:take l 2))) l (ed:BOV:drop l 2)))
          ((= k "L") (setq lots (cons (ed:BOV:cast (ed:BOV:take l 5) '(s n n h h)) lots) l (ed:BOV:drop l 5)))
          ((= k "R") (setq rows (cons (ed:BOV:cast (ed:BOV:take l 10) '(s s s s n n s s h h)) rows) l (ed:BOV:drop l 10)))
          ((= k "B") (setq blds (cons (ed:BOV:cast (ed:BOV:take l 10) '(s s n n n n h h h h)) blds) l (ed:BOV:drop l 10)))))
      (setq d (ed:BOV:p "lots" (reverse lots) d) d (ed:BOV:p "rows" (reverse rows) d) d (ed:BOV:p "blds" (reverse blds) d))
      (list d (ed:BOV:fix cfg))))
)

;;; ---------- 설정 ----------
(defun ed:BOV:fix (cfg)
  (foreach r ed:BOV:*rule*
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r)))
      (setq cfg (ed:c1:cfg-set cfg (car r) (ed:c1:cfg-get ed:BOV:*defaults* (car r))))))
  (if (not (ed:BOV:pos (ed:c1:cfg-get cfg "tht"))) (setq cfg (ed:c1:cfg-set cfg "tht" (ed:BOV:str ed:BOV:*th*))))
  cfg)
(defun ed:BOV:pos (s / v) (if (and s (setq v (distof s 2)) (> v 0.0)) v))
(defun ed:BOV:load () (ed:BOV:fix (ed:c1:cfg-load "ED_BOV" ed:BOV:*defaults*)))
(defun ed:BOV:chg-p (cfg) (and (= (ed:c1:cfg-get cfg "fmt") "F") (= (ed:c1:cfg-get cfg "col") "C")))

;;; ---------- 표 모양 (순수 계산, 왼쪽 위 = 0,0, 아래로 -) ----------
;;; 칸 = (x0 y0 x1 y1 글 맞춤 색 줄위치) — y0 위, y1 아래. 맞춤 C/L/R, 색 0 = 레이어 색, 줄위치 T = 첫 줄 높이 / M = 칸 가운데
;;; ed:BOV:c 는 부른 함수의 지역 변수 ed:BOV:*cs* 에 칸을 더함
(defun ed:BOV:c (x0 y0 x1 y1 s al col va) (setq ed:BOV:*cs* (cons (list x0 y0 x1 y1 s al col va) ed:BOV:*cs*)))
;;; 같은 층이 이어지면 소계 줄 → 줄 목록 ((R 줄) (S 글 면적 기존 더한줄들)). lab = 층 소계 글
(defun ed:BOV:flines (rows subf lab / out run cur k)
  (foreach r (append rows (list nil))
    (setq k (if r (cond ((ed:BOV:fnum (nth 1 r))) ((strcase (ed:BOV:trim (nth 1 r)))))))
    (if (and run (or (null r) (not (equal k cur))))
      (progn
        (if (and subf (> (length run) 1))
          (setq out (cons (list "S" lab (ed:BOV:sum (mapcar '(lambda (x) (nth 4 x)) run)) (ed:BOV:sum (mapcar '(lambda (x) (nth 5 x)) run)) run) out)))
        (setq run nil)))
    (if r (setq out (cons (list "R" r) out) run (cons r run) cur k)))
  (reverse out))
;;; 면적 두 칸 (x5~x7): 신축 = 면적·비고, 변경 = 기존·변경후 (다르면 빨간색)
(defun ed:BOV:vals (y a a0 note chg w fn / x5 x6)
  (setq x5 (- w (- ed:BOV:*x7* ed:BOV:*x5*)) x6 (- w (- ed:BOV:*x7* ed:BOV:*x6*)))
  (if chg
    (progn
      (ed:BOV:c x5 y x6 (- y ed:BOV:*rh*) (apply fn (list a0)) "R" ed:BOV:*c-val* "T")
      (ed:BOV:c x6 y w (- y ed:BOV:*rh*) (apply fn (list a)) "R" (if (ed:BOV:same a a0) ed:BOV:*c-val* ed:BOV:*c-chg*) "T"))
    (progn
      (ed:BOV:c x5 y x6 (- y ed:BOV:*rh*) (apply fn (list a)) "R" ed:BOV:*c-val* "T")
      (ed:BOV:c x6 y w (- y ed:BOV:*rh*) note "C" 0 "T"))))
(defun ed:BOV:pshow (v) (if v (strcat (ed:BOV:fmt v T) "%") "-"))
(defun ed:BOV:legal (s) (setq s (vl-string-right-trim "% " (ed:BOV:trim s))) (if (= s "") "-" (strcat s "%")))
;;; 더하는 식: 146.41 + 92.10 (둘 이상일 때), 아니면 글 ref
(defun ed:BOV:plus (l ref) (setq l (vl-remove nil l)) (if (> (length l) 1) (ed:BOV:join (mapcar '(lambda (v) (ed:BOV:fmt v T)) l) " + ") ref))
(defun ed:BOV:ratio (a s) (if (and a s) (strcat (ed:BOV:fmt a T) " / " (ed:BOV:fmt s T) " x 100") ""))

;;; 층별형의 건축규모 (층수 줄 다음부터) → 끝난 y
(defun ed:BOV:plan-f (d cfg y w / rh rows bds multi ug chg subf k r0 y0 yb ls bl r)
  (setq rh ed:BOV:*rh* rows (ed:BOV:g "rows" d) bds (ed:BOV:bds rows) multi (> (length bds) 1) ug (ed:BOV:ug-p rows)
        chg (ed:BOV:chg-p cfg) subf (= (ed:c1:cfg-get cfg "sub") "1") k (ed:BOV:calc d cfg) r0 y
        bl (mapcar '(lambda (e) (ed:BOV:bld d e)) (ed:BOV:ents d cfg)))
  (ed:BOV:c ed:BOV:*x2* y ed:BOV:*x3* (- y rh) "동별" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x3* y ed:BOV:*x4* (- y rh) "층별" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x4* y ed:BOV:*x5* (- y rh) "용도" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x5* y ed:BOV:*x6* (- y rh) (if chg "기존 면적" "면적") "C" 0 "T")
  (ed:BOV:c ed:BOV:*x6* y w (- y rh) (if chg "변경후" "비고") "C" 0 "T")
  (setq y (- y rh))
  (foreach b bds
    (setq yb y ls (ed:BOV:flines (ed:BOV:of b "" rows) subf (if multi "층 소계" "소계")))
    (foreach l ls
      (if (= (car l) "R")
        (progn
          (setq r (cadr l))
          (ed:BOV:c ed:BOV:*x3* y ed:BOV:*x4* (- y rh) (ed:BOV:fname (nth 1 r) ug) "C" 0 "T")
          (ed:BOV:c ed:BOV:*x4* y ed:BOV:*x5* (- y rh) (nth 2 r) "C" 0 "T")
          (ed:BOV:vals y (nth 4 r) (nth 5 r) (nth 7 r) chg w 'ed:BOV:show))
        (progn
          (ed:BOV:c ed:BOV:*x3* y ed:BOV:*x4* (- y rh) (cadr l) "C" 0 "T")
          (ed:BOV:c ed:BOV:*x4* y ed:BOV:*x5* (- y rh) "" "C" 0 "T")
          (ed:BOV:vals y (nth 2 l) (nth 3 l) "" chg w 'ed:BOV:show)))
      (setq y (- y rh)))
    (setq ls (ed:BOV:of b "" rows))
    (ed:BOV:c ed:BOV:*x3* y ed:BOV:*x4* (- y rh) (if multi "소계" "합계") "C" 0 "T")
    (ed:BOV:c ed:BOV:*x4* y ed:BOV:*x5* (- y rh) "" "C" 0 "T")
    (ed:BOV:vals y (ed:BOV:sum (mapcar '(lambda (x) (nth 4 x)) ls)) (ed:BOV:sum (mapcar '(lambda (x) (nth 5 x)) ls)) "" chg w 'ed:BOV:show)
    (setq y (- y rh))
    (ed:BOV:c ed:BOV:*x2* yb ed:BOV:*x3* y b "C" 0 "T"))
  (if multi
    (progn
      (ed:BOV:c ed:BOV:*x2* y ed:BOV:*x4* (- y rh) "합계" "C" 0 "T")
      (ed:BOV:c ed:BOV:*x4* y ed:BOV:*x5* (- y rh) "" "C" 0 "T")
      (ed:BOV:vals y (ed:BOV:g "tot" k) (ed:BOV:g "tot0" k) "" chg w 'ed:BOV:show)
      (setq y (- y rh))))
  (ed:BOV:c ed:BOV:*x1* r0 ed:BOV:*x2* y "바 닥 면 적" "C" 0 "T")
  ;; 수평투영면적: 건축면적 가운데 얼마인지 보여 주기만 함 (더하지 않음 — 관리자 12-24)
  (if (or (ed:BOV:g "pa" k) (and chg (ed:BOV:g "pa0" k)))
    (setq y (ed:BOV:wide y "수평투영면적" (ed:BOV:plus (mapcar '(lambda (b) (nth 4 b)) bl) ed:BOV:*ref*) (ed:BOV:g "pa" k) (ed:BOV:g "pa0" k) chg w)))
  (setq y (ed:BOV:wide y "건 축 면 적" (ed:BOV:plus (mapcar '(lambda (b) (nth 2 b)) bl) ed:BOV:*ref*) (ed:BOV:g "ba" k) (ed:BOV:g "ba0" k) chg w))
  (setq y (ed:BOV:wide y "연   면   적" ed:BOV:*refsum* (ed:BOV:g "tot" k) (ed:BOV:g "tot0" k) chg w))
  (if (or (ed:BOV:g "ex" k) (and chg (ed:BOV:g "ex0" k)))
    (setq y (ed:BOV:wide y "용적률산정연면적" (strcat (ed:BOV:show (ed:BOV:g "tot" k)) " - " (ed:BOV:fmt (cond ((ed:BOV:g "ex" k)) (0.0)) T))
                         (ed:BOV:g "fa" k) (ed:BOV:g "fa0" k) chg w)))
  (setq y (ed:BOV:rate y "건   폐   율" (ed:BOV:g "bcr" d) (ed:BOV:ratio (ed:BOV:g "ba" k) (ed:BOV:g "site" k))
                       (ed:BOV:g "bcr" k) (ed:BOV:g "bcr0" k) chg w ed:BOV:*x3* ed:BOV:*x4*))
  (ed:BOV:rate y "용   적   률" (ed:BOV:g "far" d) (ed:BOV:ratio (ed:BOV:g "fa" k) (ed:BOV:g "site" k))
               (ed:BOV:g "far" k) (ed:BOV:g "far0" k) chg w ed:BOV:*x3* ed:BOV:*x4*)
)
;;; 이름 | 넓은 칸 | 면적 두 칸
(defun ed:BOV:wide (y lab s a a0 chg w)
  (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y ed:BOV:*rh*) lab "C" 0 "T")
  (ed:BOV:c ed:BOV:*x2* y (- w (- ed:BOV:*x7* ed:BOV:*x5*)) (- y ed:BOV:*rh*) s "C" 0 "T")
  (ed:BOV:vals y a a0 "" chg w 'ed:BOV:show)
  (- y ed:BOV:*rh*))
;;; 이름 | 법정 | % | 식 | 값
(defun ed:BOV:rate (y lab leg s a a0 chg w xa xb)
  (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y ed:BOV:*rh*) lab "C" 0 "T")
  (ed:BOV:c ed:BOV:*x2* y xa (- y ed:BOV:*rh*) "법정" "C" 0 "T")
  (ed:BOV:c xa y xb (- y ed:BOV:*rh*) (ed:BOV:legal leg) "C" 0 "T")
  (ed:BOV:c xb y (- w (- ed:BOV:*x7* ed:BOV:*x5*)) (- y ed:BOV:*rh*) s "C" 0 "T")
  (ed:BOV:vals y a a0 "" chg w 'ed:BOV:pshow)
  (- y ed:BOV:*rh*))

;;; 동별형 동 칸 폭 · 표 폭
(defun ed:BOV:bw (n) (max ed:BOV:*bmin* (/ (- ed:BOV:*x5* ed:BOV:*x2*) (float (max 1 n)))))
(defun ed:BOV:width (d cfg / n)
  (if (= (ed:c1:cfg-get cfg "fmt") "D")
    (progn (setq n (length (ed:BOV:ents d cfg))) (+ ed:BOV:*x2* (* (max 1 n) (ed:BOV:bw n)) (- ed:BOV:*x7* ed:BOV:*x5*)))
    ed:BOV:*x7*))
;;; 신청분을 노란색으로 볼지: 기존 줄이 하나라도 있을 때 기존 아닌 것
(defun ed:BOV:hot-p (rows all) (and (vl-some 'ed:BOV:old-p all) (vl-some '(lambda (r) (not (ed:BOV:old-p r))) rows)))
(defun ed:BOV:plan-d (d cfg y w / rh rows ents n bw x k hh two xb bl pick lab)
  (setq rh ed:BOV:*rh* rows (ed:BOV:g "rows" d) ents (ed:BOV:ents d cfg) n (max 1 (length ents)) bw (ed:BOV:bw n) k (ed:BOV:calc d cfg)
        two (vl-some '(lambda (e) (/= (cadr e) "")) ents) hh (if two (* 2 rh) rh) x ed:BOV:*x2* xb (- w (- ed:BOV:*x7* ed:BOV:*x5*)))
  (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y hh) "동         별" "C" 0 "M")
  (foreach e ents
    (cond
      ((= (cadr e) "") (ed:BOV:c x y (+ x bw) (- y hh) (car e) "C" 0 "M"))
      ((= (cadr e) "E")
        (ed:BOV:c x y (+ x bw bw) (- y rh) (car e) "C" 0 "T")
        (ed:BOV:c x (- y rh) (+ x bw) (- y hh) "기존" "C" 0 "T"))
      (T (ed:BOV:c x (- y rh) (+ x bw) (- y hh) "금회신청" "C" 0 "T")))
    (setq x (+ x bw)))
  (ed:BOV:c xb y (+ xb (- ed:BOV:*x6* ed:BOV:*x5*)) (- y hh) "면적" "C" 0 "M")
  (ed:BOV:c (+ xb (- ed:BOV:*x6* ed:BOV:*x5*)) y w (- y hh) "비고" "C" 0 "M")
  (setq y (- y hh))
  (if (ed:BOV:g "pa" k) (setq y (ed:BOV:drow y "수평투영면적" '(lambda (e) (nth 4 (ed:BOV:bld d e))) (ed:BOV:g "pa" k) ents bw w)))
  (setq y (ed:BOV:drow y "건 축 면 적" '(lambda (e) (nth 2 (ed:BOV:bld d e))) (ed:BOV:g "ba" k) ents bw w)
        y (ed:BOV:drow y "연   면   적" '(lambda (e) (ed:BOV:sum (mapcar '(lambda (r) (nth 4 r)) (ed:BOV:of (car e) (cadr e) rows)))) (ed:BOV:g "tot" k) ents bw w)
        y (ed:BOV:drow y "용적률산정연면적"
            '(lambda (e / q) (setq q (ed:BOV:of (car e) (cadr e) rows))
               (ed:BOV:less (ed:BOV:sum (mapcar '(lambda (r) (nth 4 r)) q)) (ed:BOV:ex-sum q 4)))
            (ed:BOV:g "fa" k) ents bw w)
        pick (if (> n 2) (list (+ ed:BOV:*x2* bw) (+ ed:BOV:*x2* bw bw)) (list ed:BOV:*x3* ed:BOV:*x4*))
        y (ed:BOV:rate y "건   폐   율" (ed:BOV:g "bcr" d) (ed:BOV:ratio (ed:BOV:g "ba" k) (ed:BOV:g "site" k)) (ed:BOV:g "bcr" k) nil nil w (car pick) (cadr pick)))
  (ed:BOV:rate y "용   적   률" (ed:BOV:g "far" d) (ed:BOV:ratio (ed:BOV:g "fa" k) (ed:BOV:g "site" k)) (ed:BOV:g "far" k) nil nil w (car pick) (cadr pick))
)
(defun ed:BOV:drow (y lab fn tot ents bw w / x xb rh q)
  (setq x ed:BOV:*x2* rh ed:BOV:*rh* xb (- w (- ed:BOV:*x7* ed:BOV:*x5*)))
  (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y rh) lab "C" 0 "T")
  (foreach e ents
    (setq q (ed:BOV:of (car e) (cadr e) (ed:BOV:g "rows" d)))
    (ed:BOV:c x y (+ x bw) (- y rh) (ed:BOV:show (apply fn (list e))) "R" (if (ed:BOV:hot-p q (ed:BOV:g "rows" d)) ed:BOV:*c-new* ed:BOV:*c-val*) "T")
    (setq x (+ x bw)))
  (ed:BOV:c xb y (+ xb (- ed:BOV:*x6* ed:BOV:*x5*)) (- y rh) (ed:BOV:show tot) "R" ed:BOV:*c-new* "T")
  (ed:BOV:c (+ xb (- ed:BOV:*x6* ed:BOV:*x5*)) y w (- y rh) "" "C" 0 "T")
  (- y rh))
;;; 동별형 아래의 동마다 층별 면적표. 줄 수를 맞춰 아래 끝을 같게 → 끝난 (x y)
(defun ed:BOV:plan-det (d cfg y0 / rh rows all mx ls st x y xs ug c a hot bottom)
  (setq rh ed:BOV:*rh* rows (ed:BOV:g "rows" d) x 0.0 mx 0)
  (foreach b (ed:BOV:bds rows)
    (setq ls (ed:BOV:flines (ed:BOV:of b "" rows) (= (ed:c1:cfg-get cfg "sub") "1") "소계") all (cons (cons b ls) all) mx (max mx (length ls))))
  (setq ug (ed:BOV:ug-p rows) bottom (- y0 (* rh (+ 2 mx))))
  (foreach g (reverse all)
    (setq st (vl-some '(lambda (r) (/= (ed:BOV:trim (nth 3 r)) "")) (ed:BOV:of (car g) "" rows))
          xs (list x (+ x 1500.0) (+ x 3000.0) (+ x 6000.0))
          xs (append xs (list (+ x (if st 8100.0 6000.0)) (+ x (if st 9600.0 7500.0)) (+ x (if st 11100.0 9000.0))))
          y y0)
    (ed:BOV:c (nth 0 xs) y (nth 1 xs) (- y rh) "동별" "C" 0 "T")
    (ed:BOV:c (nth 1 xs) y (nth 2 xs) (- y rh) "층별" "C" 0 "T")
    (ed:BOV:c (nth 2 xs) y (nth 3 xs) (- y rh) "용도" "C" 0 "T")
    (if st (ed:BOV:c (nth 3 xs) y (nth 4 xs) (- y rh) "구조" "C" 0 "T"))
    (ed:BOV:c (nth 4 xs) y (nth 5 xs) (- y rh) "면적" "C" 0 "T")
    (ed:BOV:c (nth 5 xs) y (nth 6 xs) (- y rh) "비고" "C" 0 "T")
    (setq y (- y rh) ls (cdr g))
    (ed:BOV:c (nth 0 xs) y (nth 1 xs) bottom (car g) "C" 0 "T")
    (while (< (length ls) mx) (setq ls (append ls (list '("P")))))
    (setq ls (append ls (list (list "S" "합계" (ed:BOV:sum (mapcar '(lambda (r) (nth 4 r)) (ed:BOV:of (car g) "" rows))) nil (ed:BOV:of (car g) "" rows)))))
    (foreach l ls
      (setq hot (cond ((= (car l) "R") (ed:BOV:hot-p (cdr l) rows)) ((= (car l) "S") (ed:BOV:hot-p (nth 4 l) rows))) c (if (= (car l) "R") (cadr l))
            a (cond (c (ed:BOV:show (nth 4 c))) ((= (car l) "S") (ed:BOV:show (nth 2 l))) (T "")))
      (ed:BOV:c (nth 1 xs) y (nth 2 xs) (- y rh) (cond (c (ed:BOV:fname (nth 1 c) ug)) ((= (car l) "S") (cadr l)) (T "")) "C" 0 "T")
      (ed:BOV:c (nth 2 xs) y (nth 3 xs) (- y rh) (if c (nth 2 c) "") "C" 0 "T")
      (if st (ed:BOV:c (nth 3 xs) y (nth 4 xs) (- y rh) (if c (nth 3 c) "") "C" (if hot ed:BOV:*c-new* 0) "T"))
      (ed:BOV:c (nth 4 xs) y (nth 5 xs) (- y rh) a "R" (if hot ed:BOV:*c-new* ed:BOV:*c-val*) "T")
      (ed:BOV:c (nth 5 xs) y (nth 6 xs) (- y rh) (if c (nth 7 c) "") "C" 0 "T")
      (setq y (- y rh)))
    (setq x (+ (nth 6 xs) ed:BOV:*gapx*)))
  (list (- x ed:BOV:*gapx*) bottom)
)
;;; 모두 → (칸들 표폭 표높이 끝x 끝y)
(defun ed:BOV:plan (d cfg / ed:BOV:*cs* rh w y s0 lots first k e h)
  (setq rh ed:BOV:*rh* w (ed:BOV:width d cfg) y (- rh) k (ed:BOV:calc d cfg))
  (ed:BOV:c 0.0 0.0 ed:BOV:*x2* y "구 분" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x2* 0.0 w y "내 용" "C" 0 "T")
  (ed:BOV:c 0.0 y ed:BOV:*x2* (- y ed:BOV:*dbl*) "" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x2* y w (- y ed:BOV:*dbl*) "" "C" 0 "T")
  (setq y (- y ed:BOV:*dbl*) s0 y)
  (foreach p (list (cons "공   사   명" (ed:BOV:trim (ed:BOV:g "name" d))) (cons "대 지 위 치" (ed:BOV:trim (ed:BOV:g "loc" d)))
                   (cons "지 역 지 구" (ed:BOV:trim (ed:BOV:g "zone" d))) (cons "건 물 용 도" (ed:BOV:use-txt d)))
    (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y rh) (car p) "C" 0 "T")
    (ed:BOV:c ed:BOV:*x2* y w (- y rh) (cdr p) "L" ed:BOV:*c-val* "T")
    (setq y (- y rh)))
  ;; 대지면적: 필지마다 공부상 → 신청 외 → 신청면적
  (setq h y first T)
  (foreach l (cond ((ed:BOV:g "lots" d)) ('(("" nil nil nil nil))))
    (ed:BOV:lot y (if first "공부상" "") (car l) (cadr l) w) (setq y (- y rh) first nil))
  (setq first T)
  (foreach l (ed:BOV:g "lots" d)
    (if (and (caddr l) (> (caddr l) 0.0)) (progn (ed:BOV:lot y (if first "신청 외" "") (car l) (caddr l) w) (setq y (- y rh) first nil))))
  (ed:BOV:lot y "신청면적" "" (ed:BOV:g "site" k) w)
  (setq y (- y rh))
  (ed:BOV:c ed:BOV:*x1* h ed:BOV:*x2* y "대 지 면 적" "C" 0 "T")
  (ed:BOV:c 0.0 s0 ed:BOV:*x1* y "공사개요" "C" 0 "T")
  (setq s0 y)
  (ed:BOV:c ed:BOV:*x1* y ed:BOV:*x2* (- y rh) "층         수" "C" 0 "T")
  (ed:BOV:c ed:BOV:*x2* y w (- y rh) (ed:BOV:flr-txt d) "L" ed:BOV:*c-val* "T")
  (setq y (- y rh) y (if (= (ed:c1:cfg-get cfg "fmt") "D") (ed:BOV:plan-d d cfg y w) (ed:BOV:plan-f d cfg y w)))
  (ed:BOV:c 0.0 s0 ed:BOV:*x1* y "건축규모" "C" 0 "T")
  (setq h (- y) e (list w y))
  (if (and (= (ed:c1:cfg-get cfg "fmt") "D") (= (ed:c1:cfg-get cfg "det") "1") (ed:BOV:g "rows" d))
    (setq e (ed:BOV:plan-det d cfg (- y ed:BOV:*gap*))))
  (list (reverse ed:BOV:*cs*) w h (max w (car e)) (cadr e))
)
(defun ed:BOV:lot (y lab no a w)
  (ed:BOV:c ed:BOV:*x2* y ed:BOV:*x3* (- y ed:BOV:*rh*) lab "C" 0 "T")
  (ed:BOV:c ed:BOV:*x3* y ed:BOV:*x4* (- y ed:BOV:*rh*) no "C" ed:BOV:*c-val* "T")
  (ed:BOV:c ed:BOV:*x4* y ed:BOV:*lotx* (- y ed:BOV:*rh*) (ed:BOV:show a) "R" ed:BOV:*c-val* "T")
  (ed:BOV:c ed:BOV:*lotx* y w (- y ed:BOV:*rh*) "" "C" 0 "T"))
;;; 칸들의 테두리 → 겹치지 않게 이은 선 ((x0 y0 x1 y1) …). 표 바깥 테두리(폭 w 높이 h)는 뺌 (폴리선으로 그림)
(defun ed:BOV:lines (cs w h / hs vs out)
  (foreach c cs
    (setq hs (cons (list (cadr c) (car c) (caddr c)) (cons (list (cadddr c) (car c) (caddr c)) hs))
          vs (cons (list (car c) (cadddr c) (cadr c)) (cons (list (caddr c) (cadddr c) (cadr c)) vs))))
  (foreach s (ed:BOV:merge hs)
    (if (not (and (equal (cadr s) 0.0 0.01) (equal (caddr s) w 0.01) (or (equal (car s) 0.0 0.01) (equal (car s) (- h) 0.01))))
      (setq out (cons (list (cadr s) (car s) (caddr s) (car s)) out))))
  (foreach s (ed:BOV:merge vs)
    (if (not (and (equal (cadr s) (- h) 0.01) (equal (caddr s) 0.0 0.01) (or (equal (car s) 0.0 0.01) (equal (car s) w 0.01))))
      (setq out (cons (list (car s) (caddr s) (car s) (cadr s)) out))))
  (reverse out))
;;; (자리 시작 끝) 들을 같은 자리에서 닿거나 겹치면 하나로
(defun ed:BOV:merge (l / out c)
  (setq l (vl-sort l '(lambda (a b)
            (cond ((not (equal (car a) (car b) 0.01)) (< (car a) (car b))) ((not (equal (cadr a) (cadr b) 0.01)) (< (cadr a) (cadr b))) (T (< (caddr a) (caddr b)))))))
  (foreach s l
    (if (and c (equal (car c) (car s) 0.01) (<= (cadr s) (+ (caddr c) 0.01)))
      (setq c (list (car c) (cadr c) (max (caddr c) (caddr s))))
      (progn (if c (setq out (cons c out))) (setq c s))))
  (if c (setq out (cons c out)))
  (reverse out))

;;; ---------- 그리기 ----------
(defun ed:BOV:flat-p () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:BOV:uang () (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T)))
(defun ed:BOV:layer (nm / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:BOV:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER")))
;;; 문자 스타일 '돋움' (사무소 예시와 같음). 없으면 만들고, 만들지 못하면 현재 스타일
(defun ed:BOV:style (/ st)
  (if (not (tblsearch "STYLE" ed:BOV:*style*))
    (progn
      (setq st (vl-catch-all-apply 'vla-Add (list (vla-get-TextStyles (ed:BOV:doc)) ed:BOV:*style*)))
      (if (not (vl-catch-all-error-p st))
        (if (findfile (strcat (cond ((getenv "WINDIR")) ("C:\\Windows")) "\\Fonts\\" ed:BOV:*font*))
          (vl-catch-all-apply 'vla-put-FontFile (list st ed:BOV:*font*))
          (vl-catch-all-apply 'vla-SetFont (list st ed:BOV:*style* :vlax-false :vlax-false 129 50))))))
  (if (tblsearch "STYLE" ed:BOV:*style*) ed:BOV:*style* (getvar "TEXTSTYLE")))
(defun ed:BOV:tw (s h st / b) (setq b (textbox (list '(0 . "TEXT") (cons 1 s) (cons 40 h) (cons 7 st) '(41 . 1.0)))) (if b (- (caadr b) (caar b)) 0.0))
;;; 표 좌표 → WCS. pl = (왼쪽위WCS 각도 비율)
(defun ed:BOV:w (x y pl / o a k)
  (setq o (car pl) a (cadr pl) k (caddr pl))
  (list (+ (car o) (* k (- (* x (cos a)) (* y (sin a))))) (+ (cadr o) (* k (+ (* x (sin a)) (* y (cos a))))) (caddr o)))
;;; WCS → 표 좌표
(defun ed:BOV:iw (p pl / dx dy a k)
  (setq dx (- (car p) (caar pl)) dy (- (cadr p) (cadar pl)) a (cadr pl) k (caddr pl))
  (list (/ (+ (* dx (cos a)) (* dy (sin a))) k) (/ (- (* dy (cos a)) (* dx (sin a))) k)))
(defun ed:BOV:xd (l) (list (list -3 (cons ed:BOV:*app* (mapcar '(lambda (s) (cons 1000 s)) l)))))
(defun ed:BOV:mk-box (x0 y0 x1 y1 pl lay xd)
  (entmakex
    (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline") '(90 . 4) '(70 . 1) '(43 . 0.0) (cons 38 (caddr (car pl))))
            (mapcar '(lambda (q / z) (setq z (ed:BOV:w (car q) (cadr q) pl)) (list 10 (car z) (cadr z)))
                    (list (list x0 y0) (list x1 y0) (list x1 y1) (list x0 y1)))
            (list '(210 0.0 0.0 1.0)) (ed:BOV:xd xd))))
(defun ed:BOV:mk-text (s x y al h col mx pl lay st xd / tw wf p)
  (setq tw (ed:BOV:tw s h st) wf 1.0)
  (if (and mx (> tw mx))
    (setq wf (/ mx tw) ed:BOV:*nsh* (1+ ed:BOV:*nsh*)))
  (if (< wf ed:BOV:*wmin*) (setq wf ed:BOV:*wmin* ed:BOV:*nov* (1+ ed:BOV:*nov*)))
  (setq p (ed:BOV:w x y pl))
  (entmakex
    (append (list '(0 . "TEXT") (cons 8 lay)) (if (> col 0) (list (cons 62 col)))
            (list (cons 10 p) (cons 11 p) (cons 40 (* h (caddr pl))) (cons 1 s) (cons 50 (cadr pl)) (cons 41 wf) (cons 7 st)
                  (cons 72 (cond ((= al "C") 1) ((= al "R") 2) (T 0))) '(73 . 2))
            (ed:BOV:xd xd))))
;;; 두 줄로 나눌 자리: 첫 '(' 앞, 없으면 가운데에 가장 가까운 빈칸·쉼표 뒤 → (앞 뒤) / nil
(defun ed:BOV:cut (s / i n k best c)
  (setq n (strlen s) i 1)
  (if (setq k (vl-string-search "(" s)) (if (> k 1) (setq best k)))
  (if (null best)
    (while (< i n)
      (setq c (substr s i 1))
      (if (and (or (= c " ") (= c ",")) (> i 1) (or (null best) (< (abs (- (* 2 i) n)) (abs (- (* 2 best) n))))) (setq best i))
      (setq i (1+ i))))
  (if (and best (< best n)) (list (ed:BOV:trim (substr s 1 best)) (ed:BOV:trim (substr s (1+ best))))))
;;; 칸 하나의 글. 가운데 맞춤 글이 많이 길면(폭 비율 *wrap* 아래) 두 줄, 글자 높이 0.75 → 그린 개수
(defun ed:BOV:mk-cell (c pl lay st xd / s al x y mx h two k)
  (setq s (nth 4 c) al (nth 5 c) h ed:BOV:*th* k 0
        x (cond ((= al "C") (/ (+ (car c) (caddr c)) 2.0)) ((= al "R") (- (caddr c) ed:BOV:*mr*)) (T (+ (car c) ed:BOV:*ml*)))
        y (if (= (nth 7 c) "M") (/ (+ (cadr c) (cadddr c)) 2.0) (- (cadr c) (/ ed:BOV:*rh* 2.0)))
        mx (- (caddr c) (car c) (if (= al "L") (+ ed:BOV:*ml* ed:BOV:*mr*) (* 2 ed:BOV:*mr*))))
  (if (and (= al "C") (> (* ed:BOV:*wrap* (ed:BOV:tw s h st)) mx)) (setq two (ed:BOV:cut s)))
  (foreach q (if two (list (list (car two) 130.0) (list (cadr two) -130.0)) (list (list s 0.0)))
    (if (ed:BOV:mk-text (car q) x (+ y (cadr q)) al (if two (* 0.75 h) h) (nth 6 c) mx pl lay st xd) (setq k (1+ k))))
  k)
;;; 표를 그림. pl = (왼쪽위WCS 각도 비율) → (객체수 줄인글자수 넘친글자수) / nil (저장할 자료가 너무 큼)
(defun ed:BOV:draw (d cfg pl id / pn cs w h ll lt st tag n ed:BOV:*nsh* ed:BOV:*nov* th pk e)
  (setq pn (ed:BOV:plan d cfg) cs (car pn) w (cadr pn) h (caddr pn) n 0 ed:BOV:*nsh* 0 ed:BOV:*nov* 0 th ed:BOV:*th* pk (ed:BOV:pack d cfg)
        tag (list (strcat "P" id)))
  (if (<= (ed:BOV:bytes pk) 15000)
    (progn
      (regapp ed:BOV:*app*)
      (setq ll (ed:BOV:layer ed:BOV:*lay-l*) lt (ed:BOV:layer ed:BOV:*lay-t*) st (ed:BOV:style))
      ;; 바깥 테두리 폴리선 = 표의 자리와 자료를 가진 객체
      (setq e (ed:BOV:mk-box 0.0 0.0 w (- h) pl ll
                (append (list (strcat "F" id) (strcat "=" (rtos w 2 1)) (strcat "=" (rtos (nth 3 pn) 2 1)) (strcat "=" (rtos (nth 4 pn) 2 1))) pk)))
      (if e
        (progn
          (setq n 1)
          (foreach s (ed:BOV:lines cs w h)
            (if (entmakex (append (list '(0 . "LINE") (cons 8 ll) (cons 10 (ed:BOV:w (car s) (cadr s) pl)) (cons 11 (ed:BOV:w (caddr s) (cadddr s) pl))) (ed:BOV:xd tag)))
              (setq n (1+ n))))
          (foreach c cs
            (if (/= (nth 4 c) "") (setq n (+ n (ed:BOV:mk-cell c pl lt st tag)))))
          (if (= (ed:c1:cfg-get cfg "ttl") "1")
            (progn
              (ed:BOV:mk-box 0.0 1225.0 350.0 875.0 pl ll tag)
              (ed:BOV:mk-text "설계개요" 583.3 1050.0 "L" 350.0 0 nil pl lt st tag)
              (ed:BOV:mk-box 0.0 425.0 200.0 225.0 pl ll tag)
              (ed:BOV:mk-text "건축개요" 333.3 325.0 "L" th 0 nil pl lt st tag)
              (ed:BOV:mk-text "(단위㎡)" (- w ed:BOV:*mr*) 208.0 "R" th 0 nil pl lt st tag)
              (setq n (+ n 5))))
          (list n ed:BOV:*nsh* ed:BOV:*nov*))))))
(defun ed:BOV:bytes (l / n) (setq n 0) (foreach s l (setq n (+ n 4 (* 3 (strlen s))))) n)

;;; ---------- 도면에 있는 표 ----------
(defun ed:BOV:xget (e / x) (setq x (cdr (assoc -3 (entget e (list ed:BOV:*app*))))) (mapcar 'cdr (vl-remove-if-not '(lambda (p) (= (car p) 1000)) (cdr (car x)))))
(defun ed:BOV:all (/ ss i out)      ; 지금 공간에서 ED_BOV 표를 이루는 객체
  (if (setq ss (ssget "_X" (list (cons 410 (getvar "CTAB")) (list -3 (list ed:BOV:*app*)))))
    (progn (setq i (sslength ss)) (while (> i 0) (setq i (1- i) out (cons (ssname ss i) out)))))
  out)
(defun ed:BOV:frame-p (e / x) (setq x (car (ed:BOV:xget e))) (and x (= (substr x 1 1) "F") (= (cdr (assoc 0 (entget e))) "LWPOLYLINE")))
;;; 테두리 → 자리 (왼쪽위WCS 각도 비율)
(defun ed:BOV:pl-of (e / ed v w)
  (setq ed (entget e) v (mapcar 'cdr (vl-remove-if-not '(lambda (p) (= (car p) 10)) ed))
        w (distof (substr (cadr (ed:BOV:xget e)) 2) 2))
  (list (list (car (car v)) (cadr (car v)) (cond ((cdr (assoc 38 ed))) (0.0))) (angle (car v) (cadr v)) (/ (distance (car v) (cadr v)) w)))
(defun ed:BOV:rep (e / ed)      ; 객체의 대표점
  (setq ed (entget e)) (cdr (assoc (if (= (cdr (assoc 0 ed)) "TEXT") 11 10) ed)))
;;; 테두리 e 의 표를 이루는 객체들 (복사한 표는 번호가 같으므로 자리로 가름)
(defun ed:BOV:parts (e / x id pl x1 y1 p out)
  (setq x (ed:BOV:xget e) id (substr (car x) 2) pl (ed:BOV:pl-of e) x1 (distof (substr (caddr x) 2) 2) y1 (distof (substr (cadddr x) 2) 2))
  (foreach q (ed:BOV:all)
    (if (and (not (eq q e)) (= (car (ed:BOV:xget q)) (strcat "P" id)))
      (progn
        (setq p (ed:BOV:iw (ed:BOV:rep q) pl))
        (if (and (< -100.0 (car p) (+ x1 100.0)) (< (- y1 100.0) (cadr p) 1400.0)) (setq out (cons q out))))))
  (cons e out))
;;; 고른 객체 → 그 표의 테두리 / nil
(defun ed:BOV:frame-of (e / id fr)
  (cond
    ((ed:BOV:frame-p e) e)
    ((setq id (car (ed:BOV:xget e)))
      (setq id (substr id 2))
      (foreach q (ed:BOV:all)
        (if (and (null fr) (ed:BOV:frame-p q) (= (substr (car (ed:BOV:xget q)) 2) id) (member e (ed:BOV:parts q))) (setq fr q)))
      fr)))
(defun ed:BOV:new-id (/ n used)
  (foreach q (ed:BOV:all) (if (ed:BOV:frame-p q) (setq used (cons (substr (car (ed:BOV:xget q)) 2) used))))
  (setq n (strcat (rtos (getvar "CDATE") 2 6) (cond ((cdr (assoc 5 (if (entlast) (entget (entlast)))))) ("0"))))
  (while (member n used) (setq n (strcat n "x")))
  n)

;;; ---------- 면적 ----------
(defun ed:BOV:m-p () (= (ed:c1:cfg-get (ed:c1:cfg-load "ED_QE" '(("du" . "mm"))) "du") "m"))   ; 도면 단위 (면적 명령 공통 설정)
;;; 닫힌 객체의 면적 ㎡ (소수 2자리) / nil
(defun ed:BOV:area (e / ed tp a)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (if (cond
        ((member tp '("LWPOLYLINE" "POLYLINE")) (= 1 (logand 1 (cond ((cdr (assoc 70 ed))) (0)))))
        ((= tp "SPLINE") (= 1 (logand 1 (cdr (assoc 70 ed)))))
        ((= tp "ELLIPSE") (equal (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed))) (* 2 pi) 1e-6))
        (T (member tp '("CIRCLE" "REGION" "HATCH"))))
    (progn
      (setq a (vl-catch-all-apply 'vla-get-Area (list (vlax-ename->vla-object e))))
      (if (numberp a) (ed:BOV:r2 (if (ed:BOV:m-p) (abs a) (/ (abs a) 1e6))))))
)
;;; 경계 선택 → (합계 핸들들) / nil. 여러 개면 저마다 소수 2자리로 반올림해 더함 (면적 산출표 QAT 와 같음)
(defun ed:BOV:pick (msg / ss i e a l hs bad)
  (ed:c1:say (strcat msg " - 닫힌 폴리선·원·영역·해치 선택 (여러 개면 더함, Enter = 그대로)"))
  (if (setq ss (ssget '((0 . "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE,REGION,HATCH"))))
    (progn
      (setq i 0 bad 0)
      (while (< i (sslength ss))
        (setq e (ssname ss i) i (1+ i))
        (if (setq a (ed:BOV:area e)) (setq l (cons a l) hs (cons (cdr (assoc 5 (entget e))) hs)) (setq bad (1+ bad))))
      (if (> bad 0) (ed:c1:say (strcat "  닫히지 않아 면적을 잴 수 없는 객체 " (itoa bad) "개는 뺐습니다.")))
      (if l
        (progn
          (ed:c1:say (strcat "  " (itoa (length l)) "개, " (ed:BOV:fmt (ed:BOV:sum l) T) " ㎡"))
          (list (ed:BOV:sum l) (reverse hs))))))
)
;;; 핸들들 → 지금 면적 / nil (하나라도 없거나 닫히지 않음)
(defun ed:BOV:again (hs / e a l ok)
  (setq ok T)
  (foreach h hs
    (setq e (handent h) a (if (and e (entget e)) (ed:BOV:area e)))
    (if a (setq l (cons a l)) (setq ok nil)))
  (if (and ok l) (ed:BOV:sum l)))
;;; 한 칸 다시 재기 → 줄. 부른 함수의 지역 변수 ed:BOV:*log*·ed:BOV:*miss*·ed:BOV:*cnt* 에 셈
(defun ed:BOV:re1 (row iv ih nm / v)
  (if (nth ih row)
    (progn
      (setq v (ed:BOV:again (nth ih row)) ed:BOV:*cnt* (1+ ed:BOV:*cnt*))
      (cond
        ((null v) (setq ed:BOV:*miss* (1+ ed:BOV:*miss*)))
        ((not (ed:BOV:same v (nth iv row)))
          (setq ed:BOV:*log* (cons (strcat nm " " (ed:BOV:show (nth iv row)) " → " (ed:BOV:fmt v T)) ed:BOV:*log*) row (ed:BOV:nset iv v row))))))
  row)
;;; 선택했던 경계를 모두 다시 잼 → (자료 바뀐것들의글 못찾은개수 잰개수)
(defun ed:BOV:remeasure (d / ed:BOV:*log* ed:BOV:*miss* ed:BOV:*cnt*)
  (setq ed:BOV:*miss* 0 ed:BOV:*cnt* 0)
  (setq d (ed:BOV:p "lots" (mapcar '(lambda (x) (ed:BOV:re1 (ed:BOV:re1 x 1 3 (strcat "대지 " (car x))) 2 4 (strcat "신청 외 " (car x)))) (ed:BOV:g "lots" d)) d)
        d (ed:BOV:p "rows" (mapcar '(lambda (x) (ed:BOV:re1 (ed:BOV:re1 x 4 8 (strcat (car x) " " (cadr x))) 5 9 (strcat (car x) " " (cadr x) " 기존"))) (ed:BOV:g "rows" d)) d)
        d (ed:BOV:p "blds" (mapcar '(lambda (x) (ed:BOV:re1 (ed:BOV:re1 (ed:BOV:re1 (ed:BOV:re1 x 2 6 (strcat (car x) " 건축면적")) 3 7 (strcat (car x) " 기존 건축면적"))
                                       4 8 (strcat (car x) " 수평투영면적")) 5 9 (strcat (car x) " 기존 수평투영면적"))) (ed:BOV:g "blds" d)) d))
  (list d (reverse ed:BOV:*log*) ed:BOV:*miss* ed:BOV:*cnt*)
)

;;; ---------- 대화창 ----------
(setq ed:BOV:*dcl*
  '("ed_bov : dialog {"
    "  label = \"건축개요 면적표 (ED_BOV)\";"
    "  : row {"
    "    : column {"
    "      : boxed_column { label = \"공사개요\";"
    "        : edit_box { key = \"name\"; label = \"공사명\"; edit_width = 38; }"
    "        : edit_box { key = \"loc\"; label = \"대지위치\"; edit_width = 38; }"
    "        : edit_box { key = \"zone\"; label = \"지역지구\"; edit_width = 38; }"
    "        : edit_box { key = \"use\"; label = \"건물용도 (비우면 자동)\"; edit_width = 30; }"
    "        : edit_box { key = \"flr\"; label = \"층수 (비우면 자동)\"; edit_width = 30; }"
    "      }"
    "      : boxed_column { label = \"대지면적 (㎡) - 지번 / 공부상 / 신청 외\";"
    "        : list_box { key = \"lots\"; height = 5; width = 50; tabs = \"18 32\"; }"
    "        : row {"
    "          : button { key = \"l_add\"; label = \"추가...\"; }"
    "          : button { key = \"l_edt\"; label = \"고치기...\"; }"
    "          : button { key = \"l_del\"; label = \"지우기\"; }"
    "        }"
    "      }"
    "      : boxed_column { label = \"표 모양\";"
    "        : radio_row { key = \"fmt\";"
    "          : radio_button { key = \"f_f\"; label = \"층별형\"; }"
    "          : radio_button { key = \"f_d\"; label = \"동별형 (여러 동)\"; }"
    "        }"
    "        : radio_row { key = \"col\";"
    "          : radio_button { key = \"c_n\"; label = \"면적 + 비고\"; }"
    "          : radio_button { key = \"c_c\"; label = \"기존 면적 + 변경후\"; }"
    "        }"
    "        : toggle { key = \"sub\"; label = \"같은 층에 용도가 여럿이면 소계 줄 넣기\"; }"
    "        : toggle { key = \"det\"; label = \"동마다 층별 면적표도 아래에 그리기 (동별형)\"; }"
    "        : toggle { key = \"ttl\"; label = \"제목 글자 넣기 (설계개요·건축개요·단위)\"; }"
    "        : edit_box { key = \"tht\"; label = \"문자 높이 (A3 1/100 = 200)\"; edit_width = 8; fixed_width = true; }"
    "      }"
    "    }"
    "    : column {"
    "      : boxed_column { label = \"층별 바닥면적 (㎡) - 동 / 층 / 용도 / 면적 / 기존 면적 / 용적률 제외 / 비고\";"
    "        : list_box { key = \"rows\"; height = 15; width = 88; tabs = \"9 18 44 56 68 75\"; }"
    "        : row {"
    "          : button { key = \"r_add\"; label = \"추가...\"; }"
    "          : button { key = \"r_edt\"; label = \"고치기...\"; }"
    "          : button { key = \"r_dup\"; label = \"복사\"; }"
    "          : button { key = \"r_del\"; label = \"지우기\"; }"
    "          : button { key = \"r_up\"; label = \"위로\"; }"
    "          : button { key = \"r_dn\"; label = \"아래로\"; }"
    "        }"
    "      }"
    "      : boxed_column { label = \"동별 건축면적 (㎡) - 동 / 건축면적 / 그 가운데 수평투영면적 / 기존 건축면적 / 기존 수평투영\";"
    "        : list_box { key = \"blds\"; height = 5; width = 88; tabs = \"20 34 50 66\"; }"
    "        : row {"
    "          : button { key = \"b_edt\"; label = \"고치기...\"; }"
    "          : button { key = \"again\"; label = \"선택했던 경계 다시 재기\"; }"
    "        }"
    "      }"
    "      : row { fixed_width = true; alignment = left;"
    "        : edit_box { key = \"bcr\"; label = \"법정 건폐율 (%)\"; edit_width = 7; fixed_width = true; }"
    "        : edit_box { key = \"far\"; label = \"법정 용적률 (%)\"; edit_width = 7; fixed_width = true; }"
    "      }"
    "      : text { key = \"s1\"; width = 88; }"
    "      : text { key = \"s2\"; width = 88; }"
    "      : text { key = \"msg\"; width = 88; }"
    "    }"
    "  }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"표 그리기\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"
    "ed_bov_lot : dialog {"
    "  label = \"대지면적 - 필지\";"
    "  : edit_box { key = \"no\"; label = \"지번\"; edit_width = 24; }"
    "  : row { : edit_box { key = \"a\"; label = \"공부상 면적 (㎡)\"; edit_width = 14; } : button { key = \"p1\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"x\"; label = \"신청 외 면적 (㎡)\"; edit_width = 14; } : button { key = \"p2\"; label = \"경계 선택 <\"; } }"
    "  : text { key = \"msg\"; width = 56; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }"
    "    : button { key = \"more\"; label = \"확인하고 다음 필지\"; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }"
    "  }"
    "}"
    "ed_bov_row : dialog {"
    "  label = \"층별 바닥면적 - 한 줄\";"
    "  : row {"
    "    : edit_box { key = \"bd\"; label = \"동\"; edit_width = 12; }"
    "    : edit_box { key = \"fl\"; label = \"층 (1 · 1층 · B1 · 지하1층)\"; edit_width = 10; }"
    "  }"
    "  : row { : edit_box { key = \"us\"; label = \"용도\"; edit_width = 34; } : popup_list { key = \"usp\"; edit_width = 22; } }"
    "  : edit_box { key = \"st\"; label = \"구조 (동별형의 층별 면적표에만)\"; edit_width = 24; }"
    "  : row { : edit_box { key = \"a\"; label = \"면적 (㎡)\"; edit_width = 14; } : button { key = \"p1\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"o\"; label = \"기존 면적 (㎡, 변경 전)\"; edit_width = 14; } : button { key = \"p2\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"nt\"; label = \"비고 ('기존' 이면 기존 건물)\"; edit_width = 14; } : popup_list { key = \"ntp\"; edit_width = 12; } }"
    "  : toggle { key = \"ex\"; label = \"용적률 산정에서 제외 (지하층·부속 주차장 등)\"; }"
    "  : text { key = \"msg\"; width = 66; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }"
    "    : button { key = \"more\"; label = \"확인하고 다음 층\"; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }"
    "  }"
    "}"
    "ed_bov_bld : dialog {"
    "  label = \"건축면적\";"
    "  : text { key = \"nm\"; width = 60; }"
    "  : row { : edit_box { key = \"a\"; label = \"건축면적 (㎡)\"; edit_width = 14; } : button { key = \"p1\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"x\"; label = \"그 가운데 수평투영면적 (㎡)\"; edit_width = 14; } : button { key = \"p2\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"o\"; label = \"기존 건축면적 (㎡, 변경 전)\"; edit_width = 14; } : button { key = \"p3\"; label = \"경계 선택 <\"; } }"
    "  : row { : edit_box { key = \"y\"; label = \"기존 수평투영면적 (㎡)\"; edit_width = 14; } : button { key = \"p4\"; label = \"경계 선택 <\"; } }"
    "  : text { label = \"수평투영면적은 건축면적에 이미 들어 있는 값으로 보고 더하지 않습니다.\"; }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }"
    "}"))

;;; 대화창 하나를 열고 (init 함수 실행) → 닫은 코드 / -1 (열지 못함). acts = ((칸 . 실행할 글) …)
;;; 칸 값은 acts 의 글 안에서 부른 함수의 지역 변수에 담음
(defun ed:BOV:open (nm init acts / path id st)
  (setq path (ed:c1:dcl-write ed:BOV:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog nm id))
    (progn
      (apply init nil)
      (foreach a acts (action_tile (car a) (cdr a)))
      (setq st (start_dialog)))
    (ed:c1:say "[ED_BOV] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  st)
(defun ed:BOV:fill (key l) (start_list key) (foreach s l (add_list s)) (end_list))

;;; --- 작은 대화창 (필지·층·건축면적) 공통: 양식 fm = ((칸 . 글) …), hs = ((칸 값 핸들들) …) 경계로 잰 칸 ---
(defun ed:BOV:f-get (fm keys) (foreach k keys (setq fm (ed:BOV:p k (ed:BOV:trim (get_tile k)) fm))) fm)
;;; 칸의 값과 핸들. 경계로 잰 뒤 손으로 고쳤으면 핸들은 버림
(defun ed:BOV:f-num (fm k / v) (setq v (ed:BOV:num (ed:BOV:g k fm))) (if (numberp v) v))
(defun ed:BOV:f-hs (fm hs k / h) (setq h (ed:BOV:g k hs)) (if (and h (ed:BOV:same (car h) (ed:BOV:f-num fm k))) (cadr h)))
(defun ed:BOV:f-chk (fm nums txts / er)
  (foreach p nums (if (and (null er) (= (ed:BOV:num (ed:BOV:g (car p) fm)) 'bad)) (setq er (strcat (cdr p) "은 숫자로 넣으세요 (예 123.45)."))))
  (foreach p txts (if (and (null er) (> (strlen (ed:BOV:g (car p) fm)) ed:BOV:*slen*)) (setq er (strcat (cdr p) " 글자는 " (itoa ed:BOV:*slen*) "자까지 넣을 수 있습니다."))))
  er)
;;; 경계 선택 결과를 양식에 (fm hs)
(defun ed:BOV:f-pick (fm hs k nm / r)
  (if (setq r (ed:BOV:pick nm)) (setq fm (ed:BOV:p k (ed:BOV:fmt (car r) T) fm) hs (ed:BOV:p k r hs)))
  (list fm hs))

;;; 필지 → (필지 다음"1"/nil) / nil. x = 고칠 필지 / nil
(defun ed:BOV:lot-dlg (x / fm hs st go res t2 ck)
  (if (null x) (setq x (list "" nil nil nil nil)))
  (setq fm (list (cons "no" (car x)) (cons "a" (ed:BOV:fmt (cadr x) T)) (cons "x" (ed:BOV:fmt (caddr x) T)))
        hs (list (list "a" (cadr x) (nth 3 x)) (list "x" (caddr x) (nth 4 x))) go T)
  (while go
    (setq st (ed:BOV:open "ed_bov_lot"
      '(lambda () (foreach p fm (set_tile (car p) (cdr p))) (mode_tile (if (= (ed:BOV:g "no" fm) "") "no" "a") 2))
      (list (cons "p1" "(setq fm (ed:BOV:f-get fm '(\"no\" \"a\" \"x\"))) (done_dialog 5)")
            (cons "p2" "(setq fm (ed:BOV:f-get fm '(\"no\" \"a\" \"x\"))) (done_dialog 6)")
            (cons "accept" "(if (setq ck (ed:BOV:lot-chk (setq fm (ed:BOV:f-get fm '(\"no\" \"a\" \"x\"))))) (set_tile \"msg\" ck) (done_dialog 1))")
            (cons "more" "(if (setq ck (ed:BOV:lot-chk (setq fm (ed:BOV:f-get fm '(\"no\" \"a\" \"x\"))))) (set_tile \"msg\" ck) (done_dialog 2))"))))
    (cond
      ((= st 5) (setq t2 (ed:BOV:f-pick fm hs "a" "공부상 면적") fm (car t2) hs (cadr t2)))
      ((= st 6) (setq t2 (ed:BOV:f-pick fm hs "x" "신청 외 면적") fm (car t2) hs (cadr t2)))
      ((member st '(1 2))
        (setq go nil res (list (list (ed:BOV:g "no" fm) (ed:BOV:f-num fm "a") (ed:BOV:f-num fm "x") (ed:BOV:f-hs fm hs "a") (ed:BOV:f-hs fm hs "x")) (= st 2))))
      (T (setq go nil))))
  res)
(defun ed:BOV:lot-chk (fm)
  (cond
    ((ed:BOV:f-chk fm '(("a" . "공부상 면적") ("x" . "신청 외 면적")) '(("no" . "지번"))))
    ((null (ed:BOV:f-num fm "a")) "공부상 면적을 넣으세요.")
    ((and (ed:BOV:f-num fm "x") (> (ed:BOV:f-num fm "x") (ed:BOV:f-num fm "a"))) "신청 외 면적이 공부상 면적보다 큽니다.")))

;;; 층 한 줄 → (줄 다음"1"/nil) / nil. x 줄 · uses 쓴 용도들 · chg 기존 면적 칸을 쓰는지
(setq ed:BOV:*rk* '("bd" "fl" "us" "st" "a" "o" "nt" "ex"))
(defun ed:BOV:row-dlg (x uses chg / fm hs st go res t2 ck ug)
  (setq ug (ed:BOV:under-p (nth 1 x)))
  (setq fm (list (cons "bd" (nth 0 x)) (cons "fl" (nth 1 x)) (cons "us" (nth 2 x)) (cons "st" (nth 3 x))
                 (cons "a" (ed:BOV:fmt (nth 4 x) T)) (cons "o" (ed:BOV:fmt (nth 5 x) T)) (cons "nt" (nth 7 x)) (cons "ex" (nth 6 x)))
        hs (list (list "a" (nth 4 x) (nth 8 x)) (list "o" (nth 5 x) (nth 9 x))) go T)
  (while go
    (setq st (ed:BOV:open "ed_bov_row"
      '(lambda ()
         (foreach p fm (set_tile (car p) (cdr p)))
         (ed:BOV:fill "usp" (cons "쓴 용도에서 고르기" uses)) (ed:BOV:fill "ntp" (cons "고르기" ed:BOV:*notes*))
         (mode_tile "o" (if chg 0 1)) (mode_tile "p2" (if chg 0 1))
         (mode_tile (if (= (ed:BOV:g "us" fm) "") "us" "a") 2))
      (list (cons "usp" "(if (> (atoi $value) 0) (set_tile \"us\" (nth (1- (atoi $value)) uses)))")
            (cons "ntp" "(if (> (atoi $value) 0) (set_tile \"nt\" (nth (1- (atoi $value)) ed:BOV:*notes*)))")
            (cons "fl" "(setq ug (ed:BOV:ex-sync ug))")
            (cons "p1" "(setq ug (ed:BOV:ex-sync ug)) (setq fm (ed:BOV:f-get fm ed:BOV:*rk*)) (done_dialog 5)")
            (cons "p2" "(setq ug (ed:BOV:ex-sync ug)) (setq fm (ed:BOV:f-get fm ed:BOV:*rk*)) (done_dialog 6)")
            (cons "accept" "(setq ug (ed:BOV:ex-sync ug)) (if (setq ck (ed:BOV:row-chk (setq fm (ed:BOV:f-get fm ed:BOV:*rk*)))) (set_tile \"msg\" ck) (done_dialog 1))")
            (cons "more" "(setq ug (ed:BOV:ex-sync ug)) (if (setq ck (ed:BOV:row-chk (setq fm (ed:BOV:f-get fm ed:BOV:*rk*)))) (set_tile \"msg\" ck) (done_dialog 2))"))))
    (cond
      ((= st 5) (setq t2 (ed:BOV:f-pick fm hs "a" (strcat (ed:BOV:g "fl" fm) " 면적")) fm (car t2) hs (cadr t2)))
      ((= st 6) (setq t2 (ed:BOV:f-pick fm hs "o" (strcat (ed:BOV:g "fl" fm) " 기존 면적")) fm (car t2) hs (cadr t2)))
      ((member st '(1 2)) (setq go nil res (list (ed:BOV:row-of fm hs) (= st 2))))
      (T (setq go nil))))
  res)
(defun ed:BOV:under-p (s / n) (setq n (ed:BOV:fnum s)) (and n (< n 0)))
;;; 층 칸이 지상 ↔ 지하로 바뀌었으면 '제외' 를 끄고 켬 (ug = 앞서 본 값 → 지금 값)
(defun ed:BOV:ex-sync (ug / v)
  (setq v (ed:BOV:under-p (get_tile "fl")))
  (if (/= (null v) (null ug)) (set_tile "ex" (if v "1" "0")))
  v)
(defun ed:BOV:row-of (fm hs)
  (list (if (= (ed:BOV:g "bd" fm) "") "본동" (ed:BOV:g "bd" fm)) (ed:BOV:g "fl" fm) (ed:BOV:g "us" fm) (ed:BOV:g "st" fm)
        (ed:BOV:f-num fm "a") (ed:BOV:f-num fm "o") (if (= (ed:BOV:g "ex" fm) "1") "1" "0") (ed:BOV:g "nt" fm) (ed:BOV:f-hs fm hs "a") (ed:BOV:f-hs fm hs "o")))
(defun ed:BOV:row-chk (fm)
  (cond
    ((= (ed:BOV:g "fl" fm) "") "층을 넣으세요 (예 1층, B1, 옥탑).")
    ((ed:BOV:f-chk fm '(("a" . "면적") ("o" . "기존 면적")) '(("bd" . "동") ("fl" . "층") ("us" . "용도") ("st" . "구조") ("nt" . "비고"))))
    ((and (null (ed:BOV:f-num fm "a")) (null (ed:BOV:f-num fm "o"))) "면적을 넣거나 경계를 선택하세요.")))
;;; 다음에 넣을 줄: 같은 동·용도·구조·비고, 다음 층
(defun ed:BOV:row-next (x / f)
  (if (null x) (list "본동" "1층" "" "" nil nil "0" "신축" nil nil)
    (progn (setq f (ed:BOV:fnext (nth 1 x)))
      (list (nth 0 x) f (nth 2 x) (nth 3 x) nil nil (if (and (ed:BOV:fnum f) (< (ed:BOV:fnum f) 0)) "1" "0") (nth 7 x) nil nil))))

;;; 건축면적 한 줄 → 줄 / nil
(defun ed:BOV:bld-dlg (x chg / fm hs st go res t2 ck)
  (setq fm (list (cons "a" (ed:BOV:fmt (nth 2 x) T)) (cons "o" (ed:BOV:fmt (nth 3 x) T)) (cons "x" (ed:BOV:fmt (nth 4 x) T)) (cons "y" (ed:BOV:fmt (nth 5 x) T)))
        hs (list (list "a" (nth 2 x) (nth 6 x)) (list "o" (nth 3 x) (nth 7 x)) (list "x" (nth 4 x) (nth 8 x)) (list "y" (nth 5 x) (nth 9 x))) go T)
  (while go
    (setq st (ed:BOV:open "ed_bov_bld"
      '(lambda ()
         (foreach p fm (set_tile (car p) (cdr p)))
         (set_tile "nm" (ed:BOV:ent-name x))
         (foreach k '("o" "y" "p3" "p4") (mode_tile k (if chg 0 1)))
         (mode_tile "a" 2))
      (cons (cons "accept" "(if (setq ck (ed:BOV:bld-chk (setq fm (ed:BOV:f-get fm '(\"a\" \"o\" \"x\" \"y\"))))) (set_tile \"msg\" ck) (done_dialog 1))")
        (mapcar '(lambda (k n) (cons k (strcat "(setq fm (ed:BOV:f-get fm '(\"a\" \"o\" \"x\" \"y\"))) (done_dialog " n ")"))) '("p1" "p2" "p3" "p4") '("5" "6" "7" "8")))))
    (cond
      ((member st '(5 6 7 8))
        (setq t2 (ed:BOV:f-pick fm hs (nth (- st 5) '("a" "x" "o" "y")) (nth (- st 5) '("건축면적" "수평투영면적" "기존 건축면적" "기존 수평투영면적")))
              fm (car t2) hs (cadr t2)))
      ((= st 1)
        (setq go nil res (append (list (car x) (cadr x)) (mapcar '(lambda (k) (ed:BOV:f-num fm k)) '("a" "o" "x" "y"))
                                 (mapcar '(lambda (k) (ed:BOV:f-hs fm hs k)) '("a" "o" "x" "y")))))
      (T (setq go nil))))
  res)
(defun ed:BOV:bld-chk (fm)
  (cond
    ((ed:BOV:f-chk fm '(("a" . "건축면적") ("o" . "기존 건축면적") ("x" . "수평투영면적") ("y" . "기존 수평투영면적")) nil))
    ((or (and (ed:BOV:f-num fm "x") (> (ed:BOV:f-num fm "x") (cond ((ed:BOV:f-num fm "a")) (0.0))))
         (and (ed:BOV:f-num fm "y") (> (ed:BOV:f-num fm "y") (cond ((ed:BOV:f-num fm "o")) (0.0)))))
      "수평투영면적은 건축면적에 들어 있는 값이라 건축면적보다 클 수 없습니다.")))
(defun ed:BOV:ent-name (e) (strcat (car e) (cond ((= (cadr e) "E") " - 기존") ((= (cadr e) "N") " - 금회신청") (T ""))))

;;; --- 큰 대화창 ---
(defun ed:BOV:m-lists (/ i)
  (ed:BOV:fill "lots" (mapcar '(lambda (l) (strcat (if (= (car l) "") "(지번 없음)" (car l)) "\t" (ed:BOV:show (cadr l)) "\t" (ed:BOV:show (caddr l)))) (ed:BOV:g "lots" ed:BOV:*data*)))
  (ed:BOV:fill "rows" (mapcar '(lambda (r) (strcat (car r) "\t" (cadr r) "\t" (caddr r) "\t" (ed:BOV:show (nth 4 r)) "\t" (ed:BOV:show (nth 5 r)) "\t"
                                             (if (= (nth 6 r) "1") "제외" "") "\t" (nth 7 r))) (ed:BOV:g "rows" ed:BOV:*data*)))
  (ed:BOV:fill "blds" (mapcar '(lambda (e / b) (setq b (ed:BOV:bld ed:BOV:*data* e))
                                 (strcat (ed:BOV:ent-name e) "\t" (ed:BOV:show (nth 2 b)) "\t" (ed:BOV:show (nth 4 b)) "\t" (ed:BOV:show (nth 3 b)) "\t" (ed:BOV:show (nth 5 b))))
                              (ed:BOV:ents ed:BOV:*data* ed:BOV:*cfg*)))
  (foreach p (list (cons "lots" ed:BOV:*il*) (cons "rows" ed:BOV:*ir*) (cons "blds" ed:BOV:*ib*))
    (setq i (cdr p))
    (if (and i (< i (length (if (= (car p) "blds") (ed:BOV:ents ed:BOV:*data* ed:BOV:*cfg*) (ed:BOV:g (car p) ed:BOV:*data*))))) (set_tile (car p) (itoa i))))
  (ed:BOV:m-sum))
(defun ed:BOV:m-sum (/ k)
  (setq k (ed:BOV:calc ed:BOV:*data* ed:BOV:*cfg*))
  (set_tile "s1" (strcat "대지 " (ed:BOV:show (ed:BOV:g "site" k)) " · 건축면적 " (ed:BOV:show (ed:BOV:g "ba" k)) " · 연면적 " (ed:BOV:show (ed:BOV:g "tot" k))
                         " · 용적률산정 " (ed:BOV:show (ed:BOV:g "fa" k)) " ㎡"))
  (set_tile "s2" (strcat "건폐율 " (ed:BOV:pshow (ed:BOV:g "bcr" k)) (ed:BOV:over (ed:BOV:g "bcr" k) (ed:BOV:g "bcr" ed:BOV:*data*))
                         " · 용적률 " (ed:BOV:pshow (ed:BOV:g "far" k)) (ed:BOV:over (ed:BOV:g "far" k) (ed:BOV:g "far" ed:BOV:*data*)))))
(defun ed:BOV:over (v leg / m)
  (setq m (distof (vl-string-right-trim "% " (ed:BOV:trim leg)) 2))
  (cond ((null m) "") ((and v (> v (+ m 1e-6))) (strcat " (법정 " (ed:BOV:legal leg) " 넘음)")) (T (strcat " (법정 " (ed:BOV:legal leg) ")"))))
(defun ed:BOV:m-grab ()      ; 칸 → ed:BOV:*data*·ed:BOV:*cfg* (부른 함수의 지역 변수)
  (foreach k ed:BOV:*keys* (setq ed:BOV:*data* (ed:BOV:p k (ed:BOV:trim (get_tile k)) ed:BOV:*data*)))
  (setq ed:BOV:*cfg* (ed:c1:cfg-set ed:BOV:*cfg* "fmt" (if (= (get_tile "fmt") "f_d") "D" "F")) ed:BOV:*cfg* (ed:c1:cfg-set ed:BOV:*cfg* "col" (if (= (get_tile "col") "c_c") "C" "N")))
  (foreach k '("sub" "det" "ttl") (setq ed:BOV:*cfg* (ed:c1:cfg-set ed:BOV:*cfg* k (get_tile k))))
  (setq ed:BOV:*cfg* (ed:c1:cfg-set ed:BOV:*cfg* "tht" (ed:BOV:trim (get_tile "tht")))))
(defun ed:BOV:m-modes (/ dd)
  (setq dd (= (ed:c1:cfg-get ed:BOV:*cfg* "fmt") "D"))
  (mode_tile "col" (if dd 1 0)) (mode_tile "det" (if dd 0 1)))
(defun ed:BOV:m-init ()
  (foreach k ed:BOV:*keys* (set_tile k (ed:BOV:g k ed:BOV:*data*)))
  (set_tile "fmt" (if (= (ed:c1:cfg-get ed:BOV:*cfg* "fmt") "D") "f_d" "f_f")) (set_tile "col" (if (= (ed:c1:cfg-get ed:BOV:*cfg* "col") "C") "c_c" "c_n"))
  (foreach k '("sub" "det" "ttl" "tht") (set_tile k (ed:c1:cfg-get ed:BOV:*cfg* k)))
  (set_tile "msg" (if ed:BOV:*msg* ed:BOV:*msg* "")) (setq ed:BOV:*msg* nil)
  (ed:BOV:m-modes) (ed:BOV:m-lists))
(defun ed:BOV:m-chk (/ er)
  (foreach p '(("name" . "공사명") ("loc" . "대지위치") ("zone" . "지역지구") ("use" . "건물용도") ("flr" . "층수"))
    (if (and (null er) (> (strlen (ed:BOV:g (car p) ed:BOV:*data*)) ed:BOV:*slen*)) (setq er (strcat (cdr p) "은 " (itoa ed:BOV:*slen*) "자까지 넣을 수 있습니다."))))
  (cond
    (er)
    ((null (ed:BOV:g "rows" ed:BOV:*data*)) "층별 바닥면적을 한 줄 이상 넣으세요.")
    ((vl-some '(lambda (k / s) (setq s (vl-string-right-trim "% " (ed:BOV:g k ed:BOV:*data*))) (and (/= s "") (not (distof s 2)))) '("bcr" "far")) "법정 건폐율·용적률은 숫자로 넣으세요 (예 60).")
    ((not (ed:BOV:pos (ed:c1:cfg-get ed:BOV:*cfg* "tht"))) "문자 높이는 0보다 큰 숫자로 넣으세요.")))
;;; 목록에서 줄 지우기·옮기기 (창을 닫지 않고)
(defun ed:BOV:m-edit (key op / l i n v)
  (setq l (ed:BOV:g key ed:BOV:*data*) i (if (= key "lots") ed:BOV:*il* ed:BOV:*ir*) n (length l))
  (cond
    ((or (null i) (>= i n)) (set_tile "msg" "먼저 목록에서 줄을 선택하세요."))
    ((= op "del") (setq l (ed:BOV:ndel i l) i (if l (min i (1- (length l))))))
    ((= op "dup") (setq l (ed:BOV:nins i (nth i l) l) i (1+ i)))
    ((and (= op "up") (> i 0)) (setq v (nth i l) l (ed:BOV:nset i (nth (1- i) l) l) l (ed:BOV:nset (1- i) v l) i (1- i)))
    ((and (= op "dn") (< i (1- n))) (setq v (nth i l) l (ed:BOV:nset i (nth (1+ i) l) l) l (ed:BOV:nset (1+ i) v l) i (1+ i))))
  (setq ed:BOV:*data* (ed:BOV:p key l ed:BOV:*data*))
  (if (= key "lots") (setq ed:BOV:*il* i) (setq ed:BOV:*ir* i))
  (ed:BOV:m-lists))
(defun ed:BOV:uses (/ out) (foreach r (ed:BOV:g "rows" ed:BOV:*data*) (if (and (/= (caddr r) "") (not (member (caddr r) out))) (setq out (cons (caddr r) out)))) (reverse out))
;;; 큰 대화창 → (자료 설정) / nil (취소 — 넣은 내용은 ed:BOV:*draft* 에 남김)
(defun ed:BOV:edit (ed:BOV:*data* ed:BOV:*cfg* / st go res ed:BOV:*il* ed:BOV:*ir* ed:BOV:*ib* ed:BOV:*msg* r e sel ck)
  (setq go T)
  (while go
    (setq st (ed:BOV:open "ed_bov" 'ed:BOV:m-init
      (append
        (mapcar '(lambda (k) (cons k "(ed:BOV:m-grab) (ed:BOV:m-modes) (ed:BOV:m-lists)")) '("fmt" "col" "bcr" "far"))
        (list
          (cons "lots" "(setq ed:BOV:*il* (atoi $value)) (if (= $reason 4) (progn (ed:BOV:m-grab) (done_dialog 11)))")
          (cons "rows" "(setq ed:BOV:*ir* (atoi $value)) (if (= $reason 4) (progn (ed:BOV:m-grab) (done_dialog 21)))")
          (cons "blds" "(setq ed:BOV:*ib* (atoi $value)) (if (= $reason 4) (progn (ed:BOV:m-grab) (done_dialog 30)))")
          (cons "l_add" "(ed:BOV:m-grab) (done_dialog 10)")
          (cons "l_edt" "(ed:BOV:m-grab) (if ed:BOV:*il* (done_dialog 11) (set_tile \"msg\" \"먼저 목록에서 필지를 선택하세요.\"))")
          (cons "l_del" "(ed:BOV:m-edit \"lots\" \"del\")")
          (cons "r_add" "(ed:BOV:m-grab) (done_dialog 20)")
          (cons "r_edt" "(ed:BOV:m-grab) (if ed:BOV:*ir* (done_dialog 21) (set_tile \"msg\" \"먼저 목록에서 층을 선택하세요.\"))")
          (cons "r_dup" "(ed:BOV:m-edit \"rows\" \"dup\")")
          (cons "r_del" "(ed:BOV:m-edit \"rows\" \"del\")")
          (cons "r_up" "(ed:BOV:m-edit \"rows\" \"up\")")
          (cons "r_dn" "(ed:BOV:m-edit \"rows\" \"dn\")")
          (cons "b_edt" "(ed:BOV:m-grab) (if (or ed:BOV:*ib* (= 1 (length (ed:BOV:ents ed:BOV:*data* ed:BOV:*cfg*)))) (done_dialog 30) (set_tile \"msg\" \"먼저 목록에서 동을 선택하세요.\"))")
          (cons "again" "(ed:BOV:m-grab) (done_dialog 40)")
          (cons "accept" "(ed:BOV:m-grab) (if (setq ck (ed:BOV:m-chk)) (set_tile \"msg\" ck) (done_dialog 1))")
          (cons "cancel" "(ed:BOV:m-grab) (done_dialog 0)")))))
    (cond
      ((= st 1) (setq go nil res (list ed:BOV:*data* (ed:BOV:fix ed:BOV:*cfg*))))
      ((= st 10)
        (setq r T)
        (while r
          (if (setq r (ed:BOV:lot-dlg nil))
            (setq ed:BOV:*data* (ed:BOV:p "lots" (append (ed:BOV:g "lots" ed:BOV:*data*) (list (car r))) ed:BOV:*data*) ed:BOV:*il* (1- (length (ed:BOV:g "lots" ed:BOV:*data*))) r (cadr r)))))
      ((and (= st 11) ed:BOV:*il* (nth ed:BOV:*il* (ed:BOV:g "lots" ed:BOV:*data*)))
        (if (setq r (ed:BOV:lot-dlg (nth ed:BOV:*il* (ed:BOV:g "lots" ed:BOV:*data*)))) (setq ed:BOV:*data* (ed:BOV:p "lots" (ed:BOV:nset ed:BOV:*il* (car r) (ed:BOV:g "lots" ed:BOV:*data*)) ed:BOV:*data*))))
      ((or (= st 20) (and (= st 21) ed:BOV:*ir* (nth ed:BOV:*ir* (ed:BOV:g "rows" ed:BOV:*data*))))
        ;; 추가 = 선택한 줄(없으면 끝 줄) 다음 층을 그 뒤에. 고치기에서 '다음 층' 을 누르면 이어서 추가
        (setq sel (if (and ed:BOV:*ir* (nth ed:BOV:*ir* (ed:BOV:g "rows" ed:BOV:*data*))) ed:BOV:*ir* (if (ed:BOV:g "rows" ed:BOV:*data*) (1- (length (ed:BOV:g "rows" ed:BOV:*data*)))))
              e (if (= st 21) (nth ed:BOV:*ir* (ed:BOV:g "rows" ed:BOV:*data*)) (ed:BOV:row-next (if sel (nth sel (ed:BOV:g "rows" ed:BOV:*data*))))) r T)
        (while r
          (if (setq r (ed:BOV:row-dlg e (ed:BOV:uses) (ed:BOV:chg-p ed:BOV:*cfg*)))
            (progn
              (if (= st 21)
                (setq ed:BOV:*data* (ed:BOV:p "rows" (ed:BOV:nset ed:BOV:*ir* (car r) (ed:BOV:g "rows" ed:BOV:*data*)) ed:BOV:*data*) st 20 sel ed:BOV:*ir*)
                (setq ed:BOV:*data* (ed:BOV:p "rows" (ed:BOV:nins sel (car r) (ed:BOV:g "rows" ed:BOV:*data*)) ed:BOV:*data*) sel (if sel (1+ sel) 0) ed:BOV:*ir* sel))
              (setq e (ed:BOV:row-next (car r)) r (cadr r))))))
      ((= st 30)
        (setq e (nth (if ed:BOV:*ib* ed:BOV:*ib* 0) (ed:BOV:ents ed:BOV:*data* ed:BOV:*cfg*)))
        (if (and e (setq r (ed:BOV:bld-dlg (ed:BOV:bld ed:BOV:*data* e) (ed:BOV:chg-p ed:BOV:*cfg*)))) (setq ed:BOV:*data* (ed:BOV:bld-set ed:BOV:*data* r))))
      ((= st 40)
        (setq r (ed:BOV:remeasure ed:BOV:*data*) ed:BOV:*data* (car r)
              ed:BOV:*msg* (cond ((= (cadddr r) 0) "경계를 선택해서 넣은 면적이 없습니다.")
                        (T (strcat "경계 " (itoa (cadddr r)) "칸을 다시 쟀습니다. 바뀐 값 " (itoa (length (cadr r))) "개"
                                   (if (> (caddr r) 0) (strcat ", 경계를 찾지 못해 그대로 둔 값 " (itoa (caddr r)) "개") "") "."))))
        (if (cadr r) (alert (strcat "다시 잰 면적 (㎡)\n\n" (ed:BOV:join (ed:BOV:head (cadr r) 20) "\n") (if (> (length (cadr r)) 20) "\n…" "")))))
      ((member st '(11 21)))
      (T (setq go nil) (if (and (= st 0) (not (ed:BOV:empty-p ed:BOV:*data*))) (setq ed:BOV:*draft* (list ed:BOV:*data* ed:BOV:*cfg*))))))
  res
)
(defun ed:BOV:head (l n / out) (while (and l (> n 0)) (setq out (cons (car l) out) l (cdr l) n (1- n))) (reverse out))

;;; ---------- 명령 ----------
;;; 스크립트 실행 중(자동 시험)에는 대화창 대신 ed:BOV:*auto* = (자료 설정) 을 씀
(defun ed:BOV:ask (data cfg / r)
  (cond
    ((/= 4 (logand 4 (getvar "CMDACTIVE"))) (ed:BOV:edit data cfg))
    (ed:BOV:*auto* (setq r ed:BOV:*auto* ed:BOV:*auto* nil) r)
    (T (ed:c1:say "[ED_BOV] 스크립트에서는 대화창을 열 수 없습니다.") nil)))
;;; 고칠 표 → 테두리 / nil (새 표)
(defun ed:BOV:which (/ go p r)
  (if (vl-some 'ed:BOV:frame-p (ed:BOV:all))
    (progn
      (setq go T)
      (while go
        (setvar "ERRNO" 0)
        (setq p (entsel "\n고칠 건축개요 표의 선이나 글자 선택 (Enter = 새 표): "))
        (cond
          ((and p (setq r (ed:BOV:frame-of (car p)))) (setq go nil))
          (p (ed:c1:say "  ED_BOV 로 그린 표가 아닙니다."))
          ((= (getvar "ERRNO") 7) (ed:c1:say "  선택한 객체가 없습니다."))
          (T (setq go nil))))
      r)))
(defun ed:BOV:report (d cfg r fr / k)
  (setq k (ed:BOV:calc d cfg))
  (ed:c1:say (strcat "[ED_BOV] 건축개요 표를 " (if fr "고쳐 그렸습니다" "그렸습니다") " (객체 " (itoa (car r)) "개)."))
  (ed:c1:say (strcat "  대지 " (ed:BOV:show (ed:BOV:g "site" k)) " / 건축면적 " (ed:BOV:show (ed:BOV:g "ba" k)) " / 연면적 " (ed:BOV:show (ed:BOV:g "tot" k))
                     " / 용적률산정연면적 " (ed:BOV:show (ed:BOV:g "fa" k)) " ㎡"))
  (ed:c1:say (strcat "  건폐율 " (ed:BOV:pshow (ed:BOV:g "bcr" k)) (ed:BOV:over (ed:BOV:g "bcr" k) (ed:BOV:g "bcr" d))
                     " / 용적률 " (ed:BOV:pshow (ed:BOV:g "far" k)) (ed:BOV:over (ed:BOV:g "far" k) (ed:BOV:g "far" d))))
  (if (vl-some '(lambda (e) (null (nth 2 (ed:BOV:bld d e)))) (ed:BOV:ents d cfg)) (ed:c1:say "  건축면적을 넣지 않은 동이 있습니다 (표에 - 로 표시)."))
  (if (null (ed:BOV:g "site" k)) (ed:c1:say "  대지면적이 없어 건폐율·용적률을 계산하지 못했습니다."))
  (if (> (cadr r) 0) (ed:c1:say (strcat "  칸보다 긴 글자 " (itoa (cadr r)) "개는 폭을 줄였습니다."
                                        (if (> (caddr r) 0) (strcat " 그래도 넘치는 글자 " (itoa (caddr r)) "개는 확인하세요.") "")))))

(defun c:ED_BOV (/ *error* st cfg fr old pl d r go p id parts lk k)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_BOV] 오류: " msg)))
    (princ))
  (setq cfg (ed:BOV:load) st (ed:c1:begin '("CMDECHO" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (cond
    ((not (ed:BOV:flat-p)) (ed:c1:say "[ED_BOV] Z 축이 기울어진 UCS 에서는 그릴 수 없습니다. UCS 를 평면으로 바꾸세요."))
    (T
      (setq fr (ed:BOV:which) d (ed:BOV:new) go T)
      (if fr
        (progn
          (setq old (ed:BOV:unpack (ed:BOV:drop (ed:BOV:xget fr) 4)) pl (ed:BOV:pl-of fr) parts (ed:BOV:parts fr) id (substr (car (ed:BOV:xget fr)) 2))
          (cond
            ((null old) (setq go nil) (ed:c1:say "[ED_BOV] 이 표에 저장된 내용을 읽을 수 없습니다."))
            ((vl-some 'ed:c1:locked-p parts) (setq go nil) (ed:c1:say "[ED_BOV] 표가 잠긴 레이어에 있습니다. 잠금을 풀고 다시 실행하세요."))
            ;; 문자 높이는 지금 표의 크기에서 (표를 SCALE 로 키웠어도 그 크기대로)
            (T (setq d (car old) cfg (ed:c1:cfg-set (cadr old) "tht" (ed:BOV:str (* ed:BOV:*th* (caddr pl))))))))
        (if (and ed:BOV:*draft* (= 0 (logand 4 (getvar "CMDACTIVE"))))
          (progn
            (initget "Y N")
            (setq k (getkword "\n지난번에 넣고 그리지 않은 내용을 불러올까요? [예(Y)/아니오(N)] <예>: "))
            (if (/= k "N") (setq d (car ed:BOV:*draft*) cfg (cadr ed:BOV:*draft*))))))
      (while go
        (setq r (ed:BOV:ask d cfg))
        (if (null r)
          (setq go nil)
          (progn
            (setq d (car r) cfg (cadr r))
            (if fr
              (setq pl (list (car pl) (cadr pl) (/ (ed:BOV:pos (ed:c1:cfg-get cfg "tht")) ed:BOV:*th*)))
              (progn
                (setq p (getpoint "\n표의 왼쪽 위 위치 지정 (Enter = 대화창): "))
                (setq pl (if p (list (trans (list (car p) (cadr p) (cond ((caddr p)) (0.0))) 1 0) (ed:BOV:uang) (/ (ed:BOV:pos (ed:c1:cfg-get cfg "tht")) ed:BOV:*th*))))))
            (if pl
              (progn
                (setq go nil r (ed:BOV:draw d cfg pl (if id id (ed:BOV:new-id))))
                (if r
                  (progn
                    (foreach e parts (entdel e))
                    (ed:c1:cfg-save "ED_BOV" cfg)
                    (setq ed:BOV:*draft* nil)
                    (ed:BOV:report d cfg r fr))
                  (progn (setq ed:BOV:*draft* (list d cfg)) (ed:c1:say "[ED_BOV] 줄이 너무 많아 표에 저장할 수 없습니다. 표를 나눠 그리세요."))))
              (if (/= 0 (logand 4 (getvar "CMDACTIVE"))) (setq go nil))))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 건축개요 면적표 로드 완료 — 명령: ED_BOV")
(princ)
