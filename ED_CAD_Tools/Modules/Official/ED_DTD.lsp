;;;@ID        ED_DTD
;;;@이름      부분상세도
;;;@분류      Architecture
;;;@명령      ED_DTD
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-24)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 선종류 - 원·접선의 HID 가 도면·선종류 파일에 없으면 HIDDEN 을 acadlt.lin(인치)에서 먼저 불러와 무늬가 1/25.4 로 작아져 실선처럼 보였음 → acadltiso.lin 을 먼저 찾음 · HID 는 사무소 선종류 파일에만 있어 다른 PC 에서는 HIDDEN 으로 그려졌음 → 파일에도 없으면 사무소 정의(1.5,-0.8)로 직접 만듦 (관리자 결정 2026-12-10) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 선종류 파일 찾기 목록 끝에 acadiso.lin 을 더함 - ZWCAD 는 acadiso.lin 을 자기 선종류 파일(ZWCADiso.lin)로 찾아 주는데 목록에 없어 HID·HIDDEN·BATTING 을 못 불러오던 문제 (AutoCAD·LT·BricsCAD 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음, 원·접선 선종류 HID 가 없으면 HIDDEN - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.1 원본 원·확대 원·접선은 선종류를 HID 로 (도면에 없으면 acadlt.lin·acadltiso.lin 에서 불러옴), 복사한 배팅선(선종류 BATTING)은 선종류 축척 × 배율 (관리자 2026-11-24) / 0.1.0 최초 — 상세도가 필요한 곳의 중심·반지름으로 원을 그리고, 원 안·걸친 객체를 복사해 선·해치는 원에서 자름 (블록은 통째로, 원본 그대로). 배율만큼 원과 함께 키워 미리보기를 보며 놓을 곳(확대 원 중심)을 찍고, 두 원 사이에 엇갈린 접선 2개 (관리자 2026-11-24, 참고 도면 D:\Temp\det.dxf. Q1 문자·치수·지시선은 복사 안 함 · Q2 외부참조는 빼고 블록은 걸치면 통째로 · Q3 두 원이 겹치면 안내 후 다시 찍기 · Q4 잠긴 레이어 객체도 넣음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 도면의 한 부분을 원으로 둘러 복사하고, 키워서 옆에 부분상세도로 놓습니다. 원본은 그대로입니다.
;;; 사용법 : ED_DTD → 확대할 부분의 중심 → 원 반지름 → 확대 배율 → 놓을 곳(확대 원 중심, 미리보기) → 끝
;;; 복사   : 원 안·원에 걸친 객체. 선·호·원·폴리선·타원과 해치는 원에서 자름.
;;;          블록·스플라인 등 자를 수 없는 객체는 원에 걸쳐도 통째로 복사.
;;;          문자·치수·지시선은 복사하지 않음 (상세도 축척에 맞게 새로 적음).
;;;          외부참조·이미지·PDF 참조, 꺼지거나 동결된 레이어 객체는 복사하지 않음.
;;;          잠긴 레이어 객체도 복사 (작업하는 동안만 잠금을 풀었다가 다시 잠금).
;;; 해치   : 경계가 선·호·폴리선이면 원에서 자름. 경계에 타원·스플라인이 있으면 통째로 복사. 상세도의 해치는 맨 뒤로.
;;; 놓기   : 배율만큼 원과 함께 키운 뒤, 마우스를 따라오는 미리보기를 보며 확대 원의 중심을 찍음.
;;;          두 원이 겹치는 곳이면 엇갈린 접선을 그릴 수 없어 다시 찍음.
;;; 기호   : 원본 원·확대 원·두 원 사이 엇갈린(X) 접선 2개 — 레이어 SYM (없으면 6번색으로 만들고, 있으면 색을 바꾸지 않음),
;;;          선종류는 레이어와 상관없이 HID (도면에 없으면 acadlt.lin·acadltiso.lin 에서 불러옴, 못 찾으면 레이어 선종류)
;;; 배팅선 : 선종류 BATTING 인 선(객체 지정·레이어 지정 모두)은 선종류 축척을 배율만큼 곱함 (단열재 두께에 맞게)
;;; 기억   : 반지름, 배율
;;; 취소   : ESC — 이번 실행에서 만든 것을 모두 지움
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [경계 공통 BD]은 ED_BDE·BDC·DTD가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:DTD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_DTD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 경계 공통 (BD — 그룹 4 묶음 3, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BDE·BDC·DTD)을 함께 고칩니다.
;;; 경계 = 닫힌 폴리선·원·닫힌 타원·닫힌 스플라인 (평면 객체)
;;; 안·밖 판정: 경계를 점 목록(다각형)으로 바꿔 짝홀 규칙 (폴리선의 호 구간·원·타원은 잘게 나눔)
;;; 걸친 곡선: 경계와 만나는 점(IntersectWith, 사전 시험 P8)의 매개변수로 구간을 나누고, 구간 가운데 점으로
;;;           안·밖을 가려 남길 구간만 원래 객체를 본떠 새로 만듦 (0.1.1 — BREAK 쓰지 않음). 경계 위 구간은 남김

;;; 같은 점·경계 위로 보는 거리 (도면 단위)
(setq ed:DTD:*tol* 1e-4)
;;; 폴리선 호 구간을 나누는 수, 원·타원·스플라인 경계를 나누는 수
(setq ed:DTD:*arc-div* 32)
(setq ed:DTD:*curve-div* 360)

(defun ed:DTD:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:DTD:p2 (p) (list (car p) (cadr p)))
(defun ed:DTD:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:DTD:ss (lst / s e)
  (setq s (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e s)))
  s
)

;;; 지금 작업 공간 이름 (배치의 뷰포트 안에서 모형 공간 작업 중이면 Model)
(defun ed:DTD:space ()
  (if (and (= (getvar "TILEMODE") 0) (> (getvar "CVPORT") 1)) "Model" (getvar "CTAB"))
)

;;; 꺼지거나 동결된 레이어의 객체인가 (보이지 않는 객체는 지우지 않음)
(defun ed:DTD:hidden-p (e / tb)
  (setq tb (tblsearch "LAYER" (cdr (assoc 8 (entget e)))))
  (and tb (or (/= 0 (logand 1 (cdr (assoc 70 tb)))) (< (cdr (assoc 62 tb)) 0)))
)

;;; 경계로 쓸 수 있는가: 닫힌 평면 곡선
(defun ed:DTD:bnd-ok (e / ed tp z r)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) z (cdr (assoc 210 ed)))
  (setq r (vl-catch-all-apply 'vlax-curve-isClosed (list e)))
  (and (wcmatch tp "LWPOLYLINE,POLYLINE,CIRCLE,ELLIPSE,SPLINE")
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
       (or (/= tp "POLYLINE") (= 0 (logand 88 (cdr (assoc 70 ed)))))
       (not (vl-catch-all-error-p r)) r)
)

(defun ed:DTD:mid2 (a b) (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0)))

;;; 경계 → 점 목록 (월드 2D). 폴리선은 곧은 구간은 꼭짓점만, 호 구간은 잘게 나눔
(defun ed:DTD:bnd-pts (e / tp en i k out len a b m)
  (setq tp (cdr (assoc 0 (entget e))))
  (if (wcmatch tp "LWPOLYLINE,POLYLINE")
    (progn
      (setq en (fix (+ 0.5 (vlax-curve-getEndParam e))) i 0)
      (while (< i en)
        (setq a (vlax-curve-getPointAtParam e i)
              b (vlax-curve-getPointAtParam e (+ i 1.0))
              m (vlax-curve-getPointAtParam e (+ i 0.5)))
        (if (and a b m (> (distance (ed:DTD:p2 m) (ed:DTD:mid2 a b)) ed:DTD:*tol*))
          (progn
            (setq k 0)
            (repeat ed:DTD:*arc-div*
              (setq out (cons (ed:DTD:p2 (vlax-curve-getPointAtParam e (+ i (/ (float k) ed:DTD:*arc-div*)))) out)
                    k (1+ k))))
          (if a (setq out (cons (ed:DTD:p2 a) out))))
        (setq i (1+ i))))
    (progn
      (setq len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)) k 0)
      (repeat ed:DTD:*curve-div*
        (setq out (cons (ed:DTD:p2 (vlax-curve-getPointAtDist e (* len (/ (float k) ed:DTD:*curve-div*)))) out)
              k (1+ k)))))
  (reverse out)
)

;;; 점 목록의 외곽 사각 (minx miny maxx maxy)
(defun ed:DTD:pbox (pts / p x0 y0 x1 y1)
  (setq x0 (car (car pts)) y0 (cadr (car pts)) x1 x0 y1 y0)
  (foreach p pts
    (setq x0 (min x0 (car p)) y0 (min y0 (cadr p)) x1 (max x1 (car p)) y1 (max y1 (cadr p))))
  (list x0 y0 x1 y1)
)

;;; 경계 정보 B = (경계객체 점목록 외곽사각)
(defun ed:DTD:bnd-info (e / pts)
  (setq pts (ed:DTD:bnd-pts e))
  (if (>= (length pts) 3) (list e pts (ed:DTD:pbox pts)))
)

;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:DTD:in-poly (p pts / x y a b in)
  (setq x (car p) y (cadr p) a (last pts) in nil)
  (foreach b pts
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq a b))
  in
)

;;; 사각 두 개가 겹치는가
(defun ed:DTD:box-over (a b)
  (and (<= (car a) (caddr b)) (<= (car b) (caddr a))
       (<= (cadr a) (cadddr b)) (<= (cadr b) (cadddr a)))
)
(defun ed:DTD:pt-in-box (p bx)
  (and (<= (car bx) (car p) (caddr bx)) (<= (cadr bx) (cadr p) (cadddr bx)))
)

;;; 객체의 외곽 사각 (월드) → (minx miny maxx maxy) / nil (무한선 등)
(defun ed:DTD:bbox (e / o mn mx r)
  (setq o (ed:DTD:obj e))
  (if o (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx))))
  (if (and o mn mx (not (vl-catch-all-error-p r)))
    (progn
      (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
      (list (car mn) (cadr mn) (car mx) (cadr mx))))
)

;;; 외곽 사각 bx 를 경계와 비교 → 'in (모두 안) / 'out (모두 밖) / 'cross (걸침)
;;;  경계 선이 사각의 변과 만나거나 경계 꼭짓점이 사각 안에 있으면 걸침 (오목한 경계도 안전하게)
(defun ed:DTD:box-class (bx bi / poly cs n a b hit c)
  (if (not (ed:DTD:box-over bx (caddr bi)))
    'out
    (progn
      (setq poly (cadr bi)
            cs (list (list (car bx) (cadr bx)) (list (caddr bx) (cadr bx))
                     (list (caddr bx) (cadddr bx)) (list (car bx) (cadddr bx)))
            n 0 a (last poly) hit nil)
      (foreach c cs (if (ed:DTD:in-poly c poly) (setq n (1+ n))))
      (foreach b poly
        (if (and (not hit)
                 (or (ed:DTD:pt-in-box b bx)
                     (inters a b (nth 0 cs) (nth 1 cs) T) (inters a b (nth 1 cs) (nth 2 cs) T)
                     (inters a b (nth 2 cs) (nth 3 cs) T) (inters a b (nth 3 cs) (nth 0 cs) T)))
          (setq hit T))
        (setq a b))
      (cond (hit 'cross) ((= n 4) 'in) ((= n 0) 'out) (T 'cross))))
)

;;; 경계와 비교할 객체들 → ((객체 . 분류) …) 와 다룰 수 없는 객체 수
(defun ed:DTD:classify (lst bi / e bx out bad)
  (setq bad 0)
  (foreach e lst
    (if (setq bx (ed:DTD:bbox e))
      (setq out (cons (cons e (ed:DTD:box-class bx bi)) out))
      (setq bad (1+ bad))))
  (list (reverse out) bad)
)

;;; 지금 공간의 객체 (경계·뷰포트 제외) → (보통목록 잠김목록 숨김목록)
(defun ed:DTD:gather (bnd / ss i e tp lst lk hd)
  (setq ss (ssget "_X" (list (cons 410 (ed:DTD:space)))) i 0)
  (if ss
    (repeat (sslength ss)
      (setq e (ssname ss i) i (1+ i) tp (cdr (assoc 0 (entget e))))
      (cond ((eq e bnd))
            ((= tp "VIEWPORT"))
            ((ed:c1:locked-p e) (setq lk (cons e lk)))
            ((ed:DTD:hidden-p e) (setq hd (cons e hd)))
            (T (setq lst (cons e lst))))))
  (list lst lk hd)
)

;;; 분류 목록 중 이번 작업에 걸리는 것만 (안쪽 지우기 = 안·걸침 / 바깥 지우기 = 밖·걸침)
(defun ed:DTD:relevant (items side)
  (vl-remove-if '(lambda (x) (eq (cdr x) (if (eq side 'in) 'out 'in))) items)
)

;;; 가까운 점들을 하나로
(defun ed:DTD:uniq (pts / p out)
  (foreach p pts
    (if (not (vl-some '(lambda (q) (< (distance p q) ed:DTD:*tol*)) out))
      (setq out (cons p out))))
  (reverse out)
)

;;; 객체 e 와 경계가 만나는 점 (월드) 목록 — 연장 없음
(defun ed:DTD:xpts (e bnd / r out)
  (setq r (vl-catch-all-apply 'vlax-invoke (list (ed:DTD:obj e) 'IntersectWith (ed:DTD:obj bnd) 0)))
  (if (and r (not (vl-catch-all-error-p r)))
    (while r
      (setq out (cons (list (car r) (cadr r) (caddr r)) out) r (cdddr r))))
  (ed:DTD:uniq out)
)

;;; ---- 걸친 곡선 자르기 (0.1.1) ----
;;; 0.1.0 은 BREAK 한 점(@)으로 조각냈으나, BREAK 는 넘긴 점으로 객체를 다시 골라
;;; 같은 자리에 겹친 객체(BDC 의 사본과 원본)에서는 다른 객체를 끊었음 (관리자 CAD 시험 BDC-1, 2026-11-01)
;;; → 0.1.1: 경계와 만나는 점의 매개변수로 구간을 나누고, 남길 구간만 원래 객체를 본떠 새로 만든 뒤 원래 객체를 지움
;;;   대상: 선·호·원·경량 폴리선(열림·닫힘)·타원(호 포함). 스플라인·옛 폴리선은 자르지 않음 (걸친 문자처럼)

;;; 자를 수 있는 곡선인가 (평면 객체만)
(defun ed:DTD:cuttable-p (e / ed z)
  (setq ed (entget e) z (cdr (assoc 210 ed)))
  (and (wcmatch (cdr (assoc 0 ed)) "LINE,ARC,CIRCLE,LWPOLYLINE,ELLIPSE")
       (or (null z) (equal z '(0.0 0.0 1.0) 1e-9)))
)

;;; 매개변수 목록 ps(오름차순, 중복 없음)로 구간 나누기 → ((a b) …) / nil (자를 것 없음)
;;;  s0·s1 = 시작·끝 매개변수, closed = 닫힌 곡선 (마지막 구간은 끝을 넘어 처음으로 이어짐)
(defun ed:DTD:intervals (ps s0 s1 closed / tol in out pr x)
  (setq tol 1e-7)
  (if closed
    (if (>= (length ps) 2)
      (progn
        (setq pr (car ps))
        (foreach x (cdr ps) (setq out (cons (list pr x) out) pr x))
        (reverse (cons (list pr (+ (car ps) (- s1 s0))) out))))
    (progn
      (setq in (vl-remove-if-not '(lambda (x) (and (> x (+ s0 tol)) (< x (- s1 tol)))) ps))
      (if in
        (progn
          (setq pr s0)
          (foreach x (append in (list s1)) (setq out (cons (list pr x) out) pr x))
          (reverse out)))))
)

;;; 구간 목록 + 남김 여부 → 남길 구간 (이어진 것은 하나로). keeps = (T nil …), 닫힌 곡선은 per = 한 바퀴
(defun ed:DTD:keep-runs (ivs keeps closed per / items j i x out cur)
  (setq i 0)
  (foreach x ivs (setq items (cons (list (car x) (cadr x) (nth i keeps)) items) i (1+ i)))
  (setq items (reverse items))
  ;; 닫힌 곡선: 지울 구간 바로 다음부터 시작하도록 돌림 (처음·끝 구간이 이어져 있으므로)
  (if (and closed (setq j (vl-position nil keeps)))
    (setq items (append (ed:DTD:drop items (1+ j))
                        (mapcar '(lambda (x) (list (+ (car x) per) (+ (cadr x) per) (caddr x))) (ed:DTD:take items (1+ j))))))
  (foreach x items
    (cond ((not (caddr x)) (if cur (setq out (cons cur out))) (setq cur nil))
          ((and cur (equal (cadr cur) (car x) 1e-9)) (setq cur (list (car cur) (cadr x))))
          (T (if cur (setq out (cons cur out))) (setq cur (list (car x) (cadr x))))))
  (if cur (setq out (cons cur out)))
  (reverse out)
)
(defun ed:DTD:take (l n / out) (repeat n (setq out (cons (car l) out) l (cdr l))) (reverse out))
(defun ed:DTD:drop (l n) (repeat n (setq l (cdr l))) l)

;;; 각도를 0 ~ 2π 로
(defun ed:DTD:norm (a)
  (while (< a 0.0) (setq a (+ a (* 2.0 pi))))
  (while (>= a (* 2.0 pi)) (setq a (- a (* 2.0 pi))))
  a
)
(defun ed:DTD:tan (x) (/ (sin x) (cos x)))

;;; 볼록 b 인 폴리선 구간 p1→p2 의 호 중심
(defun ed:DTD:arc-center (p1 p2 b / th)
  (setq th (* 4.0 (atan b)))
  (polar p1 (+ (angle p1 p2) (/ pi 2.0) (- (/ th 2.0))) (/ (distance p1 p2) (* 2.0 (sin (/ th 2.0)))))
)

;;; 원래 볼록 b 인 구간의 일부 pu→pv 의 볼록 값 (중심 c 기준, 같은 방향)
(defun ed:DTD:sub-bulge (b c pu pv / d)
  (if (equal b 0.0 1e-12)
    0.0
    (progn
      (setq d (if (> b 0.0) (ed:DTD:norm (- (angle c pv) (angle c pu))) (ed:DTD:norm (- (angle c pu) (angle c pv)))))
      (* (if (> b 0.0) 1.0 -1.0) (ed:DTD:tan (/ d 4.0)))))
)

;;; 원래 객체의 특성 (레이어·선종류·색·선가중치·선종류 축척·트루컬러·투명도·두께·도면 공간)
(defun ed:DTD:props (ed)
  (vl-remove-if-not '(lambda (x) (member (car x) '(8 6 62 370 48 420 440 39 67))) ed)
)

;;; 곡선 위 매개변수 u 의 점 (닫힌 곡선은 한 바퀴를 넘으면 처음으로)
(defun ed:DTD:pt-at (e u per)
  (if (and per (> u (+ (vlax-curve-getEndParam e) 1e-9))) (setq u (- u per)))
  (vlax-curve-getPointAtParam e u)
)

;;; 경량 폴리선의 매개변수 a~b 구간 → 새 폴리선
(defun ed:DTD:lw-piece (e ed a b per / vs bs n x us u v k s p0 p1 c out pts)
  (foreach x ed
    (cond ((= (car x) 10) (setq vs (cons (list (cadr x) (caddr x)) vs) bs (cons 0.0 bs)))
          ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
  (setq vs (reverse vs) bs (reverse bs) n (length vs))
  ;; 나눔 매개변수: a, 사이의 정수(정점), b
  (setq us (list a) k (1+ (fix (+ a 1e-9))))
  (while (< k (- b 1e-9)) (setq us (cons (float k) us) k (1+ k)))
  (setq us (reverse (cons b us)))
  (setq pts (mapcar '(lambda (u) (ed:DTD:p2 (ed:DTD:pt-at e u per))) us))
  (setq u us p0 pts)
  (while (cdr u)
    (setq s (rem (fix (+ (car u) 1e-9)) n)
          p1 (cadr p0))
    (setq c (if (equal (nth s bs) 0.0 1e-12) nil
              (ed:DTD:arc-center (nth s vs) (nth (rem (1+ s) n) vs) (nth s bs))))
    (setq out (cons (cons (car p0) (if c (ed:DTD:sub-bulge (nth s bs) c (car p0) p1) 0.0)) out))
    (setq u (cdr u) p0 (cdr p0)))
  (setq out (reverse (cons (cons (last pts) 0.0) out)))
  (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity")) (ed:DTD:props ed)
                    (list '(100 . "AcDbPolyline") (cons 90 (length out)) (cons 70 (logand 128 (cdr (assoc 70 ed)))))
                    (if (assoc 43 ed) (list (assoc 43 ed)))
                    (if (assoc 38 ed) (list (assoc 38 ed)))
                    (apply 'append (mapcar '(lambda (x) (list (list 10 (car (car x)) (cadr (car x))) (cons 42 (cdr x)))) out))
                    (if (assoc 210 ed) (list (assoc 210 ed)))))
)

;;; 매개변수 a~b 구간 → 원래 객체를 본뜬 새 객체 / nil
(defun ed:DTD:piece (e a b per / ed tp pa pb c)
  (setq ed (entget e) tp (cdr (assoc 0 ed))
        pa (ed:DTD:pt-at e a per) pb (ed:DTD:pt-at e b per))
  (cond
    ((= tp "LINE")
      (entmakex (append (list '(0 . "LINE")) (ed:DTD:props ed) (list (cons 10 pa) (cons 11 pb)))))
    ((wcmatch tp "ARC,CIRCLE")
      (setq c (cdr (assoc 10 ed)))
      (entmakex (append (list '(0 . "ARC")) (ed:DTD:props ed)
                        (list (cons 10 c) (assoc 40 ed) (cons 50 (angle c pa)) (cons 51 (angle c pb))))))
    ((= tp "ELLIPSE")
      (entmakex (append (list '(0 . "ELLIPSE") '(100 . "AcDbEntity")) (ed:DTD:props ed)
                        (list '(100 . "AcDbEllipse") (assoc 10 ed) (assoc 11 ed) (assoc 40 ed)
                              (cons 41 (ed:DTD:norm a)) (cons 42 (ed:DTD:norm b)))
                        (if (assoc 210 ed) (list (assoc 210 ed))))))
    ((= tp "LWPOLYLINE") (ed:DTD:lw-piece e ed a b per)))
)

;;; 구간 가운데 점의 안·밖 → 'in / 'out / 'on
(defun ed:DTD:pt-side (p bi / q)
  (setq q (vlax-curve-getClosestPointTo (car bi) p))
  (cond ((< (distance (ed:DTD:p2 p) (ed:DTD:p2 q)) ed:DTD:*tol*) 'on)
        ((ed:DTD:in-poly (ed:DTD:p2 p) (cadr bi)) 'in)
        (T 'out))
)

;;; 곡선 e 전체의 가운데 점으로 경계 안·밖 → 'in / 'out / 'on (경계 위)
(defun ed:DTD:curve-side (e bi / len m)
  (setq len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e))
        m (if len (vlax-curve-getPointAtDist e (/ len 2.0))))
  (if m (ed:DTD:pt-side m bi) 'on)
)

;;; 걸친 곡선 e 를 경계로 잘라 side 쪽을 없앰
;;;  → ('whole 남음여부) 자를 것 없음 / ('cut 새조각목록) 잘라 새로 만들고 원래 객체 지움 / ('fail) 못 자름
(defun ed:DTD:cut (e bi side / s0 s1 closed per ps ivs keeps runs new ok r x)
  (setq s0 (vlax-curve-getStartParam e) s1 (vlax-curve-getEndParam e)
        closed (vlax-curve-isClosed e) per (if closed (- s1 s0)))
  (setq ps (vl-remove-if 'null (mapcar '(lambda (x) (vlax-curve-getParamAtPoint e (vlax-curve-getClosestPointTo e x)))
                                        (ed:DTD:xpts e (car bi))))
        ps (vl-sort ps '<))
  (setq ivs (ed:DTD:intervals (ed:DTD:uniq-n ps) s0 s1 closed))
  (if (null ivs)
    (list 'whole (not (eq (ed:DTD:curve-side e bi) side)))
    (progn
      (setq keeps (mapcar '(lambda (x) (not (eq (ed:DTD:pt-side (ed:DTD:pt-at e (/ (+ (car x) (cadr x)) 2.0) per) bi) side))) ivs))
      (cond
        ((not (member nil keeps)) (list 'whole T))
        ((not (member T keeps)) (list 'whole nil))
        (T
          (setq runs (ed:DTD:keep-runs ivs keeps closed per) ok T)
          (foreach x runs
            (if ok (if (setq r (ed:DTD:piece e (car x) (cadr x) per)) (setq new (cons r new)) (setq ok nil))))
          (if ok
            (progn (entdel e) (list 'cut (reverse new)))
            (progn (foreach x new (entdel x)) (list 'fail)))))))
)
(defun ed:DTD:uniq-n (ps / out x)
  (foreach x ps (if (not (and out (equal x (car out) 1e-9))) (setq out (cons x out))))
  (reverse out)
)

;;; 분류 목록을 경계 기준으로 정리
;;;  side : 'in = 안쪽을 지움 / 'out = 바깥을 지움
;;;  xdel : T 면 경계에 걸친 문자·블록·해치 등(자를 수 없는 객체)도 지움
;;;  → (지운객체수 자른곡선수 걸쳐남긴수 남은객체목록)
(defun ed:DTD:erase (items bi side xdel / x e cls r dl ct kp left)
  (setq dl 0 ct 0 kp 0)
  (foreach x items
    (setq e (car x) cls (cdr x))
    (cond
      ((eq cls side) (entdel e) (setq dl (1+ dl)))
      ((not (eq cls 'cross)) (setq left (cons e left)))
      ((and (ed:DTD:cuttable-p e) (not (eq (car (setq r (ed:DTD:cut e bi side))) 'fail)))
        (cond ((eq (car r) 'cut) (setq ct (1+ ct) left (append (cadr r) left)))
              ((cadr r) (setq left (cons e left)))
              (T (entdel e) (setq dl (1+ dl)))))
      (xdel (entdel e) (setq dl (1+ dl)))
      (T (setq kp (1+ kp) left (cons e left)))))
  (list dl ct kp (vl-remove-if-not 'entget left))
)
;;; ---------- 경계 공통 끝 ----------

;;; ---------- 기본 설정 ----------
;;; 참고 도면 D:\Temp\det.dxf (관리자 2026-11-24): 원본 원 반지름 500 → 확대 원 1500 (3배), 둘 다 SYM.
;;;  선·중심선·솔리드 해치는 확대 원에서 잘림, 블록은 3배로 통째로, SYM 선 2개 = 두 원 사이 엇갈린 접선
;;; 기억하는 설정: rad 원 반지름 · scl 확대 배율 (1보다 큼)
(setq ed:DTD:*defaults* '(("rad" . "500") ("scl" . "3")))
(setq ed:DTD:*lay* "SYM")      ; 원·접선 레이어
(setq ed:DTD:*lcol* 6)         ; 레이어가 없을 때 만드는 색 (사무소 규칙 SYM 6)
(setq ed:DTD:*ltype* "HID")    ; 원·접선 선종류 (레이어와 상관없이 객체에 지정)
(setq ed:DTD:*ltype-alt* "HIDDEN")    ; HID 를 못 찾을 때 (BricsCAD 선종류 파일에는 HID 가 없음)
(setq ed:DTD:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "iso.lin" "default.lin" "acadiso.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))   ; GstarCAD 는 gcadiso.lin (12-10, GstarCAD 만)
   ; HID 가 도면에 없을 때 불러올 파일 (acadiso.lin = ZWCAD 는 ZWCADiso.lin). 미터 파일(acadltiso.lin)을 인치 파일보다 먼저 (12-10)
(setq ed:DTD:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)
(setq ed:DTD:*batt* "BATTING*") ; 선종류 축척을 배율만큼 곱할 선종류 (배팅 단열재)
;;; 복사하지 않는 종류 — 문자·치수·지시선 (Q1, 상세도 축척에 맞게 새로 적음)
(setq ed:DTD:*txt-types* "TEXT,MTEXT,*DIMENSION,LEADER,MULTILEADER,TOLERANCE,ATTDEF,ACAD_TABLE")
;;; 복사하지 않는 참조 (Q2) — 외부참조 블록과 이 종류들
(setq ed:DTD:*ref-types* "IMAGE,PDFUNDERLAY,DWFUNDERLAY,DGNUNDERLAY,OLE2FRAME")
;;; 해치 경계의 호를 다각형으로 볼 때 나누는 수 (방향·안 판정용)
(setq ed:DTD:*arc-seg* 16)
;;; *error* 가 알아야 하는 것: 잠깐 푼 레이어 이름 · 이번 실행에서 만든 객체 (ESC 면 지움)
(setq ed:DTD:*unlocked* nil)
(setq ed:DTD:*made* nil)

(defun ed:DTD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:DTD:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))

;;; 숫자 → 소수 dec 자리까지, 끝 0 없앰 (DIMZIN 은 명령 동안 0)
(defun ed:DTD:num (v dec / s)
  (setq s (rtos v 2 dec))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (if (= s "-0") "0" s)
)
(defun ed:DTD:pos (s / v)
  (if (and s (setq v (distof (vl-string-trim " " s) 2)) (> v 0.0)) v)
)
(defun ed:DTD:scl-ok (v) (and v (> v (+ 1.0 1e-9))))

;;; ---------- 설정 ----------
(defun ed:DTD:load (/ cfg)
  (setq cfg (ed:c1:cfg-load "ED_DTD" ed:DTD:*defaults*))
  (if (not (ed:DTD:pos (ed:c1:cfg-get cfg "rad"))) (setq cfg (ed:c1:cfg-set cfg "rad" "500")))
  (if (not (ed:DTD:scl-ok (ed:DTD:pos (ed:c1:cfg-get cfg "scl")))) (setq cfg (ed:c1:cfg-set cfg "scl" "3")))
  cfg
)
(defun ed:DTD:rad (cfg) (cond ((ed:DTD:pos (ed:c1:cfg-get cfg "rad"))) (500.0)))
(defun ed:DTD:scl (cfg / v) (if (ed:DTD:scl-ok (setq v (ed:DTD:pos (ed:c1:cfg-get cfg "scl")))) v 3.0))

;;; ---------- 계산 ----------
(defun ed:DTD:pt (c r a) (list (+ (car c) (* r (cos a))) (+ (cadr c) (* r (sin a)))))
(defun ed:DTD:ang (a b) (atan (- (cadr b) (cadr a)) (- (car b) (car a))))
(defun ed:DTD:acos (x) (atan (sqrt (max 0.0 (- 1.0 (* x x)))) x))

;;; 두 원 (c1 r1) (c2 r2) (월드) 사이 엇갈린(X) 접선 2개 → ((원1 위 점 원2 위 점) (…)) / nil (두 원이 겹치거나 닿음)
;;;  두 원 중심을 잇는 방향 th, 접점은 원1 에서 th ± b, 원2 에서 th ± b + π (cos b = (r1 + r2) / 거리)
(defun ed:DTD:x-tangents (c1 r1 c2 r2 / d th b z)
  (setq d (distance (ed:DTD:p2 c1) (ed:DTD:p2 c2)) z (cond ((caddr c1)) (0.0)))
  (if (> d (+ r1 r2 ed:DTD:*tol*))
    (progn
      (setq th (ed:DTD:ang c1 c2) b (ed:DTD:acos (/ (+ r1 r2) d)))
      (mapcar '(lambda (s)
                 (list (append (ed:DTD:pt c1 r1 (+ th (* s b))) (list z))
                       (append (ed:DTD:pt c2 r2 (+ th (* s b) pi)) (list z))))
              '(1.0 -1.0))))
)

;;; ---------- 해치 자르기 ----------
;;; 구간 = (시작점 끝점 볼록값) 월드 2D. 볼록값 0 = 곧은 선, + = 시계 반대 방향 호 (폴리선과 같음)
;;; 고리 = 이어진 구간 목록 (끝점 = 다음 구간 시작점, 마지막 → 처음)
;;; 고리를 원 안쪽으로 자르는 방법: 고리를 시계 반대 방향으로 돌려 놓고 원과 만나는 점에서 나눈 뒤,
;;;  원 안 구간 묶음을 차례로 잇되, 묶음이 원 밖으로 나가는 점에서 원을 따라 시계 반대 방향으로
;;;  가장 가까운 다음 묶음의 들어오는 점까지 원호로 이음 (볼록한 경계로 자르는 일반 방법).
;;;  고리마다 따로 잘라도 해치의 짝홀 채우기(섬)는 그대로 맞음 (원 안 점은 고리 안·밖이 바뀌지 않음)

(defun ed:DTD:arc-p (s) (not (equal (caddr s) 0.0 1e-12)))
;;; 호 구간 → (중심 반지름 시작각 쓸어간각) — 쓸어간각 + = 시계 반대
(defun ed:DTD:arcinfo (s / c)
  (setq c (ed:DTD:arc-center (car s) (cadr s) (caddr s)))
  (list c (distance c (car s)) (ed:DTD:ang c (car s)) (* 4.0 (atan (caddr s))))
)
;;; 구간의 u (0~1) 위치 점
(defun ed:DTD:seg-at (s u / ai)
  (cond
    ((<= u 0.0) (car s))
    ((>= u 1.0) (cadr s))
    ((ed:DTD:arc-p s)
      (setq ai (ed:DTD:arcinfo s))
      (ed:DTD:pt (car ai) (cadr ai) (+ (caddr ai) (* u (cadddr ai)))))
    (T (mapcar '(lambda (a b) (+ a (* u (- b a)))) (car s) (cadr s))))
)
;;; 구간이 원 (C R) 과 만나는 u 값 (0·1 제외, 오름차순)
(defun ed:DTD:seg-cuts (s C R / p q d f a b k disc sq out ai o rho dd aa h m x)
  (if (ed:DTD:arc-p s)
    (progn
      (setq ai (ed:DTD:arcinfo s) o (car ai) rho (cadr ai) dd (distance o C))
      (if (and (> dd 1e-12) (< dd (+ rho R)) (> dd (abs (- rho R))))
        (progn
          (setq aa (/ (+ (- (* rho rho) (* R R)) (* dd dd)) (* 2.0 dd))
                h (sqrt (max 0.0 (- (* rho rho) (* aa aa))))
                f (list (/ (- (car C) (car o)) dd) (/ (- (cadr C) (cadr o)) dd))
                m (list (+ (car o) (* aa (car f))) (+ (cadr o) (* aa (cadr f)))))
          (foreach x (list (list (+ (car m) (* h (cadr f))) (- (cadr m) (* h (car f))))
                           (list (- (car m) (* h (cadr f))) (+ (cadr m) (* h (car f)))))
            (setq out (cons (/ (if (> (cadddr ai) 0.0)
                                 (ed:DTD:norm (- (ed:DTD:ang o x) (caddr ai)))
                                 (ed:DTD:norm (- (caddr ai) (ed:DTD:ang o x))))
                               (abs (cadddr ai)))
                            out))))))
    (progn
      (setq p (car s) q (cadr s)
            d (list (- (car q) (car p)) (- (cadr q) (cadr p)))
            f (list (- (car p) (car C)) (- (cadr p) (cadr C)))
            a (+ (* (car d) (car d)) (* (cadr d) (cadr d)))
            b (* 2.0 (+ (* (car f) (car d)) (* (cadr f) (cadr d))))
            k (- (+ (* (car f) (car f)) (* (cadr f) (cadr f))) (* R R)))
      (if (> a 1e-18)
        (progn
          (setq disc (- (* b b) (* 4.0 a k)))
          (if (> disc 0.0)
            (setq sq (sqrt disc)
                  out (list (/ (- (- b) sq) (* 2.0 a)) (/ (+ (- b) sq) (* 2.0 a)))))))))
  (vl-sort (vl-remove-if-not '(lambda (x) (and (> x 1e-9) (< x (- 1.0 1e-9)))) out) '<)
)
;;; 구간의 u1~u2 부분
(defun ed:DTD:seg-sub (s u1 u2)
  (list (ed:DTD:seg-at s u1) (ed:DTD:seg-at s u2)
        (if (ed:DTD:arc-p s) (ed:DTD:tan (* (- u2 u1) (atan (caddr s)))) 0.0))
)
;;; 구간을 원과 만나는 점에서 나눔 → 구간 목록
(defun ed:DTD:seg-split (s C R / us pr u out)
  (if (setq us (ed:DTD:seg-cuts s C R))
    (progn
      (setq pr 0.0)
      (foreach u (append us '(1.0)) (setq out (cons (ed:DTD:seg-sub s pr u) out) pr u))
      (reverse out))
    (list s))
)
;;; 원 (C R) 의 a0 에서 시계 반대로 sw 만큼 → 구간 목록 (한 구간 90도 이하)
(defun ed:DTD:arc-segs (C R a0 sw / n k out)
  (setq n (max 1 (fix (+ 0.999999 (/ (abs sw) (/ pi 2.0))))) k 0)
  (repeat n
    (setq out (cons (list (ed:DTD:pt C R (+ a0 (* sw (/ (float k) n))))
                          (ed:DTD:pt C R (+ a0 (* sw (/ (float (1+ k)) n))))
                          (ed:DTD:tan (/ sw (* 4.0 n))))
                    out)
          k (1+ k)))
  (reverse out)
)
(defun ed:DTD:circle-loop (C R) (ed:DTD:arc-segs C R 0.0 (* 2.0 pi)))
;;; 고리를 점 목록으로 (호는 잘게) — 방향·안 판정용
(defun ed:DTD:loop-poly (lp / out s k)
  (foreach s lp
    (if (ed:DTD:arc-p s)
      (progn
        (setq k 0)
        (repeat ed:DTD:*arc-seg*
          (setq out (cons (ed:DTD:seg-at s (/ (float k) ed:DTD:*arc-seg*)) out) k (1+ k))))
      (setq out (cons (car s) out))))
  (reverse out)
)
;;; 점 목록의 넓이 × 2 (+ = 시계 반대 방향)
(defun ed:DTD:area2 (pts / a p)
  (setq a 0.0 p (last pts))
  (foreach q pts (setq a (+ a (- (* (car p) (cadr q)) (* (car q) (cadr p)))) p q))
  a
)
(defun ed:DTD:rev (lp) (reverse (mapcar '(lambda (s) (list (cadr s) (car s) (- (caddr s)))) lp)))

;;; 고리 lp 를 원 (C R) 안쪽으로 자름 → 고리 목록 (원 안에 없으면 nil)
(defun ed:DTD:clip-loop (lp C R / subs flags n i st chains cur ent exa used res j lpo stop guard aX ex best bd m d a arc)
  (if (< (ed:DTD:area2 (ed:DTD:loop-poly lp)) 0.0) (setq lp (ed:DTD:rev lp)))
  (foreach s lp (setq subs (append subs (ed:DTD:seg-split s C R))))
  (setq flags (mapcar '(lambda (x) (<= (distance (ed:DTD:seg-at x 0.5) C) (+ R ed:DTD:*tol*))) subs))
  (cond
    ((not (member nil flags)) (list lp))
    ((not (member T flags))
      ;; 고리가 원 밖에만 있음: 원이 고리 안에 들어 있으면 원 전체, 아니면 없음
      (if (ed:DTD:in-poly C (ed:DTD:loop-poly lp)) (list (ed:DTD:circle-loop C R))))
    (T
      ;; 밖 → 안 으로 바뀌는 구간부터 시작하도록 돌림
      (setq n (length subs) i 0)
      (while (and (null st) (< i n))
        (if (and (nth i flags) (not (nth (rem (+ i n -1) n) flags))) (setq st i))
        (setq i (1+ i)))
      (setq subs (append (ed:DTD:drop subs st) (ed:DTD:take subs st))
            flags (append (ed:DTD:drop flags st) (ed:DTD:take flags st)))
      ;; 원 안 구간 묶음
      (mapcar '(lambda (s f)
                 (if f (setq cur (cons s cur))
                   (if cur (setq chains (cons (reverse cur) chains) cur nil))))
              subs flags)
      (if cur (setq chains (cons (reverse cur) chains)))
      (setq chains (reverse chains)
            ent (mapcar '(lambda (ch) (ed:DTD:ang C (car (car ch)))) chains)
            exa (mapcar '(lambda (ch) (ed:DTD:ang C (cadr (last ch)))) chains)
            n (length chains) i 0)
      (while (< i n)
        (if (not (member i used))
          (progn
            (setq j i lpo nil stop nil guard 0)
            (while (not stop)
              (setq used (cons j used)
                    lpo (append lpo (nth j chains))
                    aX (nth j exa) ex (cadr (last (nth j chains))))
              ;; 다음 묶음: 나가는 점에서 원을 따라 시계 반대로 가장 가까운 들어오는 점
              (setq best nil bd nil m 0)
              (foreach a ent
                (setq d (ed:DTD:norm (- a aX)))
                (if (> d (- (* 2.0 pi) 1e-9)) (setq d 0.0))
                (if (or (null bd) (< d bd)) (setq bd d best m))
                (setq m (1+ m)))
              (if (> bd 1e-9)
                (progn
                  (setq arc (ed:DTD:arc-segs C R aX bd))
                  ;; 이음 원호의 처음·끝은 묶음의 점 그대로
                  (setq arc (cons (cons ex (cdr (car arc))) (cdr arc)))
                  (setq arc (append (reverse (cdr (reverse arc)))
                                    (list (list (car (last arc)) (car (car (nth best chains))) (caddr (last arc))))))
                  (setq lpo (append lpo arc))))
              (setq guard (1+ guard))
              (cond ((= best i) (setq stop T))
                    ((or (member best used) (> guard n)) (setq stop T lpo nil))
                    (T (setq j best))))
            (if lpo (setq res (cons lpo res)))))
        (setq i (1+ i)))
      (reverse res)))
)

;;; 해치 호 모서리 (A 중심 반지름 시작각 끝각 반시계) → 읽는 방법 후보 ((중심 반지름 시작각 쓸어간각) …)
;;;  각도는 entget 이 라디안으로 줌 (LT 2027 확인: 270° → 4.71239)
;;;  시계 방향 호(반시계 0)는 각도를 뒤집어(− 각도) 저장함 (LT 2027 -HATCH: 오른쪽 반원이 50=270° 51=450° 73=0)
;;;  — 그대로 읽기·뒤집어 읽기 두 가지를 만들고, 앞뒤 모서리와 이어지는 쪽을 고름
(defun ed:DTD:sweep (a1 a2 / d)
  (setq d (ed:DTD:norm (- a2 a1)))
  (if (< d 1e-9) (* 2.0 pi) d)
)
(defun ed:DTD:arc-cands (x / c r a1 a2)
  (setq c (nth 1 x) r (nth 2 x) a1 (nth 3 x) a2 (nth 4 x))
  (if (/= 0 (nth 5 x))
    (list (list c r a1 (ed:DTD:sweep a1 a2)))
    (list (list c r a1 (- (ed:DTD:sweep a2 a1)))
          (list c r (- a1) (- (ed:DTD:sweep a1 a2)))))
)
;;; 모서리 목록 ((L 점 점) / (A …)) → 구간 목록
(defun ed:DTD:edges->segs (eds / cands n i prev next best bs sc out)
  (setq cands
    (mapcar '(lambda (x)
               (if (eq (car x) 'L)
                 (list (list (nth 1 x) (nth 2 x) (list (list (nth 1 x) (nth 2 x) 0.0))))
                 (mapcar '(lambda (a)
                            (list (ed:DTD:pt (car a) (cadr a) (caddr a))
                                  (ed:DTD:pt (car a) (cadr a) (+ (caddr a) (cadddr a)))
                                  (ed:DTD:arc-segs (car a) (cadr a) (caddr a) (cadddr a))))
                         (ed:DTD:arc-cands x))))
            eds)
    n (length cands) i 0)
  (foreach cs cands
    (setq prev (nth (rem (+ i n -1) n) cands) next (nth (rem (1+ i) n) cands) best nil bs nil)
    (foreach c cs
      (setq sc (+ (apply 'min (mapcar '(lambda (pc) (distance (car c) (cadr pc))) prev))
                  (apply 'min (mapcar '(lambda (nc) (distance (cadr c) (car nc))) next))))
      (if (or (null bs) (< sc bs)) (setq bs sc best c)))
    (setq out (append out (caddr best)) i (1+ i)))
  out
)
;;; 해치 경계 고리들 (entget 목록) → 고리 목록 / nil (타원·스플라인 모서리 등 다룰 수 없음)
(defun ed:DTD:h-loops (ed / l nl ok fl hb n vs bs ne tp lp out)
  (setq l (cdr (member (assoc 91 ed) ed)) nl (cdr (assoc 91 ed)) ok (and nl (> nl 0)))
  (repeat (if nl nl 0)
    (if ok
      (if (/= 92 (car (car l)))
        (setq ok nil)
        (progn
          (setq fl (cdr (car l)) l (cdr l) lp nil)
          (if (= 2 (logand 2 fl))
            ;; 폴리선 고리: 72 볼록 있음 · 73 닫힘 · 93 꼭짓점 수 · 10 (42)
            (if (and (= 72 (car (nth 0 l))) (= 73 (car (nth 1 l))) (= 93 (car (nth 2 l))))
              (progn
                (setq hb (cdr (nth 0 l)) n (cdr (nth 2 l)) l (ed:DTD:drop l 3) vs nil bs nil)
                (repeat n
                  (if (= 10 (car (car l)))
                    (setq vs (cons (ed:DTD:p2 (cdr (car l))) vs) l (cdr l))
                    (setq ok nil))
                  (if (and (/= hb 0) (= 42 (car (car l))))
                    (setq bs (cons (cdr (car l)) bs) l (cdr l))
                    (setq bs (cons 0.0 bs))))
                (setq vs (reverse vs) bs (reverse bs))
                (if (and ok (>= n 2))
                  (setq lp (mapcar '(lambda (p q b) (list p q b)) vs (append (cdr vs) (list (car vs))) bs))
                  (setq ok nil)))
              (setq ok nil))
            ;; 모서리 고리: 93 모서리 수 · 72 종류 (1 선 10·11 / 2 호 10·40·50·51·73 / 3 타원 / 4 스플라인)
            (if (= 93 (car (car l)))
              (progn
                (setq ne (cdr (car l)) l (cdr l))
                (repeat ne
                  (if ok
                    (progn
                      (setq tp (cdr (car l)) l (cdr l))
                      (cond
                        ((and (= tp 1) (= 10 (car (nth 0 l))) (= 11 (car (nth 1 l))))
                          (setq lp (cons (list 'L (ed:DTD:p2 (cdr (nth 0 l))) (ed:DTD:p2 (cdr (nth 1 l)))) lp)
                                l (ed:DTD:drop l 2)))
                        ((and (= tp 2) (equal (mapcar 'car (ed:DTD:take l 5)) '(10 40 50 51 73)))
                          (setq lp (cons (list 'A (ed:DTD:p2 (cdr (nth 0 l))) (cdr (nth 1 l)) (cdr (nth 2 l))
                                               (cdr (nth 3 l)) (cdr (nth 4 l)))
                                         lp)
                                l (ed:DTD:drop l 5)))
                        (T (setq ok nil))))))
                (if ok (setq lp (ed:DTD:edges->segs (reverse lp)))))
              (setq ok nil)))
          ;; 97 원본 경계 수 + 330 들
          (if (and ok (= 97 (car (car l))))
            (setq l (ed:DTD:drop (cdr l) (cdr (car l)))))
          (if (and ok lp) (setq out (cons lp out)) (setq ok nil))))))
  (if ok (reverse out))
)
;;; 고리가 끊김 없이 이어졌는가 (모서리 순서가 뒤섞인 해치는 자르지 않음)
(defun ed:DTD:loops-ok (loops / tol)
  (vl-every
    '(lambda (lp / pts bx)
       (setq pts (mapcar 'car lp) bx (ed:DTD:pbox pts)
             tol (max 1e-6 (* 1e-6 (+ (- (caddr bx) (car bx)) (- (cadddr bx) (cadr bx))))))
       (vl-every '(lambda (s t2) (< (distance (cadr s) (car t2)) tol)) lp (append (cdr lp) (list (car lp)))))
    loops)
)
;;; 고리 → 해치 폴리선 고리 DXF
;;;  92 = 3 (바깥 고리 1 + 폴리선 2). 2 만 주면 CAD 가 넓이를 계산하지 못함 (LT 2027 자동 시험 DTD-1 진단:
;;;  92=2 → '적용할 수 없습니다', 92=3·19 → 넓이 맞음)
(defun ed:DTD:loop-dxf (lp)
  (append (list '(92 . 3) '(72 . 1) '(73 . 1) (cons 93 (length lp)))
          (apply 'append (mapcar '(lambda (s) (list (list 10 (car (car s)) (cadr (car s))) (cons 42 (caddr s)))) lp))
          (list '(97 . 0)))
)
;;; 원래 해치 ed 를 본떠 경계만 loops 로 바꾼 새 해치 → 객체 / nil
;;;  (패턴·축척·각도·원점·색·레이어 그대로, 연관 끔)
(defun ed:DTD:h-build (ed loops / head tail new o)
  (setq head (vl-remove-if '(lambda (x) (member (car x) '(-1 5 102 330 360)))
                           (reverse (cdr (member (assoc 91 ed) (reverse ed)))))
        tail (member (assoc 75 ed) ed))
  (if (assoc 71 head) (setq head (subst '(71 . 0) (assoc 71 head) head)))
  (if (and tail
           (setq new (entmakex (append head (list (cons 91 (length loops))) (apply 'append (mapcar 'ed:DTD:loop-dxf loops)) tail))))
    (progn
      ;; entmake 로 만든 해치는 채우기를 다시 계산해야 넓이·표시가 맞음
      (if (setq o (ed:DTD:obj new)) (vl-catch-all-apply 'vla-Evaluate (list o)))
      new))
)
;;; 원에 걸친 해치 e 를 원 (C R) 안쪽으로 자름
;;;  → ('cut 새해치) / ('gone) 원 안에 채운 곳 없음 (지움) / ('whole) 자를 수 없음 (그대로)
(defun ed:DTD:h-clip (e C R / ed z loops res new)
  (setq ed (entget e) z (cdr (assoc 210 ed)))
  (if (and (or (null z) (equal z '(0.0 0.0 1.0) 1e-9))
           (setq loops (ed:DTD:h-loops ed))
           (ed:DTD:loops-ok loops))
    (progn
      (setq res (apply 'append (mapcar '(lambda (lp) (ed:DTD:clip-loop lp C R)) loops)))
      (cond ((null res) (entdel e) (list 'gone))
            ((setq new (ed:DTD:h-build ed res)) (entdel e) (list 'cut new))
            (T (list 'whole))))
    (list 'whole))
)

;;; ---------- 복사 ----------
(defun ed:DTD:txt-p (e) (wcmatch (cdr (assoc 0 (entget e))) ed:DTD:*txt-types*))
(defun ed:DTD:ref-p (e / ed tp b)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (or (wcmatch tp ed:DTD:*ref-types*)
      (and (= tp "INSERT") (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed))))
           (= 4 (logand 4 (cdr (assoc 70 b))))))
)
;;; 핸들 순서 (만든 순서 — 복사본도 같은 순서로 만듦)
(defun ed:DTD:hless (a b / ha hb)
  (setq ha (cdr (assoc 5 (entget a))) hb (cdr (assoc 5 (entget b))))
  (if (= (strlen ha) (strlen hb)) (< ha hb) (< (strlen ha) (strlen hb)))
)
;;; 객체들의 잠긴 레이어를 잠깐 풂 (이름은 ed:DTD:*unlocked* 에 — 끝·*error* 에서 다시 잠금)
(defun ed:DTD:unlock (lst / nm lays ly)
  (foreach e lst
    (setq nm (cdr (assoc 8 (entget e))))
    (if (and (ed:c1:locked-p e) (not (member (strcase nm) (mapcar 'strcase lays)))) (setq lays (cons nm lays))))
  (foreach nm lays
    (setq ly (vl-catch-all-apply 'vla-Item (list (vla-get-Layers (ed:DTD:doc)) nm)))
    (if (and (not (vl-catch-all-error-p ly))
             (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Lock (list ly :vlax-false)))))
      (setq ed:DTD:*unlocked* (cons nm ed:DTD:*unlocked*))))
  (length lays)
)
(defun ed:DTD:relock (/ ly)
  (foreach nm ed:DTD:*unlocked*
    (setq ly (vl-catch-all-apply 'vla-Item (list (vla-get-Layers (ed:DTD:doc)) nm)))
    (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Lock (list ly :vlax-true))))
  (setq ed:DTD:*unlocked* nil)
)
;;; 원 cir 안·걸친 객체를 복사해 원 밖을 잘라 냄 (원본은 그대로)
;;;  → (복사본목록 자른선 자른해치 통째로 뺀문자 뺀참조 숨김 잠김 해치목록) / nil (원을 읽지 못함)
(defun ed:DTD:cut-copy (cir / bi cen rad g lst cls items keep ntx nrf nlk hd o c copies hs rest r nh kp hr left hl)
  (setq bi (ed:DTD:bnd-info cir)
        cen (ed:DTD:p2 (cdr (assoc 10 (entget cir)))) rad (cdr (assoc 40 (entget cir))))
  (if bi
    (progn
      (setq g (ed:DTD:gather cir) ntx 0 nrf 0 nh 0 kp 0
            ;; 잠긴 레이어 객체도 넣음 (Q4) — 꺼지거나 동결된 것은 빼고
            lst (append (car g) (vl-remove-if 'ed:DTD:hidden-p (cadr g)))
            cls (ed:DTD:classify lst bi)
            items (ed:DTD:relevant (car cls) 'in)
            hd (length (ed:DTD:relevant (car (ed:DTD:classify (caddr g) bi)) 'in)))
      ;; 문자·치수·지시선 (Q1), 외부참조·이미지 (Q2) 는 빼고
      (foreach x items
        (cond ((ed:DTD:txt-p (car x)) (setq ntx (1+ ntx)))
              ((ed:DTD:ref-p (car x)) (setq nrf (1+ nrf)))
              (T (setq keep (cons x keep)))))
      (setq keep (vl-sort keep '(lambda (a b) (ed:DTD:hless (car a) (car b))))
            nlk (length (vl-remove-if-not '(lambda (x) (ed:c1:locked-p (car x))) keep)))
      (ed:DTD:unlock (mapcar 'car keep))
      (foreach x keep
        (setq o (ed:DTD:obj (car x))
              c (if o (vl-catch-all-apply 'vla-Copy (list o))))
        (if (and c (not (vl-catch-all-error-p c)))
          (setq copies (cons (cons (vlax-vla-object->ename c) (cdr x)) copies))))
      (setq copies (reverse copies))
      ;; 걸친 해치는 따로 자름, 나머지는 경계 공통으로 (블록·스플라인 등은 통째로)
      (foreach x copies
        (if (and (eq (cdr x) 'cross) (= "HATCH" (cdr (assoc 0 (entget (car x))))))
          (setq hs (cons (car x) hs))
          (setq rest (cons x rest))))
      (setq r (ed:DTD:erase (reverse rest) bi 'out nil) left (nth 3 r))
      (foreach h (reverse hs)
        (setq hr (ed:DTD:h-clip h cen rad))
        (cond ((eq (car hr) 'cut) (setq nh (1+ nh) left (cons (cadr hr) left)))
              ((eq (car hr) 'whole) (setq kp (1+ kp) left (cons h left)))))
      (setq left (vl-remove-if-not 'entget left)
            hl (vl-remove-if-not '(lambda (e) (= "HATCH" (cdr (assoc 0 (entget e))))) left))
      (list left (cadr r) nh (+ kp (caddr r)) ntx nrf hd nlk hl)))
)

;;; ---------- 그리기·놓기 ----------
;;; 레이어 (없으면 *lcol* 색으로 만듦, 있으면 그대로)
(defun ed:DTD:layer (nm / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:DTD:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly ed:DTD:*lcol*)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
(defun ed:DTD:circle (c r lay lt)
  (entmakex (append (list '(0 . "CIRCLE") (cons 8 lay)) (if lt (list (cons 6 lt))) (list (cons 10 c) (cons 40 r))))
)
(defun ed:DTD:line (p q lay lt)
  (entmakex (append (list '(0 . "LINE") (cons 8 lay)) (if lt (list (cons 6 lt))) (list (cons 10 p) (cons 11 q))))
)
;;; 선종류 nm 이 도면에 있게 함 (없으면 *lin-files* 에서 불러옴, 그래도 없으면 *ltdefs* 정의로 만듦) → nm / nil (못 찾음)
(defun ed:DTD:ltype (nm / lts f d)
  (if (not (tblsearch "LTYPE" nm))
    (progn
      (setq lts (vla-get-Linetypes (ed:DTD:doc)))
      (foreach f ed:DTD:*lin-files*
        (if (and (not (tblsearch "LTYPE" nm)) (findfile f))
          (vl-catch-all-apply 'vla-Load (list lts nm f))))
      (if (and (not (tblsearch "LTYPE" nm)) (setq d (assoc nm ed:DTD:*ltdefs*)))
        (ed:DTD:ltype-make d))))
  (if (tblsearch "LTYPE" nm) nm)
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:DTD:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; 객체가 보이는 선종류 이름 (객체 지정, ByLayer 면 레이어 선종류) — 대문자
(defun ed:DTD:lt-of (e / ed lt tb)
  (setq ed (entget e) lt (cdr (assoc 6 ed)))
  (if (or (null lt) (= (strcase lt) "BYLAYER"))
    (setq lt (if (setq tb (tblsearch "LAYER" (cdr (assoc 8 ed)))) (cdr (assoc 6 tb)))))
  (strcase (cond (lt) ("")))
)
;;; 배팅선(선종류 *batt*)의 선종류 축척 × k → 바꾼 개수. 블록·해치는 그대로
(defun ed:DTD:batt-scale (lst k / n o s)
  (setq n 0)
  (foreach e lst
    (if (and (entget e) (not (wcmatch (cdr (assoc 0 (entget e))) "INSERT,HATCH"))
             (wcmatch (ed:DTD:lt-of e) ed:DTD:*batt*)
             (setq o (ed:DTD:obj e)))
      (progn
        (setq s (vl-catch-all-apply 'vla-get-LinetypeScale (list o)))
        (if (and (not (vl-catch-all-error-p s))
                 (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-LinetypeScale (list o (* s k))))))
          (setq n (1+ n))))))
  n
)
;;; 미리보기를 보며 놓을 곳 찍기 (CAD MOVE, ED_BDC 와 같은 방식). 기준점 = 확대 원의 지금 중심
;;;  놓은 곳은 LASTPOINT 가 아니라 옮긴 뒤 확대 원 big 의 중심에서 읽음
;;;  명령이 끝났는지는 CMDACTIVE 1 번 자리만 봄 (스크립트 실행 중에는 4 가 켜져 있어, > 0 으로 보면
;;;  빈 Enter 가 MOVE 를 되풀이함 — 자동 시험 DTD-1 에서 발견)
;;;  두 원이 겹치면 안내하고 다시 찍음 (Q3) → 놓은 곳 (월드)
(defun ed:DTD:place (lst big cw r r2 / c0 c1 d done)
  (while (not done)
    (setq c0 (cdr (assoc 10 (entget big))))
    (ed:c1:say "  놓을 곳(확대 원의 중심)을 찍으세요 — 상세도가 마우스를 따라 미리 보입니다.")
    (command "_.MOVE" (ed:DTD:ss lst) "" "_non" (trans c0 0 1) pause)
    (while (= 1 (logand 1 (getvar "CMDACTIVE"))) (command ""))
    (setq c1 (cdr (assoc 10 (entget big)))
          d (mapcar '- (trans c1 0 1 T) (trans c0 0 1 T)))
    (cond
      ((or (equal d '(0.0 0.0 0.0) 1e-9) (equal d (trans c0 0 1) 1e-9))
        ;; Enter: 움직이지 않았거나, CAD 가 기준점 좌표를 이동량으로 써서 엉뚱한 곳으로 옮김 → 되돌리고 다시
        (if (not (equal d '(0.0 0.0 0.0) 1e-9))
          (command "_.MOVE" (ed:DTD:ss lst) "" "_non" (trans c1 0 1) "_non" (trans c0 0 1)))
        (ed:c1:say "  → 놓을 곳을 찍지 않았습니다."))
      ((<= (distance (ed:DTD:p2 c1) (ed:DTD:p2 cw)) (+ r r2 ed:DTD:*tol*))
        (ed:c1:say "  → 확대 원이 원본 원과 겹쳐 엇갈린 접선을 그릴 수 없습니다. 원본 원에서 더 떨어진 곳을 다시 찍으세요."))
      (T (setq done T))))
  (cdr (assoc 10 (entget big)))
)

;;; ---------- 입력 ----------
(defun ed:DTD:head (cfg)
  (strcat "[ED_DTD 반지름 " (ed:DTD:num (ed:DTD:rad cfg) 4) " · 배율 " (ed:DTD:num (ed:DTD:scl cfg) 4) "]")
)
(defun ed:DTD:ask-rad (cfg c / v)
  (initget 6)
  (setq v (getdist c (strcat "\n확대할 영역 원의 반지름 <" (ed:DTD:num (ed:DTD:rad cfg) 4) ">: ")))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "rad" (ed:DTD:num v 6))) (ed:c1:cfg-save "ED_DTD" cfg)))
  cfg
)
(defun ed:DTD:ask-scl (cfg / v run)
  (setq run T)
  (while run
    (initget 6)
    (setq v (getreal (strcat "\n확대 배율 (2 = 2배, 3 = 3배) <" (ed:DTD:num (ed:DTD:scl cfg) 4) ">: ")))
    (if (and v (not (ed:DTD:scl-ok v)))
      (ed:c1:say "  → 배율은 1보다 커야 합니다.")
      (setq run nil)))
  (if v (progn (setq cfg (ed:c1:cfg-set cfg "scl" (ed:DTD:num v 6))) (ed:c1:cfg-save "ED_DTD" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_DTD (/ *error* st cfg c cw r k lay lt cir big res lst dw tg os n nb)
  (defun *error* (msg)
    (foreach e ed:DTD:*made* (if (and e (entget e)) (entdel e)))
    (setq ed:DTD:*made* nil)
    (ed:DTD:relock)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_DTD] 오류: " msg)))
    (princ))
  (setq cfg (ed:DTD:load) ed:DTD:*made* nil ed:DTD:*unlocked* nil)
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE" "DIMZIN")))
  (setvar "CMDECHO" 0)
  (setvar "DIMZIN" 0)
  (setq os (getvar "OSMODE"))
  (cond
    ((not (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
      (ed:c1:say "[ED_DTD] 사용자 좌표계(UCS)가 평면과 나란할 때만 됩니다. UCS 를 월드(W)로 바꾼 뒤 다시 실행하세요."))
    ((setq c (getpoint (strcat "\n" (ed:DTD:head cfg) " 상세도로 확대할 부분의 중심 <끝>: ")))
      (setq cfg (ed:DTD:ask-rad cfg c)
            r (ed:DTD:rad cfg) cw (trans c 1 0)
            lay (ed:DTD:layer ed:DTD:*lay*)
            lt (cond ((ed:DTD:ltype ed:DTD:*ltype*)) ((ed:DTD:ltype ed:DTD:*ltype-alt*)))
            cir (ed:DTD:circle cw r lay lt)
            ed:DTD:*made* (list cir))
      (setq res (if cir (ed:DTD:cut-copy cir)))
      (setq ed:DTD:*made* (append ed:DTD:*made* (car res)))
      (cond
        ((null res) (if cir (entdel cir)) (ed:c1:say "  → 원을 그리지 못했습니다."))
        ((null (car res))
          (entdel cir)
          (ed:c1:say "  → 원 안에 복사할 객체가 없습니다."))
        (T
          (ed:c1:say (strcat "  → 복사 " (itoa (length (car res)))
                             " · 원에서 자른 선 " (itoa (nth 1 res)) " · 자른 해치 " (itoa (nth 2 res))
                             (if (> (nth 3 res) 0) (strcat " · 원에 걸쳐 통째로(블록 등) " (itoa (nth 3 res))) "")
                             (if (> (nth 7 res) 0) (strcat " · 잠긴 레이어 " (itoa (nth 7 res))) "")
                             (if (> (nth 4 res) 0) (strcat " · 뺀 문자·치수 " (itoa (nth 4 res))) "")
                             (if (> (nth 5 res) 0) (strcat " · 뺀 외부참조·이미지 " (itoa (nth 5 res))) "")
                             (if (> (nth 6 res) 0) (strcat " · 꺼지거나 동결된 레이어(복사 안 함) " (itoa (nth 6 res))) "")))
          (setq cfg (ed:DTD:ask-scl cfg) k (ed:DTD:scl cfg))
          ;; 확대 원 (지금은 원본 원과 같은 크기 — 객체와 함께 키움)
          (setq big (ed:DTD:circle cw r lay lt)
                lst (cons big (car res))
                ed:DTD:*made* (cons big ed:DTD:*made*))
          (setvar "OSMODE" 0)
          (ed:DTD:cmd (list "_.SCALE" (ed:DTD:ss lst) "" "_non" c k))
          ;; 배팅선은 선종류 축척도 배율만큼 (단열재 두께에 맞게)
          (setq nb (ed:DTD:batt-scale (car res) k))
          ;; 상세도의 해치는 맨 뒤로 (다시 만든 해치가 선을 덮지 않게)
          (if (nth 8 res) (ed:DTD:cmd (list "_.DRAWORDER" (ed:DTD:ss (nth 8 res)) "" "_B")))
          (setvar "OSMODE" os)
          (setq dw (ed:DTD:place lst big cw r (* r k)))
          (setvar "OSMODE" 0)
          (setq n 0)
          (foreach tg (ed:DTD:x-tangents cw r dw (* r k))
            (if (setq tg (ed:DTD:line (car tg) (cadr tg) lay lt)) (setq n (1+ n) ed:DTD:*made* (cons tg ed:DTD:*made*))))
          (setvar "OSMODE" os)
          (setq ed:DTD:*made* nil)
          (ed:DTD:relock)
          (ed:c1:say (strcat "[ED_DTD] 부분상세도 배율 " (ed:DTD:num k 4) " — 확대 원 반지름 " (ed:DTD:num (* r k) 4)
                             " · 엇갈린 접선 " (itoa n) " (레이어 " lay " · 선종류 " (cond (lt) ("레이어 따름")) ")"
                             (if (> nb 0) (strcat " · 배팅선 선종류 축척 ×" (ed:DTD:num k 4) " " (itoa nb)) "")))
          (if (not lt) (ed:c1:say (strcat "  → 선종류 " ed:DTD:*ltype* " 를 도면과 선종류 파일에서 찾지 못해 원·접선은 레이어 선종류로 그렸습니다.")))
          (ed:c1:report "ED_DTD" (length (car res)) 0 0)))))
  (setq ed:DTD:*made* nil)
  (ed:DTD:relock)
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 부분상세도 로드 완료 — 명령: ED_DTD")
(princ)
