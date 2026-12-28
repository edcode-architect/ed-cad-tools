;;;@ID        ED_SWD
;;;@이름      스터드 벽 그리기
;;;@분류      Architecture
;;;@명령      ED_SWD
;;;@유형      B
;;;@버전      0.1.11
;;;@기준버전  0.1.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.11 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.10 대화창 [취소] 단추를 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.9 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.8 선종류 - CEN 레이어를 새로 만들 때 CEN·CENTER 선종류가 도면에 이미 있을 때만 붙여 새 도면에서는 실선이었음 → CEN 을 도면에 없으면 선종류 파일에서 불러오고, 파일에도 없으면 사무소 정의(60,-1,0,-1)로 직접 만듦, 그래도 안 되면 CENTER (관리자 결정 2026-12-10) / 0.1.7 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.6 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.5 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.2 점 찍기를 연속으로 - 시작점 → 다음 점 …(C 닫기, U 되돌리기) → Enter 로 꺾인 벽 하나. 꺾인 곳에서 앞 벽이 모서리 끝까지 가서 끝에 스터드, 다음 벽은 앞 벽 바로 다음에서 첫 스터드, 면 선·마감선·중심선은 꺾인 곳에서 서로 만남. 여러 점 벽은 시작점부터 배치(두 점 벽은 전처럼 왼쪽 끝부터) (관리자 2026-11-17) / 0.1.1 명령을 시작하면 대화창 없이 기억 값으로 바로 두 점 그리기(시작점 → 끝점), 선·폴리선 선택은 옵션 L, 대화창은 옵션 S (전에는 대화창이 먼저 뜨고 기본이 선 선택이었음, 관리자 2026-11-17) / 0.1.0 최초 작성 — 견본 stud.dxf 기준: 경량 벽체 메탈 스터드(KS, W 50·65·75·90·100 × 45, 홈 W50·65 하나 · 나머지 둘) 단면을 기준선을 따라 간격(기본 450)으로 놓고, 스터드 면 선(ETC)·석고보드 마감선(FIN, 겹 수·두께)을 양면 또는 일면으로 (관리자 2026-11-16)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 경량 벽체(메탈 스터드) 평면을 그립니다.
;;; 사용법 : ED_SWD → (기억 값으로 바로) 시작점 또는 [선 선택(L) / 설정(S)] → 다음 점 … (C = 닫기, U = 되돌리기) → Enter = 그 벽
;;;          → (일면 마감이면) 스터드를 놓을 쪽 찍기 → 다음 시작점 … → Enter = 끝
;;;          L = 기준선(선·폴리선) 하나 선택, S = 대화창(스터드 규격·양면/일면 마감·마감 겹 수·한 겹 두께·간격)
;;; 양면 마감: 기준선 = 벽 중심선. 스터드 양쪽 면 선(ETC) + 양쪽 마감선(FIN)
;;; 일면 마감: 기준선 = 스터드 한쪽 면. 찍은 쪽으로 스터드, 반대쪽 면 선(ETC) + 그쪽 마감선(FIN)만
;;; 기준선 : 선택한 선·폴리선은 그대로 둠(폴리선은 직선 구간마다 따로, 호 구간은 건너뜀, 모서리 맞춤은 다음 판)
;;;          두 점으로 그리면 양면은 중심선(CEN), 일면은 기준 쪽 면 선(ETC)도 그림
;;; 배치   : 두 점 벽·선택한 선은 구간마다 왼쪽 끝(세로 구간은 아래쪽 끝)에서 첫 스터드, 간격마다 하나, 끝에도 하나
;;;          여러 점으로 이어 그린 벽은 시작점부터 같은 규칙
;;; 꺾인 곳: (점으로 이어 그린 벽) 앞 벽이 모서리 끝(바깥 맞춤점)까지 가서 끝에 스터드, 다음 벽은 앞 벽 바로 다음에서 첫 스터드
;;;          면 선·마감선·중심선은 꺾인 곳에서 서로 만남. 선택한 폴리선은 아직 구간마다 따로
;;;          (끝 스터드가 앞 스터드와 겹치면 앞 스터드를 뺌 — 마지막 칸은 간격과 달라도 됨)
;;; 모양   : 견본 그대로 — 폭 45 · 두께 1(화면용, 규격 0.8) · 립 10 · 플랜지 리브 · 웹 홈(W50·65 가운데 하나, 75·90·100 중심 ±W/4 둘)
;;;          웹(홈 있는 면)이 진행 방향(끝 쪽), 열린 쪽이 시작 쪽. 끝 스터드도 같은 방향(웹이 끝 쪽)
;;; 마감   : FIN, 스터드 면에서 한 겹 두께(기본 12.5)씩 겹 수(0~3, 기본 2)만큼. 0겹 = 마감선 없음
;;; 레이어 : 스터드 WAL · 면 선 ETC · 마감 FIN · 중심선 CEN. 없으면 견본 색(WAL 3·ETC 9·FIN 43·CEN 1)으로 만들고,
;;;          있으면 색을 건드리지 않음. 객체 ByLayer
;;; 기억   : 대화창 값 모두 (설정 파일 ED_SWD.txt). 명령을 시작하면 대화창 없이 기억 값으로 (바꿀 때만 S)
;;; 조건   : UCS 가 평면(XY)과 나란할 때
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SWD: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SWD — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;;   w 스터드 규격 W, side 마감 면(both 양면 / one 일면), ply 마감 겹 수(0~3), thk 한 겹 두께, sp 간격(같은 자리끼리)
(setq ed:SWD:*def* '(("w" . "100") ("side" . "both") ("ply" . "2") ("thk" . "12.5") ("sp" . "450")))
(setq ed:SWD:*kinds* '(("w" "100" "50" "65" "75" "90") ("side" "both" "one") ("ply" "2" "0" "1" "3")))
(setq ed:SWD:*num* '("thk" "sp"))
(setq ed:SWD:*w-list* '("50" "65" "75" "90" "100"))
(setq ed:SWD:*w-one* '("50" "65"))   ; 홈이 하나인 규격 (나머지는 둘)
(setq ed:SWD:*ply-list* '("0" "1" "2" "3"))
;;; 레이어 (이름 . 없을 때 만들 색) — 견본 stud.dxf
(setq ed:SWD:*ly-stud* '("WAL" . 3))
(setq ed:SWD:*ly-face* '("ETC" . 9))
(setq ed:SWD:*ly-fin* '("FIN" . 43))
(setq ed:SWD:*ly-cen* '("CEN" . 1))
(setq ed:SWD:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)
;;; 스터드 단면 고정값 (견본 stud.dxf, 도면 단위 mm)
(setq ed:SWD:*h* 45.0)      ; 스터드 폭 H (플랜지 길이)
(setq ed:SWD:*t* 1.0)       ; 두께 (화면용, 규격 0.8)
(setq ed:SWD:*lip* 10.0)    ; 립 길이
(setq ed:SWD:*hook* 5.0)    ; 립 끝 갈고리 끝 (립 쪽 면에서)
;;; 플랜지 리브: 바깥 반원 s 20 ~ 25 (볼록 1), 안쪽 호 s 19.146 ~ 25.854 (볼록 -0.745) — 깊이 2.5
(setq ed:SWD:*rib* '(20.0 25.0 19.146 25.854 1.0 -0.7453559924))
;;; 웹 홈: 바깥 반 현 6.5 (볼록 0.59), 안쪽 반 현 7.065 (볼록 -0.543) — 깊이 3.835
(setq ed:SWD:*grv* '(6.5 0.5899974570 7.065 -0.5427831434))

;;; ---------- 작은 도구 ----------
(defun ed:SWD:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:SWD:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:SWD:pos (cfg key / v) (and (setq v (ed:SWD:val cfg key)) (> v 0)))
(defun ed:SWD:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
;;; 숫자 → 글자 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:SWD:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:SWD:f1 (x) (ed:SWD:str (/ (fix (+ (* x 10.0) (if (< x 0) -0.5 0.5))) 10.0)))
(defun ed:SWD:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:SWD:one-p (cfg) (= (ed:c1:cfg-get cfg "side") "one"))
(defun ed:SWD:w (cfg) (ed:SWD:val cfg "w"))
(defun ed:SWD:ply (cfg) (atoi (ed:c1:cfg-get cfg "ply")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:SWD:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:SWD:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 설정 검사·안내 ----------
;;; nil(맞음) / 안내 문자열
(defun ed:SWD:chk (cfg)
  (cond
    ((not (member (ed:c1:cfg-get cfg "w") ed:SWD:*w-list*)) "스터드 규격은 50·65·75·90·100 중 하나")
    ((not (member (ed:c1:cfg-get cfg "ply") ed:SWD:*ply-list*)) "마감 겹 수는 0~3")
    ((and (> (ed:SWD:ply cfg) 0) (not (ed:SWD:pos cfg "thk"))) "마감 한 겹 두께는 0보다 큰 숫자")
    ((not (ed:SWD:pos cfg "sp")) "스터드 간격은 0보다 큰 숫자")
    ((<= (ed:SWD:val cfg "sp") ed:SWD:*h*) "스터드 간격은 스터드 폭 45 보다 커야 합니다"))
)
(defun ed:SWD:fin-name (cfg)
  (if (= (ed:SWD:ply cfg) 0)
    "마감 없음"
    (strcat "석고보드 " (ed:SWD:cs cfg "thk") "×" (ed:c1:cfg-get cfg "ply") "겹"))
)
(defun ed:SWD:brief (cfg / e)
  (if (setq e (ed:SWD:chk cfg))
    (strcat "설정 확인 필요: " e " — S 로 고치세요")
    (strcat "스터드 W" (ed:c1:cfg-get cfg "w") " · " (if (ed:SWD:one-p cfg) "일면 마감" "양면 마감")
            " · " (ed:SWD:fin-name cfg) " · 간격 " (ed:SWD:cs cfg "sp")))
)

;;; ---------- 스터드 단면 ----------
;;; 홈 자리 (v): 홈 하나 = 가운데, 둘 = 중심 ±W/4
(defun ed:SWD:grooves (cfg / w)
  (setq w (ed:SWD:w cfg))
  (if (member (ed:c1:cfg-get cfg "w") ed:SWD:*w-one*)
    (list (* 0.5 w))
    (list (* 0.25 w) (* 0.75 w)))
)
;;; 단면 점 목록 ((s v 볼록) ...) 닫힌 폴리선. s = 진행 방향(0 = 립 쪽 끝, 45 = 웹 바깥면), v = 면 사이(0 ~ W)
;;;   견본 stud.dxf 와 같은 점 순서 (W100 = 32점, W50 = 28점)
(defun ed:SWD:prof (cfg / w h tk lp hk rb gv gs out)
  (setq w (ed:SWD:w cfg) h ed:SWD:*h* tk ed:SWD:*t* lp ed:SWD:*lip* hk ed:SWD:*hook*
        rb ed:SWD:*rib* gv ed:SWD:*grv* gs (ed:SWD:grooves cfg))
  ;; 안쪽 윗 플랜지(-s) → 윗 립 → 바깥 윗 플랜지(+s)
  (setq out (list (list (- h tk) (- w tk) 0.0)
                  (list (nth 3 rb) (- w tk) (nth 5 rb)) (list (nth 2 rb) (- w tk) 0.0)
                  (list tk (- w tk) 0.0) (list tk (+ (- w lp) tk) 0.0) (list hk (+ (- w lp) tk) 0.0)
                  (list hk (- w lp) 0.0) (list 0.0 (- w lp) 0.0) (list 0.0 w 0.0)
                  (list (nth 0 rb) w (nth 4 rb)) (list (nth 1 rb) w 0.0) (list h w 0.0)))
  ;; 바깥 웹 (위 → 아래), 홈
  (foreach g (reverse gs)
    (setq out (append out (list (list h (+ g (nth 0 gv)) (nth 1 gv)) (list h (- g (nth 0 gv)) 0.0)))))
  ;; 바깥 아랫 플랜지(-s) → 아랫 립 → 안쪽 아랫 플랜지(+s)
  (setq out (append out
                    (list (list h 0.0 0.0) (list (nth 1 rb) 0.0 (nth 4 rb)) (list (nth 0 rb) 0.0 0.0)
                          (list 0.0 0.0 0.0) (list 0.0 lp 0.0) (list hk lp 0.0) (list hk (- lp tk) 0.0)
                          (list tk (- lp tk) 0.0) (list tk tk 0.0)
                          (list (nth 2 rb) tk (nth 5 rb)) (list (nth 3 rb) tk 0.0) (list (- h tk) tk 0.0))))
  ;; 안쪽 웹 (아래 → 위), 홈
  (foreach g gs
    (setq out (append out (list (list (- h tk) (- g (nth 2 gv)) (nth 3 gv)) (list (- h tk) (+ g (nth 2 gv)) 0.0)))))
  out
)

;;; ---------- 배치 ----------
;;; 구간 길이 ll → 스터드 시작(립 쪽 끝) s 목록
;;;   0 에서 간격마다, 끝에도 하나(웹이 끝에 맞음). 끝 스터드가 앞 스터드와 겹치면 앞 하나를 뺌
(defun ed:SWD:places (ll sp / h s out e)
  (setq h ed:SWD:*h* s 0.0)
  (while (<= (+ s h) (+ ll 1e-6)) (setq out (cons s out) s (+ s sp)))
  (setq e (- ll h))
  (cond
    ((null out) nil)
    ((< (- e (car out)) 1e-6) nil)
    ((>= (- e (car out)) (- h 1e-6)) (setq out (cons e out)))
    ((cdr out) (setq out (cons e (cdr out)))))
  (reverse out)
)

;;; ---------- 레이어·객체 ----------
;;; 선종류: names 앞 이름부터 — 도면에 있으면 그대로, 없으면 acadltiso.lin 등에서 불러옴, 그래도 없으면 *ltdefs* 정의(HID·CEN)로 만듦.
;;;  안 되면 다음 이름 (HID → HIDDEN, CEN → CENTER) → 이름 / nil
(defun ed:SWD:ltype (names / r f d)
  (foreach nm names
    (if (and (null r) (tblsearch "LTYPE" nm)) (setq r nm))
    (foreach fl (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin")))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if (and (null r) (setq f (findfile fl)))
        (progn
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:SWD:doc)) nm f))
          (if (tblsearch "LTYPE" nm) (setq r nm)))))
    (if (and (null r) (setq d (assoc nm ed:SWD:*ltdefs*)))
      (progn
        (ed:SWD:ltype-make d)
        (if (tblsearch "LTYPE" nm) (setq r nm)))))
  r
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:SWD:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; p = (이름 . 색). 없으면 그 색으로 만듦(CEN 은 선종류 CEN — 없으면 불러오거나 만듦, 안 되면 CENTER), 있으면 그대로
(defun ed:SWD:layer (p / ly lt)
  (if (not (tblsearch "LAYER" (car p)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:SWD:doc)) (car p))))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Color (list ly (cdr p)))
          (if (and (= (car p) "CEN")
                   (setq lt (ed:SWD:ltype '("CEN" "CENTER"))))
            (vl-catch-all-apply 'vla-put-Linetype (list ly lt)))))))
  (if (tblsearch "LAYER" (car p)) (car p) (getvar "CLAYER"))
)
;;; 잠긴 레이어 이름 목록
(defun ed:SWD:locked (/ r out)
  (foreach p (list ed:SWD:*ly-stud* ed:SWD:*ly-face* ed:SWD:*ly-fin* ed:SWD:*ly-cen*)
    (setq r (tblsearch "LAYER" (car p)))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r))))) (setq out (cons (car p) out))))
  (reverse out)
)
;;; 틀 fr = (원점 s방향 v방향) WCS. 지역 (s, v) → 도면 좌표
(defun ed:SWD:lp (fr x y / o ux vy)
  (setq o (car fr) ux (cadr fr) vy (caddr fr))
  (list (+ (car o) (* x (car ux)) (* y (car vy)))
        (+ (cadr o) (* x (cadr ux)) (* y (cadr vy)))
        (+ (caddr o) (* x (caddr ux)) (* y (caddr vy))))
)
;;; 닫힌 폴리선 (점 = (s v 볼록)). mir = 틀이 뒤집힘(왼손) → 볼록 부호 바꿈
(defun ed:SWD:pl (fr pts lay mir)
  (entmakex
    (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                  (cons 90 (length pts)) '(70 . 1) (cons 38 (float (caddr (car fr)))))
            (apply 'append
                   (mapcar '(lambda (q / p)
                              (setq p (ed:SWD:lp fr (car q) (cadr q)))
                              (list (list 10 (car p) (cadr p)) (cons 42 (if mir (- (caddr q)) (caddr q)))))
                           pts))))
)
;;; 선 (지역 s1 v1 → s2 v2), 색·선종류 ByLayer
(defun ed:SWD:line (fr s1 v1 s2 v2 lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:SWD:lp fr s1 v1)) (cons 11 (ed:SWD:lp fr s2 v2))))
)

;;; ---------- 기준선 ----------
;;; 선택한 객체 → 직선 구간 목록 ((a b) ...) UCS, 객체 방향 그대로. 호 구간 수는 ed:SWD:*arc*
(defun ed:SWD:segs (e / ed tp z pts bl n i a b out)
  (setq ed (entget e) tp (cdr (assoc 0 ed)) ed:SWD:*arc* 0)
  (cond
    ((= tp "LINE")
     (setq a (trans (cdr (assoc 10 ed)) 0 1) b (trans (cdr (assoc 11 ed)) 0 1))
     (if (> (distance a b) 1e-6) (list (list a b))))
    ((= tp "LWPOLYLINE")
     (setq z (cdr (assoc 38 ed)))
     (if (null z) (setq z 0.0))
     (foreach x ed
       (cond ((= (car x) 10) (setq pts (cons (trans (list (cadr x) (caddr x) z) e 1) pts) bl (cons 0.0 bl)))
             ((and (= (car x) 42) bl) (setq bl (cons (cdr x) (cdr bl))))))
     (setq pts (reverse pts) bl (reverse bl) n (length pts) i 0)
     (if (= 1 (logand 1 (cdr (assoc 70 ed)))) (setq pts (append pts (list (car pts)))) (setq n (1- n)))
     (while (< i n)
       (setq a (nth i pts) b (nth (1+ i) pts))
       (cond ((> (abs (nth i bl)) 1e-9) (setq ed:SWD:*arc* (1+ ed:SWD:*arc*)))
             ((> (distance a b) 1e-6) (setq out (cons (list a b) out))))
       (setq i (1+ i)))
     (reverse out)))
)
;;; 점 p ~ 구간 a b 거리 (XY)
(defun ed:SWD:dseg (p a b / dx dy l2 k)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)) l2 (+ (* dx dx) (* dy dy))
        k (if (> l2 0) (/ (+ (* (- (car p) (car a)) dx) (* (- (cadr p) (cadr a)) dy)) l2) 0.0)
        k (max 0.0 (min 1.0 k)))
  (distance (list (car p) (cadr p)) (list (+ (car a) (* k dx)) (+ (cadr a) (* k dy))))
)
;;; 찍은 점 p 가 가장 가까운 구간의 진행 방향 왼쪽 → 1, 오른쪽 → -1, 선 위 → nil
(defun ed:SWD:side (segs p / best bd d a b c)
  (foreach s segs
    (setq d (ed:SWD:dseg p (car s) (cadr s)))
    (if (or (null bd) (< d bd)) (setq bd d best s)))
  (setq a (car best) b (cadr best)
        c (/ (- (* (- (car b) (car a)) (- (cadr p) (cadr a))) (* (- (cadr b) (cadr a)) (- (car p) (car a))))
             (distance (list (car a) (cadr a)) (list (car b) (cadr b)))))
  (cond ((> c 1e-6) 1) ((< c -1e-6) -1))
)

;;; ---------- 구간 하나 그리기 ----------
;;; 구간 a→b (UCS) · sg (일면: a→b 왼쪽 1 / 오른쪽 -1, 양면 nil) → (틀 길이 뒤집힘) / 안내 문자열
;;;   왼쪽 끝(세로 구간은 아래쪽 끝)이 시작이 되도록 돌림. 양면은 기준선이 가운데, 일면은 기준선이 v = 0
(defun ed:SWD:geo (cfg a b sg / dx dy ll u n vd w o z)
  (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)) ll (sqrt (+ (* dx dx) (* dy dy))))
  (cond
    ((< ll 1e-6) "두 점이 같은 점입니다")
    (T
     (if (if (< (abs dx) 1e-6) (< dy 0) (< dx 0))
       (setq o a a b b o dx (- dx) dy (- dy) sg (if sg (- sg))))
     (setq u (list (/ dx ll) (/ dy ll)) n (list (- (cadr u)) (car u)) w (ed:SWD:w cfg)
           z (if (caddr a) (caddr a) 0.0))
     (if sg
       (setq vd (list (* sg (car n)) (* sg (cadr n))) o (list (car a) (cadr a) z))
       (setq vd n o (list (- (car a) (* 0.5 w (car n))) (- (cadr a) (* 0.5 w (cadr n))) z)))
     (list (list (trans o 1 0) (trans (list (car u) (cadr u) 0.0) 1 0 T) (trans (list (car vd) (cadr vd) 0.0) 1 0 T))
           ll
           (and sg (< sg 0)))))
)
;;; 구간 하나 → (스터드 수 객체목록) / 안내 문자열. ref = 기준선도 그림(두 점: 양면 CEN, 일면 기준 쪽 ETC)
(defun ed:SWD:seg (cfg a b sg ref / g fr ll mir w ss pf ls lf lm lc tk np i out)
  (setq g (ed:SWD:geo cfg a b sg))
  (cond
    ((= (type g) 'STR) g)
    ((null (setq ss (ed:SWD:places (cadr g) (ed:SWD:val cfg "sp"))))
     (strcat "길이 " (ed:SWD:f1 (cadr g)) " 가 스터드 폭 45 보다 짧습니다"))
    (T
     (setq fr (car g) ll (cadr g) mir (caddr g) w (ed:SWD:w cfg) pf (ed:SWD:prof cfg)
           ls (ed:SWD:layer ed:SWD:*ly-stud*) lf (ed:SWD:layer ed:SWD:*ly-face*)
           np (ed:SWD:ply cfg) tk (if (> np 0) (ed:SWD:val cfg "thk") 0.0))
     (foreach s ss
       (setq out (cons (ed:SWD:pl fr (mapcar '(lambda (q) (list (+ s (car q)) (cadr q) (caddr q))) pf) ls mir) out)))
     ;; 스터드 면 선 (일면: 기준 쪽은 두 점일 때만)
     (setq out (cons (ed:SWD:line fr 0.0 w ll w lf) out))
     (if (or (not sg) ref) (setq out (cons (ed:SWD:line fr 0.0 0.0 ll 0.0 lf) out)))
     ;; 마감선
     (if (> np 0)
       (progn
         (setq lm (ed:SWD:layer ed:SWD:*ly-fin*) i 1)
         (while (<= i np)
           (setq out (cons (ed:SWD:line fr 0.0 (+ w (* i tk)) ll (+ w (* i tk)) lm) out))
           (if (not sg) (setq out (cons (ed:SWD:line fr 0.0 (- (* i tk)) ll (- (* i tk)) lm) out)))
           (setq i (1+ i)))))
     ;; 두 점 양면: 중심선
     (if (and ref (not sg))
       (progn (setq lc (ed:SWD:layer ed:SWD:*ly-cen*))
              (setq out (cons (ed:SWD:line fr 0.0 (* 0.5 w) ll (* 0.5 w) lc) out))))
     (list (length ss) (reverse (vl-remove nil out)))))
)

;;; ---------- 그리기 (대화창·점 묻기 없음) ----------
;;; segs 구간 목록(UCS) · side-pt 일면일 때 찍은 점(UCS) · ref → (스터드수 객체목록 구간수 안내|nil) / 안내 문자열
(defun ed:SWD:make (cfg segs side-pt ref / sg r n es k bad)
  (cond
    ((setq bad (ed:SWD:chk cfg)) bad)
    ((null segs) "기준선에 직선 구간이 없습니다")
    ((and (ed:SWD:one-p cfg) (null side-pt)) "스터드를 놓을 쪽을 찍지 않았습니다")
    ((and (ed:SWD:one-p cfg) (null (setq sg (ed:SWD:side segs side-pt))))
     "찍은 점이 기준선 위에 있습니다 — 스터드를 놓을 쪽을 찍으세요")
    (T
     (setq n 0 k 0)
     (foreach s segs
       (setq r (ed:SWD:seg cfg (car s) (cadr s) sg ref))
       (if (= (type r) 'STR)
         (setq bad r)
         (setq n (+ n (car r)) es (append es (cadr r)) k (1+ k))))
     (if (= k 0) bad (list n es k bad))))
)
(defun ed:SWD:info (cfg r)
  (strcat (ed:SWD:brief cfg) " — 구간 " (itoa (caddr r)) "개 · 스터드 " (itoa (car r)) "개"
          (if (and ed:SWD:*arc* (> ed:SWD:*arc* 0)) (strcat " · 호 구간 " (itoa ed:SWD:*arc*) "개 건너뜀") "")
          (if (cadddr r) (strcat " · 안 그린 구간: " (cadddr r)) ""))
)

;;; ---------- 대화창 ----------
(defun ed:SWD:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
(defun ed:SWD:dcl ()
  (append
    (list "ed_swd : dialog {"
          "  label = \"스터드 벽 그리기 (ED_SWD)\";"
          "  : boxed_radio_row {"
          "    label = \"스터드 규격 W (H 45, KS 메탈 스터드)\"; key = \"w\";")
    (mapcar '(lambda (w) (ed:SWD:radio (strcat "w" w) w)) ed:SWD:*w-list*)
    (list "  }"
          "  : boxed_radio_row {"
          "    label = \"마감 면\"; key = \"side\";"
          (ed:SWD:radio "both" "양면 마감 (기준선 = 벽 중심)")
          (ed:SWD:radio "one" "일면 마감 (기준선 = 스터드 한쪽 면)")
          "  }"
          "  : boxed_column {"
          "    label = \"마감 석고보드 (FIN)\";"
          "    : radio_row {"
          "      key = \"ply\"; label = \"겹 수\";"
          (ed:SWD:radio "p0" "없음") (ed:SWD:radio "p1" "1겹") (ed:SWD:radio "p2" "2겹") (ed:SWD:radio "p3" "3겹")
          "    }"
          "    : edit_box { key = \"thk\"; label = \"한 겹 두께\"; edit_width = 8; }"
          "  }"
          "  : boxed_column {"
          "    label = \"배치\";"
          "    : edit_box { key = \"sp\"; label = \"스터드 간격\"; edit_width = 8; }"
          "  }"
          "  : text { key = \"msg\"; width = 66; }"
          "  : text { key = \"how\"; width = 66; }"
          "  : text { key = \"how2\"; width = 66; }"
          "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; width = 10; }" "  }"
          "}"))
)
(defun ed:SWD:d-read (cfg / v)
  (setq v (get_tile "w"))
  (setq cfg (ed:c1:cfg-set cfg "w" (if (> (strlen v) 1) (substr v 2) "100")))
  (setq v (get_tile "side"))
  (setq cfg (ed:c1:cfg-set cfg "side" (if (= v "one") "one" "both")))
  (setq v (get_tile "ply"))
  (setq cfg (ed:c1:cfg-set cfg "ply" (if (> (strlen v) 1) (substr v 2) "2")))
  (foreach k ed:SWD:*num* (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  cfg
)
(defun ed:SWD:d-show (cfg / e)
  (mode_tile "thk" (if (= (ed:SWD:ply cfg) 0) 1 0))
  (setq e (ed:SWD:chk cfg))
  (set_tile "msg" (if e (strcat "확인 필요: " e) (ed:SWD:brief cfg)))
  (set_tile "how"
    (if (ed:SWD:one-p cfg)
      "[확인] 뒤: 시작점 → 끝점(스터드 한쪽 면) 또는 L = 선 선택"
      "[확인] 뒤: 시작점 → 끝점(벽 중심선) 또는 L = 선 선택"))
  (set_tile "how2"
    (if (ed:SWD:one-p cfg) "→ 스터드를 놓을 쪽 찍기. 마감은 반대쪽" "스터드는 왼쪽(세로는 아래쪽) 끝부터"))
  e
)
(defun ed:SWD:dialog (cfg / id st)
  (setq st 0 id -1 ed:SWD:*tmp* (ed:c1:dcl-write (ed:SWD:dcl)))
  (cond
    ((null ed:SWD:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:SWD:*tmp*)) 0) (not (new_dialog "ed_swd" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (set_tile "w" (strcat "w" (ed:c1:cfg-get cfg "w")))
     (set_tile "side" (ed:c1:cfg-get cfg "side"))
     (set_tile "ply" (strcat "p" (ed:c1:cfg-get cfg "ply")))
     (foreach k ed:SWD:*num* (set_tile k (ed:c1:cfg-get cfg k)))
     (foreach k (append '("w" "side" "ply" "both" "one" "p0" "p1" "p2" "p3") ed:SWD:*num*
                        (mapcar '(lambda (w) (strcat "w" w)) ed:SWD:*w-list*))
       (action_tile k "(setq cfg (ed:SWD:d-read cfg)) (ed:SWD:d-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:SWD:d-read cfg)) (if (null (ed:SWD:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:SWD:d-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:SWD:*tmp* (ed:c1:dcl-delete ed:SWD:*tmp*))
  (if (= st 1) cfg)
)
(defun ed:SWD:ask (cfg / r)
  (if (setq r (ed:SWD:dialog cfg)) (progn (ed:c1:cfg-save "ED_SWD" r) r))
)

;;; ---------- 점으로 연속해 그린 벽 (꺾인 곳 맞춤, 0.1.2) ----------
;;; 꺾인 곳: 앞 구간이 모서리 끝(바깥 맞춤점)까지 가서 끝 스터드, 다음 구간은 앞 구간 벽 바로 다음에서 첫 스터드
;;;          면 선·마감선·중심선은 꺾인 곳에서 서로 만남 (같은 거리 선끼리 맞춤점)
(defun ed:SWD:2d (p) (list (car p) (cadr p)))
(defun ed:SWD:v+ (a b) (list (+ (car a) (car b)) (+ (cadr a) (cadr b))))
(defun ed:SWD:v- (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:SWD:v* (a k) (list (* (car a) k) (* (cadr a) k)))
(defun ed:SWD:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:SWD:crs (a b) (- (* (car a) (cadr b)) (* (cadr a) (car b))))
(defun ed:SWD:unit (a b / l) (setq l (distance (ed:SWD:2d a) (ed:SWD:2d b))) (if (> l 1e-6) (ed:SWD:v* (ed:SWD:v- (ed:SWD:2d b) (ed:SWD:2d a)) (/ 1.0 l))))
;;; p0 → p1 → p2 가 같은 줄 위에서 되돌아가는가 (180도 꺾임)
(defun ed:SWD:back-p (p0 p1 p2 / u v)
  (and (setq u (ed:SWD:unit p0 p1)) (setq v (ed:SWD:unit p1 p2)) (< (ed:SWD:dot u v) -0.99))
)
;;; 점 목록 → 구간 ((a b) ...) (닫힘이면 끝 → 처음 구간 더함)
(defun ed:SWD:pairs (pts closed / out)
  (if closed (setq pts (append pts (list (car pts)))))
  (while (cdr pts) (setq out (cons (list (car pts) (cadr pts)) out) pts (cdr pts)))
  (reverse out)
)
;;; 점 목록 → 구간 정보 ((시작 단위방향 왼쪽법선 길이) ...) 2D
(defun ed:SWD:psegs (pts closed / out a b l u)
  (foreach pr (ed:SWD:pairs pts closed)
    (setq a (ed:SWD:2d (car pr)) b (ed:SWD:2d (cadr pr)) l (distance a b) u (ed:SWD:v* (ed:SWD:v- b a) (/ 1.0 l))
          out (cons (list a u (list (- (cadr u)) (car u)) l) out)))
  (reverse out)
)
;;; 구간 s 의 매개 tt(진행 방향), 거리 v(왼쪽 법선) 점
(defun ed:SWD:at (s tt v) (ed:SWD:v+ (ed:SWD:v+ (car s) (ed:SWD:v* (cadr s) tt)) (ed:SWD:v* (caddr s) v)))
;;; 구간 s1 의 거리 v 선과 구간 s2 의 거리 v 선이 만나는 곳의 s1 매개 (나란하면 nil)
(defun ed:SWD:tmeet (s1 s2 v / c p1 p2)
  (setq c (ed:SWD:crs (cadr s1) (cadr s2)))
  (if (> (abs c) 1e-9)
    (progn
      (setq p1 (ed:SWD:at s1 0.0 v) p2 (ed:SWD:at s2 0.0 v))
      (/ (ed:SWD:crs (ed:SWD:v- p2 p1) (cadr s2)) c)))
)
;;; 꺾인 곳(s1 끝 = s2 시작) → (ext d). vr = 벽 범위 (v 최소 v 최대)
;;;   ext = 앞 구간이 모서리를 지나 더 가는 길이(바깥 맞춤점까지), d = 다음 구간 첫 스터드 시작(앞 구간 벽 바로 다음)
(defun ed:SWD:corner (s1 s2 vr / l1 e tt c d cp)
  (setq l1 (cadddr s1) e 0.0)
  (foreach v vr (if (setq tt (ed:SWD:tmeet s1 s2 v)) (setq e (max e (- tt l1)))))
  (setq c (ed:SWD:at s1 l1 0.0) d 0.0)
  (foreach v vr
    (setq cp (ed:SWD:at s1 (+ l1 e) v) d (max d (ed:SWD:dot (ed:SWD:v- cp c) (cadr s2)))))
  (list e d)
)
;;; 거리 v 선의 꺾인 점 목록 (열림: 시작 끝 포함, 닫힘: 처음 = 끝)
(defun ed:SWD:opts (ss closed v / n i s1 s2 tt out)
  (setq n (length ss) i 0)
  (while (< i (if closed n (1- n)))
    (setq s1 (nth i ss) s2 (nth (rem (1+ i) n) ss) tt (ed:SWD:tmeet s1 s2 v)
          out (cons (ed:SWD:at s1 (if tt tt (cadddr s1)) v) out) i (1+ i)))
  (setq out (reverse out))
  (if closed
    (cons (last out) out)
    (append (list (ed:SWD:at (car ss) 0.0 v)) out (list (ed:SWD:at (last ss) (cadddr (last ss)) v))))
)
;;; 구간 s 의 스터드 틀 (양면: 기준선이 가운데, 일면: 기준선이 v = 0, sg 쪽)
(defun ed:SWD:sfr (s sg w z / o vd)
  (if sg
    (setq vd (ed:SWD:v* (caddr s) sg) o (car s))
    (setq vd (caddr s) o (ed:SWD:v- (car s) (ed:SWD:v* (caddr s) (* 0.5 w)))))
  (list (trans (list (car o) (cadr o) z) 1 0)
        (trans (list (car (cadr s)) (cadr (cadr s)) 0.0) 1 0 T)
        (trans (list (car vd) (cadr vd) 0.0) 1 0 T))
)
;;; 선 (UCS 2D 점 · 높이 z), 색·선종류 ByLayer
(defun ed:SWD:wl (p q z lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (trans (list (car p) (cadr p) z) 1 0)) (cons 11 (trans (list (car q) (cadr q) z) 1 0))))
)
;;; 연속 벽 그리기 → (스터드수 객체목록 구간수 안내|nil)
(defun ed:SWD:draw-path (cfg ss closed sg ref z / w n vr cs i a b pos fr pf ls lf lm lc np tk mir out nst vl pts note k)
  (setq w (ed:SWD:w cfg) n (length ss)
        vr (cond ((null sg) (list (* -0.5 w) (* 0.5 w))) ((> sg 0) (list 0.0 w)) (T (list (- w) 0.0)))
        i 0)
  (while (< i n)
    (setq cs (cons (if (or closed (< i (1- n))) (ed:SWD:corner (nth i ss) (nth (rem (1+ i) n) ss) vr)) cs) i (1+ i)))
  (setq cs (reverse cs) pf (ed:SWD:prof cfg) mir (and sg (< sg 0))
        ls (ed:SWD:layer ed:SWD:*ly-stud*) lf (ed:SWD:layer ed:SWD:*ly-face*)
        np (ed:SWD:ply cfg) tk (if (> np 0) (ed:SWD:val cfg "thk") 0.0) nst 0 i 0)
  ;; 스터드: 구간마다 [앞 꺾인 곳 d, 길이 + 뒤 꺾인 곳 ext] 안에서 처음·간격·끝
  (while (< i n)
    (setq a (if (or closed (> i 0)) (cadr (nth (rem (+ i n -1) n) cs)) 0.0)
          b (+ (cadddr (nth i ss)) (if (nth i cs) (car (nth i cs)) 0.0))
          pos (if (> b a) (ed:SWD:places (- b a) (ed:SWD:val cfg "sp")))
          fr (ed:SWD:sfr (nth i ss) sg w z))
    (if (null pos) (setq note "꺾인 곳 사이가 짧아 스터드를 놓지 못한 구간이 있습니다"))
    (foreach s pos
      (setq out (cons (ed:SWD:pl fr (mapcar '(lambda (q) (list (+ a s (car q)) (cadr q) (caddr q))) pf) ls mir) out)
            nst (1+ nst)))
    (setq i (1+ i)))
  ;; 선: (거리 레이어) — 거리는 진행 방향 왼쪽이 +
  (if sg
    (progn
      (setq vl (list (list (* sg w) lf)))
      (if ref (setq vl (cons (list 0.0 lf) vl))))
    (progn
      (setq vl (list (list (* -0.5 w) lf) (list (* 0.5 w) lf)))
      (if ref (setq lc (ed:SWD:layer ed:SWD:*ly-cen*) vl (cons (list 0.0 lc) vl)))))
  (if (> np 0)
    (progn
      (setq lm (ed:SWD:layer ed:SWD:*ly-fin*) k 1)
      (while (<= k np)
        (if sg
          (setq vl (append vl (list (list (* sg (+ w (* k tk))) lm))))
          (setq vl (append vl (list (list (- (+ (* 0.5 w) (* k tk))) lm) (list (+ (* 0.5 w) (* k tk)) lm)))))
        (setq k (1+ k)))))
  (foreach x vl
    (setq pts (ed:SWD:opts ss closed (car x)))
    (while (cdr pts)
      (setq out (cons (ed:SWD:wl (car pts) (cadr pts) z (cadr x)) out) pts (cdr pts))))
  (list nst (reverse (vl-remove nil out)) n note)
)
;;; 점 목록(UCS)으로 그림 → (스터드수 객체목록 구간수 안내|nil) / 안내 문자열 (대화창·점 묻기 없음)
;;;   두 점(열림) = 한 구간 벽 (전처럼 왼쪽 끝부터), 세 점 이상·닫힘 = 시작점부터 연속, 꺾인 곳 맞춤
(defun ed:SWD:make-path (cfg pts closed side-pt ref / segs sg bad z i)
  (setq z (if (and pts (caddr (car pts))) (caddr (car pts)) 0.0))
  (cond
    ((setq bad (ed:SWD:chk cfg)) bad)
    ((< (length pts) 2) "점이 둘 이상 있어야 합니다")
    ((and closed (< (length pts) 3)) "닫으려면 점이 셋 이상 있어야 합니다")
    ((progn
       (setq segs (ed:SWD:pairs pts closed) i 0)
       (foreach pr segs (if (< (distance (ed:SWD:2d (car pr)) (ed:SWD:2d (cadr pr))) 1e-6) (setq bad "같은 점이 이어져 있습니다")))
       (if (null bad)
         (while (< i (if closed (length segs) (1- (length segs))))
           (if (ed:SWD:back-p (car (nth i segs)) (cadr (nth i segs)) (cadr (nth (rem (1+ i) (length segs)) segs)))
             (setq bad "벽이 같은 줄 위에서 되돌아갑니다 (180도 꺾임)"))
           (setq i (1+ i))))
       bad)
     bad)
    ((and (not closed) (= (length pts) 2)) (ed:SWD:make cfg segs side-pt ref))
    ((and (ed:SWD:one-p cfg) (null side-pt)) "스터드를 놓을 쪽을 찍지 않았습니다")
    ((and (ed:SWD:one-p cfg) (null (setq sg (ed:SWD:side segs side-pt))))
     "찍은 점이 기준선 위에 있습니다 — 스터드를 놓을 쪽을 찍으세요")
    (T (ed:SWD:draw-path cfg (ed:SWD:psegs pts closed) closed sg ref z)))
)
;;; 찍은 점 임시 표시 (pts 는 거꾸로 쌓인 목록)
(defun ed:SWD:show (pts)
  (redraw)
  (while (cdr pts) (grdraw (car pts) (cadr pts) -1 1) (setq pts (cdr pts)))
)
;;; 첫 점 p 다음 점들 받기 → (점목록 닫힘) / nil (점이 하나뿐)
;;;   다음 점 … [닫기(C) = 셋 이상일 때 / 되돌리기(U)] Enter = 그리기
(defun ed:SWD:getpath (p / pts run q cl)
  (setq pts (list p) run T)
  (while run
    (if (cddr pts) (initget "C U") (initget "U"))
    (setq q (getpoint (car pts)
                      (if (cddr pts)
                        "\n[ED_SWD] 다음 점 [닫기(C)/되돌리기(U)] <그리기>: "
                        "\n[ED_SWD] 다음 점 [되돌리기(U)] <그리기>: ")))
    (cond
      ((null q) (setq run nil))
      ((= q "U") (setq pts (cdr pts)) (if (null pts) (setq run nil)) (ed:SWD:show pts))
      ((= q "C") (setq cl T run nil))
      ((< (distance (ed:SWD:2d q) (ed:SWD:2d (car pts))) 1e-6) (ed:c1:say "[ED_SWD] 앞 점과 같은 점입니다."))
      ((and (cdr pts) (ed:SWD:back-p (cadr pts) (car pts) q))
       (ed:c1:say "[ED_SWD] 벽이 같은 줄 위에서 되돌아갑니다 (180도 꺾임) — 다른 점을 찍으세요."))
      (T (grdraw (car pts) q -1 1) (setq pts (cons q pts)))))
  (redraw)
  (if (cdr pts) (list (reverse pts) cl))
)

;;; ---------- ED_SWD 명령 ----------
;;; 기본 = 점 찍기(시작점 → 다음 점 … Enter = 그 벽), L = 기준선(선·폴리선) 하나 선택, S = 대화창, Enter = 끝
(defun ed:SWD:loop (cfg / run p r segs pth sp res cnt lk)
  (setq run T cnt 0)
  (ed:c1:say (strcat "[ED_SWD] " (ed:SWD:brief cfg)))
  (while run
    (setq segs nil pth nil ed:SWD:*arc* 0)
    (initget "L S")
    (setq p (getpoint "\n[ED_SWD] 시작점 또는 [선 선택(L)/설정(S)] <끝>: "))
    (cond
      ((null p) (setq run nil))
      ((= p "S")
       (if (setq res (ed:SWD:ask cfg)) (setq cfg res))
       (ed:c1:say (strcat "[ED_SWD] " (ed:SWD:brief cfg))))
      ((ed:SWD:chk cfg) (ed:c1:say (strcat "[ED_SWD] " (ed:SWD:brief cfg))))
      ((setq lk (ed:SWD:locked))
       (ed:c1:say (strcat "[ED_SWD] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
      ((= p "L")
       (setq r (ed:SWD:pick "\n[ED_SWD] 기준선(선·폴리선) 선택 <돌아가기>: " nil))
       (cond
         ((= r 'empty) (ed:c1:say "[ED_SWD] 선택한 객체가 없습니다."))
         ((and r (listp r))
          (if (null (setq segs (ed:SWD:segs (car r))))
            (ed:c1:say "[ED_SWD] 선(LINE)·폴리선의 직선 구간만 기준선으로 씁니다.")))))
      (T (setq pth (ed:SWD:getpath p))))
    (if (or segs pth)
      (progn
        (setq sp (if (ed:SWD:one-p cfg) (getpoint "\n[ED_SWD] 스터드를 놓을 쪽 찍기: ")))
        (setq res (if pth (ed:SWD:make-path cfg (car pth) (cadr pth) sp T) (ed:SWD:make cfg segs sp nil)))
        (if (= (type res) 'STR)
          (ed:c1:say (strcat "[ED_SWD] 그리지 않았습니다: " res))
          (progn
            (setq cnt (1+ cnt))
            (ed:c1:say (strcat "[ED_SWD] " (ed:SWD:info cfg res))))))))
  cnt
)

(defun c:ED_SWD (/ *error* st cfg n)
  (defun *error* (msg)
    (setq ed:SWD:*tmp* (ed:c1:dcl-delete ed:SWD:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SWD] 오류: " msg)))
    (princ))
  (if (not (ed:SWD:ucs-ok))
    (ed:c1:say "[ED_SWD] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      ;; 명령을 실행하면 대화창 없이 기억 값으로 바로 두 점 그리기 (설정은 S)
      (setq cfg (ed:SWD:fix (ed:c1:cfg-load "ED_SWD" ed:SWD:*def*) ed:SWD:*kinds*)
            n (ed:SWD:loop cfg))
      (setq st (ed:c1:end st))
      (ed:c1:report "ED_SWD" n 0 0)))
  (princ)
)

(prompt "\n[ED] 스터드 벽 그리기 로드 완료 — 명령: ED_SWD")
(princ)
