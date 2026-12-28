;;;@ID        ED_PLN
;;;@이름      퍼린
;;;@분류      Architecture
;;;@명령      ED_PLN
;;;@유형      B
;;;@버전      0.1.8
;;;@기준버전  0.1.7
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.8 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.7 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.6 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.5 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.4 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.1.3 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.0 최초 작성 — 견본 PU.dxf 기준: LC 형강 퍼린 단면(목록 13가지 + 직접 입력, 기본 100×50×20×3.2)과 퍼린 앵글(75·100·125, 기본 100)을 트러스 상현재 위에 상단 → 하단으로, 마지막 퍼린은 반대 방향 (관리자 2026-11-13)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 트러스 상현재 위에 퍼린(LC 형강 단면)과 퍼린 앵글을 그립니다.
;;; 사용법 : ED_PLN → 대화창(퍼린 크기·간격·앵글·레이어) [확인] → 상단 점 → 하단 끝 점 → 반복 (S = 대화창) → Enter = 끝
;;; 두 점  : 상단 점 = 상현재 윗면과 상단 중심선이 만나는 점, 하단 끝 점 = 상현재 윗면의 아래 끝.
;;;          두 점을 이은 선이 상현재 윗면, 퍼린은 그 위쪽에 경사대로 놓음. 박공은 한쪽씩 두 번
;;; 배치   : 퍼린 기준은 LC 형강의 중심. 첫 퍼린 중심 = 상단 점에서 경사 방향 150, 간격 = 중심 사이(경사 따라)
;;;          마지막 퍼린은 반대 방향, 아래쪽 끝면(립 끝)이 하단 끝 점에서 100 안쪽 — 마지막 칸은 간격과 달라도 됨
;;;          앞 퍼린의 앵글과 마지막 퍼린의 앵글이 겹치면 앞 퍼린 하나를 뺌
;;; 모양   : 퍼린 = LC 형강 H×B×C×t (모서리 각짐), 입이 상단 쪽. 퍼린 아랫면 = 상현재 윗면 + 25
;;;          앵글 = L 형강, 세운 다리가 퍼린 웨브 바깥면에 붙고 누운 다리는 상현재 윗면 위 하단 쪽
;;; 레이어 : 퍼린 COR · 앵글 ETC (대화창에서 바꿈). 없으면 7번색으로 만듦, 객체 ByLayer
;;; 기억   : 대화창 값 모두 (설정 파일 ED_PLN.txt)
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 상현재가 수직이면 그리지 않음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·ASE·ASP·TRS 와 같은 코드입니다(이름 앞머리만 ed:PLN:). 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:PLN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_PLN — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM·ASE·ASP 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:PLN:*scl-def* '(("scl" . "100")))

(defun ed:PLN:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:PLN:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:PLN:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:PLN:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:PLN:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:PLN:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:PLN:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:PLN:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:PLN:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:PLN:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:PLN:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:PLN:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:PLN:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:PLN:scl () (ed:PLN:num (ed:c1:cfg-load "ED_QE" ed:PLN:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:PLN:scl-set (v / f h ln pos al ls)
  (setq f (ed:c1:cfg-file "ED_QE"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (setq pos (vl-string-search "=" ln))
          (setq al (cons (cons (substr ln 1 pos) (substr ln (+ pos 2))) al))))))
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:PLN:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:PLN:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:PLN:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:PLN:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:PLN:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:PLN:3 p)) (cons 11 (ed:PLN:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:PLN:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- 퍼린: 기본 설정 ----------
;;; 견본 도면 PU.dxf (11-13) 기준. 퍼린 LC 형강 H×B×C×t, 앵글 L 형강 (다리 × 다리 × 두께)
;;;   ph pb pc pt 퍼린 H B C t, sp 간격(중심 사이, 경사 따라), ang 앵글(75 / 100 / 125), ly_p ly_a 레이어 (빈 값 = 현재)
(setq ed:PLN:*def*
  '(("ph" . "100") ("pb" . "50") ("pc" . "20") ("pt" . "3.2") ("sp" . "900") ("ang" . "100")
    ("ly_p" . "COR") ("ly_a" . "ETC")))
(setq ed:PLN:*kinds* '(("ang" "100" "75" "125")))
(setq ed:PLN:*num* '("ph" "pb" "pc" "pt" "sp"))
;;; LC 형강 목록 (자주 쓰는 크기, 관리자 그림 11-13) H B C t
(setq ed:PLN:*lc-list*
  '(("100" "50" "20" "1.6") ("100" "50" "20" "2.0") ("100" "50" "20" "2.3") ("100" "50" "20" "2.6") ("100" "50" "20" "3.2")
    ("125" "50" "20" "2.0") ("125" "50" "20" "2.3") ("125" "50" "20" "3.2")
    ("150" "50" "20" "3.2") ("150" "65" "20" "3.2") ("150" "65" "20" "4.0") ("150" "65" "20" "4.5") ("150" "75" "20" "3.2")))
;;; 앵글 (설정 값 다리 두께) — KS 흔한 치수
(setq ed:PLN:*ang-list* '(("75" 75.0 6.0) ("100" 100.0 7.0) ("125" 125.0 10.0)))
(setq ed:PLN:*lays* '(("ly_p" . "퍼린") ("ly_a" . "앵글")))
;;; 고정값 (도면 단위 mm) — 관리자 11-13
(setq ed:PLN:*first* 150.0)  ; 상단 점 ~ 첫 퍼린 중심 (경사 따라)
(setq ed:PLN:*last* 100.0)   ; 하단 끝 점 ~ 마지막 퍼린 아래쪽 끝면
(setq ed:PLN:*gap* 25.0)     ; 상현재 윗면 ~ 퍼린 아랫면 (견본)

;;; ---------- 숫자·설정 ----------
(defun ed:PLN:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:PLN:pos (cfg key / v) (and (setq v (ed:PLN:val cfg key)) (> v 0)))
(defun ed:PLN:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:PLN:g (c k) (cdr (assoc k c)))
(defun ed:PLN:f1 (x) (ed:PLN:str (/ (fix (+ (* x 10.0) (if (< x 0) -0.5 0.5))) 10.0)))
(defun ed:PLN:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
(defun ed:PLN:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:PLN:ang (cfg) (assoc (ed:c1:cfg-get cfg "ang") ed:PLN:*ang-list*))
;;; 이름: LC-100×50×20×3.2, L-100×100×7
(defun ed:PLN:lc-name (cfg) (strcat "LC-" (ed:PLN:cs cfg "ph") "×" (ed:PLN:cs cfg "pb") "×" (ed:PLN:cs cfg "pc") "×" (ed:PLN:cs cfg "pt")))
(defun ed:PLN:ang-name (a) (strcat "L-" (car a) "×" (car a) "×" (ed:PLN:str (caddr a))))
;;; 목록 칸 글자
(defun ed:PLN:lc-label (r) (strcat (nth 0 r) " × " (nth 1 r) " × " (nth 2 r) " × " (nth 3 r)))
;;; 설정의 H B C t 가 목록 몇째인가 (없으면 nil = 직접 입력)
(defun ed:PLN:lc-pos (cfg / k)
  (setq k (mapcar '(lambda (x) (ed:PLN:val cfg x)) '("ph" "pb" "pc" "pt")))
  (vl-position T (mapcar '(lambda (r) (and (vl-every 'numberp k) (equal (mapcar 'atof r) k 1e-9))) ed:PLN:*lc-list*))
)

;;; 설정 값 검사 → nil(맞음) / 안내 문자열
(defun ed:PLN:chk (cfg / hh bb cc tk)
  (cond
    ((not (ed:PLN:pos cfg "ph")) "퍼린 H 는 0보다 큰 숫자")
    ((not (ed:PLN:pos cfg "pb")) "퍼린 B 는 0보다 큰 숫자")
    ((not (ed:PLN:pos cfg "pc")) "퍼린 C 는 0보다 큰 숫자")
    ((not (ed:PLN:pos cfg "pt")) "퍼린 t 는 0보다 큰 숫자")
    ((not (ed:PLN:pos cfg "sp")) "퍼린 간격은 0보다 큰 숫자")
    ((progn (setq hh (ed:PLN:val cfg "ph") bb (ed:PLN:val cfg "pb") cc (ed:PLN:val cfg "pc") tk (ed:PLN:val cfg "pt"))
            (>= (* 2 tk) bb))
     "퍼린 두께 t 가 폭 B 에 비해 큽니다")
    ((<= cc tk) "퍼린 립 C 가 두께 t 보다 커야 합니다")
    ((>= (* 2 cc) hh) "퍼린 립 C 가 높이 H 의 반보다 작아야 합니다")
    ((< (ed:PLN:val cfg "sp") (+ bb (* 2 (cadr (ed:PLN:ang cfg))))) "퍼린 간격이 퍼린 폭 + 앵글 두 개보다 좁습니다"))
)

;;; ---------- 계산 (상현재 윗면을 따라 s = 상단 점에서 하단 쪽 거리) ----------
;;; ll = 상단 점 ~ 하단 끝 점 길이 → 연관 목록 / 안내 문자열
;;;   ss 보통 퍼린 중심 목록, sl 마지막 퍼린 중심, gl 마지막 칸(중심 사이)
(defun ed:PLN:calc (cfg ll / e bb la sp sl s ss lim)
  (if (setq e (ed:PLN:chk cfg))
    e
    (progn
      (setq bb (ed:PLN:val cfg "pb") la (cadr (ed:PLN:ang cfg)) sp (ed:PLN:val cfg "sp")
            sl (- ll ed:PLN:*last* (* 0.5 bb))
            lim (- sl bb (* 2.0 la)) s ed:PLN:*first*)
      ;; 앞 퍼린: 앵글(하단 쪽)이 마지막 퍼린 앵글(상단 쪽)과 겹치지 않는 데까지
      (while (<= s (+ lim 1e-6)) (setq ss (cons s ss) s (+ s sp)))
      (setq ss (reverse ss))
      (cond
        ((< sl ed:PLN:*first*)
         (strcat "상현재 길이 " (rtos ll 2 0) " 가 짧아 퍼린을 놓을 자리가 없습니다"))
        (T (list (cons "ss" ss) (cons "sl" sl) (cons "n" (1+ (length ss))) (cons "ll" ll)
                 (cons "gl" (if ss (- sl (last ss)) 0.0)))))))
)
;;; LC 단면 (웨브 바깥면 x = 0, 입이 +x, 아랫면 y = 0) — 견본과 같은 12점, 모서리 각짐
(defun ed:PLN:lc-pts (hh bb cc tk)
  (list (list (- bb tk) (- hh cc)) (list (- bb tk) (- hh tk)) (list tk (- hh tk)) (list tk tk)
        (list (- bb tk) tk) (list (- bb tk) cc) (list bb cc) (list bb 0.0) (list 0.0 0.0) (list 0.0 hh)
        (list bb hh) (list bb (- hh cc)))
)
;;; L 단면 (세운 다리 바깥면 x = 0, 누운 다리가 −x, 밑면 y = 0)
(defun ed:PLN:ang-pts (la tk)
  (list (list 0.0 la) (list (- tk) la) (list (- tk) tk) (list (- la) tk) (list (- la) 0.0) (list 0.0 0.0))
)
;;; 퍼린 하나 → (("p" 점들) ("a" 점들)) 지역 (s h). sc 중심, rev = 마지막(반대 방향)
;;;   보통: 웨브 = 하단 쪽(s 큰 쪽), 입 = 상단 쪽, 앵글 = 웨브 하단 쪽
(defun ed:PLN:one (cfg sc rev / hh bb cc tk a sw sg)
  (setq hh (ed:PLN:val cfg "ph") bb (ed:PLN:val cfg "pb") cc (ed:PLN:val cfg "pc") tk (ed:PLN:val cfg "pt")
        a (ed:PLN:ang cfg)
        sg (if rev 1.0 -1.0)
        sw (if rev (- sc (* 0.5 bb)) (+ sc (* 0.5 bb))))
  (list (list "p" (mapcar '(lambda (p) (list (+ sw (* sg (car p))) (+ ed:PLN:*gap* (cadr p)))) (ed:PLN:lc-pts hh bb cc tk)))
        (list "a" (mapcar '(lambda (p) (list (+ sw (* sg (car p))) (cadr p))) (ed:PLN:ang-pts (cadr a) (caddr a)))))
)
;;; 계산 → 항목 목록
(defun ed:PLN:items (cfg c / out)
  (foreach s (ed:PLN:g c "ss") (setq out (append out (ed:PLN:one cfg s nil))))
  (append out (ed:PLN:one cfg (ed:PLN:g c "sl") T))
)
;;; 그린 결과 한 줄
(defun ed:PLN:info (cfg c)
  (strcat "퍼린 " (itoa (ed:PLN:g c "n")) "개 · " (ed:PLN:lc-name cfg) " · 앵글 " (ed:PLN:ang-name (ed:PLN:ang cfg))
          " · 간격 " (ed:PLN:cs cfg "sp")
          (if (ed:PLN:g c "ss") (strcat " (마지막 칸 " (ed:PLN:f1 (ed:PLN:g c "gl")) ")") "")
          " · 상현재 길이 " (ed:PLN:f1 (ed:PLN:g c "ll")))
)
(defun ed:PLN:brief (cfg / e)
  (if (setq e (ed:PLN:chk cfg))
    (strcat "설정 확인 필요: " e " — S 로 고치세요")
    (strcat (ed:PLN:lc-name cfg) " · 간격 " (ed:PLN:cs cfg "sp") " · 앵글 " (ed:PLN:ang-name (ed:PLN:ang cfg))))
)

;;; ---------- 레이어 ----------
(defun ed:PLN:lname (cfg key / v) (setq v (ed:c1:cfg-get cfg key)) (if (and v (/= v "")) v (getvar "CLAYER")))
(defun ed:PLN:locked (cfg / out r)
  (foreach k '("ly_p" "ly_a")
    (setq r (tblsearch "LAYER" (ed:PLN:lname cfg k)))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r)))) (not (member (cdr (assoc 2 r)) out))) (setq out (cons (cdr (assoc 2 r)) out))))
  (reverse out)
)
;;; 대화창 레이어 목록: 도면 레이어(외부참조 뺌) + COR·ETC + 설정 값, 이름 순
(defun ed:PLN:dwg-lays (cfg / d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (foreach nm (append '("COR" "ETC") (mapcar '(lambda (p) (ed:c1:cfg-get cfg (car p))) ed:PLN:*lays*))
    (if (and nm (/= nm "") (not (member (strcase nm) (mapcar 'strcase out)))) (setq out (cons nm out))))
  (acad_strlsort out)
)

;;; ---------- 대화창 ----------
(defun ed:PLN:eb (key lab w) (strcat "      : edit_box { key = \"" key "\"; label = \"" lab "\"; edit_width = " (itoa w) "; }"))
(defun ed:PLN:dcl ()
  (append
    (list "ed_pln : dialog {"
          "  label = \"퍼린 (ED_PLN)\";"
          "  : boxed_column {"
          "    label = \"퍼린 LC 형강 (H × B × C × t)\";"
          "    : popup_list { key = \"p_lc\"; label = \"크기\"; edit_width = 24; }"
          "    : row {"
          (ed:PLN:eb "ph" "H" 5) (ed:PLN:eb "pb" "B" 5) (ed:PLN:eb "pc" "C" 5) (ed:PLN:eb "pt" "t" 5)
          "    }"
          (ed:PLN:eb "sp" "간격 (중심 사이, 경사 따라)" 8)
          "  }"
          "  : boxed_radio_row {"
          "    label = \"퍼린 앵글\"; key = \"ang\";")
    (mapcar '(lambda (a) (strcat "    : radio_button { key = \"" (car a) "\"; label = \"" (ed:PLN:ang-name a) "\"; }")) ed:PLN:*ang-list*)
    (list "  }"
          "  : boxed_column {"
          "    label = \"레이어\";")
    (mapcar '(lambda (p) (strcat "    : popup_list { key = \"" (car p) "\"; label = \"" (cdr p) "\"; edit_width = 28; }")) ed:PLN:*lays*)
    (list "  }"
          "  : text { key = \"msg\"; width = 64; }"
          "  : text { key = \"how\"; width = 64; }"
          "  : text { key = \"how2\"; width = 64; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
;;; 크기 목록에서 고르면 H B C t 칸에 넣음 (마지막 '직접 입력'은 칸 그대로)
(defun ed:PLN:d-lc (v / i)
  (setq i (atoi v))
  (if (< i (length ed:PLN:*lc-list*))
    (mapcar 'set_tile '("ph" "pb" "pc" "pt") (nth i ed:PLN:*lc-list*)))
)
(defun ed:PLN:d-read (cfg / i)
  (foreach k ed:PLN:*num* (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "ang" (if (assoc (get_tile "ang") ed:PLN:*ang-list*) (get_tile "ang") "100")))
  (foreach p ed:PLN:*lays*
    (setq i (atoi (get_tile (car p)))
          cfg (ed:c1:cfg-set cfg (car p) (if (> i 0) (nth (1- i) ed:PLN:*dl*) ""))))
  cfg
)
(defun ed:PLN:d-show (cfg / e i)
  (setq i (ed:PLN:lc-pos cfg))
  (set_tile "p_lc" (itoa (if i i (length ed:PLN:*lc-list*))))
  (setq e (ed:PLN:chk cfg))
  (set_tile "msg" (if e (strcat "확인 필요: " e) (ed:PLN:brief cfg)))
  (set_tile "how" "[확인] 뒤: 상단 점(상현재 윗면 × 상단 중심선) → 하단 끝 점")
  (set_tile "how2" "첫 퍼린 중심 150, 마지막은 끝에서 100")
  e
)
(defun ed:PLN:dialog (cfg / id st i)
  (setq st 0 id -1 ed:PLN:*dl* (ed:PLN:dwg-lays cfg) ed:PLN:*tmp* (ed:c1:dcl-write (ed:PLN:dcl)))
  (cond
    ((null ed:PLN:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:PLN:*tmp*)) 0) (not (new_dialog "ed_pln" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (foreach k ed:PLN:*num* (set_tile k (ed:c1:cfg-get cfg k)))
     (set_tile "ang" (ed:c1:cfg-get cfg "ang"))
     (start_list "p_lc")
     (mapcar 'add_list (mapcar 'ed:PLN:lc-label ed:PLN:*lc-list*))
     (add_list "직접 입력")
     (end_list)
     (action_tile "p_lc" "(ed:PLN:d-lc $value) (setq cfg (ed:PLN:d-read cfg)) (ed:PLN:d-show cfg)")
     (foreach p ed:PLN:*lays*
       (start_list (car p))
       (add_list "(현재 레이어)")
       (mapcar 'add_list ed:PLN:*dl*)
       (end_list)
       (setq i (vl-position (ed:c1:cfg-get cfg (car p)) ed:PLN:*dl*))
       (set_tile (car p) (itoa (if i (1+ i) 0))))
     (foreach k (append ed:PLN:*num* '("ang") (mapcar 'car ed:PLN:*ang-list*) (mapcar 'car ed:PLN:*lays*))
       (action_tile k "(setq cfg (ed:PLN:d-read cfg)) (ed:PLN:d-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:PLN:d-read cfg)) (if (null (ed:PLN:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:PLN:d-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:PLN:*tmp* (ed:c1:dcl-delete ed:PLN:*tmp*))
  (if (= st 1) cfg)
)
(defun ed:PLN:ask (cfg / r)
  (if (setq r (ed:PLN:dialog cfg)) (progn (ed:c1:cfg-save "ED_PLN" r) r))
)

;;; ---------- 그리기 ----------
;;; 틀 fr = (원점 s방향 h방향) WCS. 지역 (s, h) → 도면 좌표
(defun ed:PLN:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
(defun ed:PLN:pl (fr xys lay)
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                          (cons 90 (length xys)) '(70 . 1) (cons 38 (float (caddr (car fr)))))
                    (mapcar '(lambda (q / p) (setq p (ed:PLN:lp fr (car q) (cadr q))) (list 10 (car p) (cadr p))) xys)))
)
;;; 두 점(UCS) → (틀 길이) / 안내 문자열. s = 상단 점 → 하단 끝 점, h = 그 선에 직각, UCS 위쪽
(defun ed:PLN:geo (p1 p2 / dx dy ll u n)
  (setq dx (- (car p2) (car p1)) dy (- (cadr p2) (cadr p1)) ll (sqrt (+ (* dx dx) (* dy dy))))
  (cond
    ((< ll 1e-6) "두 점이 같은 점입니다")
    ((< (abs (/ dx ll)) 1e-6) "상현재가 수직입니다 — 두 점을 확인하세요")
    (T
     (setq u (list (/ dx ll) (/ dy ll))
           n (list (- (cadr u)) (car u)))
     (if (< (cadr n) 0) (setq n (list (- (car n)) (- (cadr n)))))
     (list (list (trans (list (car p1) (cadr p1) (if (caddr p1) (caddr p1) 0.0)) 1 0)
                 (trans (list (car u) (cadr u) 0.0) 1 0 T)
                 (trans (list (car n) (cadr n) 0.0) 1 0 T))
           ll)))
)
;;; 두 점(UCS)으로 그림 → (계산 객체목록) / 안내 문자열 (대화창·점 묻기 없음)
(defun ed:PLN:make (cfg p1 p2 / gm c lp la out)
  (setq gm (ed:PLN:geo p1 p2))
  (cond
    ((= (type gm) 'STR) gm)
    ((= (type (setq c (ed:PLN:calc cfg (cadr gm)))) 'STR) c)
    (T
     (setq lp (ed:PLN:layer (ed:c1:cfg-get cfg "ly_p")) la (ed:PLN:layer (ed:c1:cfg-get cfg "ly_a")))
     (foreach it (ed:PLN:items cfg c)
       (setq out (cons (ed:PLN:pl (car gm) (cadr it) (if (= (car it) "p") lp la)) out)))
     (list c (reverse (vl-remove nil out)))))
)

;;; ---------- ED_PLN 명령 ----------
(defun ed:PLN:loop (cfg / run p q res n lk)
  (setq run T n 0)
  (while run
    (ed:c1:say (strcat "[ED_PLN] " (ed:PLN:brief cfg)))
    (initget "S")
    (setq p (getpoint "\n[ED_PLN] 상단 점 — 상현재 윗면과 상단 중심선이 만나는 점 [설정(S)] <끝>: "))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (if (setq res (ed:PLN:ask cfg)) (setq cfg res)))
      ((ed:PLN:chk cfg) nil)
      ((setq lk (ed:PLN:locked cfg))
       (ed:c1:say (strcat "[ED_PLN] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
      ((null (setq q (getpoint p "\n[ED_PLN] 하단 끝 점 — 상현재 윗면의 아래 끝: "))) nil)
      (T
       (setq res (ed:PLN:make cfg p q))
       (if (= (type res) 'STR)
         (ed:c1:say (strcat "[ED_PLN] 그리지 않았습니다: " res))
         (progn
           (setq n (1+ n))
           (ed:c1:say (strcat "[ED_PLN] " (ed:PLN:info cfg (car res)) " — 객체 " (itoa (length (cadr res))) "개")))))))
  n
)

(defun c:ED_PLN (/ *error* st cfg n)
  (defun *error* (msg)
    (setq ed:PLN:*tmp* (ed:c1:dcl-delete ed:PLN:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_PLN] 오류: " msg)))
    (princ))
  (if (not (ed:PLN:ucs-ok))
    (ed:c1:say "[ED_PLN] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      (setq cfg (ed:PLN:fix (ed:c1:cfg-load "ED_PLN" ed:PLN:*def*) ed:PLN:*kinds*))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:PLN:script-p)) (setq cfg (ed:PLN:ask cfg)))
      (if cfg (setq n (ed:PLN:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_PLN" n 0 0))))
  (princ)
)

(prompt "\n[ED] 퍼린 로드 완료 — 명령: ED_PLN")
(princ)
