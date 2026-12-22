;;;@ID        ED_LCP
;;;@이름      지금 레이어로 제자리 복사
;;;@분류      Layer
;;;@명령      ED_LCP
;;;@유형      A
;;;@버전      0.2.10
;;;@기준버전  0.2.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-27)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.4 기능 이름만 바꿈 - '제자리 복사해 현재 레이어로' → '지금 레이어로 제자리 복사' (명령·단축키·동작 같음, 관리자 2026-11-18) / 0.2.3 기능 이름만 바꿈 - '현재 레이어로 복사' → '제자리 복사해 현재 레이어로' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.2.2 안내 문구만 바꿈 - '잠긴 레이어 제외' → '잠긴 레이어 건너뜀', 변경 기록의 다른 도구 이름 빼기 (동작 같음, 관리자 2026-11-09) / 0.2.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.2.0 기능 ID 변경 ED_CTL → ED_LCP (다른 도구 명령 이름과 겹치지 않게, 동작 동일)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체를 같은 자리에 복사해 현재 레이어에 둡니다.
;;; 사용법 : ED_LCP → 객체 선택 → 계속 선택 반복 (명령 전에 객체를 먼저 골라도 됨)
;;;          빈 상태에서 Enter → [설정 변경(S)/종료(X)] 메뉴
;;;   복사 후 이동: 켜면 복사 직후 MOVE로 끌어 놓습니다 (기본 꺼짐, 설정 S → M).
;;;   잠긴 레이어 : 기본은 잠긴 레이어 객체를 복사하지 않음. 설정 S → L 로 끄면 복사함.
;;;   복사본 색   : ByLayer(기본, 현재 레이어 색을 따름) / 원본 유지 (설정 S → C).
;;; 기억   : 위 설정은 다음 실행 때도 유지됩니다.
;;; 되돌리기: U 한 번으로 이번 실행 전체가 되돌아갑니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LCP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_LCP — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   move     : 1 = 복사 후 이동 / 0 = 같은 자리
;;;   skiplock : 1 = 잠긴 레이어 객체 복사 안 함 / 0 = 복사함
;;;   color    : bylayer = 복사본 색 ByLayer / keep = 원본 색 유지
(setq ed:LCP:*defaults* '(("move" . "0") ("skiplock" . "1") ("color" . "bylayer")))

;;; ==========================================================================
;;; [기능별 처리부] — LCP: 지금 레이어로 제자리 복사
;;; ==========================================================================

;;; 설정값이 "1"이면 T / 안내용 "켬"·"끔"
(defun ed:LCP:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:LCP:onoff (cfg key) (if (ed:LCP:yes-p cfg key) "켬" "끔"))

;;; 함수 실행이 오류 없이 끝나면 T
(defun ed:LCP:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

;;; [호환 구역] 레이어 잠금 읽기·쓰기 — entmod 방식 (LT 2027 진단 T1)
(defun ed:LCP:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name))
       (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LCP:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e)
            fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 객체 하나를 복사해 현재 레이어에 둡니다. 복사본의 ename 또는 nil
;;;  잠긴 레이어 객체면 잠깐 풀고 복사·이동한 뒤 다시 잠급니다
(defun ed:LCP:copy-one (e cur bylayer / lay lk r c)
  (setq lay (cdr (assoc 8 (entget e)))
        lk (ed:LCP:locked-p lay))
  (if lk (ed:LCP:lock-set lay nil))
  (setq r (vl-catch-all-apply 'vla-Copy (list (vlax-ename->vla-object e))))
  (if (vl-catch-all-error-p r)
    (setq r nil)
    (progn
      (ed:LCP:try 'vla-put-Layer (list r cur))
      (if bylayer
        (ed:LCP:try '(lambda ()
                       (setq c (vla-get-TrueColor r))
                       (vla-put-ColorIndex c 256)
                       (vla-put-TrueColor r c))
                    nil))
      (setq r (vlax-vla-object->ename r))))
  (if lk (ed:LCP:lock-set lay T))
  r
)

;;; 설정 메뉴
(defun ed:LCP:settings (cfg / kw run)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_LCP 설정] 복사 후 이동: " (ed:LCP:onoff cfg "move")
                       " / 잠긴 레이어 건너뜀: " (ed:LCP:onoff cfg "skiplock")
                       " / 복사본 색: " (if (= (ed:c1:cfg-get cfg "color") "keep") "원본 유지" "ByLayer")))
    (initget "M L C X")
    (setq kw (getkword "\n바꿀 항목 [복사 후 이동(M)/잠긴 레이어 건너뜀(L)/복사본 색(C)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "M") (setq cfg (ed:c1:cfg-set cfg "move" (if (ed:LCP:yes-p cfg "move") "0" "1"))))
      ((= kw "L") (setq cfg (ed:c1:cfg-set cfg "skiplock" (if (ed:LCP:yes-p cfg "skiplock") "0" "1"))))
      ((= kw "C") (setq cfg (ed:c1:cfg-set cfg "color" (if (= (ed:c1:cfg-get cfg "color") "keep") "bylayer" "keep"))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_LCP" cfg)))
  cfg
)

;;; 명령
(defun c:ED_LCP (/ *error* st cfg run ss kw cur i e new nss done skip fail)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LCP] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LCP" ed:LCP:*defaults*))
  ;; 명령 전에 미리 고른 객체가 있으면 그것부터 처리
  (setq ss (ssget "_I"))
  (if ss (sssetfirst nil nil))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 run T)
  (while run
    (if (null ss)
      (progn
        (ed:c1:say (strcat "[ED_LCP] 복사 후 이동 " (ed:LCP:onoff cfg "move")
                           " · 잠긴 레이어 건너뜀 " (ed:LCP:onoff cfg "skiplock")
                           " · 복사본 색 " (if (= (ed:c1:cfg-get cfg "color") "keep") "원본 유지" "ByLayer")))
        (ed:c1:say (strcat "현재 레이어 [" (getvar "CLAYER") "]로 복사할 객체를 선택하세요 (빈 상태 Enter = 설정·종료 메뉴)"))
        (setq ss (ssget))))
    (if ss
      (progn
        (setq cur (getvar "CLAYER") nss (ssadd) i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (if (and (ed:LCP:yes-p cfg "skiplock") (ed:c1:locked-p e))
            (setq skip (1+ skip))
            (if (setq new (ed:LCP:copy-one e cur (/= (ed:c1:cfg-get cfg "color") "keep")))
              (progn (ssadd new nss) (setq done (1+ done)))
              (setq fail (1+ fail)))))
        ;; 복사 후 이동: 기본 MOVE 명령으로 끌어 놓기 (안내가 보이도록 잠깐 CMDECHO 1)
        (if (and (ed:LCP:yes-p cfg "move") (> (sslength nss) 0))
          (progn
            (setvar "CMDECHO" 1)
            (command "_.MOVE" nss "" pause pause)
            (setvar "CMDECHO" 0)))
        (setq ss nil))
      (progn
        (initget "S X")
        (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S")
          (setq cfg (ed:LCP:settings cfg))
          (setq run nil)))))
  (ed:c1:report "ED_LCP" done skip fail)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 지금 레이어로 제자리 복사 로드 완료 — 명령: ED_LCP")
(princ)
