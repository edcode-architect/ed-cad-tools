;;;@ID        ED_CED
;;;@이름      천장틀·마감 그리기
;;;@분류      Architecture
;;;@명령      ED_CED
;;;@유형      B
;;;@버전      0.1.13
;;;@기준버전  0.1.12
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 자동 시험 통과·관리자 승인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 G6)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.1.13 대화창 아래 안내 글이 창보다 길어 끝이 잘려 보였음 → 두 줄로 나눔 (그리는 동작 같음, 관리자 요청 2026-12-25) / 0.1.12 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.1.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.1.10 선종류 - 숨은선 HID·중심선 CEN 은 사무소 선종류 파일에만 있어 다른 PC 에서는 HIDDEN·CENTER 로 그려져 모양이 달랐음 → 도면·선종류 파일에 없으면 사무소 정의(HID 1.5,-0.8 · CEN 60,-1,0,-1)로 직접 만들고, 도면에 HIDDEN·CENTER 만 있어도 HID·CEN 을 먼저 씀 (관리자 결정 2026-12-10) / 0.1.9 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.1.8 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.1.7 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.1.6 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.1.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.1.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.1.3 행거볼트·달대 시작 선택 추가: 가운데 ± 간격/2 (기본, 지금까지와 같음) / 가운데부터 (마감 가운데에 하나, 거기서 간격마다 양쪽으로. 짧은 천장도 가운데는 늘 있고, 양 끝에서 100 자리가 가운데에서 450 이상 떨어지면 그 두 곳에도) (관리자 2026-11-16). CLIP-BAR 클립과 행거가 겹치지 않게: 클립 간격은 그대로, 클립 줄 시작을 가운데 또는 가운데 ± 클립 간격/2 중 행거와 덜 겹치는 쪽으로(가운데부터일 때는 늘 ± 클립 간격/2), 그래도 중심 거리 100 미만인 행거는 천장 가운데 쪽으로 옮겨 클립에서 100 (가운데 행거는 그대로, 옮길 수 없으면 클립을 비킴) (관리자 2026-11-17) / 0.1.2 CLIP-BAR 마감 두께는 늘 1 로 시작(종류를 CLIP-BAR 로 바꿀 때도), 고친 값은 그 실행에서만 쓰고 기억하지 않음 (관리자 2026-11-16) / 0.1.1 레이어: 천장 마감·커튼박스 판 FUR → COR, 채널 숨은선 WPR → HID(없으면 선종류 HID · 8번), 달대·행거볼트 볼트 줄 COR → ETC(없으면 8번). CLIP-BAR 는 마감 한 겹만 (관리자 2026-11-16) / 0.1.0 최초 작성 — 견본 c.dxf 기준: 천장 단면에 천장 마감(겹 수·두께)과 천장틀(M-BAR·CLIP-BAR·목재)을 슬라브 하단 또는 바닥 마감에서 입력한 거리에 그림. 행거볼트·달대 간격(기본 900, 마감 가운데 ±450 부터), M-BAR 클립 450, CLIP-BAR 클립 300·450·600, 목재 반자틀 450, M-BAR·목재 커튼박스, 벽 이격(기본 25) (관리자 2026-11-16)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 천장 단면(입면)에 천장틀과 천장 마감을 그립니다.
;;; 사용법 : ED_CED → 대화창(종류·높이 기준·거리·마감 두께·겹 수·커튼박스·클립 간격·행거 간격·행거 시작·벽 이격) [확인]
;;;          → 첫째 안쪽 모서리 → 둘째 안쪽 모서리 (또는 설정 S) → 반복 → Enter = 끝
;;; 두 점   : 벽 면과 기준선(슬라브 하단 또는 바닥 마감)이 만나는 안쪽 모서리. 두 점의 X = 양쪽 벽 면,
;;;          첫째 점의 Y = 기준선 높이 (둘째 점은 가로 위치만 씀)
;;; 높이    : 슬라브 하단 기준 = 슬라브 하단에서 거리(기본 500)만큼 아래가 천장 마감면(마감 아랫면).
;;;           행거볼트·달대는 슬라브 하단(첫째 점 높이)에서 시작
;;;           바닥 마감 기준 = 바닥 마감에서 거리(기본 2700, 천장고)만큼 위가 천장 마감면.
;;;           행거볼트·달대 위 끝은 천장 마감면 + 500 (경사 슬라브 — 위는 손으로 늘림). 목재 달대받이도 그 높이에 그림
;;; 종류    : M-BAR   = 마감 · M-BAR(클립 블록 450 간격, 가운데 ±225 부터) · 캐링 채널 38 · 행거볼트 · 벽 쪽 몰딩
;;;           CLIP-BAR = 마감 · 클립바(클립 블록, 가운데부터 300·450·600) · 캐링 채널 38 · 행거볼트 · 벽 쪽 트림
;;;             클립과 행거가 겹치지 않게: 클립 줄 시작은 가운데 또는 가운데 ± 클립 간격/2 중 행거와 덜 겹치는 쪽
;;;             (행거 가운데부터일 때는 늘 ± 클립 간격/2). 그래도 클립·행거 중심 거리가 100 미만이면 행거를 천장 가운데
;;;             쪽으로 옮겨 클립에서 100 (가운데부터의 가운데 행거는 그대로 — 옮길 수 없으면 클립을 행거에서 100 비킴)
;;;           목재     = 마감 · 반자틀받이 · 반자틀 45×45 단면(450 간격, 가운데부터) · 달대 45 · 달대받이 · 벽 쪽 몰딩 30×12
;;; 행거    : 행거볼트·달대 간격(기본 900)으로 천장 마감 가운데에서 간격 절반(450) 떨어진 곳부터 양쪽으로.
;;;           클립·반자틀·행거 모두 마감 끝에서 100 안쪽까지만. 마감 길이가 간격 + 200 보다 짧으면 양 끝에서 100 떨어진
;;;           두 곳, 300 보다 짧으면 가운데 하나. 목재 달대는 행거 자리 반자틀 단면 오른쪽에 붙임(오른쪽 끝에 닿으면 왼쪽)
;;;           행거 시작을 '가운데부터'로 하면 천장 마감 가운데에 하나, 거기서 간격마다 양쪽으로 (끝에서 100 안쪽까지).
;;;           짧은 천장(양쪽에 간격만큼 자리가 없을 때)도 가운데는 늘 있고, 양 끝에서 100 자리가 가운데에서
;;;           450 이상 떨어지면(마감 길이 1100 이상) 그 두 곳에도 하나씩 (모두 셋)
;;; 커튼박스: M-BAR·목재만 (없음·왼쪽·오른쪽·양쪽). 크기는 견본(안 폭 150 · 깊이 120). 커튼박스가 있으면
;;;           천장 마감 가운데 = 커튼박스를 뺀 천장 부분의 가운데. 목재 커튼박스 판 = 마감 한 겹 두께로 한 겹
;;; 벽 이격 : 벽 면에서 몰딩·트림·커튼박스가 시작하는 거리 (기본 25)
;;; 레이어  : 천장 마감·커튼박스 판·천장틀·몰딩·달대받이 COR · 경량 천장틀 숨은선(채널 안쪽) HID · 달대·행거볼트 볼트 줄 ETC ·
;;;           목재 단면 X HAT · 앵커 표시 SYM · 블록 안 ETC·COR. 없으면 COR 4 · HID 8(선종류 HID, 없으면 HIDDEN) · ETC 8 ·
;;;           HAT 8 · SYM 6 으로 만들고, 있으면 그대로. 객체 ByLayer
;;; 블록    : ED_CED_MBAR_CLIP · ED_CED_CLIPBAR · ED_CED_HANGER (견본 모양). 도면에 없을 때만 만듦
;;; 기억    : 대화창 값 모두 (설정 파일 ED_CED.txt). 마감 두께·겹 수는 종류마다, 거리는 기준마다 따로
;;;           CLIP-BAR 는 마감 한 겹만 (2겹 없음). CLIP-BAR 마감 두께는 늘 1 로 시작하고 고쳐도 기억하지 않음
;;;           (기본: M-BAR 12×1겹 · CLIP-BAR 1×1겹 · 목재 9.5×2겹 / 슬라브 500 · 바닥 2700). 스크립트 실행 중에는 대화창 없이 기억 값
;;; 조건    : UCS 가 평면(XY)과 나란할 때. 천장은 UCS X 방향(수평)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:CED: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_CED — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 기본 설정 ----------
;;;   kind 종류(M M-BAR / C CLIP-BAR / W 목재), ref 높이 기준(slab 슬라브 하단 / floor 바닥 마감),
;;;   ds·df 기준에서 천장 마감면까지(슬라브 / 바닥), thk?·ply? 종류별 마감 한 겹 두께·겹 수,
;;;   box 커튼박스(none·left·right·both), csp CLIP-BAR 클립 간격, hsp 행거볼트·달대 간격,
;;;   hst 행거볼트·달대 시작(half 가운데 ± 간격/2 / mid 가운데부터), gap 벽 이격
(setq ed:CED:*def* '(("kind" . "M") ("ref" . "slab") ("ds" . "500") ("df" . "2700")
                     ("thkM" . "12") ("plyM" . "1") ("thkC" . "1") ("plyC" . "1") ("thkW" . "9.5") ("plyW" . "2")
                     ("box" . "none") ("csp" . "300") ("hsp" . "900") ("hst" . "half") ("gap" . "25")))
;;; CLIP-BAR 마감 두께: 명령을 시작할 때·종류를 CLIP-BAR 로 바꿀 때 늘 이 값, 기억하지 않음 (관리자 11-16)
(setq ed:CED:*cb-thk* "1")
;;; 정해진 값 (목록 첫째 = 목록 밖일 때 쓸 값)
(setq ed:CED:*kinds* '(("kind" "M" "C" "W") ("ref" "slab" "floor") ("plyM" "1" "2") ("plyC" "1") ("plyW" "2" "1")
                       ("box" "none" "left" "right" "both") ("csp" "300" "450" "600") ("hst" "half" "mid")))
(setq ed:CED:*knames* '(("M" . "M-BAR") ("C" . "CLIP-BAR") ("W" . "목재 천장틀")))
(setq ed:CED:*bnames* '(("none" . "없음") ("left" . "왼쪽") ("right" . "오른쪽") ("both" . "양쪽")))
;;; 레이어 (이름 색 선종류후보) — 없을 때만 이 색·선종류로 만듦 (관리자 11-16)
(setq ed:CED:*lays* '(("COR" 4 nil) ("HID" 8 ("HID" "HIDDEN")) ("ETC" 8 nil) ("HAT" 8 nil) ("SYM" 6 nil)))
(setq ed:CED:*ltdefs* '(("HID" "Hidden line for all scale" 1.5 -0.8) ("CEN" "Center line for all scale" 60.0 -1.0 0.0 -1.0)))   ; 도면·선종류 파일에 HID·CEN 이 없을 때 직접 만드는 정의 (사무소 acadltiso.lin 과 같은 값, 12-10)
;;; 블록 이름
(setq ed:CED:*b-mclip* "ED_CED_MBAR_CLIP" ed:CED:*b-cclip* "ED_CED_CLIPBAR" ed:CED:*b-hanger* "ED_CED_HANGER")
;;; 배치 고정값 (견본 c.dxf, 도면 단위 mm)
(setq ed:CED:*edge* 100.0)    ; 클립·반자틀·행거는 마감 끝에서 이만큼 안쪽까지
(setq ed:CED:*short* 300.0)   ; 마감 길이가 이보다 짧으면 행거 하나(가운데)
(setq ed:CED:*mid-min* 450.0) ; 가운데부터 · 짧은 천장: 가운데 ↔ 양 끝 100 자리가 이 이상이면 양 끝에도 행거
(setq ed:CED:*up* 500.0)      ; 바닥 마감 기준일 때 행거·달대 위 끝 = 천장 마감면 + 500
(setq ed:CED:*minw* 100.0)    ; 마감 길이 최소
;;; M-BAR
(setq ed:CED:*mb-end* 30.6)   ; 벽 이격점 → 마감·채널 끝 (몰딩 쪽)
(setq ed:CED:*mb-boxend* 191.2) ; 벽 이격점 → 마감·채널 끝 (커튼박스 쪽)
(setq ed:CED:*mb-h* 20.0)     ; M-BAR 높이 (마감 윗면 → 채널 아랫면)
(setq ed:CED:*mb-sp* 450.0)   ; 클립 간격
(setq ed:CED:*mb-off* 225.0)  ; 첫 클립 = 가운데 ± 225
;;; CLIP-BAR
(setq ed:CED:*cb-end* 10.0)   ; 벽 이격점 → 마감 끝
(setq ed:CED:*cb-chend* 50.0) ; 벽 이격점 → 채널 끝
(setq ed:CED:*cb-ch* 31.2)    ; 마감 윗면 → 채널 아랫면
(setq ed:CED:*cb-gap* 100.0)  ; 클립·행거 중심 거리가 이보다 작으면 겹침 → 이 거리로 띄움 (관리자 11-17)
;;; 캐링 채널·행거볼트 (M-BAR·CLIP-BAR)
(setq ed:CED:*ch-h* 38.0)     ; 채널 높이
(setq ed:CED:*ch-in* 2.0)     ; 채널 숨은선(HID) 안쪽
(setq ed:CED:*hg-dy* 4.5)     ; 채널 아랫면 → 행거 블록 기준점 (아래로)
(setq ed:CED:*hg-rod* '(-4.19 4.31 135.0)) ; 볼트 두 줄 x, 블록 기준점 → 볼트 아래 끝
;;; 목재
(setq ed:CED:*wd* 45.0)       ; 각재 (반자틀받이·반자틀·달대·달대받이)
(setq ed:CED:*wd-sp* 450.0)   ; 반자틀 간격
(setq ed:CED:*wd-mold* '(30.0 12.0)) ; 몰딩 폭·높이 (마감 아래)
(setq ed:CED:*box-w* 150.0)   ; 목재 커튼박스 안 폭
(setq ed:CED:*box-d* 120.0)   ; 목재 커튼박스 깊이 (마감 아랫면 → 윗판 아랫면)

;;; ---------- 모양 자료 (견본 c.dxf 에서 뽑음) ----------
;;;   ("L" 레이어 x1 y1 x2 y2) 선 · ("P" 레이어 닫힘 ((x y 볼록) ...)) 폴리선 · ("A" 레이어 cx cy r 시작각 끝각(도)) 호 · ("C" 레이어 cx cy r) 원
;;;   *mb-trim*  M-BAR 벽 쪽 몰딩 — 원점 = 왼쪽 벽 이격점 · 천장 마감면 (오른쪽 벽은 좌우 뒤집음)
;;;   *mb-box*   M-BAR 커튼박스 (금속 ㄷ자 150×120 · 벽 앵글 · 앵커 표시 SYM) — 원점 같음
;;;   *cb-trim*  CLIP-BAR 벽 쪽 트림 — 원점 같음
;;;   *cb-clip*  블록 ED_CED_CLIPBAR (클립바 + BAR CLIP) — 기준점 = 클립 가운데 · 마감 윗면
;;;   *mb-clip*  블록 ED_CED_MBAR_CLIP (견본 블록 'MBAR CLIP' 을 X −1 로 넣은 모양) — 기준점 = 클립 가운데 · 마감 윗면
;;;   *hanger*   블록 ED_CED_HANGER (견본 블록 '행거볼트' 를 X −1 로 넣은 모양) — 기준점 = 볼트 가운데 · 채널 아랫면 − 4.5
(setq ed:CED:*mb-trim* '(
  ("P" "COR" 0 ((40.0 -1.2 0.0) (40.0 0.0 0.0) (21.2 0.0 0.0) (21.2 20.0 0.0) (1.2 20.0 0.0) (1.2 38.8 0.0) (0.0 38.8 0.0) (0.0 18.8 0.0) (20.0 18.8 0.0) (20.0 -1.2 0.0) (40.0 -1.2 0.0) (40.0 0.0 0.0)))))
(setq ed:CED:*mb-box* '(
  ("P" "COR" 1 ((0.0 86.2 0.0) (0.0 87.4 0.0) (16.2 87.4 0.0) (16.2 72.4 0.0) (28.8 72.4 0.0) (28.8 111.2 0.0) (181.2 111.2 0.0) (181.2 -8.8 0.0) (198.8 -8.8 0.0) (198.8 0.0 0.0) (200.0 0.0 0.0) (200.0 -10.0 0.0) (180.0 -10.0 0.0) (180.0 110.0 0.0) (30.0 110.0 0.0) (30.0 71.2 0.0) (15.0 71.2 0.0) (15.0 86.2 0.0)))
  ("P" "COR" 1 ((20.0 87.4 0.0) (0.0 87.4 0.0) (0.0 107.4 0.0) (2.0 107.4 0.0) (2.0 89.4 0.0) (20.0 89.4 0.0)))
  ("L" "SYM" 7.5 98.4 -7.5 98.4)
  ("L" "SYM" 8.1 79.9 8.1 94.9)))
(setq ed:CED:*cb-trim* '(
  ("P" "COR" 0 ((20.0 0.0 0.0) (1.2 0.0 0.0) (1.2 27.6 0.0) (20.0 27.6 0.0) (20.0 28.8 0.0) (0.0 28.8 0.0) (0.0 -1.2 0.0) (20.0 -1.2 0.0) (20.0 0.0 0.0)))))
(setq ed:CED:*cb-clip* '(
  ("L" "COR" -23.76 30.98 -4.9 69.2)
  ("L" "COR" -24.21 31.2 -5.45 69.2)
  ("P" "COR" 0 ((0.0 -0.8 0.0) (0.0 19.2 0.0) (0.8 19.2 0.0) (0.8 0.0 0.0)))
  ("P" "COR" 0 ((0.0 -0.8 0.0) (0.0 19.2 0.0) (-0.8 19.2 0.0) (-0.8 0.0 0.0)))
  ("P" "COR" 0 ((-2.85 2.7 0.0) (-1.5 4.7 -1.0) (-1.5 7.7 0.0) (-14.0 26.2 0.0)))
  ("P" "COR" 0 ((14.5 26.2 1.305182) (24.76 28.96 0.0) (5.0 68.99 0.627378) (-4.9 69.2 0.0)))
  ("P" "COR" 0 ((-23.76 30.98 0.0) (-24.76 28.96 1.305182) (-14.5 26.2 1.305182)))
  ("P" "COR" 0 ((-24.21 31.2 0.0) (-25.2 29.2 1.303225) (-14.0 26.2 0.0)))
  ("P" "COR" 0 ((14.0 26.2 1.303225) (25.2 29.2 0.0) (5.45 69.2 0.641689) (-5.45 69.2 0.0)))
  ("P" "COR" 0 ((2.85 2.7 0.0) (1.5 4.7 1.0) (1.5 7.7 0.0) (14.0 26.2 0.0)))
  ("P" "COR" 1 ((-19.0 26.2 0.0) (19.0 26.2 0.0) (19.0 31.2 0.0) (-19.0 31.2 0.0)))))
(setq ed:CED:*mb-clip* '(
  ("L" "ETC" 0.0 10.0 14.0 10.0)
  ("L" "ETC" -6.6 0.0 0.0 0.0)
  ("L" "ETC" -6.6 1.2 0.0 1.2)
  ("L" "ETC" -16.8 2.4 -12.8 2.4)
  ("L" "ETC" -18.0 1.2 -16.8 2.4)
  ("L" "ETC" -22.8 1.2 -18.0 1.2)
  ("L" "ETC" -24.0 0.0 -18.0 0.0)
  ("L" "ETC" -18.0 0.0 -16.8 1.2)
  ("L" "ETC" -16.8 1.2 -7.8 1.2)
  ("L" "ETC" -15.0 15.0 -15.0 19.0)
  ("L" "ETC" -15.0 19.0 -24.0 19.0)
  ("L" "ETC" -16.2 15.0 -16.2 17.8)
  ("L" "ETC" -16.2 17.8 -22.8 17.8)
  ("L" "ETC" -16.2 15.0 -15.0 15.0)
  ("L" "ETC" -6.6 0.0 -7.8 1.2)
  ("L" "ETC" -12.8 2.4 -7.8 2.4)
  ("L" "ETC" -6.6 1.2 -7.8 2.4)
  ("L" "ETC" -22.8 17.8 -22.8 1.2)
  ("L" "ETC" -24.0 19.0 -24.0 0.0)
  ("L" "ETC" 20.0 60.0 20.0 37.0)
  ("L" "ETC" 9.5 52.0 9.5 37.0)
  ("L" "ETC" 14.5 52.0 14.5 37.0)
  ("A" "ETC" 12.0 37.0 2.5 180.0 0.0)
  ("A" "ETC" 12.0 52.0 2.5 0.0 180.0)
  ("P" "ETC" 0 ((18.0 16.0 0.0) (17.13 15.04 0.0) (16.37 14.25 0.0) (15.75 13.7 0.0) (15.22 13.35 0.0) (14.7 13.16 0.0) (14.13 13.12 0.0) (14.0 13.12 0.0)))
  ("A" "ETC" 14.253 14.165 4.1723 266.5216 26.0983)
  ("L" "ETC" 14.0 29.25 14.0 13.12)
  ("L" "ETC" 14.06 19.0 -13.93 19.0)
  ("A" "ETC" 12.0 37.0 8.0 284.4775 0.0)
  ("L" "ETC" 6.6 1.2 0.0 1.2)
  ("P" "ETC" 0 ((-18.0 16.0 0.0) (-17.13 15.04 0.0) (-16.37 14.25 0.0) (-15.75 13.7 0.0) (-15.22 13.35 0.0) (-14.7 13.16 0.0) (-14.13 13.12 0.0) (-14.0 13.12 0.0)))
  ("L" "ETC" -20.0 57.6 0.0 57.6)
  ("L" "ETC" 6.6 1.2 7.8 2.4)
  ("L" "ETC" 16.2 17.8 22.8 17.8)
  ("L" "ETC" -14.5 52.0 -14.5 37.0)
  ("L" "ETC" 0.0 10.0 -14.0 10.0)
  ("L" "ETC" 15.0 19.0 24.0 19.0)
  ("L" "ETC" 6.6 0.0 7.8 1.2)
  ("L" "ETC" 12.8 2.4 7.8 2.4)
  ("L" "ETC" 22.8 1.2 18.0 1.2)
  ("A" "ETC" -14.253 14.165 4.1723 153.9017 273.4784)
  ("L" "ETC" 15.0 15.0 15.0 19.0)
  ("A" "ETC" -12.0 37.0 8.0 180.0 255.5225)
  ("L" "ETC" 16.2 15.0 16.2 17.8)
  ("L" "ETC" 6.6 0.0 0.0 0.0)
  ("L" "ETC" -14.0 29.25 -14.0 13.12)
  ("L" "ETC" 24.0 0.0 18.0 0.0)
  ("P" "ETC" 0 ((20.0 60.0 0.0) (0.0 60.0 0.0)))
  ("A" "ETC" -12.0 37.0 2.5 180.0 0.0)
  ("L" "ETC" 16.8 2.4 12.8 2.4)
  ("L" "ETC" 18.0 1.2 16.8 2.4)
  ("L" "ETC" 18.0 0.0 16.8 1.2)
  ("L" "ETC" 24.0 19.0 24.0 0.0)
  ("L" "ETC" -20.0 60.0 0.0 60.0)
  ("L" "ETC" -9.5 52.0 -9.5 37.0)
  ("L" "ETC" 16.8 1.2 7.8 1.2)
  ("L" "ETC" -20.0 60.0 -20.0 37.0)
  ("L" "ETC" 22.8 17.8 22.8 1.2)
  ("A" "ETC" -12.0 52.0 2.5 0.0 180.0)
  ("L" "ETC" 16.2 15.0 15.0 15.0)
  ("L" "ETC" 20.0 57.6 0.0 57.6)))
(setq ed:CED:*hanger* '(
  ("L" "ETC" -4.25 145.48 -1.75 146.62)
  ("L" "ETC" 4.25 145.48 1.75 146.62)
  ("L" "ETC" 5.51 146.62 4.25 145.48)
  ("L" "ETC" -5.49 146.62 -4.25 145.48)
  ("L" "COR" -2.81 107.62 -4.31 109.12)
  ("L" "COR" 2.81 107.62 4.31 109.12)
  ("L" "COR" -2.75 107.62 2.75 107.62)
  ("L" "COR" -4.31 109.12 4.31 109.12)
  ("L" "ETC" -11.99 129.5 -11.99 133.0)
  ("L" "ETC" 4.25 145.48 4.25 138.86)
  ("L" "ETC" -4.25 145.48 -4.25 138.86)
  ("L" "ETC" 12.01 129.5 12.01 133.0)
  ("L" "ETC" -11.99 129.5 12.01 129.5)
  ("L" "COR" 15.0 133.0 -15.0 133.0)
  ("L" "COR" 15.0 72.5 -15.0 72.5)
  ("P" "COR" 1 ((15.0 135.0 0.0) (15.0 0.0 0.0) (-15.0 0.0 0.0) (-15.0 135.0 0.0)))
  ("C" "ETC" 0.0 54.517 8.31)
  ("P" "ETC" 1 ((-2.81 59.45 0.0) (2.81 59.45 0.0) (5.69 54.45 0.0) (2.81 49.57 0.0) (-2.81 49.57 0.0) (-5.69 54.45 0.0)))
  ("P" "ETC" 0 ((-11.99 135.0 0.0) (-11.99 138.86 0.0) (12.01 138.86 0.0) (12.01 135.0 0.0)))
  ("P" "ETC" 0 ((-8.49 138.86 0.0) (-8.49 145.48 0.0) (-7.25 146.62 0.0) (7.25 146.62 0.0) (8.51 145.48 0.0) (8.51 138.86 0.0)))
  ("L" "ETC" -4.25 122.88 -1.75 121.74)
  ("L" "ETC" 4.25 122.88 1.75 121.74)
  ("L" "ETC" 5.51 121.74 4.25 122.88)
  ("L" "ETC" -5.49 121.74 -4.25 122.88)
  ("P" "ETC" 0 ((-8.49 129.5 0.0) (-8.49 122.88 0.0) (-7.25 121.74 0.0) (7.25 121.74 0.0) (8.51 122.88 0.0) (8.51 129.5 0.0)))
  ("L" "ETC" 4.25 122.88 4.25 129.5)
  ("L" "ETC" -4.25 122.88 -4.25 129.5)
  ("L" "COR" 4.31 133.0 4.31 109.12)
  ("L" "COR" -4.31 133.0 -4.31 109.12)))

;;; ---------- 작은 도구 ----------
(defun ed:CED:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:CED:val (cfg key / v)
  (setq v (ed:c1:cfg-get cfg key))
  (if v (distof (vl-string-trim " " v) 2))
)
(defun ed:CED:cs (cfg k) (vl-string-trim " " (ed:c1:cfg-get cfg k)))
(defun ed:CED:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:CED:f1 (x) (ed:CED:str (/ (fix (+ (* x 10.0) (if (< x 0) -0.5 0.5))) 10.0)))
(defun ed:CED:script-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
(defun ed:CED:ucs-ok () (equal (trans '(0.0 0.0 1.0) 1 0 T) '(0.0 0.0 1.0) 1e-9))
(defun ed:CED:kind (cfg) (ed:c1:cfg-get cfg "kind"))
(defun ed:CED:slab-p (cfg) (= (ed:c1:cfg-get cfg "ref") "slab"))
;;; 종류·기준에 딸린 설정 키
(defun ed:CED:k-thk (cfg) (strcat "thk" (ed:CED:kind cfg)))
(defun ed:CED:k-ply (cfg) (strcat "ply" (ed:CED:kind cfg)))
(defun ed:CED:k-dist (cfg) (if (ed:CED:slab-p cfg) "ds" "df"))
(defun ed:CED:thk (cfg) (ed:CED:val cfg (ed:CED:k-thk cfg)))
;;; 겹 수 (CLIP-BAR 는 늘 1)
(defun ed:CED:ply (cfg) (if (= (ed:CED:kind cfg) "C") 1 (atoi (ed:c1:cfg-get cfg (ed:CED:k-ply cfg)))))
(defun ed:CED:dist (cfg) (ed:CED:val cfg (ed:CED:k-dist cfg)))
;;; 커튼박스 (CLIP-BAR 는 없음)
(defun ed:CED:box (cfg) (if (= (ed:CED:kind cfg) "C") "none" (ed:c1:cfg-get cfg "box")))
(defun ed:CED:box-l (cfg) (member (ed:CED:box cfg) '("left" "both")))
(defun ed:CED:box-r (cfg) (member (ed:CED:box cfg) '("right" "both")))
;;; 행거볼트·달대 가운데부터
(defun ed:CED:hmid-p (cfg) (= (ed:c1:cfg-get cfg "hst") "mid"))
;;; 값이 정해진 목록 밖이면 목록 첫째로
(defun ed:CED:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)
(defun ed:CED:floor (x / i) (setq i (fix x)) (if (and (< x 0) (/= x i)) (1- i) i))
(defun ed:CED:ceil (x) (- (ed:CED:floor (- x))))

;;; ---------- 설정 검사·안내 ----------
;;; nil(맞음) / 안내 문자열
(defun ed:CED:chk (cfg / v)
  (cond
    ((not (member (ed:CED:kind cfg) '("M" "C" "W"))) "천장틀 종류는 M-BAR·CLIP-BAR·목재 중 하나")
    ((not (and (setq v (ed:CED:dist cfg)) (> v 0)))
     (if (ed:CED:slab-p cfg) "슬라브 하단에서 천장 마감면까지 거리는 0보다 큰 숫자" "바닥 마감에서 천장 마감면까지 거리는 0보다 큰 숫자"))
    ((not (and (setq v (ed:CED:thk cfg)) (> v 0) (<= v 100))) "마감 한 겹 두께는 0보다 크고 100 이하인 숫자")
    ((not (member (ed:CED:ply cfg) '(1 2))) "마감 겹 수는 1 또는 2")
    ((not (and (setq v (ed:CED:val cfg "hsp")) (>= v 300))) "행거볼트·달대 간격은 300 이상인 숫자")
    ((not (and (setq v (ed:CED:val cfg "gap")) (>= v 0))) "벽에서 띄울 거리는 0 이상인 숫자")
    ((not (member (ed:c1:cfg-get cfg "csp") '("300" "450" "600"))) "CLIP-BAR 클립 간격은 300·450·600 중 하나")
    ((not (member (ed:c1:cfg-get cfg "hst") '("half" "mid"))) "행거볼트·달대 시작은 가운데 ± 간격/2 또는 가운데부터"))
)
(defun ed:CED:brief (cfg / e k)
  (if (setq e (ed:CED:chk cfg))
    (strcat "설정 확인 필요: " e " — S 로 고치세요")
    (progn
      (setq k (ed:CED:kind cfg))
      (strcat (cdr (assoc k ed:CED:*knames*))
              " · " (if (ed:CED:slab-p cfg) "슬라브 하단에서 " "바닥 마감에서 ") (ed:CED:cs cfg (ed:CED:k-dist cfg))
              " · 마감 " (ed:CED:cs cfg (ed:CED:k-thk cfg)) "×" (itoa (ed:CED:ply cfg)) "겹"
              (if (= k "C") (strcat " · 클립 간격 " (ed:c1:cfg-get cfg "csp")) "")
              (if (= k "C") "" (strcat " · 커튼박스 " (cdr (assoc (ed:CED:box cfg) ed:CED:*bnames*))))
              (if (= k "W") " · 달대 간격 " " · 행거 간격 ") (ed:CED:cs cfg "hsp")
              (if (ed:CED:hmid-p cfg) " (가운데부터)" "")
              " · 벽 이격 " (ed:CED:cs cfg "gap"))))
)

;;; ---------- 배치 ----------
;;; c0 + k·sp 중 [a + edge, b − edge] 안의 자리 (작은 쪽부터)
(defun ed:CED:grid (a b c0 sp edge / k k2 out)
  (setq k (ed:CED:ceil (- (/ (- (+ a edge) c0) sp) 1e-9)) k2 (ed:CED:floor (+ (/ (- (- b edge) c0) sp) 1e-9)))
  (while (<= k k2) (setq out (cons (+ c0 (* k sp)) out) k (1+ k)))
  (reverse out)
)
;;; 행거볼트·달대 자리: 가운데 ± 간격/2 부터 간격마다 (끝에서 100 안쪽)
;;;   마감 길이 < 간격 + 200 → 양 끝에서 100 두 곳, < 300 → 가운데 하나
;;;   mid = T (가운데부터) → 가운데에 하나, 거기서 간격마다 (끝에서 100 안쪽).
;;;     가운데 하나만 들어가면(짧은 천장): 양 끝에서 100 자리가 가운데에서 450 이상이면 그 두 곳도, 아니면 가운데 하나
(defun ed:CED:hangers (a b hsp mid / l m e)
  (setq l (- b a) m (* 0.5 (+ a b)) e ed:CED:*edge*)
  (cond
    ((and mid (cdr (ed:CED:grid a b m hsp e))) (ed:CED:grid a b m hsp e))
    (mid (if (>= (- (* 0.5 l) e) (- ed:CED:*mid-min* 1e-6)) (list (+ a e) m (- b e)) (list m)))
    ((>= l (- (+ hsp (* 2.0 e)) 1e-6)) (ed:CED:grid a b (+ m (* 0.5 hsp)) hsp e))
    ((>= l (- ed:CED:*short* 1e-6)) (list (+ a e) (- b e)))
    (T (list m)))
)
;;; CLIP-BAR 클립·행거 겹침 풀기
;;; l 에서 x 에 가장 가까운 값 / nil
(defun ed:CED:near (x l / r)
  (foreach y l (if (or (null r) (< (abs (- y x)) (abs (- r x)))) (setq r y)))
  r
)
;;; cs 의 어느 것과도 g 보다 가까운가
(defun ed:CED:clash (x cs g / c) (and (setq c (ed:CED:near x cs)) (< (abs (- x c)) (- g 1e-6))))
;;; 클립과 겹치는 행거 수
(defun ed:CED:hits (cs hs / n)
  (setq n 0)
  (foreach h hs (if (ed:CED:clash h cs ed:CED:*cb-gap*) (setq n (1+ n))))
  n
)
;;; 행거와 가장 가까운 클립까지 거리의 가장 작은 값
(defun ed:CED:mind (cs hs / r c d)
  (setq r 1e9)
  (foreach h hs (if (and (setq c (ed:CED:near h cs)) (< (setq d (abs (- h c))) r)) (setq r d)))
  r
)
;;; 클립 줄 고르기 · 행거 옮기기 · 남은 겹침은 클립 비키기 → (클립들 행거들)
;;;   a b 마감 끝, m 가운데, csp 클립 간격, hs 행거 자리, mid 가운데부터
(defun ed:CED:cb-fit (a b m csp hs mid / g lo hi c0 c1 cs out c d x ok s)
  (setq g ed:CED:*cb-gap* lo (+ a ed:CED:*edge*) hi (- b ed:CED:*edge*)
        c0 (ed:CED:grid a b m csp ed:CED:*edge*) c1 (ed:CED:grid a b (+ m (* 0.5 csp)) csp ed:CED:*edge*))
  (setq cs (cond ((null c1) c0)
                 (mid c1)
                 ((< (ed:CED:hits c1 hs) (ed:CED:hits c0 hs)) c1)
                 ((and (= (ed:CED:hits c1 hs) (ed:CED:hits c0 hs)) (> (ed:CED:mind c1 hs) (+ (ed:CED:mind c0 hs) 1e-6))) c1)
                 (T c0)))
  ;; 겹치는 행거 → 천장 가운데 쪽으로, 클립에서 g (안 되면 반대쪽, 그래도 안 되면 그대로)
  (foreach h hs
    (setq c (ed:CED:near h cs) ok nil)
    (if (and c (< (abs (- h c)) (- g 1e-6)) (not (and mid (equal h m 1e-6))))
      (progn
        (setq d (if (> h m) -1.0 1.0))
        (foreach s (list d (- d))
          (setq x (+ c (* s g)))
          (if (and (not ok) (<= (- lo 1e-6) x (+ hi 1e-6)) (not (ed:CED:clash x cs g))) (setq ok x)))))
    (setq out (cons (if ok ok h) out)))
  (setq hs (reverse out) out nil)
  ;; 남은 겹침 → 클립을 행거에서 g 비킴 (행거 반대쪽 먼저)
  (foreach c cs
    (setq x (ed:CED:near c hs) ok nil)
    (if (and x (< (abs (- c x)) (- g 1e-6)))
      (progn
        (setq d (if (< c x) -1.0 (if (> c x) 1.0 (if (> c m) 1.0 -1.0))))
        (foreach s (list d (- d))
          (setq ok (cond (ok) ((<= (- lo 1e-6) (+ x (* s g)) (+ hi 1e-6)) (+ x (* s g))))))))
    (setq out (cons (if ok ok c) out)))
  (list (vl-sort (reverse out) '<) hs)
)
;;; 두 목록 합치기 (1 안으로 같은 자리는 하나), 작은 쪽부터
(defun ed:CED:merge (xs ys / out)
  (foreach y ys (if (not (vl-some '(lambda (x) (equal x y 1.0)) xs)) (setq xs (cons y xs))))
  (vl-sort xs '<)
)

;;; ---------- 레이어·블록·객체 ----------
;;; 선종류: names 앞 이름부터 — 도면에 있으면 그대로, 없으면 acadltiso.lin 등에서 불러옴, 그래도 없으면 *ltdefs* 정의(HID·CEN)로 만듦.
;;;  안 되면 다음 이름 (HID → HIDDEN, CEN → CENTER) → 이름 / nil
(defun ed:CED:ltype (names / r f d)
  (foreach nm names
    (if (and (null r) (tblsearch "LTYPE" nm)) (setq r nm))
    (foreach fl (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin")))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if (and (null r) (setq f (findfile fl)))
        (progn
          (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:CED:doc)) nm f))
          (if (tblsearch "LTYPE" nm) (setq r nm)))))
    (if (and (null r) (setq d (assoc nm ed:CED:*ltdefs*)))
      (progn
        (ed:CED:ltype-make d)
        (if (tblsearch "LTYPE" nm) (setq r nm)))))
  r
)
;;; 선종류 정의 d = (이름 설명 길이…) 로 도면에 선종류를 만듦 (양수 = 선, 음수 = 틈, 0 = 점)
(defun ed:CED:ltype-make (d)
  (vl-catch-all-apply 'entmake
    (list (append (list '(0 . "LTYPE") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLinetypeTableRecord")
                        (cons 2 (car d)) '(70 . 0) (cons 3 (cadr d)) '(72 . 65)
                        (cons 73 (length (cddr d))) (cons 40 (apply '+ (mapcar 'abs (cddr d)))))
                  (apply 'append (mapcar '(lambda (x) (list (cons 49 x) '(74 . 0))) (cddr d))))))
)
;;; 이름 → 레이어 이름. 없으면 정한 색(·선종류)으로 만듦, 있으면 그대로. 못 만들면 현재 레이어
(defun ed:CED:layer (nm / p ly lt)
  (if (and (not (tblsearch "LAYER" nm)) (setq p (assoc nm ed:CED:*lays*)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:CED:doc)) nm)))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Color (list ly (cadr p)))
          (setq lt (ed:CED:ltype (caddr p)))
          (if lt (vl-catch-all-apply 'vla-put-Linetype (list ly lt)))))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)
(defun ed:CED:locked (/ r out)
  (foreach p ed:CED:*lays*
    (setq r (tblsearch "LAYER" (car p)))
    (if (and r (= 4 (logand 4 (cdr (assoc 70 r))))) (setq out (cons (car p) out))))
  (reverse out)
)
;;; 모양 자료 한 줄 → 블록 안 DXF (블록 기준점 = 0,0)
(defun ed:CED:bdxf (d / ly)
  (setq ly (ed:CED:layer (cadr d)))
  (cond
    ((= (car d) "L") (list '(0 . "LINE") (cons 8 ly) (list 10 (nth 2 d) (nth 3 d) 0.0) (list 11 (nth 4 d) (nth 5 d) 0.0)))
    ((= (car d) "P")
     (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 ly) '(100 . "AcDbPolyline")
                   (cons 90 (length (nth 3 d))) (cons 70 (nth 2 d)))
             (apply 'append (mapcar '(lambda (q) (list (list 10 (car q) (cadr q)) (cons 42 (caddr q)))) (nth 3 d)))))
    ((= (car d) "A")
     (list '(0 . "ARC") (cons 8 ly) (list 10 (nth 2 d) (nth 3 d) 0.0) (cons 40 (nth 4 d))
           (cons 50 (* pi (/ (nth 5 d) 180.0))) (cons 51 (* pi (/ (nth 6 d) 180.0)))))
    ((= (car d) "C") (list '(0 . "CIRCLE") (cons 8 ly) (list 10 (nth 2 d) (nth 3 d) 0.0) (cons 40 (nth 4 d)))))
)
;;; 블록이 없으면 만듦 → 블록 이름 / nil(못 만듦)
(defun ed:CED:blk (nm data)
  (if (not (tblsearch "BLOCK" nm))
    (progn
      (entmake (list '(0 . "BLOCK") (cons 2 nm) '(70 . 0) '(10 0.0 0.0 0.0)))
      (foreach d data (entmake (ed:CED:bdxf d)))
      (entmake '((0 . "ENDBLK")))))
  (if (tblsearch "BLOCK" nm) nm)
)
;;; 이번 실행에서 만든 객체 모음
(defun ed:CED:add (e) (if e (setq ed:CED:*es* (cons e ed:CED:*es*))) e)
;;; UCS (x y) → WCS 점 (높이 ed:CED:*z*)
(defun ed:CED:w (x y) (trans (list x y ed:CED:*z*) 1 0))
(defun ed:CED:ln (lay x1 y1 x2 y2)
  (ed:CED:add (entmakex (list '(0 . "LINE") (cons 8 (ed:CED:layer lay)) (cons 10 (ed:CED:w x1 y1)) (cons 11 (ed:CED:w x2 y2)))))
)
;;; 폴리선 pts = ((x y 볼록) ...) UCS
(defun ed:CED:pl (lay cl pts)
  (ed:CED:add
    (entmakex
      (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (ed:CED:layer lay)) '(100 . "AcDbPolyline")
                    (cons 90 (length pts)) (cons 70 cl) (cons 38 (caddr (ed:CED:w 0.0 0.0))))
              (apply 'append
                     (mapcar '(lambda (q / p) (setq p (ed:CED:w (car q) (cadr q))) (list (list 10 (car p) (cadr p)) (cons 42 (caddr q))))
                             pts)))))
)
(defun ed:CED:rect (lay x1 y1 x2 y2)
  (ed:CED:pl lay 1 (list (list x1 y1 0.0) (list x2 y1 0.0) (list x2 y2 0.0) (list x1 y2 0.0)))
)
;;; 목재 단면 45×45: COR 사각 + HAT 대각선 둘
(defun ed:CED:sq (x1 y1 x2 y2)
  (ed:CED:rect "COR" x1 y1 x2 y2)
  (ed:CED:ln "HAT" x1 y1 x2 y2)
  (ed:CED:ln "HAT" x2 y1 x1 y2)
)
(defun ed:CED:ins (nm x y)
  (ed:CED:add (entmakex (list '(0 . "INSERT") (cons 8 (ed:CED:layer "COR")) (cons 2 nm) (cons 10 (ed:CED:w x y))
                              '(41 . 1.0) '(42 . 1.0) '(43 . 1.0) (cons 50 ed:CED:*ang*))))
)
;;; 모양 자료 그리기: 원점 (ox oy), sx = 1(그대로) / −1(좌우 뒤집기), lay = 레이어(nil = 자료의 레이어)
(defun ed:CED:shape (data ox oy sx lay)
  (foreach d data
    (cond
      ((= (car d) "L")
       (ed:CED:ln (if lay lay (cadr d)) (+ ox (* sx (nth 2 d))) (+ oy (nth 3 d)) (+ ox (* sx (nth 4 d))) (+ oy (nth 5 d))))
      ((= (car d) "P")
       (ed:CED:pl (if lay lay (cadr d)) (nth 2 d)
                  (mapcar '(lambda (q) (list (+ ox (* sx (car q))) (+ oy (cadr q)) (* sx (caddr q)))) (nth 3 d))))))
)

;;; ---------- 천장 부분 그리기 ----------
;;; 마감 (COR): 겹마다 수평선, ends = 양 끝 세로선도
(defun ed:CED:board (a b f tk np ends / i)
  (setq i 0)
  (while (<= i np) (ed:CED:ln "COR" a (+ f (* i tk)) b (+ f (* i tk))) (setq i (1+ i)))
  (if ends (progn (ed:CED:ln "COR" a f a (+ f (* np tk))) (ed:CED:ln "COR" b f b (+ f (* np tk)))))
)
;;; 캐링 채널 (아랫면 yc): COR 위·아래·양 끝 + HID 안쪽 둘
(defun ed:CED:channel (a b yc / h i)
  (setq h ed:CED:*ch-h* i ed:CED:*ch-in*)
  (ed:CED:ln "COR" a yc b yc)
  (ed:CED:ln "COR" a (+ yc h) b (+ yc h))
  (ed:CED:ln "COR" a yc a (+ yc h))
  (ed:CED:ln "COR" b yc b (+ yc h))
  (ed:CED:ln "HID" a (+ yc i) b (+ yc i))
  (ed:CED:ln "HID" a (- (+ yc h) i) b (- (+ yc h) i))
)
;;; 행거볼트: 블록(채널 아랫면 − 4.5) + 볼트 두 줄 ETC (위 끝 → 블록 기준점 + 135)
(defun ed:CED:bolts (hs yc top / yh r)
  (setq yh (- yc ed:CED:*hg-dy*) r ed:CED:*hg-rod*)
  (foreach h hs
    (ed:CED:ins ed:CED:*b-hanger* h yh)
    (ed:CED:ln "ETC" (+ h (car r)) top (+ h (car r)) (+ yh (caddr r)))
    (ed:CED:ln "ETC" (+ h (cadr r)) top (+ h (cadr r)) (+ yh (caddr r))))
)
;;; 목재 커튼박스 (o = 벽 이격점, sx 1 왼쪽 벽 / −1 오른쪽 벽), tk 마감 한 겹, tt 마감 전체, top 달대 위 끝
;;; 커튼박스 안 가로 위치: 벽 이격점 o 에서 sx 쪽으로 v
(defun ed:CED:bx (o sx v) (+ o (* sx v)))
(defun ed:CED:wbox (o sx f tk tt top / w d wd)
  (setq w ed:CED:*box-w* d ed:CED:*box-d* wd ed:CED:*wd*)
  ;; 윗판·세로판 (COR, 마감 한 겹 두께)
  (ed:CED:ln "COR" (ed:CED:bx o sx 0.0) (+ f d) (ed:CED:bx o sx 0.0) (+ f d tk))
  (ed:CED:ln "COR" (ed:CED:bx o sx 0.0) (+ f d) (ed:CED:bx o sx w) (+ f d))
  (ed:CED:ln "COR" (ed:CED:bx o sx 0.0) (+ f d tk) (ed:CED:bx o sx (+ w tk)) (+ f d tk))
  (ed:CED:ln "COR" (ed:CED:bx o sx w) f (ed:CED:bx o sx w) (+ f d))
  (ed:CED:ln "COR" (ed:CED:bx o sx (+ w tk)) f (ed:CED:bx o sx (+ w tk)) (+ f d tk))
  ;; 윗판 위 각재 둘 + 윗선
  (ed:CED:sq (ed:CED:bx o sx 0.0) (+ f d tk) (ed:CED:bx o sx wd) (+ f d tk wd))
  (ed:CED:sq (ed:CED:bx o sx (- (+ w tk) wd)) (+ f d tk) (ed:CED:bx o sx (+ w tk)) (+ f d tk wd))
  (ed:CED:ln "COR" (ed:CED:bx o sx wd) (+ f d tk wd) (ed:CED:bx o sx (- (+ w tk) wd)) (+ f d tk wd))
  ;; 커튼박스 달대 (세로판 바깥. 안쪽 선은 끝 각재 위, 바깥 선은 마감 윗면부터 — 견본대로) + 달대받이
  (ed:CED:ln "ETC" (ed:CED:bx o sx (+ w tk)) (+ f tt wd) (ed:CED:bx o sx (+ w tk)) top)
  (ed:CED:ln "ETC" (ed:CED:bx o sx (+ w tk wd)) (+ f tt) (ed:CED:bx o sx (+ w tk wd)) top)
  (ed:CED:sq (ed:CED:bx o sx (+ w tk wd)) (- top wd) (ed:CED:bx o sx (+ w tk wd wd)) top)
  ;; 모서리 몰딩 (세로판 아래)
  (ed:CED:rect "COR" (ed:CED:bx o sx w) (- f (cadr ed:CED:*wd-mold*)) (ed:CED:bx o sx (+ w (car ed:CED:*wd-mold*))) f)
)

;;; ---------- 그리기 (대화창·점 묻기 없음) ----------
;;; p1 p2 = 두 안쪽 모서리 (UCS). → (객체목록 행거수 클립·반자틀수 마감길이 안내|nil) / 안내 문자열
(defun ed:CED:make (cfg p1 p2 / bad k tk np tt gap x1 x2 yr f top bl br a0 b0 a b m hs cs need wd dir note mo)
  (cond
    ((setq bad (ed:CED:chk cfg)) bad)
    ((< (abs (- (car p2) (car p1))) 1.0) "두 점의 가로 거리가 없습니다 — 양쪽 벽 면의 안쪽 모서리를 찍으세요")
    (T
     (setq k (ed:CED:kind cfg) tk (ed:CED:thk cfg) np (ed:CED:ply cfg) tt (* tk np) gap (ed:CED:val cfg "gap")
           x1 (min (car p1) (car p2)) x2 (max (car p1) (car p2)) yr (cadr p1)
           f (if (ed:CED:slab-p cfg) (- yr (ed:CED:dist cfg)) (+ yr (ed:CED:dist cfg)))
           top (if (ed:CED:slab-p cfg) yr (+ f ed:CED:*up*))
           bl (ed:CED:box-l cfg) br (ed:CED:box-r cfg) wd ed:CED:*wd*
           a0 (+ x1 gap) b0 (- x2 gap)
           ed:CED:*z* (if (caddr p1) (caddr p1) 0.0)
           ed:CED:*ang* (angle '(0.0 0.0 0.0) (trans '(1.0 0.0 0.0) 1 0 T))
           ed:CED:*es* nil)
     (if (and (not (ed:CED:slab-p cfg)) (> (abs (- (cadr p2) (cadr p1))) 0.5))
       (setq note "두 점 높이가 달라 첫째 점 높이를 바닥 마감으로 씀"))
     ;; 마감(배치) 범위 a ~ b
     (cond
       ((= k "M") (setq a (+ a0 (if bl ed:CED:*mb-boxend* ed:CED:*mb-end*)) b (- b0 (if br ed:CED:*mb-boxend* ed:CED:*mb-end*))))
       ((= k "C") (setq a (+ a0 ed:CED:*cb-end*) b (- b0 ed:CED:*cb-end*)))
       (T (setq a (+ a0 (if bl (+ ed:CED:*box-w* tk) 0.0)) b (- b0 (if br (+ ed:CED:*box-w* tk) 0.0)))))
     ;; 행거·달대가 들어갈 높이 (천장 마감면 → 위 끝)
     (setq need (cond ((= k "M") (+ tt ed:CED:*mb-h* (- ed:CED:*hg-dy*) (caddr ed:CED:*hg-rod*)))
                      ((= k "C") (+ tt ed:CED:*cb-ch* (- ed:CED:*hg-dy*) (caddr ed:CED:*hg-rod*)))
                      ((or bl br) (max (+ tt wd wd) (+ ed:CED:*box-d* tk wd wd)))
                      (T (+ tt wd wd))))
     (cond
       ((< (- b a) ed:CED:*minw*)
        (strcat "천장 폭이 너무 좁습니다 (벽 사이 " (ed:CED:f1 (- x2 x1)) ", 마감 길이 " (ed:CED:f1 (- b a)) ")"))
       ((< (- top f) (- need 1e-6))
        (strcat "슬라브 하단에서 천장 마감면까지 " (ed:CED:f1 (- top f)) " — 천장틀을 넣으려면 " (ed:CED:f1 need) " 넘게 띄우세요"))
       ((not (and (ed:CED:blk ed:CED:*b-hanger* ed:CED:*hanger*) (ed:CED:blk ed:CED:*b-mclip* ed:CED:*mb-clip*)
                  (ed:CED:blk ed:CED:*b-cclip* ed:CED:*cb-clip*)))
        "천장틀 블록을 만들 수 없습니다")
       (T
        (setq m (* 0.5 (+ a b)) hs (ed:CED:hangers a b (ed:CED:val cfg "hsp") (ed:CED:hmid-p cfg)))
        (cond
          ;; M-BAR: 마감 · M-BAR 클립 · 채널 · 행거볼트 · 몰딩 또는 커튼박스
          ((= k "M")
           (ed:CED:board a b f tk np T)
           (ed:CED:channel a b (+ f tt ed:CED:*mb-h*))
           (if bl (ed:CED:shape ed:CED:*mb-box* a0 f 1.0 nil) (ed:CED:shape ed:CED:*mb-trim* a0 f 1.0 nil))
           (if br (ed:CED:shape ed:CED:*mb-box* b0 f -1.0 nil) (ed:CED:shape ed:CED:*mb-trim* b0 f -1.0 nil))
           (setq cs (ed:CED:grid a b (+ m ed:CED:*mb-off*) ed:CED:*mb-sp* ed:CED:*edge*))
           (foreach c cs (ed:CED:ins ed:CED:*b-mclip* c (+ f tt)))
           (ed:CED:bolts hs (+ f tt ed:CED:*mb-h*) top))
          ;; CLIP-BAR: 마감 · 클립바 · 채널(벽 이격점에서 50) · 행거볼트 · 트림
          ((= k "C")
           (ed:CED:board a b f tk np T)
           (ed:CED:channel (+ a0 ed:CED:*cb-chend*) (- b0 ed:CED:*cb-chend*) (+ f tt ed:CED:*cb-ch*))
           (ed:CED:shape ed:CED:*cb-trim* a0 f 1.0 "COR")
           (ed:CED:shape ed:CED:*cb-trim* b0 f -1.0 "COR")
           (setq cs (ed:CED:cb-fit a b m (ed:CED:val cfg "csp") hs (ed:CED:hmid-p cfg)) hs (cadr cs) cs (car cs))
           (foreach c cs (ed:CED:ins ed:CED:*b-cclip* c (+ f tt)))
           (ed:CED:bolts hs (+ f tt ed:CED:*cb-ch*) top))
          ;; 목재: 마감 · 반자틀받이 · 끝 각재 · 반자틀 단면 · 달대 · 달대받이 · 몰딩 또는 커튼박스
          (T
           (ed:CED:ln "COR" (if bl (+ a0 ed:CED:*box-w*) a) f (if br (- b0 ed:CED:*box-w*) b) f)
           (setq mo 1)
           (while (<= mo np) (ed:CED:ln "COR" a (+ f (* mo tk)) b (+ f (* mo tk))) (setq mo (1+ mo)))
           (ed:CED:ln "COR" (+ a wd) (+ f tt wd) (- b wd) (+ f tt wd))
           (ed:CED:sq a (+ f tt) (+ a wd) (+ f tt wd))
           (ed:CED:sq (- b wd) (+ f tt) b (+ f tt wd))
           (setq cs (ed:CED:merge (ed:CED:grid a b m ed:CED:*wd-sp* ed:CED:*edge*) hs))
           (foreach c cs (ed:CED:sq (- c (* 0.5 wd)) (+ f tt) (+ c (* 0.5 wd)) (+ f tt wd)))
           (foreach h hs
             (setq dir (if (> (+ h (* 2.5 wd)) (- b wd)) -1.0 1.0))
             (ed:CED:ln "ETC" (+ h (* dir 0.5 wd)) (+ f tt wd) (+ h (* dir 0.5 wd)) top)
             (ed:CED:ln "ETC" (+ h (* dir 1.5 wd)) (+ f tt wd) (+ h (* dir 1.5 wd)) top)
             (ed:CED:sq (+ h (* dir 1.5 wd)) (- top wd) (+ h (* dir 2.5 wd)) top))
           (setq mo ed:CED:*wd-mold*)
           (if bl (ed:CED:wbox a0 1.0 f tk tt top) (ed:CED:rect "COR" a0 (- f (cadr mo)) (+ a0 (car mo)) f))
           (if br (ed:CED:wbox b0 -1.0 f tk tt top) (ed:CED:rect "COR" (- b0 (car mo)) (- f (cadr mo)) b0 f))))
        (list (reverse ed:CED:*es*) (length hs) (length cs) (- b a) note)))))
)
(defun ed:CED:info (cfg r / k)
  (setq k (ed:CED:kind cfg))
  (strcat (ed:CED:brief cfg) " — 마감 길이 " (ed:CED:f1 (nth 3 r))
          (if (= k "W") " · 달대 " " · 행거볼트 ") (itoa (nth 1 r)) "개"
          (if (= k "W") " · 반자틀 " " · 클립 ") (itoa (nth 2 r)) "개"
          (if (ed:CED:slab-p cfg) "" " · 행거 위 끝 = 천장 마감면 + 500")
          (if (nth 4 r) (strcat " · " (nth 4 r)) ""))
)

;;; ---------- 대화창 ----------
(defun ed:CED:radio (key lab) (strcat "      : radio_button { key = \"" key "\"; label = \"" lab "\"; }"))
(defun ed:CED:dcl ()
  (list "ed_ced : dialog {"
        "  label = \"천장틀·마감 그리기 (ED_CED)\";"
        "  : boxed_radio_row {"
        "    label = \"천장틀 종류\"; key = \"kind\";"
        (ed:CED:radio "kM" "M-BAR") (ed:CED:radio "kC" "CLIP-BAR") (ed:CED:radio "kW" "목재 천장틀")
        "  }"
        "  : boxed_column {"
        "    label = \"높이 기준 (찍는 두 점 = 벽 면과 기준선이 만나는 안쪽 모서리)\";"
        "    : radio_row {"
        "      key = \"ref\";"
        (ed:CED:radio "slab" "슬라브 하단") (ed:CED:radio "floor" "바닥 마감 (행거 위 끝 = 마감면 + 500)")
        "    }"
        "    : edit_box { key = \"dist\"; label = \"기준선에서 천장 마감면까지\"; edit_width = 8; }"
        "  }"
        "  : boxed_column {"
        "    label = \"천장 마감 (COR, CLIP-BAR 는 한 겹)\";"
        "    : radio_row {"
        "      key = \"ply\"; label = \"겹 수\";"
        (ed:CED:radio "p1" "1겹") (ed:CED:radio "p2" "2겹")
        "    }"
        "    : edit_box { key = \"thk\"; label = \"한 겹 두께 (9.5·12·12.5·15 등)\"; edit_width = 8; }"
        "  }"
        "  : boxed_radio_row {"
        "    label = \"커튼박스 (M-BAR·목재)\"; key = \"box\";"
        (ed:CED:radio "none" "없음") (ed:CED:radio "left" "왼쪽") (ed:CED:radio "right" "오른쪽") (ed:CED:radio "both" "양쪽")
        "  }"
        "  : boxed_column {"
        "    label = \"배치\";"
        "    : radio_row {"
        "      key = \"csp\"; label = \"CLIP-BAR 클립 간격\";"
        (ed:CED:radio "c300" "300") (ed:CED:radio "c450" "450") (ed:CED:radio "c600" "600")
        "    }"
        "    : edit_box { key = \"hsp\"; label = \"행거볼트·달대 간격\"; edit_width = 8; }"
        "    : radio_row {"
        "      key = \"hst\"; label = \"행거볼트·달대 시작\";"
        (ed:CED:radio "hhalf" "가운데 ± 간격/2") (ed:CED:radio "hmid" "가운데부터")
        "    }"
        "    : edit_box { key = \"gap\"; label = \"양쪽 벽에서 띄울 거리\"; edit_width = 8; }"
        "  }"
        "  : text { key = \"msg\"; width = 72; }"
        "  : text { key = \"msg2\"; width = 72; }"
        "  : text { key = \"how\"; width = 72; }"
        "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
        "}")
)
;;; 화면 값 → 설정 (두께·겹 수는 지금 종류, 거리는 지금 기준의 키로)
(defun ed:CED:d-read (cfg / v)
  (setq v (get_tile "ply"))
  (if (and (/= (ed:CED:kind cfg) "C") (member v '("p1" "p2"))) (setq cfg (ed:c1:cfg-set cfg (ed:CED:k-ply cfg) (substr v 2))))
  (setq cfg (ed:c1:cfg-set cfg (ed:CED:k-thk cfg) (vl-string-trim " " (get_tile "thk"))))
  (setq cfg (ed:c1:cfg-set cfg (ed:CED:k-dist cfg) (vl-string-trim " " (get_tile "dist"))))
  (setq v (get_tile "box"))
  (if (and (/= (ed:CED:kind cfg) "C") (member v '("none" "left" "right" "both"))) (setq cfg (ed:c1:cfg-set cfg "box" v)))
  (setq v (get_tile "csp"))
  (if (member v '("c300" "c450" "c600")) (setq cfg (ed:c1:cfg-set cfg "csp" (substr v 2))))
  (setq v (get_tile "hst"))
  (if (member v '("hhalf" "hmid")) (setq cfg (ed:c1:cfg-set cfg "hst" (substr v 2))))
  (foreach k '("hsp" "gap") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  cfg
)
;;; 설정 → 종류·기준에 딸린 칸
(defun ed:CED:d-put (cfg / c)
  (set_tile "kind" (strcat "k" (ed:CED:kind cfg)))
  (set_tile "ref" (ed:c1:cfg-get cfg "ref"))
  (set_tile "ply" (strcat "p" (itoa (ed:CED:ply cfg))))
  (set_tile "thk" (ed:c1:cfg-get cfg (ed:CED:k-thk cfg)))
  (set_tile "dist" (ed:c1:cfg-get cfg (ed:CED:k-dist cfg)))
  (set_tile "box" (ed:CED:box cfg))
  (setq c (= (ed:CED:kind cfg) "C"))
  (foreach k '("none" "left" "right" "both") (mode_tile k (if c 1 0)))
  (foreach k '("c300" "c450" "c600") (mode_tile k (if c 0 1)))
  (mode_tile "p2" (if c 1 0))
)
;;; 긴 안내 글 s 를 n 칸(한글 2 · 영문 1)이 넘으면 그 앞의 마지막 " · " 에서 나눔 → (첫 줄 둘째 줄)
(defun ed:CED:two (s n / i w p)
  (setq i 1 w 0)
  (while (and (<= i (strlen s)) (<= w n))
    (if (= (substr s i 3) " · ") (setq p i))
    (setq w (+ w (if (> (ascii (substr s i 1)) 127) 2 1)) i (1+ i)))
  (if (and p (> w n)) (list (substr s 1 (1- p)) (substr s (+ p 3))) (list s ""))
)
(defun ed:CED:d-show (cfg / e m)
  (setq e (ed:CED:chk cfg))
  (setq m (ed:CED:two (if e (strcat "확인 필요: " e) (ed:CED:brief cfg)) 80))
  (set_tile "msg" (car m))
  (set_tile "msg2" (cadr m))
  (set_tile "how"
    (strcat "[확인] 뒤: 첫째 안쪽 모서리 → 둘째 안쪽 모서리 (반복, Enter = 끝)"
            (cond ((= (ed:CED:kind cfg) "M") " · M-BAR 클립 450") ((= (ed:CED:kind cfg) "W") " · 반자틀 450") (T ""))))
  e
)
;;; 종류·기준 바꾸기: 지금 칸 값을 지금 종류·기준에 넣고, 새 종류·기준의 값을 칸에
;;;   종류를 CLIP-BAR 로 바꾸면 마감 두께는 늘 기본값(1)
(defun ed:CED:d-set (cfg key val)
  (setq cfg (ed:CED:d-read cfg) cfg (ed:c1:cfg-set cfg key val))
  (if (and (= key "kind") (= val "C")) (setq cfg (ed:CED:cb-reset cfg)))
  (ed:CED:d-put cfg)
  (ed:CED:d-show cfg)
  cfg
)
(defun ed:CED:dialog (cfg / id st)
  (setq st 0 id -1 ed:CED:*tmp* (ed:c1:dcl-write (ed:CED:dcl)))
  (cond
    ((null ed:CED:*tmp*) (ed:c1:say "[ED] 대화창 파일을 만들 수 없습니다."))
    ((or (< (setq id (load_dialog ed:CED:*tmp*)) 0) (not (new_dialog "ed_ced" id)))
     (if (>= id 0) (unload_dialog id))
     (ed:c1:say "[ED] 대화창을 열 수 없습니다."))
    (T
     (ed:CED:d-put cfg)
     (set_tile "csp" (strcat "c" (ed:c1:cfg-get cfg "csp")))
     (set_tile "hsp" (ed:c1:cfg-get cfg "hsp"))
     (set_tile "hst" (strcat "h" (ed:c1:cfg-get cfg "hst")))
     (set_tile "gap" (ed:c1:cfg-get cfg "gap"))
     (foreach k '("M" "C" "W") (action_tile (strcat "k" k) (strcat "(setq cfg (ed:CED:d-set cfg \"kind\" \"" k "\"))")))
     (foreach k '("slab" "floor") (action_tile k (strcat "(setq cfg (ed:CED:d-set cfg \"ref\" \"" k "\"))")))
     (foreach k '("p1" "p2" "thk" "dist" "none" "left" "right" "both" "c300" "c450" "c600" "hsp" "hhalf" "hmid" "gap")
       (action_tile k "(setq cfg (ed:CED:d-read cfg)) (ed:CED:d-show cfg)"))
     (action_tile "accept" "(setq cfg (ed:CED:d-read cfg)) (if (null (ed:CED:d-show cfg)) (done_dialog 1))")
     (action_tile "cancel" "(done_dialog 0)")
     (ed:CED:d-show cfg)
     (setq st (start_dialog))
     (unload_dialog id)))
  (setq ed:CED:*tmp* (ed:c1:dcl-delete ed:CED:*tmp*))
  (if (= st 1) cfg)
)
;;; CLIP-BAR 마감 두께를 기본값으로
(defun ed:CED:cb-reset (cfg) (ed:c1:cfg-set cfg "thkC" ed:CED:*cb-thk*))
;;; 대화창 → 설정 파일에 저장 (CLIP-BAR 두께는 기본값으로 저장 = 기억하지 않음), 이번 실행에는 고친 값
(defun ed:CED:ask (cfg / r)
  (if (setq r (ed:CED:dialog cfg)) (progn (ed:c1:cfg-save "ED_CED" (ed:CED:cb-reset r)) r))
)

;;; ---------- ED_CED 명령 ----------
(defun ed:CED:loop (cfg / run p q res cnt lk)
  (setq run T cnt 0)
  (while run
    (ed:c1:say (strcat "[ED_CED] " (ed:CED:brief cfg)))
    (initget "S")
    (setq p (getpoint "\n[ED_CED] 첫째 안쪽 모서리(벽 면 · 기준선) 또는 [설정(S)] <끝>: "))
    (cond
      ((null p) (setq run nil))
      ((= p "S") (if (setq res (ed:CED:ask cfg)) (setq cfg res)))
      ((ed:CED:chk cfg) nil)
      ((setq lk (ed:CED:locked))
       (ed:c1:say (strcat "[ED_CED] 잠긴 레이어가 있어 그리지 않습니다: " (vl-princ-to-string lk))))
      ((setq q (getpoint p "\n[ED_CED] 둘째 안쪽 모서리 (맞은편 벽 면): "))
       (setq res (ed:CED:make cfg p q))
       (if (= (type res) 'STR)
         (ed:c1:say (strcat "[ED_CED] 그리지 않았습니다: " res))
         (progn
           (setq cnt (1+ cnt))
           (ed:c1:say (strcat "[ED_CED] " (ed:CED:info cfg res))))))))
  cnt
)

(defun c:ED_CED (/ *error* st cfg n)
  (defun *error* (msg)
    (setq ed:CED:*tmp* (ed:c1:dcl-delete ed:CED:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_CED] 오류: " msg)))
    (princ))
  (if (not (ed:CED:ucs-ok))
    (ed:c1:say "[ED_CED] UCS 가 평면(XY)과 나란할 때만 그립니다.")
    (progn
      (setq st (ed:c1:begin '("CMDECHO" "DIMZIN")))
      (setvar "CMDECHO" 0)
      (setvar "DIMZIN" 0)
      (setq cfg (ed:CED:cb-reset (ed:CED:fix (ed:c1:cfg-load "ED_CED" ed:CED:*def*) ed:CED:*kinds*)))
      ;; 명령을 실행하면 대화창 먼저 (스크립트 실행 중에는 기억 값 그대로)
      (if (not (ed:CED:script-p)) (setq cfg (ed:CED:ask cfg)))
      (if cfg (setq n (ed:CED:loop cfg)))
      (setq st (ed:c1:end st))
      (if cfg (ed:c1:report "ED_CED" n 0 0))))
  (princ)
)

(prompt "\n[ED] 천장틀·마감 그리기 로드 완료 — 명령: ED_CED")
(princ)
