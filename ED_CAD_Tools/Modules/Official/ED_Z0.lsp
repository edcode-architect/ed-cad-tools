;;;@ID        ED_Z0
;;;@이름      선택 객체 Z값 0
;;;@분류      Utility
;;;@명령      ED_Z0
;;;@유형      A
;;;@버전      0.1.10
;;;@기준버전  0.1.9
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-11-06)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 경계 상자가 비정상(±1e80)이면 점 좌표로 Z 를 봄 - BricsCAD 에서 블록 정의 안 속성 정의의 Z 를 0 으로 바꾸고도 'Z 가 남은 블록' 으로 잘못 알리던 문제 (AutoCAD·LT 는 그대로, 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 UNDO 묶음을 명령 전체에 하나로 (선택을 여러 번 하거나 ELEVATION 을 바꿔도 U 한 번 = 이번 실행 전체)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 객체의 Z값(높이)을 WCS 0 으로 맞춥니다.
;;; 사용법 : ED_Z0 → 객체 선택 → 처리 → 다시 선택 … → Enter = 끝
;;;          처음 선택에서 Enter = [설정 변경(S)/종료(X)]
;;; 처리   : 모든 점의 Z 가 같으면 그대로 내림(속성·연관 해치 따라옴), 다르면 점마다 0. 치수는 정의점마다 0
;;; 건너뜀 : 기울어진 객체, 잠긴 레이어, 외부참조 (개수 안내). 두께는 그대로
;;; 블록   : 기본은 삽입점만. 설정 '블록 정의 안까지'(이번 실행만)를 켜면 정의 안도 0 - 같은 블록의 모든 삽입이 바뀜
;;; 끝     : 새로 그리는 고도 ELEVATION 이 0 이 아니면 한 번 물어보고 0 으로. U 한 번 = 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:Z0: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_Z0 — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- ED_Z0 선택한 객체 Z값 0 ----------
;;; 근거: 관리자 기록 ED_인수인계_그룹8_8A_2026-11-06.md 3장, ED_8A_사전시험결과_2026-11-06.md 1·3장 (엔진 시제품 21/23)
;;;  · 기준 = WCS Z 0 (현재 UCS 가 아님)
;;;  · 객체를 놓는 점들의 Z 가 모두 같으면 (0,0,-z) 평행 이동 → 속성·연관 해치 등이 함께 따라옴
;;;      놓는 점: 블록 = 삽입점, 그 밖 = 경계 상자 Z
;;;  · 점마다 Z 가 다르면 점마다 Z 0: 양 끝 Z 다른 선, 3D 폴리선 정점, 스플라인 맞춤점(없으면 조정점)
;;;  · 치수는 늘 점마다 0 (정의점 10·11·13·14·15·16) - 회전 치수의 정의점 하나가 다른 Z 로 읽히는 일이 있음
;;;  · 경계 상자를 얻지 못하는 객체(블록 정의 안 속성 정의 등)는 10·11 점을 0 으로
;;;  · 건너뛰고 개수 안내: 기울어진 객체(돌출 방향이 (0,0,±1) 아님) · 잠긴 레이어 · 외부참조
;;;  · 두께(39)는 건드리지 않음
;;;  · 블록: 기본은 삽입점만. 설정 '블록 정의 안까지'(이번 실행만)를 켜면 정의 안 객체와 선택한 삽입의 속성도 0
;;;      (같은 블록의 모든 삽입이 함께 바뀜 - 켤 때 경고. 선택하지 않은 삽입의 속성 Z 는 그대로). 끄고 실행하면 정의 안에 Z 가 남은 블록 수를 알림
;;;  · 끝에 시스템 변수 ELEVATION(새로 그리는 객체의 Z)이 0 이 아니면 한 번 물어보고 0 으로
(setq ed:Z0:*tol* 1e-8)

(defun ed:Z0:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:Z0:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:Z0:v2l (v)
  (cond ((= (type v) 'VARIANT) (ed:Z0:v2l (vlax-variant-value v)))
        ((= (type v) 'SAFEARRAY) (vlax-safearray->list v))
        (T v))
)
(defun ed:Z0:zero-p (z) (equal z 0.0 ed:Z0:*tol*))

;;; ---------- 판정 ----------
;;; 돌출 방향 (없으면 (0 0 1))
(defun ed:Z0:normal (e / n) (setq n (cdr (assoc 210 (entget e)))) (if n n '(0.0 0.0 1.0)))
;;; 기울어진 객체인가 (돌출 방향이 (0,0,±1) 이 아님)
(defun ed:Z0:tilt-p (e / n)
  (setq n (ed:Z0:normal e))
  (not (and (equal (car n) 0.0 1e-9) (equal (cadr n) 0.0 1e-9)))
)
;;; 경계 상자 Z (최소 최대) / 못 얻으면 nil
(defun ed:Z0:bbz (e / o r)
  (setq o (ed:Z0:obj e))
  (if o
    (progn
      (setq r (vl-catch-all-apply
                '(lambda (/ a b) (vla-GetBoundingBox o 'a 'b)
                   (list (caddr (vlax-safearray->list a)) (caddr (vlax-safearray->list b))))))
      ;; BricsCAD 는 블록 정의 안 속성 정의 등에 빈 경계 상자(±1e80)를 줌 → 못 얻은 것으로 (0.1.6)
      (if (and (not (vl-catch-all-error-p r)) (<= (car r) (cadr r)) (< (abs (car r)) 1e20) (< (abs (cadr r)) 1e20)) r)))
)
;;; 객체를 놓는 점들의 Z (최소 최대) / 못 얻으면 nil
(defun ed:Z0:base (e / d typ zs)
  (setq d (entget e) typ (cdr (assoc 0 d)))
  (cond
    ((= typ "INSERT") (setq zs (caddr (trans (cdr (assoc 10 d)) e 0))) (list zs zs))
    ((= typ "DIMENSION")
      (setq zs (mapcar '(lambda (c) (cadddr (assoc c d)))
                       (vl-remove-if-not '(lambda (c) (assoc c d)) '(10 13 14 15))))
      (if zs (list (apply 'min zs) (apply 'max zs))))
    (T (ed:Z0:bbz e)))
)
;;; 외부참조 블록 삽입인가
(defun ed:Z0:xref-p (e / d b)
  (setq d (entget e))
  (and (= (cdr (assoc 0 d)) "INSERT")
       (setq b (tblsearch "BLOCK" (cdr (assoc 2 d))))
       (= 4 (logand 4 (cdr (assoc 70 b)))))
)

;;; ---------- 바꾸기 ----------
(defun ed:Z0:setz (p) (list (car p) (cadr p) 0.0))
;;; 엔티티 데이터의 점 그룹 codes 의 Z 를 0 으로 → entmod 결과
(defun ed:Z0:modpts (e codes / d)
  (setq d (entget e))
  (foreach c codes
    (if (and (assoc c d) (= (length (cdr (assoc c d))) 3))
      (setq d (subst (cons c (ed:Z0:setz (cdr (assoc c d)))) (assoc c d) d))))
  (entmod d)
)
;;; 점마다 Z 0 → "point" / "skip" / "fail"
(defun ed:Z0:point (e / typ o v d i n p)
  (setq typ (cdr (assoc 0 (entget e))))
  (cond
    ((= typ "LINE") (if (ed:Z0:modpts e '(10 11)) "point" "fail"))
    ((= typ "POLYLINE")
      (setq v (entnext e))
      (while (and v (= (cdr (assoc 0 (setq d (entget v)))) "VERTEX"))
        (entmod (subst (cons 10 (ed:Z0:setz (cdr (assoc 10 d)))) (assoc 10 d) d))
        (setq v (entnext v)))
      (entupd e)
      "point")
    ((= typ "SPLINE")
      (setq o (ed:Z0:obj e) n (vla-get-NumberOfFitPoints o) i 0)
      (if (> n 0)
        (while (< i n)
          (setq p (ed:Z0:v2l (vla-GetFitPoint o i)))
          (vla-SetFitPoint o i (vlax-3d-point (ed:Z0:setz p)))
          (setq i (1+ i)))
        (progn
          (setq n (vla-get-NumberOfControlPoints o))
          (while (< i n)
            (setq p (ed:Z0:v2l (vla-GetControlPoint o i)))
            (vla-SetControlPoint o i (vlax-3d-point (ed:Z0:setz p)))
            (setq i (1+ i)))))
      "point")
    ((= typ "DIMENSION") (if (ed:Z0:modpts e '(10 11 13 14 15 16)) "point" "fail"))
    ((member typ '("TEXT" "ATTDEF" "ATTRIB" "MTEXT" "POINT" "CIRCLE" "ARC" "ELLIPSE"))
      (if (ed:Z0:modpts e '(10 11)) "point" "fail"))
    (T "skip"))
)
;;; 객체 하나 → "tilt" / "zero" / "move" / "point" / "skip" / "fail"
(defun ed:Z0:fix (e / typ bz zl zh r)
  (setq typ (cdr (assoc 0 (entget e))))
  (cond
    ((ed:Z0:tilt-p e) "tilt")
    ((= typ "DIMENSION")
      (setq bz (ed:Z0:base e))
      (if (and bz (ed:Z0:zero-p (car bz)) (ed:Z0:zero-p (cadr bz))) "zero" (ed:Z0:point e)))
    ((null (setq bz (ed:Z0:base e))) (ed:Z0:point e))
    (T
      (setq zl (car bz) zh (cadr bz))
      (cond
        ((and (ed:Z0:zero-p zl) (ed:Z0:zero-p zh)) "zero")
        ((equal zl zh ed:Z0:*tol*)
          (setq r (vl-catch-all-apply 'vla-Move
                    (list (ed:Z0:obj e) (vlax-3d-point (list 0.0 0.0 zl)) (vlax-3d-point '(0.0 0.0 0.0)))))
          (if (vl-catch-all-error-p r) "fail" "move"))
        (T (ed:Z0:point e)))))
)
;;; 블록 정의 안 객체 목록 (ename)
(defun ed:Z0:defents (name / b n i out)
  (setq b (vl-catch-all-apply 'vla-item (list (vla-get-Blocks (ed:Z0:doc)) name)))
  (if (not (vl-catch-all-error-p b))
    (progn
      (setq n (vla-get-Count b) i 0)
      (while (< i n)
        (setq out (cons (vlax-vla-object->ename (vla-item b i)) out) i (1+ i)))))
  (reverse out)
)
;;; 고칠 수 있는 블록 정의인가 (외부참조·외부 종속·배치 공간이 아님)
(defun ed:Z0:def-ok-p (name / b)
  (and (setq b (tblsearch "BLOCK" name))
       (= 0 (logand 52 (cdr (assoc 70 b))))
       (not (wcmatch (strcase name) "`*MODEL_SPACE,`*PAPER_SPACE*")))
)
;;; 블록 정의 안에 Z 가 0 이 아닌 객체가 있는가
(defun ed:Z0:defz-p (name / bz d)
  (vl-some '(lambda (e)
              (setq bz (ed:Z0:base e))
              (if bz
                (not (and (ed:Z0:zero-p (car bz)) (ed:Z0:zero-p (cadr bz))))
                (progn
                  (setq d (entget e))
                  (vl-some '(lambda (c) (and (assoc c d) (= (length (cdr (assoc c d))) 3)
                                             (not (ed:Z0:zero-p (cadddr (assoc c d))))))
                           '(10 11)))))
           (ed:Z0:defents name))
)
;;; 블록 정의 안 객체 모두 0 → 바꾼 객체 수
(defun ed:Z0:blkdef (name / n st)
  (setq n 0)
  (foreach e (ed:Z0:defents name)
    (setq st (ed:Z0:fix e))
    (if (member st '("move" "point")) (setq n (1+ n))))
  n
)
;;; 블록 삽입의 속성(ATTRIB) 점 Z 0 → 바꾼 속성 수 ('블록 정의 안까지' 일 때 - 속성은 삽입마다 따로 있어 정의를 고쳐도 안 따라옴)
(defun ed:Z0:attz (e / v d n)
  (setq n 0 v (entnext e))
  (if (= (cdr (assoc 66 (entget e))) 1)
    (while (and v (= (cdr (assoc 0 (setq d (entget v)))) "ATTRIB"))
      (if (vl-some '(lambda (c) (and (assoc c d) (not (ed:Z0:zero-p (cadddr (assoc c d)))))) '(10 11))
        (progn (ed:Z0:modpts v '(10 11)) (setq n (1+ n))))
      (setq v (entnext v))))
  (if (> n 0) (entupd e))
  n
)
;;; 선택 세트 처리 → 결과 목록 (("done" . n) ("zero" . m) ("tilt" . k) ("lock" . j) ("xref" . x) ("fail" . f) ("skip" . s)
;;;                                ("defs" . 정의를 바꾼 블록 수) ("defz" . 정의 안 Z 가 남은 블록 수))
(defun ed:Z0:run (ss blk / res i e st key names inss nd nz)
  (setq res (list (cons "done" 0) (cons "zero" 0) (cons "tilt" 0) (cons "lock" 0) (cons "xref" 0)
                  (cons "fail" 0) (cons "skip" 0) (cons "defs" 0) (cons "defz" 0))
        i 0)
  (if ss
    (while (< i (sslength ss))
      (setq e (ssname ss i) i (1+ i))
      (setq key
        (cond
          ((ed:c1:locked-p e) "lock")
          ((ed:Z0:xref-p e) "xref")
          (T
            (setq st (vl-catch-all-apply 'ed:Z0:fix (list e)))
            (cond ((vl-catch-all-error-p st) "fail")
                  ((member st '("move" "point")) "done")
                  (T st)))))
      (setq res (subst (cons key (1+ (cdr (assoc key res)))) (assoc key res) res))
      ;; 처리한 블록 삽입과 그 이름 모음 (기울어진·잠긴·외부참조는 빼고)
      (if (and (member key '("done" "zero")) (= (cdr (assoc 0 (entget e))) "INSERT")
               (ed:Z0:def-ok-p (cdr (assoc 2 (entget e)))))
        (progn
          (setq inss (cons e inss))
          (if (not (member (strcase (cdr (assoc 2 (entget e)))) (mapcar 'strcase names)))
            (setq names (cons (cdr (assoc 2 (entget e))) names)))))))
  (setq nd 0 nz 0)
  (foreach nm names
    (if blk
      (if (> (ed:Z0:blkdef nm) 0) (setq nd (1+ nd)))
      (if (ed:Z0:defz-p nm) (setq nz (1+ nz)))))
  (if blk (foreach x inss (ed:Z0:attz x)))
  (if (> nd 0) (vl-catch-all-apply 'vla-Regen (list (ed:Z0:doc) 1)))
  (setq res (subst (cons "defs" nd) (assoc "defs" res) res))
  (subst (cons "defz" nz) (assoc "defz" res) res)
)
(defun ed:Z0:get (res k) (cdr (assoc k res)))
(defun ed:Z0:report (res blk / s)
  (setq s (strcat "[ED_Z0] 바꿈 " (itoa (ed:Z0:get res "done")) " / 이미 0 " (itoa (ed:Z0:get res "zero"))
                  " / 기울어서 건너뜀 " (itoa (ed:Z0:get res "tilt")) " / 잠김 " (itoa (ed:Z0:get res "lock"))))
  (if (> (ed:Z0:get res "xref") 0) (setq s (strcat s " / 외부참조 " (itoa (ed:Z0:get res "xref")))))
  (if (> (ed:Z0:get res "skip") 0) (setq s (strcat s " / 다루지 않는 종류 " (itoa (ed:Z0:get res "skip")))))
  (if (> (ed:Z0:get res "fail") 0) (setq s (strcat s " / 실패 " (itoa (ed:Z0:get res "fail")))))
  (ed:c1:say s)
  (if blk
    (if (> (ed:Z0:get res "defs") 0) (ed:c1:say (strcat "  → 블록 정의 안까지 바꾼 블록 " (itoa (ed:Z0:get res "defs")) "개")))
    (if (> (ed:Z0:get res "defz") 0)
      (ed:c1:say (strcat "  → 블록 정의 안에 Z 가 남은 블록 " (itoa (ed:Z0:get res "defz"))
                         "개 (설정 변경(S)에서 '블록 정의 안까지'를 켜면 함께 바꿉니다)"))))
)
;;; 끝: ELEVATION 이 0 이 아니면 한 번 물어보고 0 으로
(defun ed:Z0:elev (/ z k)
  (setq z (getvar "ELEVATION"))
  (if (not (ed:Z0:zero-p z))
    (progn
      (initget "Y N")
      (setq k (getkword (strcat "\n[ED_Z0] 새로 그리는 객체의 고도(ELEVATION)가 " (rtos z 2 4)
                                " 입니다. 0 으로 바꿀까요? [예(Y)/아니오(N)] <예>: ")))
      (if (/= k "N")
        (progn (setvar "ELEVATION" 0.0) (ed:c1:say "  → ELEVATION 을 0 으로 바꿨습니다.")))))
)

;;; ---------- 명령 ----------
(defun c:ED_Z0 (/ *error* ust run first ss blk kw res nwork)
  (defun *error* (msg)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_Z0] 오류: " msg)))
    (princ))
  (setq run T first T nwork 0)
  ;; UNDO 묶음은 명령 전체에 하나 (선택을 여러 번 해도, 끝의 ELEVATION 까지 U 한 번)
  (setq ust (ed:c1:begin '("CMDECHO")))
  (while run
    (ed:c1:say (strcat "[ED_Z0 블록: " (if blk "정의 안까지" "삽입점만")
                       "] Z값을 0(WCS)으로 만들 객체를 선택하세요"
                       (if (> nwork 0) " (Enter = 끝)" " (Enter = 설정·종료)")))
    (setq ss (if first (ssget "_I")))
    (if ss (sssetfirst nil nil) (setq ss (ssget)))
    (setq first nil)
    (cond
      (ss
        (setvar "CMDECHO" 0)
        (setq res (ed:Z0:run ss blk))
        (ed:Z0:report res blk)
        (setq nwork (1+ nwork)))
      ((> nwork 0) (setq run nil))
      (T
        (initget "S X")
        (setq kw (getkword "\n[ED_Z0] [설정 변경(S)/종료(X)] <종료>: "))
        (if (= kw "S")
          (progn
            (initget "Y N")
            (setq kw (getkword (strcat "\n[ED_Z0] 블록 정의 안까지 바꿀까요? 같은 블록의 모든 삽입이 함께 바뀝니다 (이번 실행만) "
                                       "[예(Y)/아니오(N)] <" (if blk "예" "아니오") ">: ")))
            (cond ((= kw "Y") (setq blk T)) ((= kw "N") (setq blk nil))))
          (setq run nil)))))
  (ed:Z0:elev)
  (setq ust (ed:c1:end ust))
  (princ)
)

(prompt "\n[ED] 선택 객체 Z값 0 로드 완료 - 명령: ED_Z0")
(princ)
