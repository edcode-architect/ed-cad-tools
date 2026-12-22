;;;@ID        ED_JN
;;;@이름      선 결합
;;;@분류      Modify
;;;@명령      ED_JN
;;;@유형      A
;;;@버전      0.1.9
;;;@기준버전  0.1.8
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 확인 2026-10-31)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 안내 문구만 바꿈 - 설명 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.2 문구만 바꿈 - @상태 '관리자 확인' → '관리자 확인' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.1 틈이 있으면 결합 방식 "둘 다" — 한 줄 위 두 선(평행)이 허용 간격 안이어도 이어지지 않던 문제
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 끝점이 맞닿은 선·호·폴리선을 이어 폴리선 하나로 만듭니다.
;;; 사용법 : ED_JN → 객체 선택 → 바로 이음 → 계속 선택 …  작업 전 빈 Enter = 설정(허용 간격)·종료
;;; 동작   : CAD PEDIT 다중 결합 (LT 2027 사전 시험 P4 — JOIN은 선·호·선을 잇지 못함). 맞닿은 상대가 없는 객체는 그대로
;;; 허용 간격: 끝점 사이 틈이 이 값 이하면 이음 (기본 0 = 맞닿은 것만)
;;; 대상   : 선·호·열린 폴리선. 닫힌 폴리선·3D 폴리선·잠긴 레이어는 건너뜀
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:JN: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_JN — 이 아래만 수정합니다
;;; ==========================================================================

;;; 끝점이 맞닿은 선·호·폴리선을 이어 폴리선 하나로 만듭니다.
;;; CAD PEDIT 다중(M) 결합(J) 을 씁니다. LT 2027 사전 시험 P4: JOIN 은 선·호·선을 잇지 못했고
;;; (오류 없음, 변화 없음) PEDIT M J 는 원본을 지우고 새 폴리선 하나를 만듦. 틈이 허용 간격 안이면 이음
;;; 이을 상대가 없는 객체는 PEDIT 에 넘기지 않음 → 외톨이 선이 폴리선으로 바뀌지 않음
;;; 0.1.1: 틈이 있을 때 결합 방식을 '둘 다(B)'로 — 기본 '연장(E)'은 선을 늘여 만나는 점에서 잇는데,
;;;  한 줄 위의 두 선(평행)은 늘여도 만나는 점이 없어 잇지 못함 (관리자 CAD 시험 JN-3, 2026-10-31).
;;;  '둘 다'는 연장이 안 되면 끝점 사이에 짧은 선분을 더해 이음. 사전 시험 P4의 틈은 선-호 사이라 연장으로 이어졌음

;;; 기본 설정 (키 . 문자열 값)
;;;   fuzz : 허용 간격 (도면 단위). 0 = 끝점이 정확히 맞닿은 것만 (기본)
(setq ed:JN:*defaults* '(("fuzz" . "0")))
(setq ed:JN:*filter* '((0 . "LINE,ARC,LWPOLYLINE,POLYLINE")))
;;; 허용 간격 0 일 때 같은 점으로 보는 거리
(setq ed:JN:*tol* 1e-6)

(defun ed:JN:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)
(defun ed:JN:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)
(defun ed:JN:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (ssadd e ss))
  ss
)
(defun ed:JN:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)
(defun ed:JN:fuzz (cfg / v)
  (setq v (distof (ed:c1:cfg-get cfg "fuzz") 2))
  (if (and v (>= v 0.0)) v 0.0)
)

;;; 이을 수 있는 객체인가: 선·호·열린 2D 폴리선 → 'ok / 'closed / 'bad
(defun ed:JN:kind (e / ed tp fl)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) fl (cdr (assoc 70 ed)))
  (cond
    ((wcmatch tp "LINE,ARC") 'ok)
    ((and (= tp "POLYLINE") (/= 0 (logand 88 fl))) 'bad)
    ((= 1 (logand 1 fl)) 'closed)
    (T 'ok))
)

;;; 끝점 두 개 (월드)
(defun ed:JN:ends (e)
  (list (vlax-curve-getStartPoint e) (vlax-curve-getEndPoint e))
)

;;; 끝점이 다른 객체의 끝점과 tol 안에 있는 객체만 → 목록
(defun ed:JN:linked (lst tol / ends out a b pa pb hit)
  (setq ends (mapcar '(lambda (x) (cons x (ed:JN:ends x))) lst))
  (foreach a ends
    (setq hit nil)
    (foreach b ends
      (if (and (not hit) (not (eq (car a) (car b))))
        (foreach pa (cdr a)
          (foreach pb (cdr b)
            (if (<= (distance (list (car pa) (cadr pa)) (list (car pb) (cadr pb))) tol) (setq hit T))))))
    (if hit (setq out (cons (car a) out))))
  (reverse out)
)

;;; PEDIT 다중 결합 → T / nil
;;;  틈 허용(fz > 0)이면 결합 방식 '둘 다': 허용 간격 질문에서 J → B 를 넣은 뒤 간격
;;;  (이 순서는 사전 시험에 없음 — 실패하면 기본 방식으로 한 번 더)
(defun ed:JN:join (lst fz / e0)
  (setq e0 (entlast))
  (or (and (> fz 0.0)
           (ed:JN:cmd (list "_.PEDIT" "_M" (ed:JN:ss lst) "" "_J" "_J" "_B" (ed:JN:str fz) "")))
      ;; 첫 시도가 중간에 멈춰 선이 폴리선으로만 바뀌었을 수 있으므로, 남은 원본 + 새로 생긴 폴리선으로 다시
      (ed:JN:cmd (list "_.PEDIT" "_M"
                       (ed:JN:ss (append (vl-remove-if-not 'entget lst)
                                         (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "LWPOLYLINE")) (ed:JN:after e0))))
                       "" "_J" (ed:JN:str fz) "")))
)

;;; 설정 메뉴
(defun ed:JN:settings (cfg / run kw v)
  (setq run T)
  (while run
    (ed:c1:say (strcat "[ED_JN 설정] 허용 간격: " (ed:JN:str (ed:JN:fuzz cfg))
                       " (끝점 사이 틈이 이 값 이하면 이음. 0 = 맞닿은 것만)"))
    (initget "F X")
    (setq kw (getkword "\n바꿀 항목 [허용 간격(F)/돌아가기(X)] <돌아가기>: "))
    (if (= kw "F")
      (progn
        (initget 4)
        (if (setq v (getdist (strcat "\n허용 간격 <" (ed:JN:str (ed:JN:fuzz cfg)) ">: ")))
          (setq cfg (ed:c1:cfg-set cfg "fuzz" (ed:JN:str v)))))
      (setq run nil))
    (if run (ed:c1:cfg-save "ED_JN" cfg)))
  cfg
)

;;; ---------- 명령 ----------
(defun c:ED_JN (/ *error* st cfg run worked ss i e lst lone lk cl bad lk-all fz tol e0 new alive in out kw)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_JN] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_JN" ed:JN:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "PEDITACCEPT")))
  (setvar "CMDECHO" 0)
  (setvar "PEDITACCEPT" 1)
  (setq run T worked nil in 0 out 0 lk-all 0)
  (ed:c1:say "[ED_JN] 선 결합 — 끝점이 맞닿은 선·호·폴리선을 이어 폴리선 하나로 만듭니다")
  (while run
    (setq fz (ed:JN:fuzz cfg) tol (max fz ed:JN:*tol*))
    (ed:c1:say (strcat "[ED_JN] 허용 간격 " (ed:JN:str fz)
                       " — 이을 객체 선택 (빈 상태 Enter = " (if worked "끝" "설정·종료 메뉴") ")"))
    (setq ss (ssget ed:JN:*filter*))
    (if ss
      (progn
        (setq lst nil lk 0 cl 0 bad 0 i 0)
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (cond ((ed:c1:locked-p e) (setq lk (1+ lk)))
                ((eq (ed:JN:kind e) 'closed) (setq cl (1+ cl)))
                ((eq (ed:JN:kind e) 'bad) (setq bad (1+ bad)))
                (T (setq lst (cons e lst)))))
        (setq lk-all (+ lk-all lk))
        (setq lst (reverse lst) lone (- (length lst) (length (setq lst (ed:JN:linked lst tol)))))
        (if (< (length lst) 2)
          (ed:c1:say "  → 끝점이 서로 맞닿은 객체가 없습니다. 허용 간격을 늘려 보세요 (빈 Enter → S).")
          (progn
            (setq e0 (entlast))
            (if (ed:JN:join lst fz)
              (progn
                ;; 새로 생긴 폴리선 + 그 자리에서 고쳐진 기존 폴리선
                (setq new (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LWPOLYLINE,POLYLINE")) (ed:JN:after e0))
                      alive (vl-remove-if-not '(lambda (x) (entget x)) lst))
                (setq worked T in (+ in (length lst)) out (+ out (length new) (length alive)))
                (ed:c1:say (strcat "  → 객체 " (itoa (length lst)) "개 → 폴리선 " (itoa (+ (length new) (length alive))) "개")))
              (ed:c1:say "  → PEDIT 결합을 실행하지 못했습니다."))))
        (if (> lone 0) (ed:c1:say (strcat "  → 맞닿은 상대가 없어 그대로 둔 객체 " (itoa lone))))
        (if (> cl 0) (ed:c1:say (strcat "  → 닫힌 폴리선 " (itoa cl) "개는 잇지 않음")))
        (if (> bad 0) (ed:c1:say (strcat "  → 3D 폴리선·메시 " (itoa bad) "개는 잇지 않음")))
        (if (> lk 0) (ed:c1:say (strcat "  → 잠긴 레이어 " (itoa lk)))))
      (if worked
        (setq run nil)
        (progn
          (initget "S X")
          (setq kw (getkword "\n[설정 변경(S)/종료(X)] <종료>: "))
          (if (= kw "S") (setq cfg (ed:JN:settings cfg)) (setq run nil))))))
  (if worked
    (ed:c1:say (strcat "[ED_JN] 이은 객체 " (itoa in) " → 폴리선 " (itoa out) " / 건너뜀(잠긴 레이어) " (itoa lk-all))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 선 결합 로드 완료 — 명령: ED_JN")
(princ)
