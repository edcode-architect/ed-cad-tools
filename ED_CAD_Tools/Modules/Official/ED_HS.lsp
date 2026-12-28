;;;@ID        ED_HS
;;;@이름      간편 해치
;;;@분류      Modify
;;;@명령      ED_HS
;;;@유형      A
;;;@버전      0.2.9
;;;@기준버전  0.2.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 해치 만들기 - GstarCAD 의 -HATCH 는 속성(P) 에서 패턴 축척·각도를 넘기면 해치가 생기지 않고 명령이 끊겼음 → GstarCAD 에서 SOLID 가 아닌 패턴은 해치 변수(HPNAME·HPSCALE·HPANG)를 잠시 바꾸고 객체 선택만 넘김 · 해치 패턴 목록 - GstarCAD 의 기본 패턴 파일(gcadiso.pat·gcad.pat)을 찾지 못해 기본 15개만 보였음 → GstarCAD 일 때만 이 두 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 실행하는 동안 객체 스냅을 끔 - 명령이 끝나거나 취소되면 원래대로 켜짐 (스냅 종류 설정은 그대로, 관리자 2026-11-12) / 0.2.1 대화창 패턴 목록에 등록된 해치 패턴을 모두 보임 (기본 패턴 파일 + 지원 경로의 .pat, 해치 공통 HT — HW 와 같이, 관리자 2026-11-11) / 0.2.0 대화창 - 명령을 치면 대화창(방식·패턴·축척·각도·레이어·경계선 남기기·맨 뒤로)이 먼저 뜨고, 해치 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (옵션 상태를 한눈에, 관리자 2026-11-11) / 0.1.3 안내 문구만 바꿈 - 레이어 객체 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - @상태 '관리자 시험' → '관리자 시험' (동작 같음, 검증 1단계 Q3, 관리자 2026-11-06) / 0.1.1 해치를 만들 때마다 맨 뒤로 보냄 — 기본 켬, 설정 D 로 끔 (ED_HB 와 같은 방식, 관리자 2026-11-05 12:34)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 다섯 가지 방식으로 해치합니다: 점 지정·객체 선택·선에서 폭만큼·두 점 사각·세 점 사각.
;;; 사용법 : ED_HS → 대화창에서 방식·특성 → [해치 시작] → 지금 방식으로 계속 해치 …
;;;          해치 전 빈 Enter = 대화창 다시, 해치한 뒤 빈 Enter = 끝 (스크립트 실행 중에는 대화창 없이)
;;; 선 폭  : 선·호·열린 폴리선 하나 → 해치할 쪽 점(또는 양쪽 B) → 폭
;;; 경계선 : 점 지정·선 폭·사각은 임시 경계를 만들어 해치한 뒤 지움 (대화창에서 남기기)
;;; 뒤로   : 만든 해치를 바로 맨 뒤로 보냄 (기본 켬, 대화창에서 끔 — 벽 선·문자가 해치에 가리지 않게)
;;; 특성   : 패턴·축척·각도·레이어 — 마지막 값 기억, 도면의 해치에서 가져오기. 즐겨찾기는 없음
;;;          CAD 해치 기본값(HPNAME 등)은 명령이 끝나면 원래대로
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [해치 공통 HT]은 ED_HS·HW가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_HS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 해치 공통 (HT — 그룹 4 묶음 2, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_HS·HW)을 함께 고칩니다.
;;; 해치는 CAD -HATCH 객체 선택(S), 닫힌 영역 찾기는 -BOUNDARY 내부 점 (LT 2027 사전 시험 P5·P6 확인)
;;; 해치 기본값(HPNAME·HPSCALE·HPANG)은 명령이 끝나면 원래대로 돌아옴 (ed:c1:begin 변수 목록)

(defun ed:HS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; CAD 명령 실행 → T / nil. 명령 동안만 객체 스냅을 끔 (넘기는 점이 스냅에 끌려가지 않게)
(defun ed:HS:cmd (args / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:HS:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:HS:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e ss)))
  ss
)
(defun ed:HS:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

(defun ed:HS:wcs (p) (if p (trans p 1 0)))
(defun ed:HS:p2 (p) (list (car p) (cadr p)))
(defun ed:HS:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:HS:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if v v def)
)

;;; 숫자 → 설정·명령용 문자열 (소수 6자리 후 끝 0 제거)
(defun ed:HS:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

(defun ed:HS:solid-p (cfg) (= (strcase (ed:c1:cfg-get cfg "pat")) "SOLID"))

;;; 해치 특성 한 줄
(defun ed:HS:props (cfg / l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (strcat "패턴 " (ed:c1:cfg-get cfg "pat")
          (if (ed:HS:solid-p cfg) ""
            (strcat " · 축척 " (ed:HS:str (ed:HS:num cfg "sc" 1.0)) " · 각도 " (ed:HS:str (ed:HS:num cfg "ang" 0.0))))
          " · 레이어 " (if (= l "") "현재" l))
)

;;; 해치를 넣을 레이어 준비 → T / nil (없으면 만들고, 잠김·동결이면 안내)
(defun ed:HS:lay-ready (cfg / l tb o)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((= l "") T)
    (T
      (if (null (tblsearch "LAYER" l))
        (progn
          (setq o (vl-catch-all-apply 'vla-Add
                    (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) l)))
          (if (not (vl-catch-all-error-p o))
            (ed:c1:say (strcat "  → 해치 레이어 \"" l "\" 를 새로 만들었습니다.")))))
      (setq tb (tblsearch "LAYER" l))
      (cond
        ((null tb) (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 만들 수 없습니다.")) nil)
        ((/= 0 (logand 5 (cdr (assoc 70 tb))))
          (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 잠겼거나 동결되어 해치를 넣을 수 없습니다.")) nil)
        (T T))))
)

;;; 경계 객체 목록으로 해치 하나 → 해치 / nil
;;;  -HATCH 속성(P) 패턴 [축척 각도] → 객체 선택(S) (사전 시험 P5와 같은 순서). 섬(안쪽 닫힌 경계)은 CAD 기본 방식
;;; GstarCAD 인가 (2026-12-10)
(defun ed:HS:gcad-p () (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
(defun ed:HS:hatch (lst cfg / e0 args h hv ok)
  (setq e0 (entlast))
  (if (and (ed:HS:gcad-p) (not (ed:HS:solid-p cfg)))
    ;; GstarCAD 의 -HATCH 는 속성(P) 에서 패턴 축척·각도를 넘기면 해치가 생기지 않고 명령·스크립트가 끊김 (2026-12-10 확인)
    ;;  → 해치 변수 HPNAME·HPSCALE·HPANG(라디안) 를 잠시 바꾸고 객체 선택(S) 만 넘김, 끝나면 되돌림. 그 밖 CAD 는 그대로
    (progn
      (setq hv (mapcar '(lambda (v) (cons v (getvar v))) '("HPNAME" "HPSCALE" "HPANG")))
      (if (and (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPNAME" (ed:c1:cfg-get cfg "pat")))))
               (= (strcase (getvar "HPNAME")) (strcase (ed:c1:cfg-get cfg "pat")))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPSCALE" (ed:HS:num cfg "sc" 1.0)))))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPANG" (* pi (/ (ed:HS:num cfg "ang" 0.0) 180.0)))))))
        (setq args (list "_.-HATCH" "_S" (ed:HS:ss lst) "" ""))))
    (setq args (append (list "_.-HATCH" "_P" (ed:c1:cfg-get cfg "pat"))
                       (if (not (ed:HS:solid-p cfg))
                         (list (ed:HS:str (ed:HS:num cfg "sc" 1.0)) (ed:HS:str (ed:HS:num cfg "ang" 0.0))))
                       (list "_S" (ed:HS:ss lst) "" ""))))
  (setq ok (and args (ed:HS:cmd args)))
  (foreach p hv (vl-catch-all-apply 'setvar (list (car p) (cdr p))))
  (if ok
    (progn
      (setq h (car (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "HATCH")) (ed:HS:after e0))))
      (if (and h (/= (ed:c1:cfg-get cfg "lay") ""))
        (vl-catch-all-apply 'vla-put-Layer (list (ed:HS:obj h) (ed:c1:cfg-get cfg "lay"))))
      h))
)

;;; 내부 점 p(월드)로 닫힌 경계 만들기 → 새 폴리선 목록 (바깥 경계 + 안쪽 섬)
;;;  bset 이 있으면 그 객체들만 경계 후보로 씀: 고급(A) → 경계 세트(B) → 새로(N) → 객체 → 끝
;;;  (bset 순서는 사전 시험에 없음 — 묶음 2 CAD 시험 대상)
(defun ed:HS:boundary (p bset / e0 args)
  (setq e0 (entlast)
        args (append (list "_.-BOUNDARY")
                     (if bset (list "_A" "_B" "_N" bset "" ""))
                     (list (trans p 0 1) "")))
  (if (ed:HS:cmd args)
    (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LWPOLYLINE,POLYLINE")) (ed:HS:after e0)))
)

;;; 닫힌 곡선 → 점 목록 (구간마다 ed:HS:*div* 개로 나눔 — 호 구간도 근사)
(setq ed:HS:*div* 8)
(defun ed:HS:poly-pts (e / en i k out)
  (setq en (vlax-curve-getEndParam e) i 0)
  (while (< i en)
    (setq k 0)
    (repeat ed:HS:*div*
      (setq out (cons (ed:HS:p2 (vlax-curve-getPointAtParam e (+ i (/ (float k) ed:HS:*div*)))) out) k (1+ k)))
    (setq i (1+ i)))
  (reverse out)
)

;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:HS:in-poly (p pts / n i j a b x y in)
  (setq x (car p) y (cadr p) n (length pts) i 0 j (1- n) in nil)
  (while (< i n)
    (setq a (nth i pts) b (nth j pts))
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq j i i (1+ i)))
  in
)

;;; 점 p 가 영역(바깥 경계 + 섬, 점 목록들) 안인가 — 홀수 개의 경계 안이면 영역 안
(defun ed:HS:in-region (p loops / c l)
  (setq c 0)
  (foreach l loops (if (ed:HS:in-poly p l) (setq c (1+ c))))
  (= 1 (rem c 2))
)

;;; 점 목록 → 닫힌 폴리선 (임시 경계). v = ((점 . 볼록) …)
(defun ed:HS:mkpoly (v / d x)
  (setq d (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (getvar "CLAYER"))
                '(100 . "AcDbPolyline") (cons 90 (length v)) '(70 . 1)))
  (foreach x v
    (setq d (append d (list (list 10 (car (car x)) (cadr (car x))) (cons 42 (cdr x))))))
  (entmakex d)
)

;;; ---- 해치 특성 대화창 칸 (HT, 0.2.0 대화창 — 관리자 2026-11-11 '옵션이 많아 대화창') ----
;;; 모듈 대화창 정의 안에 넣는 '해치 특성' 칸. 키: pat·patl·sc·ang·lay·layl·layo·htp
;;;  htp(해치에서 가져오기)·layo(객체에서 레이어)는 대화창을 닫고 도면에서 고른 뒤 다시 띄움 (돌려준 번호 2·3)
;;; 패턴 목록: 대화창을 열 때마다 등록된 패턴 파일을 모두 읽음 (ed:HS:ht-patnames, 0.2.1 관리자 2026-11-11)
;;;  패턴 파일을 하나도 찾지 못하면 아래 기본 목록
(setq ed:HS:*ht-pats-def* '("SOLID" "ANSI31" "ANSI32" "ANSI37" "AR-CONC" "AR-SAND" "AR-B816" "BRICK" "CROSS"
                            "DOTS" "EARTH" "GRAVEL" "HONEY" "INSUL" "NET"))
(setq ed:HS:*ht-pats* ed:HS:*ht-pats-def*)

;;; 해치 패턴 파일: 기본 파일(acadltiso·acadlt·acadiso·acad.pat) 먼저, 그다음 지원 경로(ACADPREFIX)의 .pat 모두
(defun ed:HS:ht-patfiles (/ s p d f dirs out)
  (foreach f (append '("acadltiso.pat" "acadlt.pat" "acadiso.pat" "acad.pat")
                   ;; GstarCAD 의 기본 패턴 파일 이름 (12-10, GstarCAD 일 때만 — 그 밖 CAD 목록 그대로)
                   (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.pat" "gcad.pat")))
    (if (setq f (findfile f)) (setq out (append out (list (vl-string-translate "/" "\\" f))))))
  (setq s (cond ((getvar "ACADPREFIX")) ("")))
  (while (/= s "")
    (if (setq p (vl-string-search ";" s))
      (setq dirs (append dirs (list (substr s 1 p))) s (substr s (+ p 2)))
      (setq dirs (append dirs (list s)) s "")))
  (foreach d dirs
    (setq d (vl-string-right-trim "\\/" (vl-string-trim " " d)))
    (if (/= d "")
      (foreach f (vl-directory-files d "*.pat" 1)
        (setq f (strcat d "\\" f))
        (if (not (member (strcase f) (mapcar 'strcase out))) (setq out (append out (list f)))))))
  out
)

;;; 등록된 해치 패턴 이름 (SOLID 먼저, 파일 안 순서, 같은 이름은 한 번) / 파일이 없으면 기본 목록
(defun ed:HS:ht-patnames (/ out f h ln k nm)
  (setq out '("SOLID"))
  (foreach f (ed:HS:ht-patfiles)
    (if (setq h (open f "r"))
      (progn
        (while (setq ln (read-line h))
          (setq ln (vl-string-left-trim " \t" ln))
          (if (and (= (substr ln 1 1) "*") (setq k (vl-string-search "," ln)))
            (progn
              (setq nm (strcase (vl-string-trim " \t" (substr ln 2 (1- k)))))
              (if (and (/= nm "") (not (member nm out))) (setq out (cons nm out))))))
        (close h))))
  (if (cdr out) (reverse out) ed:HS:*ht-pats-def*)
)
(setq ed:HS:*ht-dcl*
  '("  : boxed_column { label = \"해치 특성\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"pat\"; label = \"패턴\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"patl\"; width = 24; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"sc\"; label = \"축척\"; edit_width = 8; fixed_width = true; }"
    "      : edit_box { key = \"ang\"; label = \"각도(도)\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "      : button { key = \"layo\"; label = \"객체에서...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"레이어 칸이 비면 현재 레이어, 도면에 없는 이름이면 새로 만듭니다. SOLID 는 축척·각도를 쓰지 않습니다.\"; }"
    "    : button { key = \"htp\"; label = \"도면의 해치에서 가져오기...\"; fixed_width = true; alignment = left; }"
    "  }"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:HS:*nodlg* 를 켬
(defun ed:HS:no-dlg-p () (or ed:HS:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:HS:ht-lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

(defun ed:HS:ht-fill (key lst) (start_list key) (mapcar 'add_list lst) (end_list))

;;; SOLID 이면 축척·각도 칸을 흐리게
(defun ed:HS:ht-sync (/ off)
  (setq off (= (strcase (vl-string-trim " " (get_tile "pat"))) "SOLID"))
  (foreach k '("sc" "ang") (mode_tile k (if off 1 0)))
)

;;; 목록에서 고르면 옆 칸에 넣고 목록은 첫 줄로
(defun ed:HS:ht-on-list (key v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= key "patl") (set_tile "pat" (nth (1- i) ed:HS:*ht-pats*)) (ed:HS:ht-sync))
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:HS:*ht-laylist*))))
  (set_tile key "0")
)

;;; 해치 특성 칸 채우기
(defun ed:HS:ht-init (cfg)
  (setq ed:HS:*ht-laylist* (ed:HS:ht-lays) ed:HS:*ht-pats* (ed:HS:ht-patnames))
  (ed:HS:ht-fill "patl" (cons (strcat "등록된 패턴에서... (" (itoa (length ed:HS:*ht-pats*)) "개)") ed:HS:*ht-pats*))
  (ed:HS:ht-fill "layl" (append '("도면 레이어에서..." "(현재 레이어)") ed:HS:*ht-laylist*))
  (set_tile "patl" "0")
  (set_tile "layl" "0")
  (foreach k '("pat" "sc" "ang" "lay") (set_tile k (ed:c1:cfg-get cfg k)))
  (ed:HS:ht-sync)
  (action_tile "pat" "(ed:HS:ht-sync)")
  (action_tile "patl" "(ed:HS:ht-on-list \"patl\" $value)")
  (action_tile "layl" "(ed:HS:ht-on-list \"layl\" $value)")
)

;;; 해치 특성 칸 → cfg (검사 없이 그대로)
(defun ed:HS:ht-grab (cfg / k)
  (foreach k '("pat" "sc" "ang" "lay")
    (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (ed:c1:cfg-set cfg "pat" (strcase (ed:c1:cfg-get cfg "pat")))
)

;;; 해치 특성 값 검사 → 안내 글 / nil (문제 없음)
;;;  기본 패턴 파일에 없는 이름은 안내 뒤 같은 이름으로 한 번 더 누르면 씀
(setq ed:HS:*ht-pat-ok* nil)
(defun ed:HS:ht-check (cfg / p v l)
  (setq p (ed:c1:cfg-get cfg "pat") l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((= p "") "패턴 이름을 넣으세요.")
    ((and (/= p "SOLID") (not (and (setq v (distof (ed:c1:cfg-get cfg "sc") 2)) (> v 0.0))))
      "축척은 0보다 큰 숫자로 넣으세요.")
    ((and (/= p "SOLID") (null (distof (ed:c1:cfg-get cfg "ang") 2))) "각도는 숫자(도)로 넣으세요.")
    ((and (/= l "") (not (ed:HS:name-ok l))) "레이어 이름에 쓸 수 없는 글자가 있습니다.")
    ((or (= p "SOLID") (ed:HS:pat-p p) (= p ed:HS:*ht-pat-ok*)) nil)
    (T (setq ed:HS:*ht-pat-ok* p)
       (strcat "\"" p "\" 패턴을 등록된 패턴 파일에서 찾지 못했습니다. 그래도 쓰려면 한 번 더 누르세요.")))
)

;;; 축척·각도를 숫자 글자로 정리 (SOLID 일 때 빈칸 등)
(defun ed:HS:ht-norm (cfg)
  (setq cfg (ed:c1:cfg-set cfg "sc" (ed:HS:str (ed:HS:num cfg "sc" 1.0))))
  (ed:c1:cfg-set cfg "ang" (ed:HS:str (ed:HS:num cfg "ang" 0.0)))
)

;;; 대화창을 닫고 도면에서 고르기: 2 = 해치에서 특성 가져오기 / 3 = 객체의 레이어
(defun ed:HS:ht-pick (cfg code / e ed)
  (cond
    ((= code 2)
      (setq e (car (entsel "\n특성을 가져올 해치 선택: ")))
      (cond ((null e) nil)
            ((= (cdr (assoc 0 (setq ed (entget e)))) "HATCH")
              (setq cfg (ed:c1:cfg-set cfg "pat" (strcase (cdr (assoc 2 ed))))
                    cfg (ed:c1:cfg-set cfg "sc" (ed:HS:str (cond ((cdr (assoc 41 ed))) (1.0))))
                    cfg (ed:c1:cfg-set cfg "ang" (ed:HS:str (* 180.0 (/ (cond ((cdr (assoc 52 ed))) (0.0)) pi))))
                    cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 ed)))))
            (T (ed:c1:say "  → 해치가 아닙니다."))))
    ((= code 3)
      (if (setq e (car (entsel "\n쓸 레이어가 있는 객체 선택: ")))
        (setq cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 (entget e))))))))
  cfg
)

;;; 레이어 이름 검사 (쓸 수 없는 글자)
(defun ed:HS:name-ok (s / ok c)
  (setq ok (/= (vl-string-trim " " s) ""))
  (foreach c '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "," "=" "`")
    (if (and ok (vl-string-search c s)) (setq ok nil)))
  ok
)

;;; 등록된 패턴 이름인가 (기본 패턴 파일 + 지원 경로의 .pat 파일, 0.2.1)
(defun ed:HS:pat-p (name)
  (if (member (strcase (vl-string-trim " " name)) (ed:HS:ht-patnames)) T)
)
;;; ---------- 해치 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값)
;;;   mode : P = 점 지정 / E = 객체 선택 / L = 선에서 폭만큼 / R = 두 점 사각 / T = 세 점 사각
;;;   pat·sc·ang : 패턴 이름, 축척, 각도(도) — 마지막 값 기억
;;;   lay  : 해치 레이어. "" = 현재 레이어
;;;   keep : 1 = 점 지정·선 폭·사각에서 만든 경계선을 남김 / 0 = 지움 (기본)
;;;   wid  : 선 폭 방식의 폭 (도면 단위)
;;;   back : 1 = 만든 해치를 맨 뒤로 (기본) / 0 = 그대로 (0.1.1)
(setq ed:HS:*defaults* '(("mode" . "P") ("pat" . "ANSI31") ("sc" . "1") ("ang" . "0")
                         ("lay" . "") ("keep" . "0") ("wid" . "100") ("back" . "1")))
(setq ed:HS:*closed-filter* '((0 . "CIRCLE,ELLIPSE,LWPOLYLINE,POLYLINE,SPLINE")))
(setq ed:HS:*line-filter* '((0 . "LINE,ARC,LWPOLYLINE")))

(defun ed:HS:mode-name (m)
  (cond ((= m "E") "객체 선택") ((= m "L") "선에서 폭") ((= m "R") "두 점 사각") ((= m "T") "세 점 사각") (T "점 지정"))
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [해치 시작] → 명령창에서 지금 방식으로 반복, 해치 전 빈 Enter = 대화창 다시
(setq ed:HS:*dcl-head*
  '("ed_hs : dialog {"
    "  label = \"간편 해치 (ED_HS)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"해치 방식\";"
    "    : radio_button { key = \"mp\"; label = \"점 지정 - 닫힌 영역 안을 누름\"; }"
    "    : radio_button { key = \"me\"; label = \"객체 선택 - 원·닫힌 폴리선 등 닫힌 객체\"; }"
    "    : radio_button { key = \"ml\"; label = \"선에서 폭만큼 - 선·호·열린 폴리선의 한쪽 또는 양쪽\"; }"
    "    : radio_button { key = \"mr\"; label = \"두 점 사각 - 두 구석 지정\"; }"
    "    : radio_button { key = \"mt\"; label = \"세 점 사각 - 한 변의 두 점 + 폭 방향\"; }"
    "  }"))
(setq ed:HS:*dcl-tail*
  '("  : boxed_column { label = \"그 밖에\";"
    "    : toggle { key = \"keep\"; label = \"경계선 남기기 (점 지정·선 폭·사각에서 만든 경계선)\"; }"
    "    : toggle { key = \"back\"; label = \"만든 해치를 맨 뒤로 보내기 (벽 선·문자가 해치에 가리지 않게)\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"해치 시작\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

(defun ed:HS:dlg-init (cfg / k)
  (ed:HS:ht-init cfg)
  (set_tile "mode" (strcat "m" (strcase (ed:c1:cfg-get cfg "mode") T)))
  (foreach k '("keep" "back") (set_tile k (if (ed:HS:yes-p cfg k) "1" "0")))
  (set_tile "msg" "")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:HS:dlg-grab (cfg / m k)
  (setq cfg (ed:HS:ht-grab cfg) m (get_tile "mode"))
  (if (member m '("mp" "me" "ml" "mr" "mt")) (setq cfg (ed:c1:cfg-set cfg "mode" (strcase (substr m 2)))))
  (foreach k '("keep" "back") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  cfg
)

;;; 대화창 → (번호 . cfg). 1 = 해치 시작 / 0 = 취소 / -1 = 열지 못함
(defun ed:HS:dialog (cfg / path id st er)
  (setq st 2)
  (while (member st '(2 3))
    (setq path (ed:c1:dcl-write (append ed:HS:*dcl-head* ed:HS:*ht-dcl* ed:HS:*dcl-tail*)) st -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_hs" id))
      (progn
        (ed:HS:dlg-init cfg)
        (action_tile "accept" "(setq cfg (ed:HS:dlg-grab cfg) er (ed:HS:ht-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "htp" "(setq cfg (ed:HS:dlg-grab cfg)) (done_dialog 2)")
        (action_tile "layo" "(setq cfg (ed:HS:dlg-grab cfg)) (done_dialog 3)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog)))
      (ed:c1:say "[ED_HS] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (if (member st '(2 3)) (setq cfg (ed:HS:ht-pick cfg st))))
  (cons st cfg)
)

;;; 대화창을 띄우고 고친 설정을 기억 → cfg / nil (취소)
(defun ed:HS:ask (cfg / r)
  (setq r (ed:HS:dialog cfg))
  (if (= (car r) 1)
    (progn
      (setq cfg (ed:HS:ht-norm (cdr r)))
      (ed:c1:cfg-save "ED_HS" cfg)
      cfg))
)

;;; 열린 곡선(선·호·열린 폴리선) → 정점 목록 ((점 . 볼록) …), 월드 2D / nil
;;;  기울어진 좌표계(법선이 Z축이 아님)의 객체는 nil
(defun ed:HS:verts (e / ed tp inc out x b)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (if (equal (cond ((cdr (assoc 210 ed))) ('(0.0 0.0 1.0))) '(0.0 0.0 1.0) 1e-9)
    (cond
      ((= tp "LINE") (list (cons (ed:HS:p2 (cdr (assoc 10 ed))) 0.0) (cons (ed:HS:p2 (cdr (assoc 11 ed))) 0.0)))
      ((= tp "ARC")
        (setq inc (- (cdr (assoc 51 ed)) (cdr (assoc 50 ed))))
        (while (<= inc 0.0) (setq inc (+ inc (* 2.0 pi))))
        (list (cons (ed:HS:p2 (vlax-curve-getStartPoint e)) (/ (sin (/ inc 4.0)) (cos (/ inc 4.0))))
              (cons (ed:HS:p2 (vlax-curve-getEndPoint e)) 0.0)))
      ((and (= tp "LWPOLYLINE") (/= 1 (logand 1 (cdr (assoc 70 ed)))))
        (foreach x ed
          (cond ((= (car x) 10) (setq out (cons (cons (ed:HS:p2 (cdr x)) 0.0) out)))
                ((and (= (car x) 42) out) (setq out (cons (cons (car (car out)) (cdr x)) (cdr out))))))
        (setq out (reverse out))
        ;; 마지막 정점의 볼록은 쓰지 않음 (열린 폴리선)
        (append (reverse (cdr (reverse out))) (list (cons (car (last out)) 0.0))))))
)

;;; 정점 목록 뒤집기 (볼록 부호도 뒤집고 한 칸씩 옮김)
(defun ed:HS:rev (v / pts bs i out)
  (setq pts (mapcar 'car v) bs (mapcar 'cdr v) i (1- (length v)))
  (while (>= i 0)
    (setq out (cons (cons (nth i pts) (if (> i 0) (- (nth (1- i) bs)) 0.0)) out) i (1- i)))
  (reverse out)
)

;;; 두 곡선 사이를 닫는 경계: a 를 따라간 뒤 b 를 거꾸로 → 정점 목록
(defun ed:HS:band (va vb)
  (append (reverse (cons (cons (car (last va)) 0.0) (cdr (reverse va)))) (ed:HS:rev vb))
)

;;; 사각 네 점 → 정점 목록
(defun ed:HS:quad (a b c d) (list (cons a 0.0) (cons b 0.0) (cons c 0.0) (cons d 0.0)))

;;; 세 점 사각: p1→p2 한 변, p3 쪽으로 폭 → 네 점 / nil
(defun ed:HS:rect3 (p1 p2 p3 / dx dy l nx ny w)
  (setq dx (- (car p2) (car p1)) dy (- (cadr p2) (cadr p1)) l (sqrt (+ (* dx dx) (* dy dy))))
  (if (> l 1e-9)
    (progn
      (setq nx (/ (- dy) l) ny (/ dx l)
            w (+ (* (- (car p3) (car p1)) nx) (* (- (cadr p3) (cadr p1)) ny)))
      (if (> (abs w) 1e-9)
        (list p1 p2 (list (+ (car p2) (* nx w)) (+ (cadr p2) (* ny w)))
              (list (+ (car p1) (* nx w)) (+ (cadr p1) (* ny w)))))))
)

;;; 임시 경계로 해치하고, 경계선은 설정에 따라 지움 → 해치 / nil
(defun ed:HS:fill (v cfg / b h)
  (if (and v (setq b (ed:HS:mkpoly v)))
    (progn
      (setq h (ed:HS:hatch (list b) cfg))
      (if (not (ed:HS:yes-p cfg "keep")) (ed:HS:kill (list b)))
      h))
)

;;; 선 폭 방식: 객체 e, 방향점 side(월드) 또는 'both, 폭 w → 해치 / nil
(defun ed:HS:band-fill (e side w cfg / o r1 r2 v va vb h)
  (setq o (ed:HS:obj e))
  (if (eq side 'both)
    (progn
      (setq r1 (vl-catch-all-apply 'vla-Offset (list o w))
            r2 (vl-catch-all-apply 'vla-Offset (list o (- w))))
      (if (and (not (vl-catch-all-error-p r1)) (not (vl-catch-all-error-p r2)))
        (setq r1 (vlax-vla-object->ename (car (vlax-safearray->list (vlax-variant-value r1))))
              r2 (vlax-vla-object->ename (car (vlax-safearray->list (vlax-variant-value r2))))
              va (ed:HS:verts r1) vb (ed:HS:verts r2))
        (setq r1 nil r2 nil)))
    (progn
      (setq r1 (ed:HS:side-offset e w side))
      (if r1 (setq va (ed:HS:verts e) vb (ed:HS:verts r1)))))
  (if (and va vb) (setq h (ed:HS:fill (ed:HS:band va vb) cfg)))
  (ed:HS:kill (list r1 r2))
  h
)

;;; 방향점 쪽으로 w 만큼 띄운 임시 객체 → ename / nil (부호로 방향을 정하지 않음 — 사전 시험 P3)
(defun ed:HS:side-offset (e w side / o r q x d p)
  (setq o (ed:HS:obj e) q (vlax-curve-getClosestPointTo e side))
  (foreach d (list w (- w))
    (if (null x)
      (progn
        (setq r (vl-catch-all-apply 'vla-Offset (list o d)))
        (if (not (vl-catch-all-error-p r))
          (progn
            (setq r (vlax-vla-object->ename (car (vlax-safearray->list (vlax-variant-value r)))))
            (setq p (vlax-curve-getClosestPointTo r q))
            (if (> (+ (* (- (car p) (car q)) (- (car side) (car q))) (* (- (cadr p) (cadr q)) (- (cadr side) (cadr q)))) 0.0)
              (setq x r)
              (ed:HS:kill (list r))))))))
  x
)

;;; ---------- 명령 ----------
(defun c:ED_HS (/ *error* st cfg c2 run worked mode p p1 p2 p3 s ss e new h side w n fail done res)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HS] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_HS" ed:HS:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE" "HPNAME" "HPSCALE" "HPANG" "HPBOUND" "AUNITS" "ANGBASE" "ANGDIR")))
  (setvar "CMDECHO" 0)
  ;; 0.2.2 실행하는 동안 객체 스냅 끔 (16384 = 끔 표시, 스냅 종류는 그대로). 끝·취소 때 ed:c1:end 가 OSMODE 되돌림
  (setvar "OSMODE" (logior (getvar "OSMODE") 16384))
  (foreach p '(("HPBOUND" . 1) ("AUNITS" . 0) ("ANGBASE" . 0.0) ("ANGDIR" . 0))
    (vl-catch-all-apply 'setvar (list (car p) (cdr p))))
  (setq run T worked nil done 0 fail 0)
  (ed:c1:say "[ED_HS] 간편 해치 — 점·객체·선 폭·두 점 사각·세 점 사각 방식")
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (cond ((ed:HS:no-dlg-p))
        ((setq c2 (ed:HS:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (setq mode (ed:c1:cfg-get cfg "mode") new nil h nil res nil)
    (ed:c1:say (strcat "[ED_HS] " (ed:HS:mode-name mode) " · " (ed:HS:props cfg)
                       " (빈 상태 Enter = " (if worked "끝" "대화창 — 방식·설정 바꾸기") ")"))
    (cond
      ((= mode "E")
        (setq ss (ssget ed:HS:*closed-filter*) s ss))
      ((= mode "L")
        (setq ss (ssget "_:S" ed:HS:*line-filter*) s ss))
      ((= mode "R")
        (if (setq p1 (getpoint "\n첫 구석 지정: "))
          (if (setq p2 (getcorner p1 "\n반대 구석 지정: "))
            (setq s (list p1 p2)))
          (setq s nil)))
      ((= mode "T")
        (setq s nil)
        (if (setq p1 (getpoint "\n첫 점 지정: "))
          (if (setq p2 (getpoint p1 "\n한 변의 끝점 지정: "))
            (if (setq p3 (getpoint p2 "\n폭 방향 점 지정: "))
              (setq s (list p1 p2 p3))))))
      (T
        (setq s (getpoint "\n해치할 닫힌 영역 안의 점 지정: "))))
    (cond
      ((null s)
        ;; 해치 전 빈 Enter = 대화창 다시 (취소 = 끝), 해치한 뒤 = 끝
        (cond (worked (setq run nil))
              ((ed:HS:no-dlg-p) (setq run nil))
              ((setq c2 (ed:HS:ask cfg)) (setq cfg c2))
              (T (setq run nil))))
      ((not (ed:HS:lay-ready cfg)) nil)
      ((= mode "E")
        (setq n 0 new nil)
        (repeat (sslength ss) (setq new (cons (ssname ss n) new) n (1+ n)))
        (setq h (ed:HS:hatch new cfg) worked T res (if h 'ok 'fail)))
      ((= mode "L")
        (setq e (ssname ss 0))
        (if (null (ed:HS:verts e))
          (ed:c1:say "  → 선·호·열린 폴리선만 됩니다 (기울어진 좌표계 객체 제외).")
          (progn
            (vl-catch-all-apply 'redraw (list e 3))
            (initget "B")
            (setq side (getpoint "\n해치할 쪽 점 지정 또는 [양쪽(B)]: "))
            (vl-catch-all-apply 'redraw (list e 4))
            (if side
              (progn
                (setq side (if (= side "B") 'both (trans side 1 0)))
                (initget 6)
                (if (setq w (getdist (strcat "\n해치 폭 <" (ed:HS:str (ed:HS:num cfg "wid" 100.0)) ">: ")))
                  (setq cfg (ed:c1:cfg-set cfg "wid" (ed:HS:str w))))
                (ed:c1:cfg-save "ED_HS" cfg)
                (setq h (ed:HS:band-fill e side (ed:HS:num cfg "wid" 100.0) cfg) worked T res (if h 'ok 'fail)))))))
      ((= mode "R")
        (setq p1 (car s) p2 (cadr s))
        (setq h (ed:HS:fill (ed:HS:quad (ed:HS:p2 (trans p1 1 0))
                                        (ed:HS:p2 (trans (list (car p2) (cadr p1) (caddr p1)) 1 0))
                                        (ed:HS:p2 (trans p2 1 0))
                                        (ed:HS:p2 (trans (list (car p1) (cadr p2) (caddr p1)) 1 0)))
                            cfg)
              worked T res (if h 'ok 'fail)))
      ((= mode "T")
        (setq new (ed:HS:rect3 (ed:HS:p2 (trans (car s) 1 0)) (ed:HS:p2 (trans (cadr s) 1 0)) (ed:HS:p2 (trans (caddr s) 1 0))))
        (if new
          (setq h (ed:HS:fill (apply 'ed:HS:quad new) cfg) worked T res (if h 'ok 'fail))
          (ed:c1:say "  → 세 점이 한 줄 위에 있어 사각을 만들 수 없습니다.")))
      (T
        (setq new (ed:HS:boundary (trans s 1 0) nil) worked T)
        (if new
          (progn
            (setq h (ed:HS:hatch new cfg) res (if h 'ok 'fail))
            (if (not (ed:HS:yes-p cfg "keep")) (ed:HS:kill new)))
          (ed:c1:say "  → 닫힌 경계를 찾지 못했습니다 (영역이 닫혀 있고 화면에 보여야 합니다)."))))
    (cond ((eq res 'ok)
            (setq done (1+ done))
            ;; 0.1.1 만든 해치를 바로 맨 뒤로 (설정 back)
            (if (and h (ed:HS:yes-p cfg "back") (not (ed:HS:cmd (list "_.DRAWORDER" (ed:HS:ss (list h)) "" "_B"))))
              (ed:c1:say "  → 해치를 뒤로 보내지 못했습니다 — ED_HB 로 보내세요.")))
          ((eq res 'fail) (setq fail (1+ fail)) (ed:c1:say "  → 해치를 만들지 못했습니다 (패턴 이름·경계를 확인하세요)."))))
  (if worked (ed:c1:say (strcat "[ED_HS] 해치 " (itoa done) (if (> fail 0) (strcat " / 실패 " (itoa fail)) ""))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 간편 해치 로드 완료 — 명령: ED_HS")
(princ)
