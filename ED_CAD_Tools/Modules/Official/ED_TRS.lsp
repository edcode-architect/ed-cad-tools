;;;@ID        ED_TRS
;;;@이름      트러스
;;;@분류      Architecture
;;;@명령      ED_TRS
;;;@유형      B
;;;@버전      0.2.10
;;;@기준버전  0.2.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.10 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.2.9 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.8 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.7 선종류 - 숨은선 HID·중심선 CEN 은 사무소 선종류 파일에만 있어 다른 PC 에서는 HIDDEN·CENTER 로 그려져 모양이 달랐음 → 도면·선종류 파일에 없으면 사무소 정의(HID 1.5,-0.8 · CEN 60,-1,0,-1)로 직접 만들고, 도면에 HIDDEN·CENTER 만 있어도 HID·CEN 을 먼저 씀 (관리자 결정 2026-12-10) / 0.2.6 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.5 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.4 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.3 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) · 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 받침점 높이 옵션 — 0 보다 크면 받침점에 받침점 기둥(끝기둥 크기)을 세워 사다리꼴 트러스, 받침점 쪽 첫 칸에도 사재, 상현재·하현재 낮은 끝은 받침점 기둥 바깥면에서 수직으로 자름, 가셋 판은 받침점 기둥 위·아래 (0 이면 0.1.1 과 같음, 관리자 2026-12-04) / 0.1.1 계산 함수의 지역 변수 이름 겹침 정리 - 오류 문구 e → bad (E 가로와 같은 이름이었음, 동작 같음, 검증 1단계 11-13) / 0.1.0 최초 작성 (명령 이름 TRU 가 다른 명령과 겹쳐 TRS 로, 기본값 가로 5000·높이 1500·끝기둥 100) — 견본 TR.dxf 기준: 한쪽 경사(높은 쪽 오른쪽·왼쪽)·박공, 중심선 기준 가로·높이, 부재 크기 넷, 수직재 간격(받침점 쪽 첫 칸 1200 이상), 중심선, 가셋 판(켬/끔), 레이어 선택 (관리자 2026-11-13)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 트러스 입면(상현재·하현재·끝기둥·수직재·사재, 중심선, 가셋 판)을 그립니다.
;;; 사용법 : ED_TRS → 대화창(형태·치수·부재 크기·가셋 판·레이어) [확인] → 받침점 클릭 → 반복 (S = 대화창) → Enter = 끝
;;; 형태   : 한쪽 경사 — 받침점에서 상·하현재가 만나고 반대쪽 끝에 끝기둥. 높은 쪽 오른쪽 / 왼쪽
;;;          박공 — 양쪽 받침점, 가운데 기둥(끝기둥 크기), 좌우 대칭
;;; 치수   : 중심선 기준. 가로 = 받침점 ~ 끝기둥 중심 (박공은 받침점 사이), 높이 = 하현재 중심 ~ 상현재 중심 (끝기둥·가운데 기둥 자리)
;;;          받침점 높이 = 받침점 자리의 하현재 중심 ~ 상현재 중심 (0 = 받침점에서 상·하현재가 만남, 높이보다 작게)
;;;          받침점 높이 > 0 이면 사다리꼴: 받침점에 받침점 기둥(끝기둥 크기), 상·하현재 낮은 끝은 그 바깥면에서 수직으로 자름
;;; 수직재 : 끝기둥(박공은 가운데 기둥)부터 간격대로. 받침점 쪽 첫 칸이 1200 미만이 되면 수직재 하나를 뺌 (첫 칸 1200 이상)
;;; 사재   : 수직재 위 절점 → 끝기둥 쪽 다음 수직재(또는 끝기둥) 아래 절점. 받침점 쪽 첫 칸은 사재 없음 (받침점 높이 > 0 이면 받침점 기둥 위 → 첫 수직재 아래 사재)
;;;          사재 끝은 부재에 직각으로 자르고, 모서리가 현재·수직재 면에 닿는 자리에서 끝남
;;; 끝 처리: 수직재·끝기둥 위 끝은 상현재 기울기대로 비스듬히. 상현재 높은 끝은 끝기둥 바깥면에서 직각으로 자름
;;;          하현재는 받침점 밖으로 끝기둥 크기의 반 (상현재 윗면이 더 나가면 그 자리까지)
;;; 중심선 : 부재 중심선, 바깥 절점에서 300 더. 받침점·수직재·끝기둥은 하현재 −300 ~ 꼭대기 +300
;;; 가셋 판: (켬일 때) 절점마다 하나. 현재를 모두 덮고, 이 절점에 붙는 부재 끝에서 여유(기본 50)만큼 더
;;;          받침점 판은 받침점에서 정한 길이(기본 800)까지, 윗변은 상현재 윗면. 가려진 선은 그리지 않음
;;;          받침점 높이 > 0 이면 받침점 판 대신 받침점 기둥 위·아래 판 (받침점 판 길이는 쓰지 않음)
;;; 레이어 : 부재 WAL · 중심선 CEN · 가셋 판 COL (대화창에서 바꿈). 없으면 사무소 색으로 만듦(WAL 7·CEN 1·COL 2), 객체 ByLayer
;;; 기억   : 대화창 값 모두 (설정 파일 ED_TRS.txt)
;;; 조건   : UCS 가 평면(XY)과 나란할 때. 트러스는 UCS 가로 방향으로 그림
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·ASE·ASP 와 같은 코드입니다(이름 앞머리만 ed:TRS:). 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:TRS: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_TRS — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM·ASE·ASP 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:TRS:*scl-def* '(("scl" . "100")))

(defun ed:TRS:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:TRS:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:TRS:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:TRS:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:TRS:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:TRS:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:TRS:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:TRS:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:TRS:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:TRS:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:TRS:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:TRS:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:TRS:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:TRS:scl () (ed:TRS:num (ed:c1:cfg-load "ED_QE" ed:TRS:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:TRS:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:TRS:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:TRS:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:TRS:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:TRS:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:TRS:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:TRS:3 p)) (cons 11 (ed:TRS:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:TRS:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- 트러스: 기본 설정 ----------
;;; 견본 도면 TR.dxf (11-13) 기준 — 가로 3770·높이 800, 상·하현재 100, 수직재·사재 50, 끝기둥 125, 간격 1200
;;; 기본값은 관리자 11-13 결정: 가로 5000·높이 1500·끝기둥 100 (나머지는 견본대로)
;;;   type R 한쪽 경사(높은 쪽 오른쪽) / L 한쪽 경사(높은 쪽 왼쪽) / G 박공(양쪽 대칭)
;;;   span 가로, h 높이 (중심선 기준), h0 받침점 높이 (0 = 뾰족, 12-04), sp 수직재 간격
;;;   tc 상현재, bc 하현재, wb 수직재·사재, ps 끝기둥(박공은 가운데 기둥, 받침점 높이 > 0 이면 받침점 기둥도) 크기
;;;   gus 가셋 판 그리기, gm 가셋 판 여유, gl 받침점 판 길이 (받침점 높이 0 일 때만)
;;;   ly_* 레이어 (빈 값 = 현재 레이어)
(setq ed:TRS:*def*
  '(("type" . "R") ("span" . "5000") ("h" . "1500") ("h0" . "0") ("sp" . "1200")
    ("tc" . "100") ("bc" . "100") ("wb" . "50") ("ps" . "100")
    ("gus" . "0") ("gm" . "50") ("gl" . "800")
    ("ly_m" . "WAL") ("ly_c" . "CEN") ("ly_g" . "COL")))
(setq ed:TRS:*kinds* '(("type" "R" "L" "G") ("gus" "0" "1")))
(setq ed:TRS:*num* '("span" "h" "h0" "sp" "tc" "bc" "wb" "ps" "gm" "gl"))
;;; 부재 크기 칸 (설정 키 . 대화창 이름), 목록
(setq ed:TRS:*sizes* '(("tc" . "상현재") ("bc" . "하현재") ("wb" . "수직재·사재") ("ps" . "끝기둥·받침점 기둥 (박공은 가운데 기둥)")))
(setq ed:TRS:*size-list* '("50" "75" "100" "125" "150"))
;;; 레이어 칸 (설정 키 . 대화창 이름)
(setq ed:TRS:*lays* '(("ly_m" . "부재 (현재·끝기둥·수직재·사재)") ("ly_c" . "중심선") ("ly_g" . "가셋 판")))
;;; 사무소 레이어 색·선종류 (없을 때 만듦)
(setq ed:TRS:*std* '(("WAL" 7 nil) ("CEN" 1 ("CEN" "CENTER")) ("COL" 2 nil)))
(setq ed:TRS:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)
(setq ed:TRS:*type-name* '(("R" . "한쪽 경사(높은 쪽 오른쪽)") ("L" . "한쪽 경사(높은 쪽 왼쪽)") ("G" . "박공")))
;;; 고정값 (도면 단위 mm)
(setq ed:TRS:*heel-min* 1200.0) ; 받침점 ~ 첫 수직재 중심 최소 길이
(setq ed:TRS:*cl-ext* 300.0)    ; 중심선이 바깥 절점 밖으로 나가는 길이
(setq ed:TRS:*cl-top* 500.0)    ; 꼭대기 높이 표시 중심선: 끝기둥(가운데 기둥) 안쪽으로

;;; ---------- 숫자·설정 ----------
(defun ed:TRS:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:TRS:pos (cfg key / v) (and (setq v (ed:TRS:val cfg key)) (> v 0)))
(defun ed:TRS:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:TRS:f0 (x) (rtos x 2 0))
(defun ed:TRS:f1 (x) (ed:TRS:str (/ (fix (+ (* x 10.0) (if (< x 0) -0.5 0.5))) 10.0)))
(defun ed:TRS:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
(defun ed:TRS:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))

;;; 설정 값 검사 → nil(맞음) / 안내 문자열
(defun ed:TRS:chk (cfg / v)
  (cond
    ((not (ed:TRS:pos cfg "span")) "가로는 0보다 큰 숫자")
    ((not (ed:TRS:pos cfg "h")) "높이는 0보다 큰 숫자")
    ((not (and (setq v (ed:TRS:val cfg "h0")) (>= v 0))) "받침점 높이는 0 이상 (0 = 받침점에서 상·하현재가 만남)")
    ((>= v (ed:TRS:val cfg "h")) "받침점 높이는 높이보다 작아야 합니다")
    ((not (ed:TRS:pos cfg "sp")) "수직재 간격은 0보다 큰 숫자")
    ((not (ed:TRS:pos cfg "tc")) "상현재 크기는 0보다 큰 숫자")
    ((not (ed:TRS:pos cfg "bc")) "하현재 크기는 0보다 큰 숫자")
    ((not (ed:TRS:pos cfg "wb")) "수직재·사재 크기는 0보다 큰 숫자")
    ((not (ed:TRS:pos cfg "ps")) "끝기둥 크기는 0보다 큰 숫자")
    ((and (ed:TRS:yes-p cfg "gus") (not (and (setq v (ed:TRS:val cfg "gm")) (>= v 0)))) "가셋 판 여유는 0 이상")
    ((and (ed:TRS:yes-p cfg "gus") (= (ed:TRS:val cfg "h0") 0) (not (ed:TRS:pos cfg "gl"))) "받침점 판 길이는 0보다 큰 숫자"))
)

;;; ---------- 계산 (지역 좌표: 원점 = 받침점, x = 끝기둥 쪽, y = 위) ----------
;;; 반쪽 트러스: 받침점 0 ~ 끝기둥(박공은 가운데 기둥) 중심 E. 박공의 오른쪽 반은 x → 2E − x 로 뒤집음
;;; g = 연관 목록: E H h0(받침점 높이) hp(받침점 기둥 있음 = h0 > 0) k(기울기) ca sa(상현재 방향 cos sin)
;;;     dt(상현재 두께 반의 세로 길이) yb(하현재 두께 반) tc bc hw(수직재 반) ps gm mono
;;; 상현재 중심선 y = h0 + k·x
(defun ed:TRS:g (g k) (cdr (assoc k g)))
(defun ed:TRS:tf (g x) (+ (* (ed:TRS:g g "k") x) (ed:TRS:g g "h0") (ed:TRS:g g "dt")))   ; 상현재 윗면 y
(defun ed:TRS:bf (g x) (- (+ (* (ed:TRS:g g "k") x) (ed:TRS:g g "h0")) (ed:TRS:g g "dt")))   ; 상현재 아랫면 y
(defun ed:TRS:p+ (p q) (list (+ (car p) (car q)) (+ (cadr p) (cadr q))))
(defun ed:TRS:p* (p s) (list (* (car p) s) (* (cadr p) s)))
;;; 사재 변(p0 + o + s·u)이 높이 y 를 지나는 x
(defun ed:TRS:ex (d o y / p0 u)
  (setq p0 (ed:TRS:g d "p0") u (ed:TRS:g d "u"))
  (+ (car p0) (car o) (* (/ (- y (cadr p0) (cadr o)) (cadr u)) (car u)))
)
;;; 사재: a(수직재, 또는 받침점 기둥 — 반 크기 wa) 위 절점 → b(수직재 또는 끝기둥, 크기 wbb) 아래 절점 → 연관 목록 / nil(들어갈 자리 없음)
;;;   끝은 사재에 직각. 위 끝 = 두 변이 상현재 아랫면·a 면을 모두 벗어나는 자리, 아래 끝 = 하현재 윗면·b 면에 처음 닿는 자리
;;;   op = 위·오른쪽 변(위 끝에서 상현재에 닿는 변), om = 아래·왼쪽 변
;;;   ylo = 위 끝 두 모서리 중 낮은 y, yhi = 아래 끝 두 모서리 중 높은 y (가셋 판 크기에 씀)
(defun ed:TRS:diag (g a wa b wbb / k h0 dt yb hw p0 dd u n op om s1 s2 lst cn)
  (setq k (ed:TRS:g g "k") h0 (ed:TRS:g g "h0") dt (ed:TRS:g g "dt") yb (ed:TRS:g g "yb") hw (ed:TRS:g g "hw")
        p0 (list a (+ h0 (* k a))) dd (distance p0 (list b 0.0))
        u (list (/ (- b a) dd) (/ (- (cadr p0)) dd))
        n (list (- (cadr u)) (car u))
        op (ed:TRS:p* n hw) om (ed:TRS:p* n (- hw)))
  (foreach o (list op om)
    (setq lst (append lst
                      (list (/ (- (+ (* k (+ (car p0) (car o))) h0) dt (cadr p0) (cadr o)) (- (cadr u) (* k (car u))))
                            (/ (- (+ a wa) (car p0) (car o)) (car u))))))
  (setq s1 (apply 'max lst) lst nil)
  (foreach o (list op om)
    (setq lst (append lst
                      (list (/ (- yb (cadr p0) (cadr o)) (cadr u))
                            (/ (- b (* 0.5 wbb) (car p0) (car o)) (car u))))))
  (setq s2 (apply 'min lst))
  (if (> (- s2 s1) (* 2.0 hw))
    (progn
      (setq cn (mapcar '(lambda (o s) (ed:TRS:p+ (ed:TRS:p+ p0 o) (ed:TRS:p* u s))) (list op op om om) (list s1 s2 s2 s1)))
      (list (cons "pl" cn) (cons "p0" p0) (cons "u" u) (cons "op" op) (cons "om" om) (cons "b" (list b 0.0))
            (cons "ylo" (min (cadr (nth 0 cn)) (cadr (nth 3 cn)))) (cons "yhi" (max (cadr (nth 1 cn)) (cadr (nth 2 cn)))))))
)
(defun ed:TRS:rect (x1 y1 x2 y2) (list (list x1 y1) (list x2 y1) (list x2 y2) (list x1 y2)))
;;; 반쪽 → (항목 목록 마지막 사재) / 안내 문자열. 항목 = ("m"|"g"|"c" 점 목록) — 부재·가셋 판(닫힌 폴리선)·중심선(선)
(defun ed:TRS:half (g vs gus gl / E H h0 hp k ca sa yb hw ps hp2 gm mono ex xt xb x0 as ds d a b err items pb xl xr yg cap xg i off)
  (setq E (ed:TRS:g g "E") H (ed:TRS:g g "H") h0 (ed:TRS:g g "h0") hp (ed:TRS:g g "hp")
        k (ed:TRS:g g "k") ca (ed:TRS:g g "ca") sa (ed:TRS:g g "sa")
        yb (ed:TRS:g g "yb") hw (ed:TRS:g g "hw") ps (ed:TRS:g g "ps") hp2 (* 0.5 ps) gm (ed:TRS:g g "gm") mono (ed:TRS:g g "mono")
        ex ed:TRS:*cl-ext* xt (ed:TRS:g g "xt") xb (ed:TRS:g g "xb") x0 (ed:TRS:g g "x0")
        ;; 사재 위 끝 자리: 받침점 기둥(있으면) + 수직재. off = 수직재 i 에서 나가는 사재 번호 − i
        as (if hp (cons 0.0 vs) vs) off (if hp 1 0))
  ;; 사재: as i 위 → 다음 수직재(끝기둥) 아래
  (setq i 0)
  (while (and (null err) (< i (length as)))
    (setq a (nth i as) b (if (< (1+ i) (length as)) (nth (1+ i) as) E)
          d (ed:TRS:diag g a (if (and hp (= i 0)) hp2 hw) b (if (< (1+ i) (length as)) (* 2.0 hw) ps)))
    (if d (setq ds (append ds (list d)))
          (setq err (strcat "사재가 들어갈 자리가 없습니다 (" (if (and hp (= i 0)) "받침점 기둥" (strcat "수직재 " (ed:TRS:f0 a)))
                            " ~ " (ed:TRS:f0 b) ") — 높이·간격·부재 크기를 확인하세요")))
    (setq i (1+ i)))
  (if err
    err
    (progn
      ;; 상현재 (낮은 끝: 받침점 기둥이 있으면 그 바깥면에서 수직으로, 없으면 하현재 윗면에서)
      (setq items (list (list "m" (append (if hp (list (list (- hp2) (ed:TRS:tf g (- hp2)))) (list (list xt yb)))
                                          (if mono
                                            (progn (setq pb (list (+ E hp2) (ed:TRS:bf g (+ E hp2))))
                                                   (list (ed:TRS:p+ pb (ed:TRS:p* (list (- sa) ca) (ed:TRS:g g "tc"))) pb))
                                            (list (list E (ed:TRS:tf g E)) (list E (ed:TRS:bf g E))))
                                          (if hp (list (list (- hp2) (ed:TRS:bf g (- hp2)))) (list (list xb yb)))))))
      ;; 받침점 기둥 (위 끝은 상현재 아랫면 기울기대로)
      (if hp
        (setq items (cons (list "m" (list (list (- hp2) yb) (list hp2 yb) (list hp2 (ed:TRS:bf g hp2)) (list (- hp2) (ed:TRS:bf g (- hp2))))) items)))
      ;; 수직재 (위 끝은 상현재 아랫면 기울기대로)
      (foreach x vs
        (setq items (cons (list "m" (list (list (- x hw) yb) (list (+ x hw) yb) (list (+ x hw) (ed:TRS:bf g (+ x hw))) (list (- x hw) (ed:TRS:bf g (- x hw))))) items)))
      ;; 사재
      (foreach d ds (setq items (cons (list "m" (ed:TRS:g d "pl")) items)))
      ;; 중심선: 받침점, 상현재, 수직재, 사재, (받침점 기둥이 있으면) 받침점 높이
      (setq items (cons (list "c" (list (list 0.0 (- ex)) (list 0.0 (+ H ex)))) items)
            items (cons (list "c" (list (list (- (* ex ca)) (- h0 (* ex sa)))
                                        (if mono (list (+ E (* ex ca)) (+ H (* ex sa))) (list E H))))
                        items))
      (foreach x vs (setq items (cons (list "c" (list (list x (- ex)) (list x (+ H ex)))) items)))
      (foreach d ds
        (setq items (cons (list "c" (list (ed:TRS:p+ (ed:TRS:g d "p0") (ed:TRS:p* (ed:TRS:g d "u") (- ex)))
                                          (ed:TRS:p+ (ed:TRS:g d "b") (ed:TRS:p* (ed:TRS:g d "u") ex))))
                          items)))
      (if hp (setq items (cons (list "c" (list (list (- ex) h0) (list ed:TRS:*cl-top* h0))) items)))
      ;; 가셋 판
      (if gus
        (progn
          (if hp
            (progn
              ;; 받침점 기둥 위 판: 왼쪽 = 받침점 기둥 바깥면, 윗변 = 상현재 윗면,
              ;;   아랫변 = 기둥 위 끝(낮은 모서리)·사재 위 끝 낮은 모서리에서 여유만큼 아래, 오른쪽 = 사재 아래·왼쪽 변이 아랫변과 만나는 점
              (setq d (car ds)
                    yg (min (- (ed:TRS:bf g (- hp2)) gm) (- (ed:TRS:g d "ylo") gm))
                    xl (- hp2)
                    xr (max (ed:TRS:ex d (ed:TRS:g d "om") yg) (+ hp2 gm))
                    items (cons (list "g" (list (list xl (ed:TRS:tf g xl)) (list xr (ed:TRS:tf g xr)) (list xr yg) (list xl yg))) items))
              ;; 받침점 기둥 아래 판: 왼쪽 = 받침점 기둥 바깥면, 오른쪽 = 안쪽 면에서 여유, 윗변 = 하현재 윗면 + 여유
              (setq items (cons (list "g" (ed:TRS:rect (- hp2) (- yb) (+ hp2 gm) (+ yb gm))) items)))
            (progn
              ;; 받침점 판: 하현재 끝 ~ 받침점에서 gl (첫 수직재 판 앞까지), 윗변 = 상현재 윗면
              (setq cap (if vs (- (car vs) hw gm) (- E hp2 gm)) xg (min gl cap))
              (if (> xg xt)
                (setq items (cons (list "g" (list (list xg (ed:TRS:tf g xg)) (list xt yb) (list x0 yb) (list x0 (- yb)) (list xg (- yb)))) items)))))
          (setq i 0)
          (foreach x vs
            (setq d (nth (+ i off) ds))
            ;; 위 판: 윗변 = 상현재 윗면, 아랫변 = 수직재 위 끝(낮은 모서리)·사재 위 끝 낮은 모서리에서 여유만큼 아래
            ;;        왼쪽 = 수직재 바깥면에서 여유, 오른쪽 = 사재 아래·왼쪽 변이 아랫변과 만나는 점
            (setq yg (min (- (ed:TRS:bf g (- x hw)) gm) (- (ed:TRS:g d "ylo") gm))
                  xl (- x hw gm)
                  xr (max (ed:TRS:ex d (ed:TRS:g d "om") yg) (+ x hw gm))
                  items (cons (list "g" (list (list xl (ed:TRS:tf g xl)) (list xr (ed:TRS:tf g xr)) (list xr yg) (list xl yg))) items))
            ;; 아래 판: 아랫변 = 하현재 아랫면, 윗변 = 하현재 윗면·들어오는 사재 아래 끝 높은 모서리에서 여유만큼 위
            ;;          오른쪽 = 수직재 바깥면에서 여유, 왼쪽 = 들어오는 사재 위·오른쪽 변이 윗변과 만나는 점
            (setq yg (+ yb gm) xr (+ x hw gm) xl (- x hw gm))
            (if (> (+ i off) 0)
              (setq d (nth (+ i off -1) ds)
                    yg (max yg (+ (ed:TRS:g d "yhi") gm))
                    xl (min xl (ed:TRS:ex d (ed:TRS:g d "op") yg))))
            (setq items (cons (list "g" (ed:TRS:rect xl (- yb) xr yg)) items)
                  i (1+ i)))))
      (list (reverse items) (last ds))))
)
;;; 점 목록을 x = E2/2 에 대해 뒤집음
(defun ed:TRS:mir (E2 it) (list (car it) (mapcar '(lambda (p) (list (- E2 (car p)) (cadr p))) (cadr it))))

;;; 설정 → 연관 목록(항목·수직재 위치·첫 칸 등) / 안내 문자열
;;;   한쪽 경사 E = 가로, 박공 E = 가로 ÷ 2. 수직재: E − j·간격, 받침점 쪽 첫 칸 ≥ 1200 이 되는 만큼
(defun ed:TRS:calc (cfg / bad ty mono L H h0 hp sp tc bc hw ps gm gl gus E k ca sa dt yb xt xb x0 m vs j g r items dl yg xl xr)
  (if (setq bad (ed:TRS:chk cfg))
    bad
    (progn
      (setq ty (ed:c1:cfg-get cfg "type") mono (/= ty "G")
            L (ed:TRS:val cfg "span") H (ed:TRS:val cfg "h") h0 (float (ed:TRS:val cfg "h0")) hp (> h0 0) sp (ed:TRS:val cfg "sp")
            tc (ed:TRS:val cfg "tc") bc (ed:TRS:val cfg "bc") hw (* 0.5 (ed:TRS:val cfg "wb")) ps (ed:TRS:val cfg "ps")
            gus (ed:TRS:yes-p cfg "gus") gm (if gus (ed:TRS:val cfg "gm") 0.0) gl (if gus (ed:TRS:val cfg "gl") 0.0)
            E (if mono L (* 0.5 L)) k (/ (- H h0) E)
            ca (/ E (sqrt (+ (* E E) (* (- H h0) (- H h0))))) sa (/ (- H h0) (sqrt (+ (* E E) (* (- H h0) (- H h0)))))
            dt (/ (* 0.5 tc) ca) yb (* 0.5 bc)
            ;; xt·xb = 상현재 윗면·아랫면이 하현재 윗면과 만나는 x (받침점 높이 0 일 때 씀)
            xt (/ (- yb dt h0) k) xb (/ (- (+ yb dt) h0) k) x0 (if hp (* -0.5 ps) (min (* -0.5 ps) xt))
            m (fix (+ (/ (- E ed:TRS:*heel-min*) sp) 1e-9)) j m)
      (if (< m 0) (setq m 0 j 0))
      (while (> j 0) (setq vs (cons (- E (* j sp)) vs) j (1- j)))
      (setq vs (reverse vs))
      (setq vs (vl-sort vs '<))
      (setq g (list (cons "E" E) (cons "H" H) (cons "h0" h0) (cons "hp" hp) (cons "k" k) (cons "ca" ca) (cons "sa" sa) (cons "dt" dt) (cons "yb" yb)
                    (cons "tc" tc) (cons "bc" bc) (cons "hw" hw) (cons "ps" ps) (cons "gm" gm) (cons "mono" mono)
                    (cons "xt" xt) (cons "xb" xb) (cons "x0" x0)))
      (cond
        ((<= E (if hp ps (* 0.5 ps))) "가로가 끝기둥 크기에 비해 너무 짧습니다")
        ((and hp (<= (- (ed:TRS:bf g (* -0.5 ps)) yb) 1e-6))
         "받침점 높이가 낮아 받침점 기둥이 들어가지 않습니다 — 받침점 높이를 키우거나 0 으로 하세요")
        ((and vs (<= sp (+ hw (* 0.5 ps)))) "수직재 간격이 수직재·끝기둥 크기에 비해 좁습니다")
        ((and vs (<= sp (* 2.0 hw))) "수직재 간격이 수직재 크기보다 좁습니다")
        ((<= (- (ed:TRS:bf g (- (if vs (car vs) E) (if vs hw (* 0.5 ps)))) yb) 1e-6)
         (strcat "높이가 낮아 " (if vs "첫 수직재" "끝기둥") "가 들어가지 않습니다 — 높이를 키우거나 부재 크기를 줄이세요"))
        ((= (type (setq r (ed:TRS:half g vs gus gl))) 'STR) r)
        (T
         (setq items (car r) dl (cadr r))
         ;; 박공: 오른쪽 반 = 왼쪽 반을 뒤집음
         (if (not mono) (setq items (append items (mapcar '(lambda (it) (ed:TRS:mir (* 2.0 E) it)) items))))
         ;; 하현재, 끝기둥(가운데 기둥)
         (setq items
           (append items
             (list
               (list "m" (if mono (ed:TRS:rect x0 (- yb) (+ E (* 0.5 ps)) yb) (ed:TRS:rect x0 (- yb) (- (* 2.0 E) x0) yb)))
               (list "m" (if mono
                           (list (list (- E (* 0.5 ps)) yb) (list (+ E (* 0.5 ps)) yb)
                                 (list (+ E (* 0.5 ps)) (ed:TRS:bf g (+ E (* 0.5 ps)))) (list (- E (* 0.5 ps)) (ed:TRS:bf g (- E (* 0.5 ps)))))
                           (list (list (- E (* 0.5 ps)) yb) (list (+ E (* 0.5 ps)) yb)
                                 (list (+ E (* 0.5 ps)) (ed:TRS:bf g (- E (* 0.5 ps)))) (list E (ed:TRS:bf g E))
                                 (list (- E (* 0.5 ps)) (ed:TRS:bf g (- E (* 0.5 ps)))))))
               ;; 중심선: 하현재, 끝기둥, 꼭대기 높이
               (list "c" (list (list (- ed:TRS:*cl-ext*) 0.0) (list (+ (if mono E (* 2.0 E)) ed:TRS:*cl-ext*) 0.0)))
               (list "c" (list (list E (- ed:TRS:*cl-ext*)) (list E (+ H ed:TRS:*cl-ext*))))
               (list "c" (list (list (- E ed:TRS:*cl-top*) H) (list (+ E (if mono ed:TRS:*cl-ext* ed:TRS:*cl-top*)) H))))))
         ;; 가셋 판: 끝기둥(가운데 기둥) 위·아래
         (if gus
           (progn
             (setq xl (- E (* 0.5 ps) gm) yg (- (ed:TRS:bf g (- E (* 0.5 ps))) gm))
             (setq items (append items
                           (list (list "g" (if mono
                                             (list (list xl (ed:TRS:tf g xl)) (list (+ E (* 0.5 ps)) (ed:TRS:tf g (+ E (* 0.5 ps))))
                                                   (list (+ E (* 0.5 ps)) yg) (list xl yg))
                                             (list (list xl (ed:TRS:tf g xl)) (list E (ed:TRS:tf g E)) (list (- (* 2.0 E) xl) (ed:TRS:tf g xl))
                                                   (list (- (* 2.0 E) xl) yg) (list xl yg)))))))
             (setq yg (+ yb gm) xl (- E (* 0.5 ps) gm))
             (if dl (setq yg (max yg (+ (ed:TRS:g dl "yhi") gm)) xl (min xl (ed:TRS:ex dl (ed:TRS:g dl "op") yg))))
             (setq xr (if mono (+ E (* 0.5 ps)) (- (* 2.0 E) xl))
                   items (append items (list (list "g" (ed:TRS:rect xl (- yb) xr yg)))))))
         (list (cons "items" items) (cons "vs" vs) (cons "E" E) (cons "first" (if vs (car vs) E))
               (cons "deg" (/ (* 180.0 (atan (- H h0) E)) pi)) (cons "h0" h0) (cons "nv" (* (if mono 1 2) (length vs)))
               (cons "ng" (length (vl-remove-if-not '(lambda (it) (= (car it) "g")) items)))
               (cons "type" ty))))))
)
;;; 그린 결과 한 줄
(defun ed:TRS:info (cfg c)
  (strcat (cdr (assoc (ed:TRS:g c "type") ed:TRS:*type-name*))
          " · 가로 " (ed:TRS:cs cfg "span") " · 높이 " (ed:TRS:cs cfg "h")
          (if (> (ed:TRS:g c "h0") 0) (strcat " · 받침점 높이 " (ed:TRS:cs cfg "h0")) "")
          " · 기울기 " (ed:TRS:f1 (ed:TRS:g c "deg")) "°"
          " · 수직재 " (itoa (ed:TRS:g c "nv")) "개"
          (if (ed:TRS:g c "vs") (strcat " (간격 " (ed:TRS:cs cfg "sp") ", 받침점 쪽 첫 칸 " (ed:TRS:f1 (ed:TRS:g c "first")) ")") "")
          (if (> (ed:TRS:g c "ng") 0) (strcat " · 가셋 판 " (itoa (ed:TRS:g c "ng")) "개") ""))
)
;;; 설정 한 줄 (명령창)
(defun ed:TRS:brief (cfg / c)
  (setq c (ed:TRS:calc cfg))
  (if (= (type c) 'STR)
    (strcat "설정 확인 필요: " c " — S 로 고치세요")
    (strcat (ed:TRS:info cfg c) " · 부재 " (ed:TRS:cs cfg "tc") "/" (ed:TRS:cs cfg "bc") "/" (ed:TRS:cs cfg "wb") "/" (ed:TRS:cs cfg "ps")))
)

;;; ---------- 레이어 ----------
;;; 선종류: names 앞 이름부터 — 도면에 있으면 그대로, 없으면 acadltiso.lin 등에서 불러옴, 그래도 없으면 *ltdefs* 정의(HID·CEN)로 만듦.
;;;  안 되면 다음 이름 (HID → HIDDEN, CEN → CENTER) → 이름 / nil
(defun ed:TRS:ltype (names / r f d)
  (foreach nm names
    (if (and (null r) (tblsearch "LTYPE" nm)) (setq r nm))
    (foreach fl (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin")))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if (and (null r) (setq f (findfile fl)))
        (progn
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:TRS:doc)) nm f))
          (if (tblsearch "LTYPE" nm) (setq r nm)))))
    (if (and (null r) (setq d (assoc nm ed:TRS:*ltdefs*)))
      (progn
        (ed:TRS:ltype-make d)
        (if (tblsearch "LTYPE" nm) (setq r nm)))))
  r
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:TRS:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; 설정 값 이름 (빈 값 = 현재 레이어). 없으면 만듦 — WAL·CEN·COL 은 사무소 색·선종류, 그 밖은 7번색
(defun ed:TRS:lay (nm / d ly lt)
  (if (or (null nm) (= nm ""))
    (getvar "CLAYER")
    (progn
      (setq d (assoc (strcase nm) ed:TRS:*std*))
      (if (not (tblsearch "LAYER" nm))
        (progn
          (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:TRS:doc)) nm)))
          (if (not (vl-catch-all-error-p ly))
            (progn
              (vl-catch-all-apply 'vla-put-Color (list ly (if d (cadr d) 7)))
              (if (and (caddr d) (setq lt (ed:TRS:ltype (caddr d))))
                (vl-catch-all-apply 'vla-put-Linetype (list ly lt)))))))
      (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))))
)
;;; 설정이 쓰는 레이어 이름 (도면에 없어도 이름 그대로, 빈 값 = 현재 레이어)
(defun ed:TRS:lname (cfg key / v) (setq v (ed:c1:cfg-get cfg key)) (if (and v (/= v "")) v (getvar "CLAYER")))
;;; 이번 설정이 쓰는 레이어 중 잠긴 것 (가셋 판을 끄면 가셋 레이어는 보지 않음)
(defun ed:TRS:locked (cfg / out r)
  (foreach k (if (ed:TRS:yes-p cfg "gus") '("ly_m" "ly_c" "ly_g") '("ly_m" "ly_c"))
    (setq r (tblsearch "LAYER" (ed:TRS:lname cfg k)))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r)))) (not (member (cdr (assoc 2 r)) out))) (setq out (cons (cdr (assoc 2 r)) out))))
  (reverse out)
)
;;; 대화창 레이어 목록: 도면 레이어(외부참조 뺌) + 사무소 레이어(WAL·CEN·COL) + 설정 값, 이름 순
(defun ed:TRS:dwg-lays (cfg / d out nm)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (foreach nm (append (mapcar 'car ed:TRS:*std*) (mapcar '(lambda (p) (ed:c1:cfg-get cfg (car p))) ed:TRS:*lays*))
    (if (and nm (/= nm "") (not (member (strcase nm) (mapcar 'strcase out)))) (setq out (cons nm out))))
  (acad_strlsort out)
)

;;; ---------- 대화창 ----------
(defun ed:TRS:eb (key lab w) (strcat "      : edit_box { key = \"" key "\"; label = \"" lab "\"; edit_width = " (itoa w) "; }"))
(defun ed:TRS:rb (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
(defun ed:TRS:dcl ()
  (append
    (list "ed_trs : dialog {"
          "  label = \"트러스 (ED_TRS)\";"
          "  : row {"
          "    : boxed_radio_column {"
          "      label = \"형태\"; key = \"type\";"
          (ed:TRS:rb "R" "한쪽 경사 - 높은 쪽 오른쪽") (ed:TRS:rb "L" "한쪽 경사 - 높은 쪽 왼쪽") (ed:TRS:rb "G" "박공 - 양쪽 대칭")
          "    }"
          "    : boxed_column {"
          "      label = \"치수 (중심선 기준)\";"
          (ed:TRS:eb "span" "가로" 8) (ed:TRS:eb "h" "높이" 8) (ed:TRS:eb "h0" "받침점 높이 (0 = 뾰족)" 8) (ed:TRS:eb "sp" "수직재 간격" 8)
          "    }"
          "  }"
          "  : boxed_column {"
          "    label = \"부재 크기\";")
    (mapcar '(lambda (p)
               (strcat "    : row { : popup_list { key = \"p_" (car p) "\"; label = \"" (cdr p) "\"; width = 44; edit_width = 10; }"
                       " : edit_box { key = \"" (car p) "\"; edit_width = 8; } }"))
            ed:TRS:*sizes*)
    (list "  }"
          "  : boxed_column {"
          "    label = \"가셋 판\";"
          "    : row {"
          "      : toggle { key = \"gus\"; label = \"가셋 판 그리기\"; }"
          (ed:TRS:eb "gm" "여유" 6) (ed:TRS:eb "gl" "받침점 판 길이" 6)
          "    }"
          "  }"
          "  : boxed_column {"
          "    label = \"레이어\";")
    (mapcar '(lambda (p) (strcat "    : popup_list { key = \"" (car p) "\"; label = \"" (cdr p) "\"; edit_width = 28; }")) ed:TRS:*lays*)
    (list "  }"
          "  : text { key = \"msg\"; width = 70; }"
          "  : text { key = \"msg2\"; width = 70; }"
          "  : text { key = \"how\"; width = 70; }"
          "  : text { key = \"how2\"; width = 70; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
;;; 크기 목록에서 고르면 칸에 넣음 (마지막 '직접 입력'은 칸 그대로)
(defun ed:TRS:d-size (key v / i)
  (setq i (atoi v))
  (if (< i (length ed:TRS:*size-list*)) (set_tile key (nth i ed:TRS:*size-list*)))
)
;;; 대화창 칸 → 설정 (버튼 처리 안에서만 부름)
(defun ed:TRS:d-read (cfg / i)
  (foreach k ed:TRS:*num* (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (setq cfg (ed:c1:cfg-set cfg "type" (cond ((= (get_tile "type") "L") "L") ((= (get_tile "type") "G") "G") (T "R")))
        cfg (ed:c1:cfg-set cfg "gus" (if (= (get_tile "gus") "1") "1" "0")))
  (foreach p ed:TRS:*lays*
    (setq i (atoi (get_tile (car p)))
          cfg (ed:c1:cfg-set cfg (car p) (if (> i 0) (nth (1- i) ed:TRS:*dl*) ""))))
  cfg
)
;;; 긴 안내 글 s 를 n 칸(한글 2 · 영문 1)이 넘으면 그 앞의 마지막 " · " 에서 나눔 → (첫 줄 둘째 줄)
(defun ed:TRS:two (s n / i w p)
  (setq i 1 w 0)
  (while (and (<= i (strlen s)) (<= w n))
    (if (= (substr s i 3) " · ") (setq p i))
    (setq w (+ w (if (> (ascii (substr s i 1)) 127) 2 1)) i (1+ i)))
  (if (and p (> w n)) (list (substr s 1 (1- p)) (substr s (+ p 3))) (list s ""))
)
;;; 크기 목록 맞추기, 가셋 칸 흐리게, 계산 결과 안내 → nil(맞음) / 안내 문자열
(defun ed:TRS:d-show (cfg / c i v m)
  (foreach p ed:TRS:*sizes*
    (setq i (vl-position (ed:TRS:cs cfg (car p)) ed:TRS:*size-list*))
    (set_tile (strcat "p_" (car p)) (itoa (if i i (length ed:TRS:*size-list*)))))
  (foreach k '("gm" "ly_g") (mode_tile k (if (ed:TRS:yes-p cfg "gus") 0 1)))
  ;; 받침점 판 길이는 받침점 높이 0 일 때만 씀
  (mode_tile "gl" (if (and (ed:TRS:yes-p cfg "gus") (not (and (setq v (ed:TRS:val cfg "h0")) (> v 0)))) 0 1))
  (setq c (ed:TRS:calc cfg))
  (setq m (ed:TRS:two (if (= (type c) 'STR) (strcat "확인 필요: " c) (ed:TRS:info cfg c)) 78))
  (set_tile "msg" (car m))
  (set_tile "msg2" (cadr m))
  (set_tile "how" (strcat "가로 = 받침점 ~ " (if (= (ed:c1:cfg-get cfg "type") "G") "받침점" "끝기둥 중심")
                          ", 높이 = 하현재 중심 ~ 상현재 중심"))
  (set_tile "how2" (strcat "받침점 높이는 받침점 자리에서 잼. [확인] 뒤 "
                          (cond ((= (ed:c1:cfg-get cfg "type") "L") "오른쪽 받침점") ((= (ed:c1:cfg-get cfg "type") "G") "왼쪽 받침점") (T "왼쪽 받침점"))
                          " 클릭"))
  (if (= (type c) 'STR) c)
)
;;; 대화창 → 새 설정 / nil(취소)
(defun ed:TRS:dialog (cfg / id st i)
  (setq st 0 id -1 ed:TRS:*dl* (ed:TRS:dwg-lays cfg) ed:TRS:*tmp* (ed:c1:dcl-write (ed:TRS:dcl)))
  (cond
    ((null ed:TRS:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:TRS:*tmp*)) 0) (not (new_dialog "ed_trs" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (foreach k ed:TRS:*num* (set_tile k (ed:c1:cfg-get cfg k)))
     (set_tile "type" (ed:c1:cfg-get cfg "type"))
     (set_tile "gus" (ed:c1:cfg-get cfg "gus"))
     (foreach p ed:TRS:*sizes*
       (start_list (strcat "p_" (car p)))
       (mapcar 'add_list ed:TRS:*size-list*)
       (add_list "직접 입력")
       (end_list)
       (action_tile (strcat "p_" (car p))
                    (strcat "(ed:TRS:d-size \"" (car p) "\" $value) (setq cfg (ed:TRS:d-read cfg)) (ed:TRS:d-show cfg)")))
     (foreach p ed:TRS:*lays*
       (start_list (car p))
       (add_list "(현재 레이어)")
       (mapcar 'add_list ed:TRS:*dl*)
       (end_list)
       (setq i (vl-position (ed:c1:cfg-get cfg (car p)) ed:TRS:*dl*))
       (set_tile (car p) (itoa (if i (1+ i) 0))))
     (foreach k (append ed:TRS:*num* '("type" "R" "L" "G" "gus") (mapcar 'car ed:TRS:*lays*))
       (action_tile k "(setq cfg (ed:TRS:d-read cfg)) (ed:TRS:d-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:TRS:d-read cfg)) (if (null (ed:TRS:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:TRS:d-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:TRS:*tmp* (ed:c1:dcl-delete ed:TRS:*tmp*))
  (if (= st 1) cfg)
)
;;; 대화창 → 확인이면 저장하고 새 설정, 취소면 nil
(defun ed:TRS:ask (cfg / r)
  (if (setq r (ed:TRS:dialog cfg)) (progn (ed:c1:cfg-save "ED_TRS" r) r))
)

;;; ---------- 그리기 ----------
;;; 틀 fr = (원점 x방향 y방향) WCS. 지역 (x, y) → 도면 좌표
(defun ed:TRS:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
(defun ed:TRS:pl (fr xys lay)
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                          (cons 90 (length xys)) '(70 . 1) (cons 38 (float (caddr (car fr)))))
                    (mapcar '(lambda (q / p) (setq p (ed:TRS:lp fr (car q) (cadr q))) (list 10 (car p) (cadr p))) xys)))
)
;;; 받침점 p (UCS) → 틀. 높은 쪽 왼쪽이면 x 를 왼쪽으로
(defun ed:TRS:frame (cfg p)
  (list (trans (list (car p) (cadr p) (if (caddr p) (caddr p) 0.0)) 1 0)
        (trans (list (if (= (ed:c1:cfg-get cfg "type") "L") -1.0 1.0) 0.0 0.0) 1 0 T)
        (trans '(0.0 1.0 0.0) 1 0 T))
)
;;; 받침점(UCS)으로 그림 → (계산 객체목록) / 안내 문자열 (대화창·점 묻기 없음)
(defun ed:TRS:make (cfg p / c fr lm lc lg out)
  (setq c (ed:TRS:calc cfg))
  (if (= (type c) 'STR)
    c
    (progn
      (setq fr (ed:TRS:frame cfg p)
            lm (ed:TRS:lay (ed:c1:cfg-get cfg "ly_m")) lc (ed:TRS:lay (ed:c1:cfg-get cfg "ly_c"))
            lg (if (ed:TRS:yes-p cfg "gus") (ed:TRS:lay (ed:c1:cfg-get cfg "ly_g"))))
      (foreach it (ed:TRS:g c "items")
        (setq out (cons (cond ((= (car it) "c") (ed:TRS:line (ed:TRS:lp fr (car (car (cadr it))) (cadr (car (cadr it))))
                                                          (ed:TRS:lp fr (car (cadr (cadr it))) (cadr (cadr (cadr it)))) lc))
                              ((= (car it) "g") (ed:TRS:pl fr (cadr it) lg))
                              (T (ed:TRS:pl fr (cadr it) lm)))
                        out)))
      (list c (reverse (vl-remove nil out)))))
)

;;; ---------- ED_TRS 명령 ----------
;;; 받침점을 받아 트러스 그리기를 반복 (S = 대화창, Enter = 끝) → 그린 트러스 수
(defun ed:TRS:loop (cfg / run p res n lk v)
  (setq run T n 0)
  (while run
    (ed:c1:say (strcat "[ED_TRS] " (ed:TRS:brief cfg)))
    (initget "S")
    (setq p (getpoint (strcat "\n[ED_TRS] "
                              (if (= (ed:c1:cfg-get cfg "type") "L") "받침점 — 오른쪽 끝, " "받침점 — 왼쪽 끝, ")
                              (if (and (setq v (ed:TRS:val cfg "h0")) (> v 0))
                                "받침점 기둥 중심선과 하현재 중심선이 만나는 점"
                                "상·하현재 중심선이 만나는 점")
                              " [설정(S)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (if (setq res (ed:TRS:ask cfg)) (setq cfg res)))
      ((= (type (ed:TRS:calc cfg)) 'STR) nil)
      ((setq lk (ed:TRS:locked cfg))
       (ed:c1:say (strcat "[ED_TRS] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
      (T
       (setq res (ed:TRS:make cfg p))
       (if (= (type res) 'STR)
         (ed:c1:say (strcat "[ED_TRS] 그리지 않았습니다: " res))
         (progn
           (setq n (1+ n))
           (ed:c1:say (strcat "[ED_TRS] " (ed:TRS:info cfg (car res)) " — 객체 " (itoa (length (cadr res))) "개")))))))
  n
)

(defun c:ED_TRS (/ *error* st cfg n)
  (defun *error* (msg)
    (setq ed:TRS:*tmp* (ed:c1:dcl-delete ed:TRS:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_TRS] 오류: " msg)))
    (princ))
  (if (not (ed:TRS:ucs-ok))
    (ed:c1:say "[ED_TRS] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      (setq cfg (ed:TRS:fix (ed:c1:cfg-load "ED_TRS" ed:TRS:*def*) ed:TRS:*kinds*))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:TRS:script-p)) (setq cfg (ed:TRS:ask cfg)))
      (if cfg (setq n (ed:TRS:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_TRS" n 0 0))))
  (princ)
)

(prompt "\n[ED] 트러스 로드 완료 — 명령: ED_TRS")
(princ)
