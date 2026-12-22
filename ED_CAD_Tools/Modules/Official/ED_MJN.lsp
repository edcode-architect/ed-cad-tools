;;;@ID        ED_MJN
;;;@이름      선 연결
;;;@분류      Modify
;;;@명령      ED_MJN
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-11-18)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G8)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 @이름 '선 연결' (선 결합 JN 과 같은 꼴, 메뉴 이름·명령창 첫 줄·로드 안내. '하나 또는' 은 설명에만, 동작 같음, 관리자 2026-11-26) / 0.1.2 @이름 '여러 선 한꺼번에 연결' → '하나 또는 여러 선 한꺼번에 연결' ·설명 줄 '윈도우로 선택한 하나 또는 여러 선 가운데 …' (명령창 첫 줄·로드 안내·메뉴 도움말, 동작 같음, 관리자 2026-11-26) / 0.1.1 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 화면 확인 '확인했고 올리며') / 0.1.0 최초 작성 — 윈도우로 선택한 여러 선(LINE) 가운데 한 직선 위에 있는 것끼리 선 하나로 이음. 폴리선으로 만들지 않음. 틈 이음 제한 없음(기본)·틈 지정, 같은 레이어·특성끼리만, 겹친 선도 하나로 (관리자 2026-11-18)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 윈도우로 선택한 하나 또는 여러 선 가운데 한 직선 위에 있는 선들을 선 하나로 잇습니다. 폴리선으로 만들지 않습니다.
;;; 사용법 : ED_MJN → 선 선택(윈도우 등) → 바로 이음 → 계속 선택 …  작업 전 빈 Enter = 설정(틈 이음)·종료
;;; 같은 줄: 방향이 같고 끝점이 서로의 연장선 위에 있는 선. 방향이 반대로 그려진 선도 같은 줄
;;; 틈 이음: 제한 없음(기본) = 한 줄 위면 떨어져 있어도 이음 / 틈 지정 = 틈이 그 값 이하일 때만 (0 = 맞닿거나 겹친 것만)
;;; 특성   : 레이어·색상·선종류·선종류 축척·선가중치·두께·투명도가 모두 같은 선끼리만 이음
;;; 결과   : 묶음에서 가장 긴 선을 늘여 남기고(그 선의 특성 그대로) 나머지는 지움. 겹치거나 안에 든 선도 하나로
;;; 대상   : 선(LINE)만. 호·폴리선·잠긴 레이어는 건너뜀, 끝마다 높이(Z)가 다른 선은 잇지 않음
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:MJN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_MJN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 한 직선 위에 있는 선(LINE)들을 선 하나로 잇습니다. 폴리선으로 만들지 않습니다 (선 결합 ED_JN 과 다른 점).
;;; 같은 줄: 기준 선(창 안에서 가장 긴 선)의 연장선에서 두 끝점이 ed:MJN:*tol* 안, 높이(Z)도 같음
;;;  방향 차이로 먼저 추림: 방향(0~180도)으로 정렬한 뒤 ed:MJN:*awin* 안의 선만 따져 봄 (선이 많아도 빠르게)
;;; 특성이 다른 선(레이어·색상·선종류·선종류 축척·선가중치·두께·투명도)은 따로 묶음 → 모양이 바뀌지 않음
;;; 이을 때: 묶음에서 가장 긴 선 하나를 양 끝까지 늘여 남기고(entmod, 그 선의 방향·특성·핸들 그대로) 나머지는 지움(entdel)

;;; 기본 설정 (키 . 문자열 값)
;;;   gap : 이을 수 있는 가장 큰 틈 (도면 단위). -1 = 제한 없음 (기본), 0 = 맞닿거나 겹친 것만
(setq ed:MJN:*defaults* '(("gap" . "-1")))
(setq ed:MJN:*filter* '((0 . "LINE")))
;;; 같은 줄로 보는 거리 (끝점이 기준 선의 연장선에서 이만큼 안이면 같은 줄, 맞닿음 판단에도 씀)
(setq ed:MJN:*tol* 0.001)
;;; 방향 비교 창 (라디안) — 이 차이 안의 선만 같은 줄인지 따져 봄
(setq ed:MJN:*awin* 0.01)
;;; 길이가 이보다 짧은 선은 건드리지 않음
(setq ed:MJN:*minlen* 1e-6)

(defun ed:MJN:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)
;;; 설정의 틈 → 실수 (-1 = 제한 없음)
(defun ed:MJN:gap (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "gap") 2))
  (if (and v (>= v 0.0)) v -1.0)
)
(defun ed:MJN:gap-text (g)
  (cond ((< g 0.0) "제한 없음")
        ((= g 0.0) "맞닿거나 겹친 것만")
        (T (strcat "틈 " (ed:MJN:str g) " 이하")))
)

;;; 특성 묶음 열쇠 (이 값이 같은 선끼리만 이음)
(defun ed:MJN:key (ed / v)
  (vl-prin1-to-string
    (list (strcase (cdr (assoc 8 ed)))
          (if (setq v (cdr (assoc 6 ed))) (strcase v) "BYLAYER")
          (cond ((cdr (assoc 62 ed))) (256))
          (cdr (assoc 420 ed))
          (cdr (assoc 430 ed))
          (cond ((cdr (assoc 48 ed))) (1.0))
          (cond ((cdr (assoc 370 ed))) (-1))
          (cond ((cdr (assoc 39 ed))) (0.0))
          (cdr (assoc 440 ed))))
)

;;; 선 → 기록 (e 열쇠 방향 ux uy 시작점 끝점 길이) / 'short (길이 0) / 'slope (끝마다 높이 다름)
;;;  방향은 0~180도로 맞추고, 180도 가까이(창 안)는 0도 아래로 옮김 → 거꾸로 그린 가로선도 이웃
(defun ed:MJN:rec (e / ed p1 p2 dx dy len ang)
  (setq ed (entget e) p1 (cdr (assoc 10 ed)) p2 (cdr (assoc 11 ed))
        dx (- (car p2) (car p1)) dy (- (cadr p2) (cadr p1))
        len (sqrt (+ (* dx dx) (* dy dy))))
  (cond
    ((< len ed:MJN:*minlen*) 'short)
    ((> (abs (- (caddr p2) (caddr p1))) ed:MJN:*tol*) 'slope)
    (T
     (setq ang (atan dy dx))
     (if (< ang 0.0) (setq ang (+ ang pi)))
     (if (> ang (- pi ed:MJN:*awin*)) (setq ang (- ang pi)))
     (list e (ed:MJN:key ed) ang (cos ang) (sin ang) p1 p2 len)))
)

;;; 점 p 가 기준 선 ref 의 연장선에서 떨어진 거리 / 기준 선 방향 위치
(defun ed:MJN:off (ref p / b)
  (setq b (nth 5 ref))
  (abs (- (* (nth 3 ref) (- (cadr p) (cadr b))) (* (nth 4 ref) (- (car p) (car b)))))
)
(defun ed:MJN:pos (ref p / b)
  (setq b (nth 5 ref))
  (+ (* (nth 3 ref) (- (car p) (car b))) (* (nth 4 ref) (- (cadr p) (cadr b))))
)
(defun ed:MJN:same-p (ref r)
  (and (<= (ed:MJN:off ref (nth 5 r)) ed:MJN:*tol*)
       (<= (ed:MJN:off ref (nth 6 r)) ed:MJN:*tol*)
       (<= (abs (- (caddr (nth 5 r)) (caddr (nth 5 ref)))) ed:MJN:*tol*))
)

;;; 방향순으로 정렬한 기록에서 첫 줄 하나를 떼어 냄 → (기준 같은줄목록 남은기록)
(defun ed:MJN:take (recs / a0 ref p mem keep)
  (setq a0 (nth 2 (car recs)) ref (car recs) p recs)
  (while (and p (<= (nth 2 (car p)) (+ a0 ed:MJN:*awin*)))
    (if (> (nth 7 (car p)) (nth 7 ref)) (setq ref (car p)))
    (setq p (cdr p)))
  (setq p recs)
  (while (and p (<= (nth 2 (car p)) (+ (nth 2 ref) ed:MJN:*awin*)))
    (if (ed:MJN:same-p ref (car p)) (setq mem (cons (car p) mem)) (setq keep (cons (car p) keep)))
    (setq p (cdr p)))
  (list ref (reverse mem) (append (reverse keep) p))
)

;;; 같은 줄 선들 → 이음 묶음 목록, 묶음마다 (낮은위치 낮은점 높은위치 높은점 (기록 …))
;;;  gap < 0 이면 틈 상관없이 모두 한 묶음
(defun ed:MJN:runs (ref mem gap / iv cur out)
  (setq iv (mapcar '(lambda (r / a b)
                      (setq a (ed:MJN:pos ref (nth 5 r)) b (ed:MJN:pos ref (nth 6 r)))
                      (if (<= a b) (list a (nth 5 r) b (nth 6 r) r) (list b (nth 6 r) a (nth 5 r) r)))
                   mem))
  (setq iv (vl-sort iv '(lambda (a b) (< (car a) (car b)))))
  (setq cur (list (nth 0 (car iv)) (nth 1 (car iv)) (nth 2 (car iv)) (nth 3 (car iv)) (list (nth 4 (car iv)))))
  (foreach x (cdr iv)
    (if (or (< gap 0.0) (<= (- (car x) (nth 2 cur)) (+ gap ed:MJN:*tol*)))
      (setq cur (if (> (nth 2 x) (nth 2 cur))
                  (list (nth 0 cur) (nth 1 cur) (nth 2 x) (nth 3 x) (cons (nth 4 x) (nth 4 cur)))
                  (list (nth 0 cur) (nth 1 cur) (nth 2 cur) (nth 3 cur) (cons (nth 4 x) (nth 4 cur)))))
      (setq out (cons cur out)
            cur (list (nth 0 x) (nth 1 x) (nth 2 x) (nth 3 x) (list (nth 4 x))))))
  (reverse (cons cur out))
)

;;; 묶음 하나를 선 하나로: 가장 긴 선을 양 끝까지 늘이고 나머지는 지움 → T / nil
(defun ed:MJN:apply (run / recs keep ed p1 p2 lo hi fwd)
  (setq recs (nth 4 run) keep (car recs) lo (nth 1 run) hi (nth 3 run))
  (foreach r recs (if (> (nth 7 r) (nth 7 keep)) (setq keep r)))
  (setq ed (entget (car keep)) p1 (nth 5 keep) p2 (nth 6 keep))
  ;; 남길 선의 원래 방향 그대로 (시작점 → 끝점이 낮은 쪽 → 높은 쪽이면 그대로)
  (setq fwd (>= (+ (* (- (car p2) (car p1)) (- (car hi) (car lo)))
                   (* (- (cadr p2) (cadr p1)) (- (cadr hi) (cadr lo)))) 0.0))
  (setq ed (subst (cons 10 (if fwd lo hi)) (assoc 10 ed) ed))
  (setq ed (subst (cons 11 (if fwd hi lo)) (assoc 11 ed) ed))
  (if (entmod ed)
    (progn
      (foreach r recs (if (not (eq (car r) (car keep))) (entdel (car r))))
      T))
)

;;; 선 목록 → (이은 선 수  이어서 남은 선 수  그대로 둔 선 수  높이 다른 선 수  길이 0 선 수)
(defun ed:MJN:merge (lst gap / r g groups recs cl in out lone slope short)
  (setq in 0 out 0 lone 0 slope 0 short 0)
  (foreach e lst
    (setq r (ed:MJN:rec e))
    (cond ((eq r 'short) (setq short (1+ short)))
          ((eq r 'slope) (setq slope (1+ slope)))
          ((setq g (assoc (nth 1 r) groups))
           (setq groups (subst (cons (car g) (cons r (cdr g))) g groups)))
          (T (setq groups (cons (list (nth 1 r) r) groups)))))
  (foreach g groups
    (setq recs (vl-sort (cdr g) '(lambda (a b) (< (nth 2 a) (nth 2 b)))))
    (while recs
      (setq cl (ed:MJN:take recs) recs (caddr cl))
      (foreach run (ed:MJN:runs (car cl) (cadr cl) gap)
        (if (and (> (length (nth 4 run)) 1) (ed:MJN:apply run))
          (setq in (+ in (length (nth 4 run))) out (1+ out))
          (setq lone (+ lone (length (nth 4 run))))))))
  (list in out lone slope short)
)

;;; 설정 메뉴
(defun ed:MJN:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_MJN 설정] 틈 이음: " (ed:MJN:gap-text (ed:MJN:gap cfg))
                       " (한 줄 위 선 사이 틈이 이 안이면 이음)"))
    (initget "A G X")
    (setq kw (getkword "\n바꿀 항목 [제한 없음(A)/틈 지정(G)/돌아가기(X)] <돌아가기>: "))
    (cond
      ((= kw "A") (setq cfg (ed:c1:cfg-set cfg "gap" "-1")))
      ((= kw "G")
       (initget 4)
       (if (setq v (getdist (strcat "\n이을 수 있는 가장 큰 틈 (0 = 맞닿거나 겹친 것만) <"
                                    (ed:MJN:str (max 0.0 (ed:MJN:gap cfg))) ">: ")))
         (setq cfg (ed:c1:cfg-set cfg "gap" (ed:MJN:str v)))))
      (T (setq run nil)))
    (if run (ed:c1:cfg-save "ED_MJN" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_MJN (/ *error* st cfg run worked ss i e lst lk lk-all gap r in out kw)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_MJN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_MJN" ed:MJN:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq run T worked nil in 0 out 0 lk-all 0)
  (ed:c1:say "[ED_MJN] 선 연결 — 하나 또는 여러 선 가운데 한 직선 위에 있는 선들을 선 하나로 잇습니다 (폴리선으로 만들지 않음)")
  (while run
    (setq gap (ed:MJN:gap cfg))
    (ed:c1:say (strcat "[ED_MJN] 틈 이음: " (ed:MJN:gap-text gap)
                       " — 이을 선을 윈도우로 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget ed:MJN:*filter*))
    (if ss
      (progn
        (setq lst nil lk 0 i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (if (ed:c1:locked-p e) (setq lk (1+ lk)) (setq lst (cons e lst))))
        (setq lk-all (+ lk-all lk))
        (setq r (ed:MJN:merge (reverse lst) gap))
        (if (> (car r) 0)
          (progn
            (setq worked T in (+ in (car r)) out (+ out (cadr r)))
            (ed:c1:say (strcat "  → 선 " (itoa (car r)) "개 → " (itoa (cadr r)) "개로 이음")))
          (ed:c1:say (strcat "  → 한 줄 위에서 이을 선이 없습니다."
                             (if (>= gap 0.0) " 틈 이음을 '제한 없음'으로 바꿔 보세요 (빈 Enter → S)." ""))))
        (if (> (nth 2 r) 0) (ed:c1:say (strcat "  → 이을 상대가 없어 그대로 둔 선 " (itoa (nth 2 r))
                                               " (한 줄 위 선이 없음·틈이 큼·레이어나 특성이 다름)")))
        (if (> (nth 3 r) 0) (ed:c1:say (strcat "  → 끝마다 높이(Z)가 다른 선 " (itoa (nth 3 r)) "개는 잇지 않음")))
        (if (> (nth 4 r) 0) (ed:c1:say (strcat "  → 길이가 0 인 선 " (itoa (nth 4 r)) "개는 그대로")))
        (if (> lk 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa lk)))))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:MJN:settings cfg)) (setq run nil))))))
  (if worked
    (ed:c1:say (strcat "[ED_MJN] 이은 선 " (itoa in) " → " (itoa out) " / 건너뜀(잠긴 레이어) " (itoa lk-all))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 선 연결 로드 완료 — 명령: ED_MJN")
(princ)
