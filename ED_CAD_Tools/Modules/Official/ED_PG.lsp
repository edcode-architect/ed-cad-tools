;;;@ID        ED_PG
;;;@이름      전체 퍼지
;;;@분류      Utility
;;;@명령      ED_PG
;;;@유형      A
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-06)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.1 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.0 최초 작성
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 쓰지 않는 블록·레이어·스타일·길이 0 객체·빈 문자 등을 더 지울 것이 없을 때까지 한 번에 지웁니다.
;;; 사용법 : ED_PG → Enter (실행)    R = 등록 응용프로그램도 지울지 바꾸기
;;; 처리   : CAD 기본 -PURGE 전체(A)를 바뀐 것이 없을 때까지 되풀이(최대 3번) + 등록 응용프로그램(R)
;;; 기억   : 등록 응용프로그램 포함 여부 (기본 포함)
;;; 고립된 데이터, 중복 객체(OVERKILL), 레이어 필터(ED_LFD)는 하지 않습니다. U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PG: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PG — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_PG 전체 퍼지 ----------
;;; 근거: 관리자 기록 ED_인수인계_그룹8_8A_2026-11-06.md 4장, ED_8A_사전시험결과_2026-11-06.md 1·4장
;;;  · LT 기본 -PURGE 의 전체(A)를 지울 것이 없을 때까지 되풀이 (최대 3번 - 사전 시험에서는 1번에 끝남)
;;;      전체(A) 한 번에 중첩 블록·그 안에서만 쓰인 레이어·길이 0 객체·빈 문자까지 지워짐
;;;  · 등록 응용프로그램은 전체(A)에 들지 않아 -PURGE 등록 응용프로그램(R) 을 따로 한 번 (설정으로 끌 수 있음)
;;;      쓰이는 등록 응용프로그램은 LT 가 지우지 않음
;;;  · 고립된 데이터(O)는 하지 않음 · 중복 객체·레이어 필터 정리는 하지 않음 (OVERKILL·ED_LFD)
;;;  · 명령 흐름: -PURGE → 유형 → 이름 * → 각 이름 확인 아니오(N). 이름·확인 질문이 없을 때를 위해
;;;      명령이 아직 진행 중인지 (logand 1 CMDACTIVE) 로 보고 답함 - 스크립트 중에는 CMDACTIVE 4 비트가 켜져 있음
;;;  설정 (ED_PG.txt, 기억함): app = 등록 응용프로그램도 지움 1 / 0
(setq ed:PG:*defaults* '(("app" . "1")))
(setq ed:PG:*passes* 3)
;;; 세는 항목: 기호 표 / 이름 있는 사전 (보고 이름)
(setq ed:PG:*tables* '(("BLOCK" . "블록") ("LAYER" . "레이어") ("LTYPE" . "선종류") ("STYLE" . "문자 스타일")
                       ("DIMSTYLE" . "치수 스타일") ("APPID" . "등록 응용프로그램")))
(setq ed:PG:*dicts* '(("ACAD_MLEADERSTYLE" . "다중 지시선 스타일") ("ACAD_TABLESTYLE" . "테이블 스타일")
                      ("ACAD_MLINESTYLE" . "여러 줄 스타일") ("ACAD_GROUP" . "그룹") ("ACAD_MATERIAL" . "재료")
                      ("ACAD_VISUALSTYLE" . "비주얼 스타일") ("ACAD_PLOTSTYLENAME" . "플롯 스타일")
                      ("ACAD_DETAILVIEWSTYLE" . "상세 뷰 스타일") ("ACAD_SECTIONVIEWSTYLE" . "단면 뷰 스타일")))

(defun ed:PG:on-p (cfg) (= (ed:c1:cfg-get cfg "app") "1"))
(defun ed:PG:active-p () (= 1 (logand 1 (getvar "CMDACTIVE"))))

;;; ---------- 세기 ----------
(defun ed:PG:tblcount (tb / r n)
  (setq n 0 r (tblnext tb T))
  (while r (setq n (1+ n) r (tblnext tb)))
  n
)
(defun ed:PG:dictcount (nm / d n)
  (setq n 0 d (dictsearch (namedobjdict) nm))
  (foreach x d (if (= (car x) 3) (setq n (1+ n))))
  n
)
(defun ed:PG:entcount (/ ss) (setq ss (ssget "_X")) (if ss (sslength ss) 0))
;;; 도면 상태 = 숫자 목록 (표 순서, 사전 순서, 객체 수)
(defun ed:PG:sig ()
  (append (mapcar '(lambda (x) (ed:PG:tblcount (car x))) ed:PG:*tables*)
          (mapcar '(lambda (x) (ed:PG:dictcount (car x))) ed:PG:*dicts*)
          (list (ed:PG:entcount)))
)
;;; 앞뒤 상태 → 보고 문구 ("블록 3 · 레이어 2 …") / 바뀐 것이 없으면 ""
(defun ed:PG:diff (a b / names s k)
  (setq names (append (mapcar 'cdr ed:PG:*tables*) (mapcar 'cdr ed:PG:*dicts*) (list "길이 0·빈 문자 객체"))
        s "")
  (foreach nm names
    (setq k (- (car a) (car b)) a (cdr a) b (cdr b))
    (if (/= k 0) (setq s (strcat s (if (= s "") "" " · ") nm " " (itoa k)))))
  s
)

;;; ---------- 지우기 ----------
;;; 명령이 아직 질문 중이면 '아니오(N)' (각 이름 확인) 로 끝냄 - 5번 넘게 묻으면 취소
(defun ed:PG:finish (/ i)
  (setq i 0)
  (while (and (ed:PG:active-p) (< i 5)) (command "_N") (setq i (1+ i)))
  (if (ed:PG:active-p) (command))
)
;;; -PURGE 한 번: opt = "_A" 전체 / "_R" 등록 응용프로그램
(defun ed:PG:purge (opt)
  (command "_.-PURGE" opt)
  (if (ed:PG:active-p) (command "*"))
  (ed:PG:finish)
)
;;; 전체 퍼지 → (반복 횟수 . 마지막 상태). 바뀐 것이 없을 때까지 최대 ed:PG:*passes* 번, 그 뒤 등록 응용프로그램
(defun ed:PG:run (app / prev now pass done)
  (setq prev (ed:PG:sig) pass 0)
  (while (and (not done) (< pass ed:PG:*passes*))
    (setq pass (1+ pass))
    (ed:PG:purge "_A")
    (setq now (ed:PG:sig))
    (if (equal now prev) (setq done T) (setq prev now)))
  (if app (progn (ed:PG:purge "_R") (setq prev (ed:PG:sig))))
  (cons pass prev)
)

;;; ---------- 명령 ----------
(defun c:ED_PG (/ *error* ust cfg kw s0 r s)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PG] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_PG" ed:PG:*defaults*))
  (if (not (member (ed:c1:cfg-get cfg "app") '("0" "1"))) (setq cfg (ed:c1:cfg-set cfg "app" "1")))
  (setq kw "R")
  (while (= kw "R")
    (initget "R")
    (setq kw (getkword (strcat "\n[ED_PG 전체 퍼지 - 등록 응용프로그램 포함: " (if (ed:PG:on-p cfg) "예" "아니오")
                               "] 쓰지 않는 항목을 모두 지웁니다 [등록 응용프로그램 포함 바꾸기(R)] <실행>: ")))
    (if (= kw "R")
      (progn
        (setq cfg (ed:c1:cfg-set cfg "app" (if (ed:PG:on-p cfg) "0" "1")))
        (ed:c1:cfg-save "ED_PG" cfg))))
  (setq ust (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq s0 (ed:PG:sig)
        r (ed:PG:run (ed:PG:on-p cfg))
        s (ed:PG:diff s0 (cdr r)))
  (setq ust (ed:c1:end ust))
  (if (= s "")
    (ed:c1:say "[ED_PG] 지울 것이 없습니다.")
    (ed:c1:say (strcat "[ED_PG] 지움: " s " (전체 퍼지 " (itoa (car r)) "번"
                       (if (ed:PG:on-p cfg) " + 등록 응용프로그램" "") ")")))
  (princ)
)

(prompt "\n[ED] 전체 퍼지 로드 완료 - 명령: ED_PG")
(princ)
