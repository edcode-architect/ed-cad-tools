;;;@ID        ED_AW
;;;@이름      건축 벽 그리기
;;;@분류      Architecture
;;;@명령      ED_AW
;;;@유형      B
;;;@버전      0.2.15
;;;@기준버전  0.2.14
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.15 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.14 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.13 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.12 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.11 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.10 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) · 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.2.9 외벽 종류에 구조 종류·구조 두께 칸 - 외벽 구조벽을 200 고정이 아니라 종류마다 지정(기본 콘크리트 200), 종류 목록 줄에 '콘크리트 200' 표시, 입력 칸을 두 줄로 놓아 대화창 가로를 줄임 (관리자 화면 검토 2026-12-06). 구조벽 레이어는 COL 그대로. 옛 종류 기록은 콘크리트 200 으로 읽음 (공통 벽 정의 WL 7칸 기록, AI·AF 와 함께, 관리자 2026-12-06) / 0.2.8 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.7 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.6 [선 골라 그리기]에서 끝점이 맞닿은 선·열린 폴리선을 하나의 길로 이어 그림 - 전에는 선마다 따로 그려 선 방향에 따라 단열재가 실내 쪽에 생기고 모서리가 이어지지 않았음. 이은 길은 둘러싼 쪽이 실내(기준선 왼쪽 면 = 실내 면), 바깥은 자동, 한 점에 끝이 셋 이상이면 끊음 (관리자 2026-11-16) / 0.2.5 대화창의 'BATTING 축척 기준' 칸을 없앰 - BATTING 크기는 단열 두께·LTSCALE 로 자동(공통 값 0.05 그대로), 안내 한 줄로 (AI 0.2.5 와 함께, 관리자 2026-11-16) / 0.2.4 대화창에서 외벽 단열재 모양(곡선/BATTING)·BATTING 축척 기준을 선택 (AF·AI 와 같은 공통 설정 ED_WALL ins·bs), 칸 값이 잘못이면 창을 닫지 않고 안내 (관리자 2026-11-16, 0.2.3 화면 확인 뒤) / 0.2.3 외벽을 종류 구성대로 모두 그림 - 단열재(INS, 곡선/BATTING 공통 설정, 모서리는 AI 규칙)·단열 경계(ISL)·마감 안쪽 선(T−마감, 종류 레이어) 추가 (전에는 구조 양면과 최외부 선만 그려 단열·마감 두께가 보이지 않았음) · 내부 마감선(FIN) 옵션과 두께 칸 (외벽 실내 쪽 · 내벽 양쪽, 기본 끔·25) · '외벽 끝에서 최외부 마감선 닫기' → '벽 끝단 닫기': 구조벽 끝막음도 함께 닫고 열며 내벽에도 씀 (관리자 2026-11-16) / 0.2.2 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.2.1 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.2.0 대화창(B형)으로 바꿈 — 외벽/내벽 구분, 종류 목록 추가·수정·삭제, 내벽 종류(칸막이 포함), 중심선 기본 끔 (결정 31·42·45·46)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 대화창에서 벽 종류를 고르고(추가·수정·삭제), 점을 찍거나 선·폴리선을 골라 그 길을 따라 벽을 그립니다.
;;; 사용법 : ED_AW → 대화창 → [점 찍어 그리기] → 시작점 → 다음 점 … (C = 닫기, U = 되돌리기) → Enter = 그 벽
;;;          → 다음 시작점 또는 [설정(S) = 대화창 다시 / 선 고르기(L)] → Enter = 끝
;;;          [선 골라 그리기] = 고른 선·폴리선(직선만)을 기준선으로 같은 벽 (원본은 그대로)
;;;          끝점이 맞닿은 여러 선은 한 벽으로 이어 그림 (모서리 맞춤, 바깥 = 둘러싼 반대쪽 자동, 0.2.6)
;;; 외벽   : 구조 양면(COL, 외벽 종류의 구조 두께 — 기본 콘크리트 200) + 구조벽 바깥면에서 INS(단열재)·ISL(단열 i) · 마감 안쪽 선(T−마감, 종류 레이어) · 최외부 마감선(T, 종류 레이어)
;;;          창 옆 마감 감기·창대선은 AF
;;; 내벽   : 종류(이름·두께·레이어)의 두 면 (+ 끝막음). 기본 종류 RC 200(COL) · 칸막이 100(WAL)
;;; 단열재 : 곡선 폴리선(기본) / BATTING 선종류 — 대화창에서 선택 (AF·AI 공통 설정). BATTING 크기는 단열 두께·LTSCALE 로 자동
;;; 내부 마감: FIN, 실내 면에서 두께(기본 25) 안쪽 — 외벽 실내 쪽 · 내벽 양쪽 (대화창에서 켬, 기본 끔)
;;; 끝단   : 벽 끝단 닫기 켬 = 열린 끝에 구조벽 끝막음 + (외벽) 콘크리트 바깥면 ~ 최외부 선 끝막음, 끔 = 둘 다 열어 둠
;;; 기준선 : 중심 / 왼쪽 면 / 오른쪽 면 (진행 방향 기준). 바깥: 열린 외벽은 왼쪽·오른쪽 설정, 닫힌 벽은 자동
;;; 중심선 : CEN 레이어, 기본 끔 (대화창에서 켬)
;;; 모서리 : 한 번에 그린 꺾인 곳은 서로 맞춰 정리, 열린 끝은 끝막음. T자·십자는 다음 판
;;; 레이어 : COL(없으면 2번색) · CEN·WAL·그 밖의 이름(없으면 7번색), 있으면 색 그대로, 객체 ByLayer
;;; 기억   : 구분, 기준선, 바깥, 중심선, 벽 끝단 닫기, 내부 마감선·두께 / 외벽·내벽 종류는 공통(ED_WALL)
;;;          [종료]를 누르면 대화창에서 바꾼 내용(종류 목록 포함)을 저장하지 않습니다
;;; 대화창 철칙: 버튼에서는 값만 읽고, 그리기는 창이 닫힌 뒤에 합니다 (지침 4.2)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·AW·AI·AF가, [공통 벽 정의 WL]은 ED_AW·AI·AF가 같은 코드입니다.
;;; 고칠 때는 함께 고칩니다. (ED_AF 0.1.3 은 개발 보류 중이라 옛 WL 그대로 — 결정 41)
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:AW: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_AW — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:AW:*scl-def* '(("scl" . "100")))

(defun ed:AW:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:AW:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:AW:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:AW:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:AW:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:AW:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:AW:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:AW:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:AW:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:AW:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:AW:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:AW:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:AW:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:AW:scl () (ed:AW:num (ed:c1:cfg-load "ED_QE" ed:AW:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:AW:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:AW:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:AW:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:AW:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AW:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:AW:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:AW:3 p)) (cons 11 (ed:AW:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:AW:read-ang (a)
  (setq a (rem a (* 2 pi)))
  (if (< a 0) (setq a (+ a (* 2 pi))))
  (cond ((> a (+ (* 1.5 pi) 1e-9)) (- a (* 2 pi)))
        ((> a (+ (* 0.5 pi) 1e-9)) (- a pi))
        (T a))
)
;;; ---------- [건축 그리기 공통 AX 끝] ----------

;;; ---------- [공통 벽 정의 WL] ED_AW·AI·AF 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-1 (결정 2·6·9·20)
;;;  · 실내 마감 25(FIN)은 고정 (결정 2). 구조벽 레이어는 COL
;;;  · 외벽 종류(이름·전체 두께 T·단열 두께 i·최외부 마감 두께 f·외부 마감 레이어·구조 종류·구조 두께)를 여러 개 저장, 지금 쓰는 종류 하나
;;;      구조 종류·두께 (2026-12-06): 이름은 글자(기본 콘크리트), 두께 기본 200. 옛 기록(5칸)은 콘크리트 200
;;;      저장할 때 콘크리트 200 이면 옛 5칸 그대로 (구조 칸을 모르는 옛 판도 읽게), 다르면 7칸
;;;      콘크리트 바깥면 0 → INS ~ i: ISL → 공간 g = T−i−f → (f>0) T−f: 마감 안쪽 WAL → T: 최외부 마감선
;;;  · 단열 표현: 곡선 폴리선(기본, ISL.dxf 모양 — 묶음 5 검토 결정 8) / BATTING 선종류 (결정 9) + BATTING 축척 기준 설정
;;;  설정 파일 ED_WALL.txt (AW·AI·AF 가 함께 씀, 모두 기억함)
;;;    types = 이름,T,i,f,레이어[,구조종류,구조두께];…   cur = 지금 쓰는 종류 이름
;;;    itypes = 내벽 종류 이름,두께,레이어;…   icur = 지금 쓰는 내벽 종류 이름 (ED_AW 0.2.0, 결정 45)
;;;      비어 있으면 기본 RC 200(COL) · 칸막이(WAL, 두께 = part)
;;;    part = 칸막이 두께 (마감선 명령 AF 가 칸막이를 알아보는 값) · ins = c 곡선 / b BATTING
;;;    bs = BATTING 축척 기준: LTSCALE 100 에서 두께 100mm 일 때의 객체 선종류 축척 (기본 0.05, 결정 35)
;;;    (옛 bh = BATTING 기준 높이는 읽지 않음 — 0.1 처럼 축척 값을 넣어 200배 커진 사례, 결정 39)
(setq ed:AW:*wall-def* '(("types" . "기본,150,125,0,WAL") ("cur" . "기본") ("part" . "100") ("ins" . "c") ("bs" . "0.05") ("itypes" . "") ("icur" . "")))
;;; 고정값 (결정 2·6·16)
(setq ed:AW:*st* 200.0)
;;; 외벽 구조 종류 기본 이름 (구조 두께 기본은 *st*)
(setq ed:AW:*sk* "콘크리트")
(setq ed:AW:*fin* 25.0)
;;; 레이어 이름과 새로 만들 때의 색 (있으면 색을 건드리지 않음). WAL·FIN·CEN 은 색을 정하지 않음 → 7
(setq ed:AW:*lays* '(("COL" . 2) ("WAL" . 7) ("CEN" . 7) ("INS" . 6) ("ISL" . 6) ("FIN" . 7)))
;;; acadltiso.lin BATTING 무늬 길이 = 정의 합계 .00254+2.54+5.08+2.54 = 10.16254 (사전 시험 P2-b 원문에서 계산)
;;;  — 다른 파일(인치)로 불러온 BATTING 은 이 비율로 맞춤. 로그 표시값(10.1625)을 옮기지 않음 (지침 후보 4)
(setq ed:AW:*batt-len* 10.16254)
;;; 단열재 모양 비율 (ISL.dxf, 두께 T 기준): 간격 · 원호 반지름 · 원호 볼록 값 (tan(212.86°/4))
(setq ed:AW:*batt-p* 0.4)
(setq ed:AW:*batt-r* 0.185)
(setq ed:AW:*batt-b* 1.3374)
;;; 날카로운 모서리 한도: 꺾인 점이 원래 점에서 (두께 × 이 배수)보다 멀어지면 그리지 않음
(setq ed:AW:*miter* 20.0)
;;; 여러 선 잇기 (0.2.6): 끝점끼리 이 거리(도면 단위) 안이면 맞닿은 것으로 보고 한 벽으로 이음
(setq ed:AW:*jt* 1.0)

;;; ---------- 설정 ----------
(defun ed:AW:wcfg () (ed:c1:cfg-load "ED_WALL" ed:AW:*wall-def*))
(defun ed:AW:wsave (w) (ed:c1:cfg-save "ED_WALL" w) w)
;;; 숫자 문자열 → 0 이상 숫자 / nil
(defun ed:AW:n0 (s / v) (setq v (if s (distof s 2))) (if (and v (>= v 0)) v))
;;; 외벽 종류 목록 → ((이름 T i f 레이어 구조종류 구조두께) …), 잘못된 기록은 뺌
;;;  5칸(옛 기록) = 구조 콘크리트 200 / 7칸 = 구조 종류(빈칸이면 콘크리트)·구조 두께(0 보다 큰 숫자, 아니면 기록을 뺌)
(defun ed:AW:types (w / out rec fs sk ss)
  (foreach rec (ed:AW:split (ed:c1:cfg-get w "types") ";")
    (setq fs (ed:AW:split rec ",")
          sk (if (= (length fs) 7) (vl-string-trim " " (nth 5 fs)) "")
          ss (if (= (length fs) 7) (ed:AW:n0 (nth 6 fs)) ed:AW:*st*))
    (if (and (member (length fs) '(5 7)) (/= (car fs) "") ss (> ss 0)
             (ed:AW:type-ok (ed:AW:n0 (nth 1 fs)) (ed:AW:n0 (nth 2 fs)) (ed:AW:n0 (nth 3 fs))))
      (setq out (cons (list (car fs) (ed:AW:n0 (nth 1 fs)) (ed:AW:n0 (nth 2 fs)) (ed:AW:n0 (nth 3 fs))
                            (if (= (nth 4 fs) "") "WAL" (nth 4 fs))
                            (if (= sk "") ed:AW:*sk* sk) (float ss))
                      out))))
  (if out (reverse out) (list (list "기본" 150.0 125.0 0.0 "WAL" ed:AW:*sk* ed:AW:*st*)))
)
;;; 외벽 구성 검사 (결정 20): T > 0, 단열 + 마감 ≤ T → 공간 g = T − i − f ≥ 0
(defun ed:AW:type-ok (tt ii ff) (and tt ii ff (> tt 0) (<= (+ ii ff) (+ tt 1e-9))))
;;;  구조가 기본(콘크리트 200)이면 옛 5칸, 아니면 7칸
(defun ed:AW:types-str (lst)
  (ed:AW:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AW:str (cadr x)) "," (ed:AW:str (caddr x)) ","
                                          (ed:AW:str (cadddr x)) "," (nth 4 x)
                                          (if (and (or (null (nth 5 x)) (= (nth 5 x) ed:AW:*sk*))
                                                   (or (null (nth 6 x)) (equal (nth 6 x) ed:AW:*st* 1e-9)))
                                            ""
                                            (strcat "," (ed:AW:tsk x) "," (ed:AW:str (ed:AW:tss x))))))
                     lst)
             ";")
)
;;; 외벽 종류의 구조 종류 이름·구조 두께 (5칸 목록이면 기본)
(defun ed:AW:tsk (ty) (cond ((nth 5 ty)) (T ed:AW:*sk*)))
(defun ed:AW:tss (ty) (cond ((nth 6 ty)) (T ed:AW:*st*)))
;;; 외벽 구조 두께 목록 (같은 값 한 번, 기본 200 늘 포함) — AF 가 콘크리트 띠·끝막음을 알아보는 두께
(defun ed:AW:sts (w / out)
  (foreach x (cons ed:AW:*st* (mapcar 'ed:AW:tss (ed:AW:types w)))
    (if (not (vl-some '(lambda (y) (equal x y 1e-6)) out)) (setq out (cons x out))))
  (reverse out)
)
;;; 지금 쓰는 종류 (없으면 첫째)
(defun ed:AW:cur (w / lst)
  (setq lst (ed:AW:types w))
  (cond ((assoc (ed:c1:cfg-get w "cur") lst)) (T (car lst)))
)
(defun ed:AW:type-s (ty)
  (strcat (car ty) " " (ed:AW:tsk ty) " " (ed:AW:str (ed:AW:tss ty))
          " T" (ed:AW:str (cadr ty)) " 단열" (ed:AW:str (caddr ty)) " 마감" (ed:AW:str (cadddr ty)))
)
;;; 내벽 종류 목록 → ((이름 두께 레이어) …), 잘못된 기록은 뺌. 하나도 없으면 기본 2종 (결정 45)
(defun ed:AW:itypes (w / out rec fs th)
  (foreach rec (ed:AW:split (ed:c1:cfg-get w "itypes") ";")
    (setq fs (ed:AW:split rec ","))
    (if (and (= (length fs) 3) (/= (car fs) "") (setq th (ed:AW:n0 (cadr fs))) (> th 0))
      (setq out (cons (list (car fs) th (if (= (caddr fs) "") "COL" (caddr fs))) out))))
  (if out
    (reverse out)
    (list (list "RC" ed:AW:*st* "COL") (list "칸막이" (ed:AW:num w "part" 100.0) "WAL")))
)
(defun ed:AW:itypes-str (lst)
  (ed:AW:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AW:str (cadr x)) "," (caddr x))) lst) ";")
)
;;; 지금 쓰는 내벽 종류 (없으면 첫째)
(defun ed:AW:icur (w / lst)
  (setq lst (ed:AW:itypes w))
  (cond ((assoc (ed:c1:cfg-get w "icur") lst)) (T (car lst)))
)
(defun ed:AW:itype-s (ty) (strcat (car ty) " " (ed:AW:str (cadr ty)) " " (caddr ty)))
(defun ed:AW:split (s sep / out pos)
  (if (null s) (setq s ""))
  (while (setq pos (vl-string-search sep s))
    (setq out (cons (substr s 1 pos) out) s (substr s (+ pos 1 (strlen sep)))))
  (reverse (cons s out))
)
(defun ed:AW:join (lst sep / out)
  (setq out "")
  (foreach x lst (setq out (if (= out "") x (strcat out sep x))))
  out
)

;;; ---------- 레이어 ----------
;;; 레이어 이름 (없으면 정한 색으로 만듦, 있으면 그대로)
(defun ed:AW:mklay (nm / ly col)
  (setq col (cond ((cdr (assoc (strcase nm) ed:AW:*lays*))) (T 7)))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AW:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)

;;; ---------- 길 (점 목록) 계산 ----------
(defun ed:AW:v- (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:AW:unit2 (a b / d)
  (setq d (distance (list (car a) (cadr a)) (list (car b) (cadr b))))
  (if (> d 1e-9) (list (/ (- (car b) (car a)) d) (/ (- (cadr b) (cadr a)) d)))
)
(defun ed:AW:cross2 (u v) (- (* (car u) (cadr v)) (* (cadr u) (car v))))
(defun ed:AW:dot2 (u v) (+ (* (car u) (car v)) (* (cadr u) (cadr v))))
;;; 점 + 벡터 × 거리 (z 는 점의 것)
(defun ed:AW:mv (p v d) (list (+ (car p) (* d (car v))) (+ (cadr p) (* d (cadr v))) (if (caddr p) (caddr p) 0.0)))
;;; 진행 방향 왼쪽 법선
(defun ed:AW:left (u) (list (- (cadr u)) (car u)))

;;; 점 목록 정리 → 점 목록 / 안내 문자열
;;;  겹친 점·한 줄 위 가운데 점을 빼고, 되돌아가는 꺾임(180도)이 있으면 안내
(defun ed:AW:clean (pts cl / out p u v n i a b c bad go)
  (foreach p pts
    (if (or (null out) (> (distance (list (car p) (cadr p)) (list (car (car out)) (cadr (car out)))) 1e-6))
      (setq out (cons (ed:AW:3 p) out))))
  (setq out (reverse out))
  (if (and cl (> (length out) 1) (< (distance (car out) (last out)) 1e-6)) (setq out (reverse (cdr (reverse out)))))
  ;; 한 줄 위 가운데 점 빼기 (바뀌지 않을 때까지)
  (setq go T)
  (while go
    (setq go nil n (length out) i 0)
    (while (and (not go) (< i n) (> n 2))
      (if (or cl (and (> i 0) (< i (1- n))))
        (progn
          (setq a (nth (rem (+ i n -1) n) out) b (nth i out) c (nth (rem (1+ i) n) out)
                u (ed:AW:unit2 a b) v (ed:AW:unit2 b c))
          (cond
            ((or (null u) (null v)) nil)
            ((< (abs (ed:AW:cross2 u v)) 1e-9)
              (if (< (ed:AW:dot2 u v) 0) (setq bad T))
              (setq out (vl-remove-if '(lambda (x) (eq x b)) out) go T)))))
      (setq i (1+ i))))
  (cond
    (bad "벽이 같은 줄 위에서 되돌아갑니다 (180도 꺾임).")
    ((and cl (< (length out) 3)) "닫힌 벽은 꺾인 점이 3개 이상이어야 합니다.")
    ((< (length out) 2) "점이 2개 이상이어야 합니다.")
    (T out))
)
;;; 닫힌 길의 넓이 부호 (양수 = 시계 반대 방향)
(defun ed:AW:area2 (pts / s i n a b)
  (setq s 0.0 n (length pts) i 0)
  (while (< i n)
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts) s (+ s (- (* (car a) (cadr b)) (* (car b) (cadr a)))) i (1+ i)))
  (/ s 2.0)
)
;;; 길을 왼쪽으로 d 만큼 띄운 점 목록 (꺾인 곳은 두 띄운 선의 교점) → 점 목록 / nil(너무 뾰족함)
(defun ed:AW:offp (pts cl d / n m k us i pa ua ub q out bad)
  (setq n (length pts) m (if cl n (1- n)) k 0)
  (while (< k m)
    (setq us (cons (ed:AW:unit2 (nth k pts) (nth (rem (1+ k) n) pts)) us) k (1+ k)))
  (setq us (reverse us) i 0)
  (while (< i n)
    (setq pa (nth i pts))
    (cond
      ((and (not cl) (= i 0)) (setq q (ed:AW:mv pa (ed:AW:left (car us)) d)))
      ((and (not cl) (= i (1- n))) (setq q (ed:AW:mv pa (ed:AW:left (last us)) d)))
      (T
        (setq ua (nth (rem (+ i m -1) m) us) ub (nth i us)
              q (inters (ed:AW:mv pa (ed:AW:left ua) d) (ed:AW:mv (ed:AW:mv pa ua -1.0) (ed:AW:left ua) d)
                        (ed:AW:mv pa (ed:AW:left ub) d) (ed:AW:mv (ed:AW:mv pa ub 1.0) (ed:AW:left ub) d) nil))
        (if q (setq q (list (car q) (cadr q) (caddr pa))) (setq q (ed:AW:mv pa (ed:AW:left ub) d)))
        (if (> (distance (list (car q) (cadr q)) (list (car pa) (cadr pa))) (* ed:AW:*miter* (max 1.0 (abs d))))
          (setq bad T))))
    (setq out (cons q out) i (1+ i)))
  (if (not bad) (reverse out))
)
;;; 점 목록을 잇는 선들 (닫힌 길은 마지막→처음까지) → 객체 목록
(defun ed:AW:lines (pts cl lay / n i out e)
  (setq n (length pts) i 0)
  (while (< i (if cl n (1- n)))
    (if (setq e (ed:AW:line (nth i pts) (nth (rem (1+ i) n) pts) lay)) (setq out (cons e out)))
    (setq i (1+ i)))
  (reverse out)
)

;;; ---------- 단열재 (AI·AF 같은 엔진) ----------
;;; BATTING 선종류 준비 → T / nil. 이미 있으면 다시 불러오지 않음 (다시 부르면 '중복 레코드' 오류, P2-d)
(defun ed:AW:batt-load (/ f)
  (if (not (tblsearch "LTYPE" "BATTING"))
    (progn
      (setq f (cond ((findfile "acadltiso.lin")) ((findfile "acadiso.lin")) ((findfile "acadlt.lin")) ((findfile "acad.lin")) ((findfile "iso.lin")) ((findfile "default.lin"))
                    ((and (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (findfile "gcadiso.lin")))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if f (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:AW:doc)) "BATTING" f)))))
  (if (tblsearch "LTYPE" "BATTING") T)
)
;;; BATTING 객체 선종류 축척 = 기준 축척 × (두께 ÷ 100) × (100 ÷ LTSCALE) × (표준 무늬 길이 ÷ 불러온 무늬 길이)
;;;  기준 축척(bs) = LTSCALE 100 에서 두께 100mm 일 때의 축척 (기본 0.05, 결정 35). 예) 두께 125·LTSCALE 100 → 0.0625
;;;  무늬 길이 비: 다른 파일(인치)로 불러온 BATTING 도 같은 폭이 되게 맞춤 (acadltiso.lin 이면 1)
(defun ed:AW:batt-scale (tt w / lt len bs)
  (setq lt (tblsearch "LTYPE" "BATTING") len (if lt (cdr (assoc 40 lt)))
        bs (ed:AW:num w "bs" 0.05))
  (if (and len (> len 1e-9)) (setq bs (* bs (/ ed:AW:*batt-len* len))))
  (/ (* bs tt) (max 1e-9 (getvar "LTSCALE")))
)
;;; 단열재 모양 (ISL.dxf 기준, 묶음 5 검토 결정 8) — 두께 T 하나로 모두 정해짐
;;;  간격 p = 0.4T · 원호 반지름 r = 0.185T · 원호 볼록 값 b = 1.3374 (원호 각 212.86°)
;;;  띠 좌표 (길이 x, 두께 y: 0 = 기준 면, T = 다른 면): 위 꼭짓점 높이 T − s, 아래 s (s = 원호 처짐)
;;;  한 주기 4점: (x, 위) → 사선 뒤로 → (x − dx, 아래) 아래 원호 → (x − dx + c, 아래) → 사선 뒤로 → (x − 2dx + c, 위) 위 원호 → (x + p, 위)
;;;  시작 = 띠 시작의 위 꼭대기 (0, T) 에서 반 원호, 끝 = 띠 끝 x 에서 자름 (잘린 원호 볼록 값 다시 계산)
(defun ed:AW:tan (a) (/ (sin a) (cos a)))
;;; 띠 좌표 원호 a→b (볼록 bul) 가 x = lx 를 넘으면 처음 넘는 곳에서 자름 → (새 볼록 값 (자른 점)) / nil (넘지 않음)
(defun ed:AW:arc-cut (a b bul lx / th ch sg r h ux uy cx cy a0 k d best ph)
  (setq a (list (car a) (cadr a)) b (list (car b) (cadr b))
        th (* 4.0 (atan bul)) ch (distance a b) sg (if (> bul 0) 1.0 -1.0)
        r (/ ch (* 2.0 (sin (/ (abs th) 2.0)))) h (* r (cos (/ th 2.0)))
        ux (/ (- (car b) (car a)) ch) uy (/ (- (cadr b) (cadr a)) ch)
        cx (- (/ (+ (car a) (car b)) 2.0) (* uy h sg)) cy (+ (/ (+ (cadr a) (cadr b)) 2.0) (* ux h sg)))
  (if (and (> (+ cx r) (+ lx 1e-9)) (<= (abs (setq k (/ (- lx cx) r))) 1.0))
    (progn
      (setq a0 (atan (- (cadr a) cy) (- (car a) cx)) d (atan (sqrt (max 0.0 (- 1.0 (* k k)))) k))
      ;; x = lx 인 두 각 (±d) 중 시작에서 원호 방향으로 먼저 닿는 것
      (foreach ph (list d (- d))
        (setq ph (* sg (- ph a0)))
        (while (< ph 0.0) (setq ph (+ ph (* 2.0 pi))))
        (while (>= ph (* 2.0 pi)) (setq ph (- ph (* 2.0 pi))))
        (if (and (> ph 1e-9) (<= ph (+ (abs th) 1e-9)) (or (null best) (< ph best))) (setq best ph)))
      (if best
        (progn
          (setq ph (+ a0 (* sg best)))
          (list (* sg (ed:AW:tan (/ best 4.0))) (list (+ cx (* r (cos ph))) (+ cy (* r (sin ph)))))))))
)
;;; 단열재 꼭짓점·볼록 값: p q = 기준 면 위 두 점, nv = 다른 면 쪽 단위 법선, tt = 두께 → ((점 …) (bulge …))
(defun ed:AW:batt (p q nv tt / u L bb th r pp c s dx yt yb v x out a b bul cut done k sgn)
  (setq u (ed:AW:unit2 p q) L (distance (list (car p) (cadr p)) (list (car q) (cadr q)))
        bb ed:AW:*batt-b* th (* 4.0 (atan bb)) r (* ed:AW:*batt-r* tt) pp (* ed:AW:*batt-p* tt)
        c (* 2.0 r (sin (/ th 2.0))) s (* r (- 1.0 (cos (/ th 2.0)))) dx (- c (/ pp 2.0)) yt (- tt s) yb s
        v (list (list (/ c 2.0) yt 0.0) (list 0.0 tt (- (ed:AW:tan (/ th 8.0))))) x (/ c 2.0))
  ;; 띠 끝보다 조금 더 (2T) 만들어 두고 끝에서 자름 (v 는 거꾸로 쌓음)
  (while (< x (+ L (* 2.0 tt)))
    (setq v (append (list (list (+ x pp) yt 0.0) (list (+ (- x (* 2.0 dx)) c) yt (- bb))
                          (list (+ (- x dx) c) yb 0.0) (list (- x dx) yb bb))
                    v)
          x (+ x pp)))
  (setq v (reverse v) out (list (car v)) v (cdr v))
  (while (and v (not done))
    (setq a (car out) b (car v) bul (caddr a))
    (cond
      ((< (abs bul) 1e-12)
        (if (<= (car b) (+ L 1e-9))
          (setq out (cons b out))
          (setq k (/ (- L (car a)) (- (car b) (car a)))
                out (cons (list L (+ (cadr a) (* k (- (cadr b) (cadr a)))) 0.0) out) done T)))
      ((setq cut (ed:AW:arc-cut a b bul L))
        (setq out (cons (list (car (cadr cut)) (cadr (cadr cut)) 0.0) (cons (list (car a) (cadr a) (car cut)) (cdr out))) done T))
      (T (setq out (cons b out))))
    (setq v (cdr v)))
  ;; 볼록 값의 부호는 도면 기준 (시계 반대 = +). nv 가 진행 방향 오른쪽이면 띠 좌표가 뒤집히므로 부호를 바꿈
  (setq out (reverse out) sgn (if (< (ed:AW:cross2 u nv) 0) -1.0 1.0))
  (list (mapcar '(lambda (e) (ed:AW:mv (ed:AW:mv p u (car e)) nv (cadr e))) out) (mapcar '(lambda (e) (* sgn (caddr e))) out))
)
;;; 단열재 그리기 (INS) → (객체 방식) 방식 = "c" 곡선(ed:AW:batt 모양) / "b" BATTING / nil 실패
;;;  BATTING 을 불러오지 못하면 곡선으로 그리고 방식 "c!" 를 돌려줌
(defun ed:AW:ins (p q nv tt w / lay sty wv e mid1 mid2)
  (setq lay (ed:AW:mklay "INS") sty (ed:c1:cfg-get w "ins"))
  (if (and (= sty "b") (not (ed:AW:batt-load))) (setq sty "c!"))
  (if (= sty "b")
    (progn
      ;; BATTING: 띠 가운데 선 하나, 객체 선종류 BATTING (곡선 폴리선이 같은 레이어에 있어 레이어 선종류로 정할 수 없음)
      (setq mid1 (ed:AW:mv p nv (/ tt 2.0)) mid2 (ed:AW:mv q nv (/ tt 2.0))
            e (entmakex (list '(0 . "LINE") (cons 8 lay) '(6 . "BATTING") (cons 48 (ed:AW:batt-scale tt w))
                              (cons 10 (ed:AW:3 mid1)) (cons 11 (ed:AW:3 mid2))))))
    (progn
      (setq wv (ed:AW:batt p q nv tt)
            e (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                                      (cons 90 (length (car wv))) '(70 . 0) (cons 38 (caddr (ed:AW:3 p))))
                                (apply 'append (mapcar '(lambda (a b) (list (list 10 (car a) (cadr a)) (cons 42 b)))
                                                       (car wv) (cadr wv))))))))
  (if e (list e (if (= sty "b") "b" sty)))
)
;;; ---------- [공통 벽 정의 WL 끝] ----------

;;; ---------- ED_AW 건축 벽 그리기 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 4-2 (결정 2·6·7·20·31·42·45·46)
;;;  · 명령을 치면 대화창이 먼저 뜸 (결정 46). 창에서 구분·기준선·바깥·종류를 고르고
;;;      [점 찍어 그리기] → 명령창에서 점 / [선 골라 그리기] → 선·폴리선 선택
;;;  · 벽 구분 = 외벽 / 내벽 두 가지 (결정 45). 옛 '칸막이'는 내벽 종류의 하나
;;;      외벽 = 구조 양면(COL, 외벽 종류의 구조 두께 — 기본 200, 0.2.9) + INS·ISL(단열) + 마감 안쪽 선(T−f) + 최외부 마감선(외벽 종류의 레이어, 콘크리트 바깥면에서 T) (0.2.3)
;;;      내벽 = 내벽 종류(이름·두께·레이어)의 두 면 + 끝막음 — 기본 RC 200(COL) · 칸막이 100(WAL)
;;;  · 중심선(CEN)은 기본으로 그리지 않음, 대화창에서 켬 (결정 31)
;;;  · 기준선: 중심 / 왼쪽 면 / 오른쪽 면 (진행 방향 기준)
;;;  · 바깥: 열린 외벽은 진행 방향 왼쪽/오른쪽 (설정), 닫힌 벽은 둘러싼 바깥쪽으로 자동
;;;  · 한 번 그린 길 안의 꺾인 곳(L자)은 서로 맞춰 정리, 열린 끝은 끝막음 (결정 7)
;;;      벽 끝단 닫기(설정, 기본 켬): 구조벽 끝막음 + 외벽은 최외부 마감선도 콘크리트 바깥면까지 닫음. 끄면 둘 다 열림 (0.2.3)
;;;  · T자·십자 만남 정리는 다음 판 (결정 7). 창 옆 마감 감기·창대선·칸막이 접합부 정리는 마감선 명령(AF)이 함
;;;  · 내부 마감선(FIN, 설정 fin·fint): 외벽 실내 쪽 · 내벽 양쪽, 벽 끝에서는 감지 않음 (0.2.3)
;;;  · 대화창 철칙(지침 4.2): 버튼에서는 값만 읽고 바꿈. 그리기·선택·설정 저장은 창이 닫힌 뒤
;;;  설정 ED_AW.txt (모두 기억함): kind 구분 x 외벽 / i 내벽, just 기준 c/l/r, side 바깥 l/r,
;;;       cen 중심선 그리기, endw 벽 끝단 닫기, fin 내부 마감선 그리기, fint 내부 마감 두께, v 설정 판 (2 = 0.2.0)
;;;       외벽 종류(types·cur)·내벽 종류(itypes·icur)는 공통 ED_WALL.txt
;;;  옛 설정(0.1.x, v 없음): kind p(칸막이) → 내벽 + 내벽 종류 중 WAL 레이어 종류, 중심선은 끔으로 한 번 바꿈
(setq ed:AW:*defaults* '(("kind" . "x") ("just" . "c") ("side" . "l") ("cen" . "0") ("endw" . "1") ("v" . "1") ("fin" . "0") ("fint" . "25")))
(setq ed:AW:*rules* '(("kind" "x" "i") ("just" "c" "l" "r") ("side" "l" "r") ("cen" "0" "1") ("endw" "1" "0") ("v" "2") ("fin" "0" "1")))
(setq ed:AW:*col* "COL")
(setq ed:AW:*cen* "CEN")
;;; 미리보기 선 색 (화면 임시 표시)
(setq ed:AW:*pv* 1)
;;; 대화창 임시 파일 (*error* 가 지울 수 있게 전역)
(setq ed:AW:*tmp* nil)

;;; ---------- 설정 ----------
(defun ed:AW:g (al k) (cdr (assoc k al)))
;;; 옛 설정 바꾸기 → (cfg w)  (설정 판 v 가 2 가 아닐 때 한 번)
(defun ed:AW:migrate (cfg w / it)
  (if (/= (ed:c1:cfg-get cfg "v") "2")
    (progn
      (if (= (ed:c1:cfg-get cfg "kind") "p")
        (progn
          (setq cfg (ed:c1:cfg-set cfg "kind" "i"))
          (if (setq it (vl-some '(lambda (x) (if (= (strcase (caddr x)) "WAL") x)) (ed:AW:itypes w)))
            (setq w (ed:c1:cfg-set w "icur" (car it))))))
      (setq cfg (ed:c1:cfg-set cfg "cen" "0")
            cfg (ed:c1:cfg-set cfg "v" "2"))))
  (setq cfg (ed:AW:fix cfg ed:AW:*rules*))
  ;; 내부 마감 두께가 0 이하·숫자 아님이면 기본 25
  (if (not (ed:AW:n0p (ed:c1:cfg-get cfg "fint"))) (setq cfg (ed:c1:cfg-set cfg "fint" (ed:AW:str ed:AW:*fin*))))
  (list cfg w)
)
;;; 0 보다 큰 숫자 문자열 → 숫자 / nil
(defun ed:AW:n0p (s / v) (setq v (if s (ed:AW:n0 (vl-string-trim " " s)))) (if (and v (> v 1e-9)) v))
;;; 내부 마감 두께 (설정, 기본 25)
(defun ed:AW:fint (cfg) (cond ((ed:AW:n0p (ed:c1:cfg-get cfg "fint"))) (T ed:AW:*fin*)))
;;; 지금 설정 한 줄 (명령창 안내)
(defun ed:AW:show (cfg w / k)
  (setq k (ed:c1:cfg-get cfg "kind"))
  (strcat (if (= k "i") (strcat "내벽 " (ed:AW:itype-s (ed:AW:icur w))) (strcat "외벽 " (ed:AW:type-s (ed:AW:cur w))))
          " · 기준 " (cdr (assoc (ed:c1:cfg-get cfg "just") '(("c" . "중심") ("l" . "왼쪽 면") ("r" . "오른쪽 면"))))
          (if (= k "x") (strcat " · 바깥 " (if (= (ed:c1:cfg-get cfg "side") "r") "오른쪽" "왼쪽")) "")
          (if (and (= k "x") (= (ed:c1:cfg-get w "ins") "b")) " · 단열 BATTING" "")
          " · 중심선 " (if (ed:AW:yes-p cfg "cen") "켬" "끔")
          (if (ed:AW:yes-p cfg "fin") (strcat " · 내부 마감 " (ed:AW:str (ed:AW:fint cfg))) "")
          (if (ed:AW:yes-p cfg "endw") "" " · 끝단 열림"))
)

;;; ---------- 종류 목록 계산 (대화창 밖에서도 시험할 수 있게 값만 다룸) ----------
;;; 구분(kd: "x" 외벽 / "i" 내벽)의 종류 목록과 지금 쓰는 종류
(defun ed:AW:tlist (w kd) (if (= kd "i") (ed:AW:itypes w) (ed:AW:types w)))
(defun ed:AW:tcur (w kd) (if (= kd "i") (ed:AW:icur w) (ed:AW:cur w)))
(defun ed:AW:tidx (w kd) (cond ((vl-position (car (ed:AW:tcur w kd)) (mapcar 'car (ed:AW:tlist w kd)))) (T 0)))
;;; 목록 상자 줄 (탭으로 칸 나눔)
(defun ed:AW:titems (w kd)
  (if (= kd "i")
    (mapcar '(lambda (x) (strcat (car x) "\t두께 " (ed:AW:str (cadr x)) "\t" (caddr x))) (ed:AW:itypes w))
    (mapcar '(lambda (x) (strcat (car x) "\t" (ed:AW:tsk x) " " (ed:AW:str (ed:AW:tss x))
                                 "\tT " (ed:AW:str (cadr x)) "\t단열 " (ed:AW:str (caddr x))
                                 "\t마감 " (ed:AW:str (cadddr x)) "\t공간 " (ed:AW:str (- (cadr x) (caddr x) (cadddr x)))
                                 "\t" (nth 4 x)))
            (ed:AW:types w)))
)
;;; 목록 저장 문자열과 지금 종류 이름을 w 에 넣음
(defun ed:AW:tset (w kd lst nm)
  (if (= kd "i")
    (ed:c1:cfg-set (ed:c1:cfg-set w "itypes" (ed:AW:itypes-str lst)) "icur" nm)
    (ed:c1:cfg-set (ed:c1:cfg-set w "types" (ed:AW:types-str lst)) "cur" nm))
)
;;; 빈 칸 = 0 (단열·마감), 아니면 0 이상 숫자 / nil
(defun ed:AW:n0e (s) (if (= (vl-string-trim " " s) "") 0.0 (ed:AW:n0 (vl-string-trim " " s))))
;;; 입력 칸 (이름 T 단열 마감 레이어 [구조종류 구조두께] — 문자열) → 종류 한 개 / 안내 문자열
;;;  외벽 = (이름 T 단열 마감 레이어 구조종류 구조두께), 내벽 = (이름 두께 레이어). 레이어 빈 칸 = 외벽 WAL / 내벽 COL
;;;  구조 칸 (2026-12-06): 빈 칸(또는 칸 없음) = 콘크리트 · 200
(defun ed:AW:trec (kd rec / nm tt ii ff ly sk ss)
  (setq nm (vl-string-trim " " (nth 0 rec)) tt (ed:AW:n0 (vl-string-trim " " (nth 1 rec)))
        ii (ed:AW:n0e (nth 2 rec)) ff (ed:AW:n0e (nth 3 rec)) ly (vl-string-trim " " (nth 4 rec))
        sk (vl-string-trim " " (cond ((nth 5 rec)) (T "")))
        ss (vl-string-trim " " (cond ((nth 6 rec)) (T ""))))
  (if (= ly "") (setq ly (if (= kd "i") ed:AW:*col* "WAL")))
  (if (= sk "") (setq sk ed:AW:*sk*))
  (setq ss (if (= ss "") ed:AW:*st* (ed:AW:n0 ss)))
  (cond
    ((= nm "") "이름을 적으세요.")
    ((or (vl-string-search "," nm) (vl-string-search ";" nm)) "이름에 쉼표(,)·쌍반점(;)은 쓸 수 없습니다.")
    ((not (and tt (> tt 0))) (if (= kd "i") "두께는 0보다 큰 숫자로 적으세요." "전체 두께 T 는 0보다 큰 숫자로 적으세요."))
    ((and (= kd "x") (not (and ii ff))) "단열·마감 두께는 0 이상 숫자로 적으세요 (없으면 0).")
    ((and (= kd "x") (not (ed:AW:type-ok tt ii ff))) "단열 + 마감이 전체 두께 T 보다 큽니다 (공간이 0 미만).")
    ((or (vl-string-search "," ly) (vl-string-search ";" ly) (not (snvalid ly))) "레이어 이름으로 쓸 수 없는 글자가 있습니다.")
    ((= kd "i") (list nm tt ly))
    ((or (vl-string-search "," sk) (vl-string-search ";" sk)) "구조 종류에 쉼표(,)·쌍반점(;)은 쓸 수 없습니다.")
    ((not (and ss (> ss 0))) "구조 두께는 0보다 큰 숫자로 적으세요 (빈 칸 = 200).")
    (T (list nm tt ii ff ly sk (float ss))))
)
;;; 종류 목록 고치기 → (성공 여부 새-w 안내)
;;;  op "C" 고르기 / "A" 추가 / "M" 고친 값으로 바꾸기 / "D" 지우기, idx = 목록에서 고른 번호, rec = 입력 칸
;;;  구분마다 종류가 0개가 되지 않게 마지막 하나는 지우지 않음 (지침 6장 6항 — 빈 목록 상자)
(defun ed:AW:tedit (w kd op idx rec / lst n it new)
  (setq lst (ed:AW:tlist w kd) n (length lst))
  (if (not (and idx (>= idx 0) (< idx n))) (setq idx (ed:AW:tidx w kd)))
  (setq it (nth idx lst))
  (cond
    ((= op "C") (list T (ed:AW:tset w kd lst (car it)) (strcat "[" (car it) "] 종류로 그립니다.")))
    ((= op "D")
      (if (< n 2)
        (list nil w "종류는 하나 이상 있어야 합니다 — 마지막 종류는 지울 수 없습니다.")
        (progn
          (setq lst (vl-remove it lst))
          (list T (ed:AW:tset w kd lst (car (nth (max 0 (1- idx)) lst))) (strcat "[" (car it) "] 종류를 지웠습니다.")))))
    (T
      (setq new (ed:AW:trec kd rec))
      (cond
        ((= (type new) 'STR) (list nil w new))
        ((vl-some '(lambda (x) (and (= (strcase (car x)) (strcase (car new))) (or (= op "A") (not (eq x it))))) lst)
          (list nil w (strcat "같은 이름 [" (car new) "] 이(가) 이미 있습니다.")))
        (T
          (setq lst (if (= op "A") (append lst (list new)) (subst new it lst)))
          (list T (ed:AW:tset w kd lst (car new))
                (strcat "[" (car new) "] " (if (= op "A") "종류를 추가했습니다." "종류를 고쳤습니다.")))))))
)
;;; 입력 칸 아래 안내 (외벽은 공간 = T − 단열 − 마감 을 계산해 보임)
(defun ed:AW:hint (kd rec / tt ii ff)
  (if (= kd "i")
    "내벽: 두께 = 두 면 사이 거리, 레이어 = 두 면·끝막음 선의 레이어"
    (progn
      (setq tt (ed:AW:n0 (vl-string-trim " " (nth 1 rec))) ii (ed:AW:n0e (nth 2 rec)) ff (ed:AW:n0e (nth 3 rec)))
      (if (and tt ii ff)
        (strcat "공간 = T − 단열 − 마감 = " (ed:AW:str (- tt ii ff)) (if (< (- tt ii ff) -1e-9) "  ← 0 미만, 저장 안 됨" ""))
        "외벽: T = 구조벽 바깥면 → 최외부 마감선, 그 안에 단열·마감 (빈 칸 = 0)")))
)

;;; ---------- 대화창 ----------
(setq ed:AW:*dcl*
  '("ed_aw : dialog {"
    "  label = \"건축 벽 그리기 (ED_AW)\";"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"kind\"; label = \"벽 구분\";"
    "      : radio_button { key = \"kx\"; label = \"외벽\"; }"
    "      : radio_button { key = \"ki\"; label = \"내벽\"; }"
    "    }"
    "    : boxed_radio_row {"
    "      key = \"just\"; label = \"기준선 (진행 방향 기준)\";"
    "      : radio_button { key = \"jc\"; label = \"중심\"; }"
    "      : radio_button { key = \"jl\"; label = \"왼쪽 면\"; }"
    "      : radio_button { key = \"jr\"; label = \"오른쪽 면\"; }"
    "    }"
    "  }"
    "  : boxed_radio_row {"
    "    key = \"side\"; label = \"외벽 바깥 쪽 (열린 벽만 - 닫힌 벽은 자동으로 둘러싼 바깥)\";"
    "    : radio_button { key = \"sl\"; label = \"진행 방향 왼쪽\"; }"
    "    : radio_button { key = \"sr\"; label = \"진행 방향 오른쪽\"; }"
    "  }"
    "  : boxed_column {"
    "    label = \"종류 목록 - 선택한 종류로 그립니다\";"
    "    : list_box { key = \"lst\"; height = 7; width = 66; tabs = \"13 26 33 42 50 59\"; }"
    "    : row {"
    "      : edit_box { key = \"nm\"; label = \"이름\"; edit_width = 10; }"
    "      : edit_box { key = \"sk\"; label = \"구조 종류\"; edit_width = 8; }"
    "      : edit_box { key = \"ss\"; label = \"구조 두께\"; edit_width = 5; }"
    "      : edit_box { key = \"ly\"; label = \"레이어\"; edit_width = 7; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"tt\"; label = \"두께 T\"; edit_width = 5; }"
    "      : edit_box { key = \"ii\"; label = \"단열\"; edit_width = 5; }"
    "      : edit_box { key = \"ff\"; label = \"마감\"; edit_width = 5; }"
    "      : button { key = \"add\"; label = \"추가\"; width = 8; fixed_width = true; }"
    "      : button { key = \"mod\"; label = \"수정\"; width = 8; fixed_width = true; }"
    "      : button { key = \"del\"; label = \"삭제\"; width = 8; fixed_width = true; }"
    "    }"
    "    : text { key = \"hint\"; width = 62; }"
    "  }"
    "  : row {"
    "    : toggle { key = \"cen\"; label = \"중심선(CEN) 그리기\"; }"
    "    : toggle { key = \"endw\"; label = \"벽 끝단 닫기 (구조벽·최외부 마감선)\"; }"
    "  }"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"sty\"; label = \"외벽 단열재 모양 (AF·AI 와 같은 설정)\";"
    "      : radio_button { key = \"sc\"; label = \"곡선\"; }"
    "      : radio_button { key = \"sb\"; label = \"BATTING\"; }"
    "    }"
    "    : text { label = \"BATTING 크기는 단열 두께와 LTSCALE 에 맞춰 자동\"; }"
    "  }"
    "  : row {"
    "    : toggle { key = \"fin\"; label = \"내부 마감선(FIN) 그리기 (외벽 실내 쪽 · 내벽 양쪽)\"; }"
    "    : edit_box { key = \"fint\"; label = \"내부 마감 두께\"; edit_width = 6; }"
    "  }"
    "  : text { key = \"msg\"; width = 66; }"
    "  : text { label = \"[종료]: 대화창에서 바꾼 내용(종류 목록 포함)을 저장하지 않습니다.\"; }"
    "  : row {"
    "    : button { key = \"pts\"; label = \"점 찍어 그리기\"; }"
    "    : button { key = \"sel\"; label = \"선 선택해 그리기\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:AW:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 창의 구분·기준선·바깥·켬끔 → cfg
(defun ed:AW:dlg-read (cfg / v)
  (setq cfg (ed:c1:cfg-set cfg "kind" (if (= (get_tile "kind") "ki") "i" "x")))
  (if (member (setq v (get_tile "just")) '("jc" "jl" "jr")) (setq cfg (ed:c1:cfg-set cfg "just" (substr v 2))))
  (if (member (setq v (get_tile "side")) '("sl" "sr")) (setq cfg (ed:c1:cfg-set cfg "side" (substr v 2))))
  (setq cfg (ed:c1:cfg-set cfg "cen" (if (= (get_tile "cen") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "endw" (if (= (get_tile "endw") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "fin" (if (= (get_tile "fin") "1") "1" "0")))
  ;; 내부 마감 두께: 0 보다 큰 숫자일 때만 바꿈 (아니면 전 값 그대로 — 창을 다시 그릴 때 전 값이 보임)
  (if (setq v (ed:AW:n0p (get_tile "fint"))) (setq cfg (ed:c1:cfg-set cfg "fint" (ed:AW:str v))))
  cfg
)
(defun ed:AW:dlg-rec () (mapcar 'get_tile '("nm" "tt" "ii" "ff" "ly" "sk" "ss")))
;;; 단열재 모양 칸(sty "sc"/"sb") → (새 w nil). 0.2.5 부터 BATTING 축척 기준 칸 없음 (크기는 두께·LTSCALE 로 자동, 공통 bs 그대로)
(defun ed:AW:wvals (w sty)
  (list (ed:c1:cfg-set w "ins" (if (= sty "sb") "b" "c")) nil)
)
;;; 입력 칸을 종류 하나의 값으로 채움
(defun ed:AW:fill (kd it)
  (set_tile "nm" (car it))
  (set_tile "tt" (ed:AW:str (cadr it)))
  (set_tile "ii" (if (= kd "i") "" (ed:AW:str (caddr it))))
  (set_tile "ff" (if (= kd "i") "" (ed:AW:str (cadddr it))))
  (set_tile "ly" (if (= kd "i") (caddr it) (nth 4 it)))
  (set_tile "sk" (if (= kd "i") "" (ed:AW:tsk it)))
  (set_tile "ss" (if (= kd "i") "" (ed:AW:str (ed:AW:tss it))))
)
;;; 창 다시 그리기 (타일 값만 바꿈). fill = T 이면 입력 칸을 고른 종류 값으로 채움
(defun ed:AW:render (S fill / cfg w kd idx)
  (setq cfg (ed:AW:g S "cfg") w (ed:AW:g S "w") kd (ed:c1:cfg-get cfg "kind") idx (ed:AW:tidx w kd))
  (set_tile "kind" (if (= kd "i") "ki" "kx"))
  (set_tile "just" (strcat "j" (ed:c1:cfg-get cfg "just")))
  (set_tile "side" (strcat "s" (ed:c1:cfg-get cfg "side")))
  (set_tile "cen" (ed:c1:cfg-get cfg "cen"))
  (set_tile "endw" (ed:c1:cfg-get cfg "endw"))
  (set_tile "fin" (ed:c1:cfg-get cfg "fin"))
  (set_tile "fint" (ed:AW:str (ed:AW:fint cfg)))
  (mode_tile "fint" (if (ed:AW:yes-p cfg "fin") 0 1))
  ;; 단열재 모양 (공통 ED_WALL ins) — 내벽에서는 쓰지 않음
  (set_tile "sty" (if (= (ed:c1:cfg-get w "ins") "b") "sb" "sc"))
  (mode_tile "sc" (if (= kd "i") 1 0))
  (mode_tile "sb" (if (= kd "i") 1 0))
  (ed:AW:set-list "lst" (ed:AW:titems w kd) (itoa idx))
  (if fill (ed:AW:fill kd (nth idx (ed:AW:tlist w kd))))
  ;; 내벽에서는 바깥·단열·마감·구조 칸을 쓰지 않음 (내벽은 두께 칸이 곧 벽 두께, 벽 끝단 닫기·내부 마감선은 내벽도 씀)
  (foreach k '("sl" "sr" "ii" "ff" "sk" "ss") (mode_tile k (if (= kd "i") 1 0)))
  (set_tile "hint" (ed:AW:hint kd (ed:AW:dlg-rec)))
  (set_tile "msg" (ed:AW:g S "msg"))
  S
)
;;; 버튼 하나의 처리 → 새 S (도면은 고치지 않음 — 대화창 철칙)
(defun ed:AW:on1 (key S / cfg w kd r fill r0)
  (setq cfg (ed:AW:dlg-read (ed:AW:g S "cfg"))
        r0 (ed:AW:wvals (ed:AW:g S "w") (get_tile "sty"))
        w (car r0) kd (ed:c1:cfg-get cfg "kind")
        S (ed:c1:cfg-set S "msg" (cond ((cadr r0))
                                        ((and (ed:AW:yes-p cfg "fin") (not (ed:AW:n0p (get_tile "fint"))))
                                          "내부 마감 두께는 0보다 큰 숫자로 넣으세요.")
                                        (T ""))))
  (cond
    ((= key "kind") (setq fill T))
    ((= key "lst") (setq r (ed:AW:tedit w kd "C" (atoi (get_tile "lst")) nil) fill T))
    ((member key '("add" "mod" "del"))
      (setq r (ed:AW:tedit w kd (cdr (assoc key '(("add" . "A") ("mod" . "M") ("del" . "D"))))
                          (atoi (get_tile "lst")) (ed:AW:dlg-rec)))
      (if (car r) (setq fill T))))
  (if r (setq w (cadr r) S (ed:c1:cfg-set S "msg" (caddr r))))
  (setq S (ed:c1:cfg-set S "cfg" cfg) S (ed:c1:cfg-set S "w" w))
  (ed:AW:render S fill)
)
;;; 버튼 처리 감싸기: 오류가 나도 창이 닫히지 않고 안내 칸에 보임 (지침 4.2)
(defun ed:AW:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:AW:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " — 이 문구를 관리자에게 알려 주세요."))
      S)
    r)
)
;;; 대화창 → (상태 cfg w)  상태 1 = 점 찍어 그리기, 2 = 선 골라 그리기, 0 = 취소
(defun ed:AW:dialog (cfg w / id st S)
  (setq st 0 S (list (cons "cfg" cfg) (cons "w" w) (cons "msg" "")))
  (setq ed:AW:*tmp* (ed:c1:dcl-write ed:AW:*dcl*))
  (if (null ed:AW:*tmp*)
    (ed:c1:say "[ED_AW] 대화창 파일을 만들 수 없습니다.")
    (progn
      (setq id (load_dialog ed:AW:*tmp*))
      (if (or (< id 0) (not (new_dialog "ed_aw" id)))
        (progn
          (if (>= id 0) (unload_dialog id))
          (ed:c1:say "[ED_AW] 대화창을 열 수 없습니다."))
        (progn
          (ed:AW:render S T)
          (foreach k '("kind" "just" "side" "cen" "endw" "fin" "fint" "sty" "lst" "add" "mod" "del" "tt" "ii" "ff")
            (action_tile k (strcat "(setq S (ed:AW:on \"" k "\" S))")))
          ;; 칸 값이 잘못이면 창을 닫지 않고 안내 (0.2.4)
          (action_tile "pts" "(setq S (ed:AW:on \"pts\" S)) (if (= (ed:AW:g S \"msg\") \"\") (done_dialog 1))")
          (action_tile "sel" "(setq S (ed:AW:on \"sel\" S)) (if (= (ed:AW:g S \"msg\") \"\") (done_dialog 2))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id)))))
  (setq ed:AW:*tmp* (ed:c1:dcl-delete ed:AW:*tmp*))
  (list st (ed:AW:g S "cfg") (ed:AW:g S "w"))
)
;;; 대화창 열기 → (상태 cfg w). 그리기 버튼이면 설정 저장, 취소면 원래 cfg w 그대로
(defun ed:AW:ask (cfg w / res)
  (setq res (ed:AW:dialog cfg w))
  (if (> (car res) 0)
    (progn
      (ed:c1:cfg-save "ED_AW" (cadr res))
      (ed:AW:wsave (caddr res))
      res)
    (list 0 cfg w))
)

;;; ---------- 단열재 띠 (ED_AI 0.2.x ed:AI:bands 와 같은 계산, 결정 24·43) ----------
;;; 길(정리된 월드 점) · 쪽 s(1 왼쪽 / -1 오른쪽) · 두께 tt → 띠 목록 ((p q 법선) …) / 안내 문자열
;;;  구간 k 의 띠 = 면 위 p→q (구간 방향 u 로 t0~t1), 법선 = 단열 쪽
;;;  모서리마다: F = 면의 꺾인 점, O = 반대 면(두께만큼 띄운 길)의 꺾인 점, 둘을 띠 방향에 투영해서
;;;    가로에 가까운 띠(지나가는 띠) = 모서리 쪽으로 F·O 중 먼 곳까지 / 세로 띠(멈추는 띠) = 모서리에서 F·O 중 먼 곳부터
;;;    가로·세로가 같으면(45도) 들어오는 띠가 지나감
(defun ed:AW:bands (pts cl s tt / n m us op k a u la t0 t1 vi ot thr pf po out)
  (setq n (length pts) m (if cl n (1- n)) k 0)
  (while (< k m) (setq us (cons (ed:AW:unit2 (nth k pts) (nth (rem (1+ k) n) pts)) us) k (1+ k)))
  (setq us (reverse us) op (ed:AW:offp pts cl (* s tt)) k 0)
  (if (null op)
    "꺾인 곳이 너무 뾰족합니다."
    (progn
      (while (< k m)
        (setq a (nth k pts) u (nth k us)
              la (distance (list (car a) (cadr a)) (list (car (nth (rem (1+ k) n) pts)) (cadr (nth (rem (1+ k) n) pts))))
              t0 0.0 t1 la)
        (if (or cl (> k 0))
          (setq vi k ot (nth (rem (+ k m -1) m) us)
                thr (> (abs (car u)) (+ (abs (car ot)) 1e-9))
                pf (ed:AW:dot2 u (ed:AW:v- (nth vi pts) a)) po (ed:AW:dot2 u (ed:AW:v- (nth vi op) a))
                t0 (if thr (min pf po) (max pf po))))
        (if (or cl (< k (1- m)))
          (setq vi (rem (1+ k) n) ot (nth (rem (1+ k) m) us)
                thr (>= (abs (car u)) (- (abs (car ot)) 1e-9))
                pf (ed:AW:dot2 u (ed:AW:v- (nth vi pts) a)) po (ed:AW:dot2 u (ed:AW:v- (nth vi op) a))
                t1 (if thr (max pf po) (min pf po))))
        (if (> (- t1 t0) 1e-6)
          (setq out (cons (list (ed:AW:mv (ed:AW:3 a) u t0) (ed:AW:mv (ed:AW:3 a) u t1) (list (* s (- (cadr u))) (* s (car u)))) out)))
        (setq k (1+ k)))
      (if out (reverse out) "단열재를 그릴 구간이 없습니다 (구간이 단열 두께보다 짧음).")))
)

;;; ---------- 그리기 ----------
;;; 길(월드 점 목록)을 따라 벽 → 만든 객체 목록 / 안내 문자열
;;;  keep = T 이면 고른 선이 중심선 자리이므로 중심선을 새로 그리지 않음 (선택 변환, 기준 중심)
;;;  외벽 (0.2.3): 콘크리트 바깥면 co 에서 바깥(s)으로 — INS(단열 i, 모서리는 AI 규칙) · ISL(i) · (f>0) 마감 안쪽 선(T−f, 종류 레이어)
;;;      · 최외부 마감선(T, 종류 레이어). 공간 0 이면 ISL 은 마감 안쪽 선·최외부 선과 같은 자리라 그리지 않음
;;;  내부 마감선 (fin 켬): 실내 면에서 두께 fint 안쪽 FIN — 외벽은 실내 쪽 한 면, 내벽은 두 면. 벽 끝에서는 감지 않고 끝남
;;;  벽 끝단 닫기 (endw 켬, 열린 벽만): 구조벽 끝막음 + 외벽은 콘크리트 바깥면 ~ 최외부 선 끝막음. 끄면 둘 다 열어 둠
(defun ed:AW:build (pts cl cfg w keep / k ity wd a s ty tt ii ff co flay tlay lp rp cp xp fp ip mp fl ft bl r out e)
  (setq pts (ed:AW:clean pts cl))
  (if (= (type pts) 'STR)
    pts
    (progn
      (setq k (ed:c1:cfg-get cfg "kind")
            ;; 내벽은 고른 내벽 종류의 두께·레이어, 외벽은 외벽 종류의 구조 두께(기본 200)·COL (2026-12-06)
            ity (if (= k "i") (ed:AW:icur w))
            wd (if ity (cadr ity) (ed:AW:tss (ed:AW:cur w)))
            ;; 왼쪽 면까지 거리 (기준선이 중심 → 두께/2, 왼쪽 면 → 0, 오른쪽 면 → 두께)
            a (cdr (assoc (ed:c1:cfg-get cfg "just") (list (cons "c" (/ wd 2.0)) (cons "l" 0.0) (cons "r" wd))))
            ;; 바깥 방향: 닫힌 벽은 둘러싼 바깥 (시계 반대로 돌면 오른쪽), 열린 벽은 설정
            s (cond (cl (if (> (ed:AW:area2 pts) 0) -1.0 1.0)) ((= (ed:c1:cfg-get cfg "side") "r") -1.0) (T 1.0))
            ty (ed:AW:cur w) tt (cadr ty) ii (caddr ty) ff (cadddr ty)
            ;; 콘크리트 바깥면 거리 (외벽)
            co (if (> s 0) a (- a wd))
            ft (ed:AW:fint cfg)
            flay (ed:AW:mklay (if ity (caddr ity) ed:AW:*col*))
            lp (ed:AW:offp pts cl a)
            rp (ed:AW:offp pts cl (- a wd))
            cp (if (and (ed:AW:yes-p cfg "cen") (not keep)) (ed:AW:offp pts cl (- a (/ wd 2.0))))
            xp (if (= k "x") (ed:AW:offp pts cl (+ co (* s tt))))
            ;; ISL: 단열이 있고 공간이 있을 때만
            ip (if (and (= k "x") (> ii 1e-9) (> (- tt ii ff) 1e-9)) (ed:AW:offp pts cl (+ co (* s ii))))
            ;; 마감 안쪽 선
            mp (if (and (= k "x") (> ff 1e-9)) (ed:AW:offp pts cl (+ co (* s (- tt ff)))))
            ;; 내부 마감선 거리 목록: 외벽 = 실내 면에서 바깥 반대쪽, 내벽 = 두 면 바깥쪽
            fl (if (ed:AW:yes-p cfg "fin")
                 (if (= k "x")
                   (list (if (> s 0) (- a wd ft) (+ a ft)))
                   (list (+ a ft) (- a wd ft))))
            fl (mapcar '(lambda (d) (ed:AW:offp pts cl d)) fl)
            fp (if (> s 0) lp rp))
      (cond
        ((or (null lp) (null rp) (vl-some 'null fl)
             (and (= k "x") (or (null xp)
                                (and (> ii 1e-9) (> (- tt ii ff) 1e-9) (null ip))
                                (and (> ff 1e-9) (null mp)))))
          "꺾인 곳이 너무 뾰족합니다.")
        ((and (= k "x") (> ii 1e-9) (= (type (setq bl (ed:AW:bands fp cl s ii))) 'STR)) bl)
        (T
          (setq tlay (if (= k "x") (ed:AW:mklay (nth 4 ty)))
                out (append (ed:AW:lines lp cl flay) (ed:AW:lines rp cl flay)))
          (if cp (setq out (append out (ed:AW:lines cp cl (ed:AW:mklay ed:AW:*cen*)))))
          (if ip (setq out (append out (ed:AW:lines ip cl (ed:AW:mklay "ISL")))))
          (if mp (setq out (append out (ed:AW:lines mp cl tlay))))
          (if xp (setq out (append out (ed:AW:lines xp cl tlay))))
          (foreach f fl (setq out (append out (ed:AW:lines f cl (ed:AW:mklay "FIN")))))
          ;; 단열재 (구간마다 띠 하나, 모서리 규칙은 AI 와 같음)
          (foreach b bl
            (if (setq r (ed:AW:ins (car b) (cadr b) (caddr b) ii w)) (setq out (append out (list (car r))))))
          ;; 열린 끝 끝막음 (벽 끝단 닫기)
          (if (and (not cl) (ed:AW:yes-p cfg "endw"))
            (foreach i (list 0 (1- (length pts)))
              (if (setq e (ed:AW:line (nth i lp) (nth i rp) flay)) (setq out (cons e out)))
              (if (and xp (setq e (ed:AW:line (nth i fp) (nth i xp) tlay)))
                (setq out (cons e out)))))
          out))))
)

;;; 고른 선·폴리선 → (점 목록 닫힘) / 'arc(호 구간 있음) / nil
(defun ed:AW:path (e / ed tp pts)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed))) nil))
    ((= tp "LWPOLYLINE")
      (if (vl-some '(lambda (x) (and (= (car x) 42) (> (abs (cdr x)) 1e-9))) ed)
        'arc
        (progn
          (setq pts (mapcar '(lambda (x) (trans (list (cadr x) (caddr x) (cond ((cdr (assoc 38 ed))) (0.0))) e 0))
                            (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed)))
          (list pts (= 1 (logand 1 (cdr (assoc 70 ed))))))))
    (T nil))
)

;;; 점 찍기 반복 → (점 목록(월드) 닫힘) / nil(점 1개 이하)
;;;  p0 = 첫 점(UCS). 미리보기는 화면 임시 선(grdraw), 끝나면 지움
(defun ed:AW:points (p0 / pts run p cl)
  (setq pts (list p0) run T)
  (while run
    (initget (if (>= (length pts) 3) "C U" "U"))
    (setq p (getpoint (car pts) (strcat "\n다음 점 또는 [" (if (>= (length pts) 3) "닫기(C)/" "") "되돌리기(U)] <벽 그리기>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "C") (setq cl T run nil))
      ((= p "U")
        (if (cdr pts) (setq pts (cdr pts)) (ed:c1:say "  → 첫 점입니다."))
        (redraw)
        (ed:AW:preview (reverse pts)))
      (T (grdraw (car pts) p ed:AW:*pv* 1) (setq pts (cons p pts)))))
  (redraw)
  (if (cdr pts) (list (mapcar 'ed:AW:wcs (reverse pts)) cl))
)
(defun ed:AW:preview (pts)
  (while (cdr pts) (grdraw (car pts) (cadr pts) ed:AW:*pv* 1) (setq pts (cdr pts)))
)
;;; ---------- 여러 선 잇기 (0.2.6) ----------
;;;  선을 하나씩 따로 그리면 선 방향마다 바깥 쪽이 달라지고(단열재가 실내로) 모서리가 이어지지 않으므로,
;;;  끝점이 맞닿은 선·열린 폴리선을 먼저 하나의 길로 이은 뒤 그림. 한 점에 끝이 셋 이상 모이면(T자·십자) 거기서 끊음
;;; 두 점이 맞닿음 (평면, ed:AW:*jt* 안)
(defun ed:AW:near (p q) (<= (distance (list (car p) (cadr p)) (list (car q) (cadr q))) ed:AW:*jt*))
;;; 열린 길 i 의 끝점 (e 0 = 처음, 1 = 끝)
(defun ed:AW:endp (op i e) (if (= e 0) (car (nth i op)) (last (nth i op))))
;;; 끝 (i . e) 에 맞닿은 다른 끝 목록 ((j . f) …)
(defun ed:AW:hits (op i e / p j out)
  (setq p (ed:AW:endp op i e) j 0)
  (while (< j (length op))
    (foreach f '(0 1)
      (if (and (not (and (= j i) (= f e))) (ed:AW:near p (ed:AW:endp op j f)))
        (setq out (cons (cons j f) out))))
    (setq j (1+ j)))
  out
)
;;; 끝 (i . e) 와 서로 하나씩만 맞닿은 끝 → (j . f) / nil (안 닿음 또는 셋 이상 모임)
(defun ed:AW:mate (op i e / h)
  (setq h (ed:AW:hits op i e))
  (if (and (= (length h) 1) (equal (ed:AW:hits op (caar h) (cdar h)) (list (cons i e))))
    (car h))
)
;;; 길 i 에서 끝 xe 쪽으로 나가며 맞닿은 길을 차례로 이음 → (점 목록 닫힘 쓴 번호 목록)
;;;  이음 점은 앞 길의 끝점을 씀. 처음 길로 돌아오면 닫힌 길
(defun ed:AW:walk (op i xe used / pts c x m go cl)
  (setq pts (if (= xe 1) (nth i op) (reverse (nth i op))) used (cons i used) c i x xe go T)
  (while go
    (setq m (ed:AW:mate op c x))
    (cond
      ((null m) (setq go nil))
      ((and (= (car m) i) (= (cdr m) (- 1 xe))) (setq cl T go nil pts (reverse (cdr (reverse pts)))))
      ((member (car m) used) (setq go nil))
      (T (setq pts (append pts (cdr (if (= (cdr m) 0) (nth (car m) op) (reverse (nth (car m) op)))))
               used (cons (car m) used) c (car m) x (- 1 (cdr m))))))
  (list pts cl used)
)
;;; 길 목록 ((점 목록 닫힘) …) → 이은 길 목록 ((점 목록 닫힘 이은 개수) …)
;;;  닫힌 폴리선은 그대로, 열린 길은 끝이 비어 있는 것부터 이어 열린 줄로, 남은 것은 고리(닫힌 줄)로
(defun ed:AW:chain (paths / op out n i r used)
  (foreach pa paths
    (if (cadr pa) (setq out (cons (list (car pa) T 1) out)) (setq op (cons (car pa) op))))
  (setq op (reverse op) n (length op) i 0)
  (while (< i n)
    (if (not (member i used))
      (cond
        ((null (ed:AW:mate op i 0)) (setq r (ed:AW:walk op i 1 used)))
        ((null (ed:AW:mate op i 1)) (setq r (ed:AW:walk op i 0 used)))))
    (if r (setq out (cons (list (car r) (cadr r) (- (length (caddr r)) (length used))) out) used (caddr r) r nil))
    (setq i (1+ i)))
  (setq i 0)
  (while (< i n)
    (if (not (member i used))
      (setq r (ed:AW:walk op i 1 used)
            out (cons (list (car r) (cadr r) (- (length (caddr r)) (length used))) out) used (caddr r)))
    (setq i (1+ i)))
  (reverse out)
)
;;; 길이 합
(defun ed:AW:plen (pts / s)
  (setq s 0.0)
  (while (cdr pts) (setq s (+ s (distance (car pts) (cadr pts))) pts (cdr pts)))
  s
)
;;; 이은 길(둘 이상)의 방향·바깥 → (점 목록 닫힘 cfg)
;;;  이은 길은 선 방향에 뜻이 없으므로 둘러싼 쪽(닫힌 길 = 안, 열린 길 = 처음·끝을 이었을 때의 안)이 진행 방향 왼쪽이 되게 돌림
;;;   → 기준선 '왼쪽 면' = 실내 쪽 면, '오른쪽 면' = 바깥 면. 열린 외벽의 바깥도 둘러싼 반대쪽(오른쪽)으로 자동
;;;  곧은 줄(둘러싼 쪽 없음)과 선 하나·폴리선 하나는 전처럼 그린 방향·설정대로
(defun ed:AW:orient (ch cfg / pts a L)
  (setq pts (car ch))
  (if (> (caddr ch) 1)
    (progn
      (setq a (ed:AW:area2 pts) L (ed:AW:plen pts))
      (if (> (abs a) (* 1e-3 L L))
        (progn
          (if (< a 0) (setq pts (reverse pts)))
          (if (not (cadr ch)) (setq cfg (ed:c1:cfg-set cfg "side" "r")))))))
  (list pts (cadr ch) cfg)
)
;;; 고른 객체들로 벽 → (그린 벽 수 못 읽은 수(호 등) 이은 선 수 그리지 못한 수 만든 객체 목록)
(defun ed:AW:sel-build (ens cfg w / pa paths n bad jn nf o r all)
  (setq n 0 bad 0 jn 0 nf 0)
  (foreach e ens
    (setq pa (ed:AW:path e))
    (if (and pa (listp pa) (> (ed:AW:plen (car pa)) 1e-6)) (setq paths (cons pa paths)) (setq bad (1+ bad))))
  (foreach ch (ed:AW:chain (reverse paths))
    (setq o (ed:AW:orient ch cfg))
    (if (> (caddr ch) 1) (setq jn (+ jn (caddr ch))))
    (if (= (type (setq r (ed:AW:build (car o) (cadr o) (caddr o) w (= (ed:c1:cfg-get cfg "just") "c")))) 'STR)
      (progn (ed:c1:say (strcat "  → " r)) (setq nf (1+ nf)))
      (setq n (1+ n) all (append all r))))
  (list n bad jn nf all)
)
;;; 선 골라 그리기 → 그린 벽 수
(defun ed:AW:by-select (cfg w / r)
  (ed:c1:say "벽 기준선으로 쓸 선·폴리선(직선만)을 선택하세요. 끝점이 맞닿은 선은 이어서 한 벽으로 그립니다.")
  (setq r (ed:AW:sel-build (ed:AW:ss-list (ssget '((0 . "LINE,LWPOLYLINE")))) cfg w))
  (if (> (caddr r) 0) (ed:c1:say (strcat "  → 끝점이 맞닿은 선 " (itoa (caddr r)) "개를 이어 그렸습니다 (모서리 맞춤, 바깥은 둘러싼 반대쪽).")))
  (if (> (cadr r) 0) (ed:c1:say (strcat "  → 그리지 못한 선 " (itoa (cadr r)) "개 (호가 든 폴리선·길이 0 인 선)")))
  (car r)
)
;;; 그리기 반복 (대화창이 닫힌 뒤) → (그린 벽 수 cfg w)
;;;  mode 1 = 점 찍기부터, 2 = 선 고르기부터. 설정(S) = 대화창 다시 (취소하면 설정 그대로 돌아옴)
(defun ed:AW:loop (cfg w mode / n run p pc r res)
  (setq n 0 run T)
  (while run
    (if (= mode 2) (setq n (+ n (ed:AW:by-select cfg w)) mode 1))
    (initget "S L")
    (setq p (getpoint (strcat "\n[ED_AW " (ed:AW:show cfg w) "] " (if (> n 0) "다음 " "")
                              "시작점 또는 [설정(S)/선 선택(L)] <끝>: ")))
    (cond
      ((null p) (setq run nil))
      ((= p "L") (setq mode 2))
      ((= p "S")
        (setq res (ed:AW:ask cfg w) cfg (cadr res) w (caddr res))
        (if (= (car res) 2) (setq mode 2)))
      ((= (type p) 'STR) nil)
      (T
        (setq pc (ed:AW:points p))
        (if pc
          (if (= (type (setq r (ed:AW:build (car pc) (cadr pc) cfg w nil))) 'STR)
            (ed:c1:say (strcat "  → " r))
            (setq n (1+ n)))))))
  (list n cfg w)
)

;;; ---------- 명령 ----------
(defun c:ED_AW (/ *error* st cfg w r res)
  (defun *error* (msg)
    (vl-catch-all-apply 'redraw nil)
    (setq ed:AW:*tmp* (ed:c1:dcl-delete ed:AW:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_AW] 오류: " msg)))
    (princ))
  (setq r (ed:AW:migrate (ed:c1:cfg-load "ED_AW" ed:AW:*defaults*) (ed:AW:wcfg))
        cfg (car r) w (cadr r))
  (setq res (ed:AW:ask cfg w))
  (if (= (car res) 0)
    (ed:c1:say "[ED_AW] 종료 — 설정을 바꾸지 않았습니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (setq r (ed:AW:loop (cadr res) (caddr res) (car res)))
      (ed:c1:say (strcat "[ED_AW] 벽 " (itoa (car r)) "줄 (" (ed:AW:show (cadr r) (caddr r)) ")"))
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 건축 벽 그리기 로드 완료 — 명령: ED_AW")
(princ)
