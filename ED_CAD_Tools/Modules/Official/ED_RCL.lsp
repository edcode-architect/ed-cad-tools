;;;@ID        ED_RCL
;;;@이름      구름 마크 그리기
;;;@분류      Utility
;;;@명령      ED_RCL
;;;@유형      A
;;;@버전      0.1.3
;;;@기준버전  0.1.2
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD (자동 시험 RCL)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.3 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.2 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.1 ZWCAD 에서 되게: initcommandversion 함수가 없어 감싸도 오류로 멈춤 → 함수가 있을 때만 부름. ZWCAD 의 REVCLOUD 는 LISP 에서 직사각형·다각형·자유형 키워드를 받지 않음 → ZWCAD 일 때만 REVCLOUDCREATEMODE 로 방식을 정함 (AutoCAD·LT·BricsCAD·GstarCAD 동작 그대로, 관리자 요청 '다른 CAD 에도 넣는다' 2026-12-10)
;;;            0.1.0 처음 만듦 - CAD REVCLOUD(구름형 리비전)를 대화창으로: 그리기 방식(직사각형·다각형·자유형·객체 변환)·호 길이(용지 mm × LTSCALE)·스타일(보통·캘리그래피)·레이어(기본 RCL, 도면 레이어 목록·객체에서 가져오기). 새로 만드는 레이어는 색 81번·출력 안 함, 이미 있는 레이어는 그대로. 계속 그리기 (관리자 요청 2026-12-10)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고친 곳·검토할 곳을 구름 모양으로 표시합니다. 그리기는 CAD 의 REVCLOUD 가 하고, ED 는 설정을 넣어 줍니다.
;;; 사용법 : ED_RCL → 대화창에서 방식·호 길이·스타일·레이어 → [그리기 시작] → 지금 방식으로 계속 그림 …
;;;          그리기 전 빈 Enter = 대화창 다시, 그린 뒤 빈 Enter = 끝 (스크립트 실행 중에는 대화창 없이)
;;;          첫 점 물음에서 R·P·F·O 로 방식만 바로 바꿀 수 있음
;;; 방식   : 직사각형(두 구석) · 다각형(꼭짓점 차례로, Enter 로 닫음) · 자유형(마우스를 움직여 그림) · 객체 변환(폴리선·원 등)
;;; 호 길이: 용지 기준 mm 로 넣음 → 도면에서는 × LTSCALE (1/100 도면, 5mm → 500). 배치(종이 공간)에서는 × 1
;;; 레이어 : 기본 RCL. 도면에 없으면 색 81번·출력 안 함으로 새로 만듦 (이미 있으면 그 설정 그대로)
;;;          칸을 비우면 현재 레이어. 그린 구름의 색·선종류는 ByLayer
;;; 기억   : 방식·호 길이·스타일·레이어는 마지막 값 기억. CAD REVCLOUD 의 방식 기억(REVCLOUDCREATEMODE)은 끝나면 원래대로
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:RCL: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_RCL — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   mode  : R = 직사각형 (기본) / P = 다각형 / F = 자유형 / O = 객체 변환
;;;   arc   : 용지 기준 호 길이(mm). 도면에서는 × LTSCALE, 배치(종이 공간)에서는 × 1
;;;   style : N = 보통 (기본) / C = 캘리그래피
;;;   lay   : 구름 레이어. "" = 현재 레이어
(setq ed:RCL:*defaults* '(("mode" . "R") ("arc" . "5") ("style" . "N") ("lay" . "RCL")))
(setq ed:RCL:*arc-def* 5.0)     ; 호 길이 칸이 잘못되었을 때 쓰는 값 (mm)
(setq ed:RCL:*lay-color* 81)    ; 새로 만드는 구름 레이어 색 (이미 있는 레이어는 그대로)
(setq ed:RCL:*lay-plot* 0)      ; 새로 만드는 구름 레이어 출력: 0 = 출력 안 함
(setq ed:RCL:*modes* '("R" "P" "F" "O"))

;;; ---------- 보조 ----------
(defun ed:RCL:obj (e) (vlax-ename->vla-object e))
(defun ed:RCL:yes-p (cfg key val) (= (ed:c1:cfg-get cfg key) val))

;;; 숫자 → 글자 (끝의 0 없앰)
(defun ed:RCL:str (v / s)
  (setq s (rtos v 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "") "0" s)
)

;;; 설정 글자 → 0보다 큰 숫자 / def
(defun ed:RCL:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)

(defun ed:RCL:mode-name (m)
  (cond ((= m "P") "다각형") ((= m "F") "자유형") ((= m "O") "객체 변환") (T "직사각형"))
)

;;; 배치(종이 공간)에서 그리는 중인가
(defun ed:RCL:paper-p () (and (= 0 (getvar "TILEMODE")) (= 1 (getvar "CVPORT"))))

;;; 호 길이 배율: 도면 = LTSCALE, 배치 = 1
(defun ed:RCL:scale () (if (ed:RCL:paper-p) 1.0 (getvar "LTSCALE")))

;;; 도면 단위 호 길이 = 용지 mm × 배율
(defun ed:RCL:arclen (cfg) (* (ed:RCL:num cfg "arc" ed:RCL:*arc-def*) (ed:RCL:scale)))

;;; 호 길이 설명 글 "도면 500 (5mm × LTSCALE 100)"
(defun ed:RCL:arc-desc (mm)
  (strcat "도면 " (ed:RCL:str (* mm (ed:RCL:scale))) " ("
          (ed:RCL:str mm) "mm × " (if (ed:RCL:paper-p) "배치 1" (strcat "LTSCALE " (ed:RCL:str (ed:RCL:scale)))) ")")
)

;;; 명령창에 보일 지금 설정
(defun ed:RCL:props (cfg / l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (strcat (ed:RCL:mode-name (ed:c1:cfg-get cfg "mode"))
          " · 호 " (ed:RCL:arc-desc (ed:RCL:num cfg "arc" ed:RCL:*arc-def*))
          " · " (if (ed:RCL:yes-p cfg "style" "C") "캘리그래피" "보통")
          " · 레이어 " (if (= l "") "(현재 레이어)" l))
)

;;; 레이어 이름 검사 (쓸 수 없는 글자)
(defun ed:RCL:name-ok (s / ok c)
  (setq ok (/= (vl-string-trim " " s) ""))
  (foreach c '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "," "=" "`")
    (if (and ok (vl-string-search c s)) (setq ok nil)))
  ok
)

;;; 레이어를 쓸 수 없는 까닭 → 안내 글 / nil (쓸 수 있음, 없는 이름도 nil — 새로 만듦)
(defun ed:RCL:lay-bad (l / tb)
  (cond ((= l "") nil)
        ((not (ed:RCL:name-ok l)) "레이어 이름에 쓸 수 없는 글자가 있습니다.")
        ((and (setq tb (tblsearch "LAYER" l)) (/= 0 (logand 5 (cdr (assoc 70 tb)))))
          (strcat "레이어 \"" l "\" 가 잠겼거나 동결되어 구름을 넣을 수 없습니다.")))
)

;;; 구름 레이어 준비 → 쓸 레이어 이름 / nil
;;;  "" = 현재 레이어. 도면에 없으면 색 81번·출력 안 함으로 새로 만듦 (이미 있는 레이어는 설정을 바꾸지 않음)
(defun ed:RCL:lay-ready (cfg / l tb er)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((= l "") (getvar "CLAYER"))
    ((setq er (ed:RCL:lay-bad l)) (ed:c1:say (strcat "  → " er)) nil)
    (T
      (if (and (not (tblsearch "LAYER" l))
               (entmake (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLayerTableRecord")
                              (cons 2 l) '(70 . 0) (cons 62 ed:RCL:*lay-color*) '(6 . "Continuous")
                              (cons 290 ed:RCL:*lay-plot*))))
        (ed:c1:say (strcat "  → 구름 레이어 \"" l "\" 를 새로 만들었습니다 (색 " (itoa ed:RCL:*lay-color*) "번 · 출력 안 함).")))
      (setq tb (tblsearch "LAYER" l))
      (cond ((null tb) (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 만들 수 없습니다.")) nil)
            (T (if (< (cdr (assoc 62 tb)) 0)
                 (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 꺼져 있어 그린 구름이 보이지 않습니다.")))
               (cdr (assoc 2 tb))))))
)

;;; ---------- REVCLOUD 넘기기 ----------

;;; CAD 명령이 아직 입력을 기다리는가 (스크립트 실행 표시 4 는 보지 않음)
(defun ed:RCL:busy-p () (= 1 (logand 1 (getvar "CMDACTIVE"))))

;;; 구름처럼 생긴 폴리선인가 (볼록이 있는 경량 폴리선)
(defun ed:RCL:cloud-p (e / ed)
  (and e (setq ed (entget e)) (= (cdr (assoc 0 ed)) "LWPOLYLINE")
       (vl-some '(lambda (x) (and (= (car x) 42) (/= 0.0 (cdr x)))) ed))
)

;;; REVCLOUD 실행 → 새로 생긴 구름 ename 목록
;;;  first : 첫 점(UCS) 또는 객체 변환이면 ename — ED 가 먼저 받은 것
;;;  more  : 이어서 넣을 입력 목록 (자동 시험용, 사람이 쓸 때는 nil). 다 넣은 뒤에도 명령이 남으면 사용자 입력으로
;;;  호 길이·스타일·방식은 REVCLOUD 옵션으로 넣고, 나머지(반대 구석·꼭짓점·방향 뒤집기 등)는 CAD 가 묻는 대로
(defun ed:RCL:draw (cfg first more / e0 len args e out x)
  (setq e0 (entlast) len (ed:RCL:str (ed:RCL:arclen cfg)))
  ;; 호 길이는 최소·최대 두 번 물음 (LT 2027 한글판 확인) → 둘 다 같은 값
  (setq args (list "_.REVCLOUD" "_A" len len))
  (setq args (append args (list "_S" (if (ed:RCL:yes-p cfg "style" "C") "_C" "_N"))))
  (setq x (ed:c1:cfg-get cfg "mode"))
  (if (not (wcmatch (strcase (getvar "PRODUCT")) "ZWCAD*"))
    ;; 방식은 REVCLOUD 키워드로 (AutoCAD·LT·BricsCAD·GstarCAD)
    (setq args (append args (list (cond ((= x "P") "_P") ((= x "F") "_F") ((= x "O") "_O") (T "_R")))))
    ;; ZWCAD: LISP 에서 부른 REVCLOUD 는 [호 길이(A)/객체(O)/스타일(S)] 만 받음 → 직사각형·다각형·자유형은
    ;;  REVCLOUDCREATEMODE (0 자유형 · 1 직사각형 · 2 다각형) 로 정함 (12-10 ZWCAD 2026 확인, 끝나면 ed:c1:end 가 되돌림)
    (if (= x "O")
      (setq args (append args (list "_O")))
      (vl-catch-all-apply 'setvar (list "REVCLOUDCREATEMODE" (cond ((= x "P") 2) ((= x "F") 0) (T 1))))))
  (setvar "CMDECHO" 0)
  ;; LISP 에서 부른 CAD 명령은 옛 판(자유형만)으로 뜸 → 새 판으로 (LT 2027 확인)
  ;; ZWCAD 는 이 함수가 없고 vl-catch-all-apply 로 감싸도 '정의되지 않은 함수' 로 멈춤 → 있을 때만 (12-10)
  (if initcommandversion (vl-catch-all-apply 'initcommandversion (list 2)))
  (apply 'command args)
  ;; 여기부터는 CAD 물음이 보이게 (반대 구석·다음 점 등)
  (setvar "CMDECHO" 1)
  ;; 객체 변환은 '객체 선택' 을 Enter 로 끝냄
  (if (ed:RCL:busy-p) (if (= (type first) 'ENAME) (command first "") (command "_non" first)))
  (foreach x more (if (ed:RCL:busy-p) (command x)))
  ;; ed:RCL:*nopause* = 자동 시험: 남은 물음을 사용자에게 넘기지 않고 취소
  (if ed:RCL:*nopause* (if (ed:RCL:busy-p) (command)) (while (ed:RCL:busy-p) (command pause)))
  (setvar "CMDECHO" 0)
  ;; 새로 생긴 폴리선 모으기
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (ed:RCL:cloud-p e) (setq out (cons e out)))
    (setq e (entnext e)))
  ;; 객체 변환에서 같은 객체가 구름으로 바뀐 경우
  (if (and (null out) (= (type first) 'ENAME) (ed:RCL:cloud-p first)) (setq out (list first)))
  (reverse out)
)

;;; 구름을 레이어에 넣고 색·선종류를 ByLayer 로 → T / nil
(defun ed:RCL:put (e lay / o r)
  (setq o (ed:RCL:obj e))
  (setq r (vl-catch-all-apply
            '(lambda ()
               (vla-put-Layer o lay)
               (vla-put-Color o acByLayer)
               (vla-put-Linetype o "ByLayer"))))
  (not (vl-catch-all-error-p r))
)

;;; 첫 입력 → 점(UCS) / (ename 점) / 방식 글자 "R" "P" "F" "O" / nil (빈 Enter)
;;;  객체 방식에서 빈 곳을 누르면 다시 물음
(defun ed:RCL:first (mode / r again)
  (setq again T)
  (while again
    (setq again nil)
    (setvar "ERRNO" 0)
    (initget "R P F O")
    (setq r
      (if (= mode "O")
        (entsel "\n구름으로 바꿀 객체 선택 (폴리선·원·타원·스플라인) 또는 [직사각형(R)/다각형(P)/자유형(F)/객체(O)]: ")
        (getpoint (strcat "\n" (if (= mode "R") "첫 구석" "시작점")
                          " 지정 또는 [직사각형(R)/다각형(P)/자유형(F)/객체(O)]: "))))
    (if (and (null r) (= mode "O") (= 7 (getvar "ERRNO")))
      (progn (ed:c1:say "  → 객체가 없습니다. 다시 선택하세요.") (setq again T))))
  r
)

;;; ---------- 대화창 ----------
;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:RCL:*nodlg* 를 켬
(defun ed:RCL:no-dlg-p () (or ed:RCL:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(setq ed:RCL:*dcl*
  '("ed_rcl : dialog {"
    "  label = \"구름 마크 그리기 (ED_RCL)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"그리기 방식\";"
    "    : radio_button { key = \"mr\"; label = \"직사각형 - 두 구석 지정\"; }"
    "    : radio_button { key = \"mp\"; label = \"다각형 - 꼭짓점을 차례로, Enter 로 닫음\"; }"
    "    : radio_button { key = \"mf\"; label = \"자유형 - 마우스를 움직여 그림\"; }"
    "    : radio_button { key = \"mo\"; label = \"객체 변환 - 선택한 폴리선·원·타원·스플라인을 구름으로\"; }"
    "  }"
    "  : boxed_column { label = \"구름 모양\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"arc\"; label = \"호 길이 (용지 mm)\"; edit_width = 6; fixed_width = true; }"
    "      : text { key = \"arcd\"; width = 36; }"
    "    }"
    "    : radio_row { key = \"style\";"
    "      : radio_button { key = \"sn\"; label = \"보통\"; }"
    "      : radio_button { key = \"sc\"; label = \"캘리그래피 (호 굵기 변화)\"; }"
    "    }"
    "  }"
    "  : boxed_column { label = \"레이어\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "      : button { key = \"layo\"; label = \"객체에서...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"칸이 비면 현재 레이어. 도면에 없는 이름이면 색 81번·출력 안 함으로 새로 만듭니다.\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"그리기 시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:RCL:lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

(defun ed:RCL:fill (key lst) (start_list key) (mapcar 'add_list lst) (end_list))

;;; 호 길이 칸 옆 설명
(defun ed:RCL:arc-sync (/ v)
  (setq v (distof (vl-string-trim " " (get_tile "arc")) 2))
  (set_tile "arcd" (if (and v (> v 0.0)) (strcat "= " (ed:RCL:arc-desc v)) "0보다 큰 숫자(mm)"))
)

;;; 레이어 목록에서 고르면 칸에 넣고 목록은 첫 줄로
(defun ed:RCL:on-lay (v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:RCL:*laylist*))))
  (set_tile "layl" "0")
)

(defun ed:RCL:dlg-init (cfg)
  (setq ed:RCL:*laylist* (ed:RCL:lays))
  (ed:RCL:fill "layl" (append '("도면 레이어에서..." "(현재 레이어)") ed:RCL:*laylist*))
  (set_tile "layl" "0")
  (set_tile "mode" (strcat "m" (strcase (ed:c1:cfg-get cfg "mode") T)))
  (set_tile "style" (if (ed:RCL:yes-p cfg "style" "C") "sc" "sn"))
  (set_tile "arc" (ed:c1:cfg-get cfg "arc"))
  (set_tile "lay" (ed:c1:cfg-get cfg "lay"))
  (set_tile "msg" "")
  (ed:RCL:arc-sync)
  (action_tile "arc" "(ed:RCL:arc-sync)")
  (action_tile "layl" "(ed:RCL:on-lay $value)")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:RCL:dlg-grab (cfg / m)
  (setq m (get_tile "mode"))
  (if (member m '("mr" "mp" "mf" "mo")) (setq cfg (ed:c1:cfg-set cfg "mode" (strcase (substr m 2)))))
  (setq cfg (ed:c1:cfg-set cfg "style" (if (= (get_tile "style") "sc") "C" "N")))
  (setq cfg (ed:c1:cfg-set cfg "arc" (vl-string-trim " " (get_tile "arc"))))
  (ed:c1:cfg-set cfg "lay" (vl-string-trim " " (get_tile "lay")))
)

;;; 값 검사 → 안내 글 / nil (문제 없음)
(defun ed:RCL:check (cfg / v)
  (cond
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "arc") 2)) (> v 0.0))) "호 길이는 0보다 큰 숫자(mm)로 넣으세요.")
    ((ed:RCL:lay-bad (ed:c1:cfg-get cfg "lay"))))
)

;;; 대화창 → (번호 . cfg). 1 = 그리기 시작 / 0 = 취소 / -1 = 열지 못함 / 3 = 객체에서 레이어 (다시 엶)
(defun ed:RCL:dialog (cfg / path id st er e)
  (setq st 3)
  (while (= st 3)
    (setq path (ed:c1:dcl-write ed:RCL:*dcl*) st -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_rcl" id))
      (progn
        (ed:RCL:dlg-init cfg)
        (action_tile "accept" "(setq cfg (ed:RCL:dlg-grab cfg) er (ed:RCL:check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "layo" "(setq cfg (ed:RCL:dlg-grab cfg)) (done_dialog 3)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog)))
      (ed:c1:say "[ED_RCL] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (if (and (= st 3) (setq e (car (entsel "\n쓸 레이어가 있는 객체 선택: "))))
      (setq cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 (entget e)))))))
  (cons st cfg)
)

;;; 대화창을 띄우고 고친 설정을 기억 → cfg / nil (취소)
(defun ed:RCL:ask (cfg / r)
  (setq r (ed:RCL:dialog cfg))
  (if (= (car r) 1)
    (progn
      (setq cfg (ed:c1:cfg-set (cdr r) "arc" (ed:RCL:str (ed:RCL:num (cdr r) "arc" ed:RCL:*arc-def*))))
      (ed:c1:cfg-save "ED_RCL" cfg)
      cfg))
)

;;; ---------- 명령 ----------
(defun c:ED_RCL (/ *error* st cfg c2 run worked mode r lay new e done fail)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_RCL] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_RCL" ed:RCL:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "mode") ed:RCL:*modes*)) (setq cfg (ed:c1:cfg-set cfg "mode" "R")))
  (setq st (ed:c1:begin '("CMDECHO" "CLAYER" "ERRNO" "REVCLOUDCREATEMODE")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil done 0 fail 0)
  (ed:c1:say "[ED_RCL] 구름 마크 그리기 — 직사각형·다각형·자유형·객체 변환")
  ;; 대화창이 먼저 (취소 = 끝)
  (cond ((ed:RCL:no-dlg-p))
        ((setq c2 (ed:RCL:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq mode (ed:c1:cfg-get cfg "mode"))
    (cond
      ;; 레이어를 쓸 수 없으면 대화창으로 (스크립트면 끝)
      ((not (setq lay (ed:RCL:lay-ready cfg)))
        (cond ((ed:RCL:no-dlg-p) (setq run nil))
              ((setq c2 (ed:RCL:ask cfg)) (setq cfg c2))
              (T (setq run nil))))
      (T
        (setvar "CLAYER" lay)
        (ed:c1:say (strcat "[ED_RCL] " (ed:RCL:props cfg)
                           " (빈 Enter = " (if worked "끝" "대화창 — 방식·설정 바꾸기") ")"))
        (setq r (ed:RCL:first mode))
        (cond
          ;; R·P·F·O = 방식만 바꿈
          ((= (type r) 'STR)
            (setq cfg (ed:c1:cfg-set cfg "mode" r))
            (ed:c1:cfg-save "ED_RCL" cfg))
          ;; 그리기 전 빈 Enter = 대화창 다시 (취소 = 끝), 그린 뒤 = 끝
          ((null r)
            (cond (worked (setq run nil))
                  ((ed:RCL:no-dlg-p) (setq run nil))
                  ((setq c2 (ed:RCL:ask cfg)) (setq cfg c2))
                  (T (setq run nil))))
          (T
            (setq new (ed:RCL:draw cfg (if (= mode "O") (car r) r) nil) worked T)
            (if new
              (foreach e new
                (if (ed:RCL:put e lay)
                  (setq done (1+ done))
                  (progn (setq fail (1+ fail)) (ed:c1:say "  → 구름의 레이어·색을 바꾸지 못했습니다."))))
              (progn (setq fail (1+ fail)) (ed:c1:say "  → 구름을 만들지 못했습니다."))))))))
  (if worked (ed:c1:say (strcat "[ED_RCL] 구름 " (itoa done) (if (> fail 0) (strcat " / 실패 " (itoa fail)) ""))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 구름 마크 그리기 로드 완료 — 명령: ED_RCL")
(princ)
