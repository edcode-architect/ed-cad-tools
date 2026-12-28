;;;@ID        ED_AF
;;;@이름      벽 마감선·단열선 자동 생성
;;;@분류      Architecture
;;;@명령      ED_AF
;;;@유형      B
;;;@버전      0.2.13
;;;@기준버전  0.2.12
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.13 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.12 문구만 바꿈 - 검토 표시 글·안내의 'E로 감기'·'X 로 지움'(지금 대화창에 없는 단추)을 대화창 단추 이름 '끝막음 찍기'·'CHK 지우기'로 (동작 같음, 관리자 요청 2026-12-24) / 0.2.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SC 축척 설정 다시 쓰기(scl-set) / 0.2.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.7 대화창 문구의 긴 줄표(—)를 하이픈(-)으로 바꿈 - BricsCAD 는 임시 대화창 파일을 한글 ANSI(CP949)로 써서 CP949 에 없는 '—' 에서 줄이 잘려 '구문 오류 - 의외 기호' 로 대화창이 뜨지 않았음 (동작 같음, 대안 CAD 시험 2026-12-09) · 선종류를 Autodesk 선종류 파일에서 못 찾으면 BricsCAD 선종류 파일(iso.lin·default.lin)에서도 찾음 - BricsCAD 에서 단열재 BATTING·숨은선 등이 안 그려지던 문제 (AutoCAD·LT 는 앞쪽 파일을 먼저 찾아 그대로, 대안 CAD 시험 2026-12-09) / 0.2.6 외벽 구조 두께가 200 이 아니어도 알아봄 - 외벽 종류의 구조 두께들(기본 200 늘 포함)만큼 떨어진 COL 두 선을 콘크리트 띠로, 그 길이의 COL 끝막음을 벽 끝으로 봄 (AW 0.2.9 외벽 종류 구조 종류·두께 칸과 함께). 종류 목록 줄에 구조 표시, 수정해도 구조 칸은 그대로 (구조는 AW 대화창에서 고침). 공통 벽 정의 WL 7칸 기록 (관리자 2026-12-06) / 0.2.5 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.4 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.3 대화창의 'BATTING 축척 기준' 칸을 없앰 - BATTING 크기는 단열 두께·LTSCALE 로 자동(공통 값 0.05 그대로), 안내 한 줄로 (AW·AI 0.2.5 와 함께, 관리자 2026-11-16) / 0.2.2 공통 벽 정의(WL)를 AW·AI 와 같게 - BATTING 객체 선종류 축척을 '축척 기준'(LTSCALE 100·두께 100 일 때 축척, 기본 0.05, 결정 35·39) 으로 계산하고 대화창 칸도 'BATTING 축척 기준' 으로 (옛 'BATTING 기준 높이 20.32' 없앰, 두께 100·LTSCALE 100 에서 0.0492 → 0.05). AF 가 ED_WALL.txt 를 저장할 때 AW·AI 의 축척 기준·내벽 종류 목록(bs·itypes·icur)을 지우던 문제도 없어짐 (관리자 Q1 2026-11-13) / 0.2.1 주석만 바꿈 - 개인 리습 이름을 '참고 리습'으로, 줄바꿈 CRLF 로 (동작 같음, 검증 1단계 11-13) / 0.2.0 칸막이 두께를 여러 개(쉼표, 예 100,200) 받음 - 대화창 '칸막이(WAL) 두께' 칸, ED_AF.txt pt (빈칸이면 ED_WALL part 하나). 두께 200 WAL 내벽에 FIN 이 안 생기던 문제(01.dxf 가운데 내벽, 칸막이 100 만 알아봤음) · 칸막이 끝 닫는 선이 다른 칸막이 옆면과 한 줄이면 끝 마감선이 감기지 않던 문제(01 욕실 문 옆) · 화면 문구 '창 반환선' → '창 측면 마감선' (관리자 2026-11-13) / 0.1.9 대화창에서 선택한 외벽 종류로 적용 - 창 옆 벽 끝(끝 닫는 선)에서 마감을 개구부 쪽으로 마감 두께만큼 감고(최외부 선 늘림 + 감는 선), 창대 외부선(WID)을 새 최외부 선 줄로 옮겨 감는 선에 맞춤(관리자 화면 검토) · 선택한 벽의 외벽 면마다 최외부 선(바깥쪽 가장 먼 WAL·종류 레이어 선)을 T 자리로 옮기고(모서리·끝 닫는 선 따라옴, 끌 수 있음), 옛 ISL·INS·마감 안쪽 선은 새 자리로 바꿈. 같은 T 금지 없앰 (0.1.8 은 최외부 선 거리 T 로만 종류를 알아봐 150·125 밖에 안 되었음, 관리자 Q4 A안 2026-11-11) / 0.1.8 대화창 - 명령을 치면 대화창이 먼저 뜸(외벽 종류 목록 추가·수정·삭제, 단열재 모양, BATTING 기준 높이, 창 반환선·창호선·CHK). 벽 선택 전 빈 Enter = 대화창 다시, 스크립트 실행 중에는 대화창 없이. 같은 두께 T 인 종류는 만들지 않음 (관리자 2026-11-11) / 0.1.7 다시 실행해도 곡선 단열재를 겹쳐 그리지 않음(이미 있음 판정을 띠 가운데 줄 → 띠 안으로) · 최외부 선을 외벽 종류 레이어(WAL 말고, 예 석재 STN)에 그려도 외벽으로 알아봄 (G6 AF2 시험에서 찾음, 관리자 Q3 2026-11-11) / 0.1.6 관리자 화면 검토 반영 (2026-11-11): WAL 이 감싼 외벽 끝도 단열(INS·ISL)을 감음(결정 15 바꿈) · 외벽 안쪽 모서리 칸(WAL 모서리~COL 모서리)도 외벽으로 봐 단열이 만남 · 칸막이 마감선이 바깥 모서리·닫힌 끝을 감음 / 0.1.5 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.4 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.3 문틀 블록이 닿은 벽 끝도 감음(0.1.2 규칙 취소), 외벽 선 안쪽 모서리는 이웃도 외벽일 때만 줄임(ISL 이 INS 와 같이 시작) / 0.1.2 관리자 검토 반영: 벽 끝 판정 구역 깊이 30→160, 창호선 기본 고침, CHK 원 1×·글자 0.5×축척, 단열재 ISL.dxf 모양 / 0.1.1 외벽 단열 구역 안의 벽 토막에 마감선을 그리지 않음 (01.dxf) / 0.1.0 최초 작성 (참고 리습 v2.8 판단 규칙 + 벽 끝 감기 규칙, 결정 15·18·20)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 선택한 벽(COL 구조면·WAL·WID)을 읽어 실내 마감선·단열선을 자동으로 그립니다. (참고 리습 판단 + 벡터 계산)
;;; 사용법 : ED_AF → 대화창 (외벽 종류 추가·수정·삭제, 단열재 모양, 창·CHK 설정)
;;;          [벽 선택해 그리기] → 벽 객체 창 선택 → 끝 (빈 Enter = 대화창으로) / [끝막음 찍기] / [CHK 지우기] / [종료]
;;;          스크립트 실행 중에는 대화창 없이 명령창 (Enter = 벽 객체 선택, E = 끝막음 찍기, X = CHK 지우기)
;;; 외벽 구성: 목록에서 선택한 종류(이름·전체 두께 T·단열·마감·마감 레이어, AW·AI 와 함께 씀)로 선택한 벽의 외벽 면을 모두 정리
;;;          최외부 선 = 콘크리트 바깥쪽 WAL·종류 레이어 선 중 가장 먼 선 → T 자리로 옮김(모서리·끝 닫는 선 따라옴, 끌 수 있음)
;;;          옛 ISL·INS·마감 안쪽 선이 새 구성 자리와 다르면 지우고 새로 그림 (같은 벽에 종류를 바꿔 다시 돌려도 됨)
;;; 실내   : 구조면에서 25 안쪽 FIN. 안쪽 모서리는 서로 만나게 줄이고, 감는 벽 끝은 25 늘려 ㄷ자
;;; 외벽   : 콘크리트 바깥면 → INS(단열재, 단열 두께) · ISL(단열 경계) → 공간 → (마감 두께>0) 마감 안쪽 선(T−마감, 종류 레이어) → 최외부 선(T)
;;;          종류를 선택하지 않은 실행(스크립트·자동 시험)은 전처럼 최외부 선 거리 T 로 종류를 알아봄
;;; 벽 끝  : 끝막음 바깥 160 구역에 선·블록 선이 있으면 감지 않음(옆면·끝 선 위에 닿은 문틀은 감음), 비면 감음(실내 쪽만), WAL 이 감싸면 마감선은 감지 않고 단열을 감음
;;; 창     : 창틀 WID 선이 마감선 뒤 39~175 에 있으면 25 늘리고 창 측면 마감선. 창호선은 고침(기본, 25 옮김) / 보고만
;;; 단열재 : 곡선 폴리선(기본, 간격 0.4T 원호·사선 — ISL.dxf 모양, 띠 끝에서 자름) / BATTING 선종류 (크기는 단열 두께·LTSCALE 로 자동)
;;; 칸막이 : WAL 두 선(칸막이 두께)·끝을 닫는 선 바깥으로 FIN (바깥 모서리·닫힌 끝은 감음), 벽 마감선은 칸막이 접합부에서 끊음
;;; 검토   : 판단이 애매한 곳은 그리지 않고 CHK(트루컬러, 플롯 안 됨)에 원(반지름 1×축척) + 사유(높이 0.5×축척)
;;; 범위   : 0.1판은 직교 벽만 (사선·곡선은 CHK), 다시 실행해도 같은 선을 겹쳐 만들지 않음
;;; 레이어 : FIN·ISL·INS(없으면 7·6·6번색) · CHK, 객체 ByLayer (BATTING 은 객체 선종류)
;;; 기억   : 적용할 종류·최외부 선 옮기기·창 측면 마감선·창호선·CHK / 외벽 종류·단열 모양은 공통(ED_WALL, AW·AI 와 같음)
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [건축 그리기 공통 AX]는 ED_ADV·AO·AM·AW·AI·AF가, [공통 벽 정의 WL]은 ED_AW·AI·AF가 같은 코드입니다.
;;; 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:AF: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_AF — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [건축 그리기 공통 AX] ED_ADV·AO·AM 같은 코드 (고칠 때 함께) ----------
;;; 레이어: 없으면 7번색으로 만들고, 있으면 색을 건드리지 않음 (그룹 6 결정 16). 객체는 색·선종류 ByLayer
;;; 도면 축척: ED 공통 '도면 축척' 하나 (결정 5) — 그룹 5 면적·길이 공통 설정 파일 ED_QE.txt 의 scl 을 함께 씀
;;;   (ED_QA 등에서 바꾼 축척이 여기서도 쓰이고, 여기서 바꾸면 ED_QA 등에도 쓰임)
(setq ed:AF:*scl-def* '(("scl" . "100")))

(defun ed:AF:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:AF:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)
(defun ed:AF:3 (p) (list (float (car p)) (float (cadr p)) (if (caddr p) (float (caddr p)) 0.0)))
(defun ed:AF:wcs (p) (if p (trans p 1 0)))
;;; CAD 명령 실행 → T / nil (command-s 를 vl-catch-all-apply 로 감쌈)
(defun ed:AF:cmd (args) (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
(defun ed:AF:ss (lst / s)
  (setq s (ssadd))
  (foreach x lst (if (and x (entget x)) (ssadd x s)))
  s
)
(defun ed:AF:ss-list (s / i out)
  (if s (progn (setq i (sslength s)) (while (> i 0) (setq i (1- i) out (cons (ssname s i) out)))))
  out
)

;;; ---------- 설정 ----------
(defun ed:AF:num (cfg key dflt / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0)) v dflt)
)
;;; 숫자 → 설정용 문자열 (DIMZIN 영향 없이 끝 0 제거)
(defun ed:AF:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  s
)
(defun ed:AF:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:AF:flip (cfg key) (ed:c1:cfg-set cfg key (if (ed:AF:yes-p cfg key) "0" "1")))
;;; 값이 정해진 목록 밖이면 목록 첫째(기본값)로
(defun ed:AF:fix (cfg rules)
  (foreach k rules
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  cfg
)

;;; ---------- 도면 축척 (ED_QE.txt 의 scl) ----------
(defun ed:AF:scl () (ed:AF:num (ed:c1:cfg-load "ED_QE" ed:AF:*scl-def*) "scl" 100.0))
;;; 축척만 바꿔 저장 — ED_QE.txt 의 다른 값(단위·소수 등)은 그대로 둠
(defun ed:AF:scl-set (v / f h ln pos al ls)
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
  (ed:c1:cfg-save "ED_QE" (ed:c1:cfg-set (reverse al) "scl" (ed:AF:str v)))
)

;;; ---------- 객체 고르기 ----------
;;; entsel + 키워드 → (객체 점) / 키워드 문자열 / 'empty(빈 곳 클릭) / nil(Enter)
(defun ed:AF:pick (msg kws / r)
  (setvar "ERRNO" 0)
  (if kws (initget kws))
  (setq r (entsel msg))
  (cond (r r) ((= (getvar "ERRNO") 7) 'empty) (T nil))
)

;;; ---------- 레이어·객체 만들기 ----------
;;; 레이어 이름 (없으면 7번색으로 만듦, 있으면 그대로). 빈 이름 = 현재 레이어
(defun ed:AF:layer (nm / ly)
  (if (and nm (/= nm "") (not (tblsearch "LAYER" nm)))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AF:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly 7)))))
  (if (and nm (/= nm "") (tblsearch "LAYER" nm)) nm (getvar "CLAYER"))
)
;;; 선 (색·선종류 ByLayer)
(defun ed:AF:line (p q lay)
  (entmakex (list '(0 . "LINE") (cons 8 lay) (cons 10 (ed:AF:3 p)) (cons 11 (ed:AF:3 q))))
)
;;; 각도를 읽히는 방향으로 (-90도 초과 ~ 90도 이하)
(defun ed:AF:read-ang (a)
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
(setq ed:AF:*wall-def* '(("types" . "기본,150,125,0,WAL") ("cur" . "기본") ("part" . "100") ("ins" . "c") ("bs" . "0.05") ("itypes" . "") ("icur" . "")))
;;; 고정값 (결정 2·6·16)
(setq ed:AF:*st* 200.0)
;;; 외벽 구조 종류 기본 이름 (구조 두께 기본은 *st*)
(setq ed:AF:*sk* "콘크리트")
(setq ed:AF:*fin* 25.0)
;;; 레이어 이름과 새로 만들 때의 색 (있으면 색을 건드리지 않음). WAL·FIN·CEN 은 색을 정하지 않음 → 7
(setq ed:AF:*lays* '(("COL" . 2) ("WAL" . 7) ("CEN" . 7) ("INS" . 6) ("ISL" . 6) ("FIN" . 7)))
;;; acadltiso.lin BATTING 무늬 길이 = 정의 합계 .00254+2.54+5.08+2.54 = 10.16254 (사전 시험 P2-b 원문에서 계산)
;;;  — 다른 파일(인치)로 불러온 BATTING 은 이 비율로 맞춤. 로그 표시값(10.1625)을 옮기지 않음 (지침 후보 4)
(setq ed:AF:*batt-len* 10.16254)
;;; 단열재 모양 비율 (ISL.dxf, 두께 T 기준): 간격 · 원호 반지름 · 원호 볼록 값 (tan(212.86°/4))
(setq ed:AF:*batt-p* 0.4)
(setq ed:AF:*batt-r* 0.185)
(setq ed:AF:*batt-b* 1.3374)
;;; 날카로운 모서리 한도: 꺾인 점이 원래 점에서 (두께 × 이 배수)보다 멀어지면 그리지 않음
(setq ed:AF:*miter* 20.0)

;;; ---------- 설정 ----------
(defun ed:AF:wcfg () (ed:c1:cfg-load "ED_WALL" ed:AF:*wall-def*))
(defun ed:AF:wsave (w) (ed:c1:cfg-save "ED_WALL" w) w)
;;; 숫자 문자열 → 0 이상 숫자 / nil
(defun ed:AF:n0 (s / v) (setq v (if s (distof s 2))) (if (and v (>= v 0)) v))
;;; 외벽 종류 목록 → ((이름 T i f 레이어 구조종류 구조두께) …), 잘못된 기록은 뺌
;;;  5칸(옛 기록) = 구조 콘크리트 200 / 7칸 = 구조 종류(빈칸이면 콘크리트)·구조 두께(0 보다 큰 숫자, 아니면 기록을 뺌)
(defun ed:AF:types (w / out rec fs sk ss)
  (foreach rec (ed:AF:split (ed:c1:cfg-get w "types") ";")
    (setq fs (ed:AF:split rec ",")
          sk (if (= (length fs) 7) (vl-string-trim " " (nth 5 fs)) "")
          ss (if (= (length fs) 7) (ed:AF:n0 (nth 6 fs)) ed:AF:*st*))
    (if (and (member (length fs) '(5 7)) (/= (car fs) "") ss (> ss 0)
             (ed:AF:type-ok (ed:AF:n0 (nth 1 fs)) (ed:AF:n0 (nth 2 fs)) (ed:AF:n0 (nth 3 fs))))
      (setq out (cons (list (car fs) (ed:AF:n0 (nth 1 fs)) (ed:AF:n0 (nth 2 fs)) (ed:AF:n0 (nth 3 fs))
                            (if (= (nth 4 fs) "") "WAL" (nth 4 fs))
                            (if (= sk "") ed:AF:*sk* sk) (float ss))
                      out))))
  (if out (reverse out) (list (list "기본" 150.0 125.0 0.0 "WAL" ed:AF:*sk* ed:AF:*st*)))
)
;;; 외벽 구성 검사 (결정 20): T > 0, 단열 + 마감 ≤ T → 공간 g = T − i − f ≥ 0
(defun ed:AF:type-ok (tt ii ff) (and tt ii ff (> tt 0) (<= (+ ii ff) (+ tt 1e-9))))
;;;  구조가 기본(콘크리트 200)이면 옛 5칸, 아니면 7칸
(defun ed:AF:types-str (lst)
  (ed:AF:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AF:str (cadr x)) "," (ed:AF:str (caddr x)) ","
                                          (ed:AF:str (cadddr x)) "," (nth 4 x)
                                          (if (and (or (null (nth 5 x)) (= (nth 5 x) ed:AF:*sk*))
                                                   (or (null (nth 6 x)) (equal (nth 6 x) ed:AF:*st* 1e-9)))
                                            ""
                                            (strcat "," (ed:AF:tsk x) "," (ed:AF:str (ed:AF:tss x))))))
                     lst)
             ";")
)
;;; 외벽 종류의 구조 종류 이름·구조 두께 (5칸 목록이면 기본)
(defun ed:AF:tsk (ty) (cond ((nth 5 ty)) (T ed:AF:*sk*)))
(defun ed:AF:tss (ty) (cond ((nth 6 ty)) (T ed:AF:*st*)))
;;; 외벽 구조 두께 목록 (같은 값 한 번, 기본 200 늘 포함) — AF 가 콘크리트 띠·끝막음을 알아보는 두께
(defun ed:AF:sts (w / out)
  (foreach x (cons ed:AF:*st* (mapcar 'ed:AF:tss (ed:AF:types w)))
    (if (not (vl-some '(lambda (y) (equal x y 1e-6)) out)) (setq out (cons x out))))
  (reverse out)
)
;;; 지금 쓰는 종류 (없으면 첫째)
(defun ed:AF:cur (w / lst)
  (setq lst (ed:AF:types w))
  (cond ((assoc (ed:c1:cfg-get w "cur") lst)) (T (car lst)))
)
(defun ed:AF:type-s (ty)
  (strcat (car ty) " " (ed:AF:tsk ty) " " (ed:AF:str (ed:AF:tss ty))
          " T" (ed:AF:str (cadr ty)) " 단열" (ed:AF:str (caddr ty)) " 마감" (ed:AF:str (cadddr ty)))
)
;;; 내벽 종류 목록 → ((이름 두께 레이어) …), 잘못된 기록은 뺌. 하나도 없으면 기본 2종 (결정 45)
(defun ed:AF:itypes (w / out rec fs th)
  (foreach rec (ed:AF:split (ed:c1:cfg-get w "itypes") ";")
    (setq fs (ed:AF:split rec ","))
    (if (and (= (length fs) 3) (/= (car fs) "") (setq th (ed:AF:n0 (cadr fs))) (> th 0))
      (setq out (cons (list (car fs) th (if (= (caddr fs) "") "COL" (caddr fs))) out))))
  (if out
    (reverse out)
    (list (list "RC" ed:AF:*st* "COL") (list "칸막이" (ed:AF:num w "part" 100.0) "WAL")))
)
(defun ed:AF:itypes-str (lst)
  (ed:AF:join (mapcar '(lambda (x) (strcat (car x) "," (ed:AF:str (cadr x)) "," (caddr x))) lst) ";")
)
;;; 지금 쓰는 내벽 종류 (없으면 첫째)
(defun ed:AF:icur (w / lst)
  (setq lst (ed:AF:itypes w))
  (cond ((assoc (ed:c1:cfg-get w "icur") lst)) (T (car lst)))
)
(defun ed:AF:itype-s (ty) (strcat (car ty) " " (ed:AF:str (cadr ty)) " " (caddr ty)))
(defun ed:AF:split (s sep / out pos)
  (if (null s) (setq s ""))
  (while (setq pos (vl-string-search sep s))
    (setq out (cons (substr s 1 pos) out) s (substr s (+ pos 1 (strlen sep)))))
  (reverse (cons s out))
)
(defun ed:AF:join (lst sep / out)
  (setq out "")
  (foreach x lst (setq out (if (= out "") x (strcat out sep x))))
  out
)

;;; ---------- 레이어 ----------
;;; 레이어 이름 (없으면 정한 색으로 만듦, 있으면 그대로)
(defun ed:AF:mklay (nm / ly col)
  (setq col (cond ((cdr (assoc (strcase nm) ed:AF:*lays*))) (T 7)))
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AF:doc)) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  (if (tblsearch "LAYER" nm) nm (getvar "CLAYER"))
)

;;; ---------- 길 (점 목록) 계산 ----------
(defun ed:AF:v- (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:AF:unit2 (a b / d)
  (setq d (distance (list (car a) (cadr a)) (list (car b) (cadr b))))
  (if (> d 1e-9) (list (/ (- (car b) (car a)) d) (/ (- (cadr b) (cadr a)) d)))
)
(defun ed:AF:cross2 (u v) (- (* (car u) (cadr v)) (* (cadr u) (car v))))
(defun ed:AF:dot2 (u v) (+ (* (car u) (car v)) (* (cadr u) (cadr v))))
;;; 점 + 벡터 × 거리 (z 는 점의 것)
(defun ed:AF:mv (p v d) (list (+ (car p) (* d (car v))) (+ (cadr p) (* d (cadr v))) (if (caddr p) (caddr p) 0.0)))
;;; 진행 방향 왼쪽 법선
(defun ed:AF:left (u) (list (- (cadr u)) (car u)))

;;; 점 목록 정리 → 점 목록 / 안내 문자열
;;;  겹친 점·한 줄 위 가운데 점을 빼고, 되돌아가는 꺾임(180도)이 있으면 안내
(defun ed:AF:clean (pts cl / out p u v n i a b c bad go)
  (foreach p pts
    (if (or (null out) (> (distance (list (car p) (cadr p)) (list (car (car out)) (cadr (car out)))) 1e-6))
      (setq out (cons (ed:AF:3 p) out))))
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
                u (ed:AF:unit2 a b) v (ed:AF:unit2 b c))
          (cond
            ((or (null u) (null v)) nil)
            ((< (abs (ed:AF:cross2 u v)) 1e-9)
              (if (< (ed:AF:dot2 u v) 0) (setq bad T))
              (setq out (vl-remove-if '(lambda (x) (eq x b)) out) go T)))))
      (setq i (1+ i))))
  (cond
    (bad "벽이 같은 줄 위에서 되돌아갑니다 (180도 꺾임).")
    ((and cl (< (length out) 3)) "닫힌 벽은 꺾인 점이 3개 이상이어야 합니다.")
    ((< (length out) 2) "점이 2개 이상이어야 합니다.")
    (T out))
)
;;; 닫힌 길의 넓이 부호 (양수 = 시계 반대 방향)
(defun ed:AF:area2 (pts / s i n a b)
  (setq s 0.0 n (length pts) i 0)
  (while (< i n)
    (setq a (nth i pts) b (nth (rem (1+ i) n) pts) s (+ s (- (* (car a) (cadr b)) (* (car b) (cadr a)))) i (1+ i)))
  (/ s 2.0)
)
;;; 길을 왼쪽으로 d 만큼 띄운 점 목록 (꺾인 곳은 두 띄운 선의 교점) → 점 목록 / nil(너무 뾰족함)
(defun ed:AF:offp (pts cl d / n m k us i pa ua ub q out bad)
  (setq n (length pts) m (if cl n (1- n)) k 0)
  (while (< k m)
    (setq us (cons (ed:AF:unit2 (nth k pts) (nth (rem (1+ k) n) pts)) us) k (1+ k)))
  (setq us (reverse us) i 0)
  (while (< i n)
    (setq pa (nth i pts))
    (cond
      ((and (not cl) (= i 0)) (setq q (ed:AF:mv pa (ed:AF:left (car us)) d)))
      ((and (not cl) (= i (1- n))) (setq q (ed:AF:mv pa (ed:AF:left (last us)) d)))
      (T
        (setq ua (nth (rem (+ i m -1) m) us) ub (nth i us)
              q (inters (ed:AF:mv pa (ed:AF:left ua) d) (ed:AF:mv (ed:AF:mv pa ua -1.0) (ed:AF:left ua) d)
                        (ed:AF:mv pa (ed:AF:left ub) d) (ed:AF:mv (ed:AF:mv pa ub 1.0) (ed:AF:left ub) d) nil))
        (if q (setq q (list (car q) (cadr q) (caddr pa))) (setq q (ed:AF:mv pa (ed:AF:left ub) d)))
        (if (> (distance (list (car q) (cadr q)) (list (car pa) (cadr pa))) (* ed:AF:*miter* (max 1.0 (abs d))))
          (setq bad T))))
    (setq out (cons q out) i (1+ i)))
  (if (not bad) (reverse out))
)
;;; 점 목록을 잇는 선들 (닫힌 길은 마지막→처음까지) → 객체 목록
(defun ed:AF:lines (pts cl lay / n i out e)
  (setq n (length pts) i 0)
  (while (< i (if cl n (1- n)))
    (if (setq e (ed:AF:line (nth i pts) (nth (rem (1+ i) n) pts) lay)) (setq out (cons e out)))
    (setq i (1+ i)))
  (reverse out)
)

;;; ---------- 단열재 (AI·AF 같은 엔진) ----------
;;; BATTING 선종류 준비 → T / nil. 이미 있으면 다시 불러오지 않음 (다시 부르면 '중복 레코드' 오류, P2-d)
(defun ed:AF:batt-load (/ f)
  (if (not (tblsearch "LTYPE" "BATTING"))
    (progn
      (setq f (cond ((findfile "acadltiso.lin")) ((findfile "acadiso.lin")) ((findfile "acadlt.lin")) ((findfile "acad.lin")) ((findfile "iso.lin")) ((findfile "default.lin"))
                    ((and (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (findfile "gcadiso.lin")))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
      (if f (vl-catch-all-apply 'vla-Load (list (vla-get-Linetypes (ed:AF:doc)) "BATTING" f)))))
  (if (tblsearch "LTYPE" "BATTING") T)
)
;;; BATTING 객체 선종류 축척 = 기준 축척 × (두께 ÷ 100) × (100 ÷ LTSCALE) × (표준 무늬 길이 ÷ 불러온 무늬 길이)
;;;  기준 축척(bs) = LTSCALE 100 에서 두께 100mm 일 때의 축척 (기본 0.05, 결정 35). 예) 두께 125·LTSCALE 100 → 0.0625
;;;  무늬 길이 비: 다른 파일(인치)로 불러온 BATTING 도 같은 폭이 되게 맞춤 (acadltiso.lin 이면 1)
(defun ed:AF:batt-scale (tt w / lt len bs)
  (setq lt (tblsearch "LTYPE" "BATTING") len (if lt (cdr (assoc 40 lt)))
        bs (ed:AF:num w "bs" 0.05))
  (if (and len (> len 1e-9)) (setq bs (* bs (/ ed:AF:*batt-len* len))))
  (/ (* bs tt) (max 1e-9 (getvar "LTSCALE")))
)
;;; 단열재 모양 (ISL.dxf 기준, 묶음 5 검토 결정 8) — 두께 T 하나로 모두 정해짐
;;;  간격 p = 0.4T · 원호 반지름 r = 0.185T · 원호 볼록 값 b = 1.3374 (원호 각 212.86°)
;;;  띠 좌표 (길이 x, 두께 y: 0 = 기준 면, T = 다른 면): 위 꼭짓점 높이 T − s, 아래 s (s = 원호 처짐)
;;;  한 주기 4점: (x, 위) → 사선 뒤로 → (x − dx, 아래) 아래 원호 → (x − dx + c, 아래) → 사선 뒤로 → (x − 2dx + c, 위) 위 원호 → (x + p, 위)
;;;  시작 = 띠 시작의 위 꼭대기 (0, T) 에서 반 원호, 끝 = 띠 끝 x 에서 자름 (잘린 원호 볼록 값 다시 계산)
(defun ed:AF:tan (a) (/ (sin a) (cos a)))
;;; 띠 좌표 원호 a→b (볼록 bul) 가 x = lx 를 넘으면 처음 넘는 곳에서 자름 → (새 볼록 값 (자른 점)) / nil (넘지 않음)
(defun ed:AF:arc-cut (a b bul lx / th ch sg r h ux uy cx cy a0 k d best ph)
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
          (list (* sg (ed:AF:tan (/ best 4.0))) (list (+ cx (* r (cos ph))) (+ cy (* r (sin ph)))))))))
)
;;; 단열재 꼭짓점·볼록 값: p q = 기준 면 위 두 점, nv = 다른 면 쪽 단위 법선, tt = 두께 → ((점 …) (bulge …))
(defun ed:AF:batt (p q nv tt / u L bb th r pp c s dx yt yb v x out a b bul cut done k sgn)
  (setq u (ed:AF:unit2 p q) L (distance (list (car p) (cadr p)) (list (car q) (cadr q)))
        bb ed:AF:*batt-b* th (* 4.0 (atan bb)) r (* ed:AF:*batt-r* tt) pp (* ed:AF:*batt-p* tt)
        c (* 2.0 r (sin (/ th 2.0))) s (* r (- 1.0 (cos (/ th 2.0)))) dx (- c (/ pp 2.0)) yt (- tt s) yb s
        v (list (list (/ c 2.0) yt 0.0) (list 0.0 tt (- (ed:AF:tan (/ th 8.0))))) x (/ c 2.0))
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
      ((setq cut (ed:AF:arc-cut a b bul L))
        (setq out (cons (list (car (cadr cut)) (cadr (cadr cut)) 0.0) (cons (list (car a) (cadr a) (car cut)) (cdr out))) done T))
      (T (setq out (cons b out))))
    (setq v (cdr v)))
  ;; 볼록 값의 부호는 도면 기준 (시계 반대 = +). nv 가 진행 방향 오른쪽이면 띠 좌표가 뒤집히므로 부호를 바꿈
  (setq out (reverse out) sgn (if (< (ed:AF:cross2 u nv) 0) -1.0 1.0))
  (list (mapcar '(lambda (e) (ed:AF:mv (ed:AF:mv p u (car e)) nv (cadr e))) out) (mapcar '(lambda (e) (* sgn (caddr e))) out))
)
;;; 단열재 그리기 (INS) → (객체 방식) 방식 = "c" 곡선(ed:AF:batt 모양) / "b" BATTING / nil 실패
;;;  BATTING 을 불러오지 못하면 곡선으로 그리고 방식 "c!" 를 돌려줌
(defun ed:AF:ins (p q nv tt w / lay sty wv e mid1 mid2)
  (setq lay (ed:AF:mklay "INS") sty (ed:c1:cfg-get w "ins"))
  (if (and (= sty "b") (not (ed:AF:batt-load))) (setq sty "c!"))
  (if (= sty "b")
    (progn
      ;; BATTING: 띠 가운데 선 하나, 객체 선종류 BATTING (곡선 폴리선이 같은 레이어에 있어 레이어 선종류로 정할 수 없음)
      (setq mid1 (ed:AF:mv p nv (/ tt 2.0)) mid2 (ed:AF:mv q nv (/ tt 2.0))
            e (entmakex (list '(0 . "LINE") (cons 8 lay) '(6 . "BATTING") (cons 48 (ed:AF:batt-scale tt w))
                              (cons 10 (ed:AF:3 mid1)) (cons 11 (ed:AF:3 mid2))))))
    (progn
      (setq wv (ed:AF:batt p q nv tt)
            e (entmakex (append (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 lay) '(100 . "AcDbPolyline")
                                      (cons 90 (length (car wv))) '(70 . 0) (cons 38 (caddr (ed:AF:3 p))))
                                (apply 'append (mapcar '(lambda (a b) (list (list 10 (car a) (cadr a)) (cons 42 b)))
                                                       (car wv) (cadr wv))))))))
  (if e (list e (if (= sty "b") "b" sty)))
)
;;; ---------- [공통 벽 정의 WL 끝] ----------

;;; ---------- ED_AF 벽 마감선·단열선 자동 생성 ----------
;;; 근거: 관리자 기록 ED_그룹6_건축그리기_진행현황.md 3장(참고 리습 분석)·4-3 (결정 1·3·6·8·9·15·16·18·20)
;;;  입력: 고른 객체 중 COL(구조면)·WAL(외부 마감선·칸막이)·WID(창호) 선·폴리선, 블록 안 선(끝 판정용)
;;;  생성: FIN(실내 마감 25) · INS(단열재, 곡선/BATTING) · ISL(단열 바깥 경계) · (마감 두께 f>0) 마감 안쪽 선
;;;  방식 (0.1판, 직교 벽만):
;;;   1. COL 선을 한 줄 위끼리 합치고, 다른 선의 끝·꺾인 점에서 잘게 나눔 (조각)
;;;   2. 조각마다 양쪽 1mm 점이 콘크리트(구조 두께 벽 띠 — 200·외벽 종류의 구조 두께, 0.2.6 · 닫힌 COL 기둥) 안인지 → 열린 쪽
;;;   3. 열린 쪽 판정: WAL 이 외벽 전체 두께 T 자리에 나란히 있으면 외벽(EXT) → INS·ISL
;;;                   끝막음(구조 두께 길이)이면 벽 끝 감기 규칙(3-3, 결정 15·18) / 나머지는 실내(FIN)
;;;   4. 같은 줄의 같은 종류 조각을 이어 '면'으로 묶고, 면 끝에서 직각 이웃을 봄
;;;        안쪽 모서리(이웃이 열린 쪽으로 감) → 띄운 거리만큼 줄임
;;;        바깥 모서리(이웃이 콘크리트 쪽으로 감) + 이웃이 같은 종류 → 띄운 거리만큼 늘림
;;;   5. 이미 있는 같은 레이어 선과 겹치면 새로 만들지 않고 그 선을 늘림 (다시 실행해도 겹치지 않음)
;;;  판단이 애매한 곳은 그리지 않고 CHK 레이어(트루컬러, 플롯 안 됨)에 원 + 짧은 사유
;;;  설정 (모두 기억함): ED_AF.txt chk = 1 검토 표시 / 0 안 함 · ret = 1 창 측면 마감선 / 0 안 함
;;;                     wid = 1 창호선 고침(기본, 묶음 5 검토 결정 5) / 0 보고만(CHK)
;;;                     ED_WALL.txt 외벽 종류·단열 모양·BATTING 축척 기준 (공통)
;;;                     aty = 적용할 외벽 종류 이름 (0.1.9, 대화창에서 선택 — 빈칸이면 최외부 선 거리 T 로 종류를 알아봄: 스크립트·자동 시험)
;;;                     mv = 1 최외부 선을 종류 두께 T 자리로 옮김(기본) / 0 지금 자리 그대로 두고 그 안에 단열·마감
;;;                     pt = 칸막이(WAL 두 선) 두께, 쉼표로 여러 개 (0.2.0, 예 100,200) — 빈칸이면 ED_WALL.txt part 하나
(setq ed:AF:*defaults* '(("chk" . "1") ("ret" . "1") ("wid" . "1") ("aty" . "") ("mv" . "1") ("pt" . "")))
;;; 좌표를 같은 것으로 볼 허용 (mm)
(setq ed:AF:*tol* 0.5)
;;; 벽 끝 판정 구역: 끝막음 선 바깥 깊이, 양옆 25 (폭 250)
;;;  160 = 묶음 5 검토 결정 4 — '끝 바깥 160 안에 객체 없음'일 때만 감음 (01·02·03 에서 E09·E11 두 곳, 진행현황 3-3)
;;;  (0.1.1 의 30 은 문 옆 벽 끝 8곳을 감아 참고 리습과 달랐음)
(setq ed:AF:*zone-d* 160.0)
;;; 끝 판정 구역 안의 선 길이가 이보다 짧으면 '애매' (CHK), 이상이면 '막힘'
(setq ed:AF:*zone-short* 5.0)
;;; 외벽 간격을 찾는 범위: 가장 큰 T + 이 값까지 나란한 WAL 을 봄 (그보다 멀면 상관없는 선)
(setq ed:AF:*ext-more* 50.0)
;;; CHK 크기 (도면 축척 배수, 묶음 5 검토 결정 7): 원 반지름 1 × 축척, 글자 높이 0.5 × 축척
(setq ed:AF:*chk-r* 1.0)
(setq ed:AF:*chk-h* 0.5)
;;; CHK 레이어 색 (트루컬러 RGB) — 플롯 안 됨
(setq ed:AF:*chk-rgb* '(255 128 0))
;;; 블록 안 선을 읽는 깊이 (중첩 블록)
(setq ed:AF:*blk-depth* 4)
;;; 콘크리트 띠·끝막음으로 알아보는 구조 두께 목록 (0.2.6) — 실행할 때 외벽 종류에서 다시 채움 (ed:AF:sts, 기본 200 늘 포함)
(setq ed:AF:*sts* (list 200.0))

;;; ---------- 선분 표현 ----------
;;; 직교 선분 = (k c a b) — k 0 가로(y = c, x a~b) / 1 세로(x = c, y a~b), a < b
;;; 일반 선분 = ((x1 y1) (x2 y2))
(defun ed:AF:oseg (p q / dx dy)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p)))
  (cond
    ((< (+ (abs dx) (abs dy)) 1e-6) nil)
    ((< (abs dy) 1e-3) (list 0 (/ (+ (cadr p) (cadr q)) 2.0) (min (car p) (car q)) (max (car p) (car q))))
    ((< (abs dx) 1e-3) (list 1 (/ (+ (car p) (car q)) 2.0) (min (cadr p) (cadr q)) (max (cadr p) (cadr q))))
    (T 'diag))
)
;;; 직교 선분 위 t 자리의 점 (2D) / 열린 쪽 s(±1) 로 d 만큼 띄운 점
(defun ed:AF:opt (k c tt) (if (= k 0) (list tt c) (list c tt)))
(defun ed:AF:opt-off (k c tt s d) (ed:AF:opt k (+ c (* s d)) tt))
(defun ed:AF:eq (a b) (<= (abs (- a b)) ed:AF:*tol*))

;;; ---------- 객체 → 선분 ----------
;;; 2x3 변환 (a b c d e f): x' = a x + b y + e, y' = c x + d y + f
(setq ed:AF:*id* '(1.0 0.0 0.0 1.0 0.0 0.0))
(defun ed:AF:xf (m p)
  (list (+ (* (nth 0 m) (car p)) (* (nth 1 m) (cadr p)) (nth 4 m))
        (+ (* (nth 2 m) (car p)) (* (nth 3 m) (cadr p)) (nth 5 m)))
)
;;; m1 · m2 (m2 먼저 적용)
(defun ed:AF:xmul (m1 m2 / a b c d e f)
  (setq a (nth 0 m1) b (nth 1 m1) c (nth 2 m1) d (nth 3 m1) e (nth 4 m1) f (nth 5 m1))
  (list (+ (* a (nth 0 m2)) (* b (nth 2 m2))) (+ (* a (nth 1 m2)) (* b (nth 3 m2)))
        (+ (* c (nth 0 m2)) (* d (nth 2 m2))) (+ (* c (nth 1 m2)) (* d (nth 3 m2)))
        (+ (* a (nth 4 m2)) (* b (nth 5 m2)) e) (+ (* c (nth 4 m2)) (* d (nth 5 m2)) f))
)
;;; 객체 좌표계(OCS) 점 → 월드 (돌출 방향 210 이 없으면 그대로)
(defun ed:AF:ocs (p ed / n)
  (setq n (cdr (assoc 210 ed)))
  (if (and n (> (abs (- (caddr n) 1.0)) 1e-9)) (trans (ed:AF:3 p) n 0) p)
)
;;; 객체 정의 하나 → 선분 목록 (월드, 변환 m 적용) — 호·원은 짧은 선분으로 (끝 판정용)
(defun ed:AF:ent-segs (ed m / tp out pts bs i n p q c r a0 a1 k st cl)
  (setq tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE")
      (setq out (list (list (ed:AF:xf m (cdr (assoc 10 ed))) (ed:AF:xf m (cdr (assoc 11 ed)))))))
    ((= tp "LWPOLYLINE")
      (setq pts (mapcar '(lambda (x) (ed:AF:ocs (cdr x) ed)) (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed))
            bs (mapcar 'cdr (vl-remove-if-not '(lambda (x) (= (car x) 42)) ed))
            cl (= 1 (logand 1 (cdr (assoc 70 ed)))) n (length pts) i 0)
      (while (< i (if cl n (1- n)))
        (setq p (nth i pts) q (nth (rem (1+ i) n) pts))
        (if (> (abs (cond ((nth i bs)) (0.0))) 1e-9)
          ;; 호 구간: 현(弦) 하나에 'arc 표시 (구조면이면 CHK, 끝 판정에는 현으로 씀)
          (setq out (cons (list (ed:AF:xf m p) (ed:AF:xf m q) 'arc) out))
          (setq out (cons (list (ed:AF:xf m p) (ed:AF:xf m q)) out)))
        (setq i (1+ i)))
      (setq out (reverse out)))
    ((member tp '("ARC" "CIRCLE"))
      (setq c (cdr (assoc 10 ed)) r (cdr (assoc 40 ed))
            a0 (if (= tp "ARC") (cdr (assoc 50 ed)) 0.0)
            a1 (if (= tp "ARC") (cdr (assoc 51 ed)) (* 2 pi)))
      (if (< a1 a0) (setq a1 (+ a1 (* 2 pi))))
      (setq k 0 st (/ (- a1 a0) 8.0))
      (while (< k 8)
        (setq out (cons (list (ed:AF:xf m (ed:AF:ocs (polar c (+ a0 (* k st)) r) ed))
                              (ed:AF:xf m (ed:AF:ocs (polar c (+ a0 (* (1+ k) st)) r) ed)) 'arc)
                        out)
              k (1+ k)))))
  out
)
;;; 블록 삽입의 변환: 삽입점 · 회전 · 축척 · 기준점
(defun ed:AF:ins-xf (ed / ip sx sy r bp bd cs sn)
  (setq ip (ed:AF:ocs (cdr (assoc 10 ed)) ed)
        sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
        r (cond ((cdr (assoc 50 ed))) (0.0))
        bd (tblsearch "BLOCK" (cdr (assoc 2 ed))) bp (if bd (cdr (assoc 10 bd)) '(0.0 0.0 0.0))
        cs (cos r) sn (sin r))
  ;; 돌출 방향이 아래(0 0 -1)면 OCS x 가 거꾸로 → 회전 각도와 x 축척 부호를 맞춤
  (if (< (caddr (cond ((cdr (assoc 210 ed))) ('(0 0 1)))) 0) (setq sn (- sn) sx (- sx) cs cs))
  (list (* cs sx) (* (- sn) sy) (* sn sx) (* cs sy)
        (- (car ip) (+ (* cs sx (car bp)) (* (- sn) sy (cadr bp))))
        (- (cadr ip) (+ (* sn sx (car bp)) (* cs sy (cadr bp)))))
)
;;; 블록 안 선분 (중첩 포함, 깊이 제한)
(defun ed:AF:blk-segs (ed m depth / m2 e d out)
  (setq m2 (ed:AF:xmul m (ed:AF:ins-xf ed)) e (tblobjname "BLOCK" (cdr (assoc 2 ed))))
  (if (and e (> depth 0))
    (progn
      (setq e (entnext e))
      (while (and e (setq d (entget e)) (/= (cdr (assoc 0 d)) "ENDBLK"))
        (setq out (append (if (= (cdr (assoc 0 d)) "INSERT") (ed:AF:blk-segs d m2 (1- depth)) (ed:AF:ent-segs d m2)) out)
              e (entnext e)))))
  out
)

;;; ---------- 입력 읽기 ----------
;;; 고른 객체 → (COL직교 WAL직교 막는선(일반) 사선COL 기존(레이어별) WID직교((e . 선분) …) 기둥다각형)
;;;  막는선 = 끝 판정 구역에 쓰는 선: WAL·COL·WID 선과 블록 안 선
;;; 점 목록의 범위 → 긴 쪽 방향 가운데 줄 (k c a b) / 정사각에 가까우면 nil (곡선 단열재 — 가운데 줄은 띠 안에 듦)
(defun ed:AF:band (pts / x0 x1 y0 y1)
  (setq x0 (apply 'min (mapcar 'car pts)) x1 (apply 'max (mapcar 'car pts))
        y0 (apply 'min (mapcar 'cadr pts)) y1 (apply 'max (mapcar 'cadr pts)))
  (cond
    ((> (- x1 x0) (* 2.0 (- y1 y0))) (list 0 (/ (+ y0 y1) 2.0) x0 x1))
    ((> (- y1 y0) (* 2.0 (- x1 x0))) (list 1 (/ (+ x0 x1) 2.0) y0 y1)))
)
;;;  xl = 외벽 종류 레이어 이름 목록(대문자, WAL 빼고) — 그 레이어 직교 선도 WAL 처럼 최외부 선으로 읽음 (0.1.7)
(defun ed:AF:read-in (lst xl / col wal blk diag old wid pgs pgd ed lay tp sg o)
  (foreach e lst
    (setq ed (entget e) lay (strcase (cdr (assoc 8 ed))) tp (cdr (assoc 0 ed)))
    (cond
      ((= tp "INSERT")
        (if (/= lay "CHK") (setq blk (append (ed:AF:blk-segs ed ed:AF:*id* ed:AF:*blk-depth*) blk))))
      ;; 이미 있는 단열재: BATTING 선 = 처음 점 ~ 끝 점 / 곡선 폴리선 = 꼭짓점 범위의 가운데 줄 (0.1.7 — 첫·끝 점은 띠 가장자리라 가운데와 달랐음)
      ((and (= lay "INS") (= tp "LWPOLYLINE"))
        (setq sg (mapcar '(lambda (x) (ed:AF:ocs (cdr x) ed)) (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed)))
        (if (and sg (setq o (ed:AF:band sg))) (setq old (ed:AF:old+ old "INS" e o))))
      ((and (= lay "INS") (= tp "LINE"))
        (setq sg (ed:AF:ent-segs ed ed:AF:*id*))
        (if (and sg (setq o (ed:AF:oseg (car (car sg)) (cadr (last sg)))) (/= o 'diag)) (setq old (ed:AF:old+ old "INS" e o))))
      ((member tp '("LINE" "LWPOLYLINE"))
        (foreach sg (ed:AF:ent-segs ed ed:AF:*id*)
          (setq o (ed:AF:oseg (car sg) (cadr sg)))
          (cond
            ((= lay "COL")
              (setq blk (cons sg blk))
              (if (and (= tp "LWPOLYLINE") (= 1 (logand 1 (cdr (assoc 70 ed)))) (not (member ed pgd)))
                (setq pgd (cons ed pgd)
                      pgs (cons (mapcar '(lambda (x) (ed:AF:ocs (cdr x) ed)) (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed)) pgs)))
              (cond ((or (caddr sg) (= o 'diag)) (setq diag (cons sg diag))) (o (setq col (cons o col)))))
            ((or (= lay "WAL") (member lay xl)) (setq blk (cons sg blk))
              (if (and o (/= o 'diag) (not (caddr sg)))
                (progn (setq wal (cons o wal))
                       (if (= tp "LINE") (setq old (ed:AF:old+ old lay e o))))))
            ((= lay "WID") (setq blk (cons sg blk))
              (if (and o (/= o 'diag) (not (caddr sg))) (setq wid (cons (cons (if (= tp "LINE") e) o) wid))))
            ;; 이미 있는 결과물 (겹치지 않게): FIN·ISL·INS 와 외벽 종류 레이어의 직교 선
            ((and o (/= o 'diag) (not (caddr sg)) (= tp "LINE")) (setq old (ed:AF:old+ old lay e o))))))
      ((and (= tp "CIRCLE") (= lay "CHK")) (setq old (ed:AF:old+ old "CHK" e (cdr (assoc 10 ed)))))))
  (list col wal blk diag old wid pgs)
)
;;; 기존 목록에 (객체 . 선분) 더함 — 목록 = ((레이어 (e . o) …) …)
(defun ed:AF:old+ (old lay e o / fl)
  (setq fl (assoc lay old))
  (if fl (subst (cons lay (cons (cons e o) (cdr fl))) fl old) (cons (list lay (cons e o)) old))
)

;;; ---------- 합치기·나누기 ----------
;;; 같은 줄(k c) 위 선분을 합침 (겹침·이어짐) → 직교 선분 목록
(defun ed:AF:merge (segs / srt out cur s)
  (setq srt (vl-sort segs '(lambda (x y) (cond ((/= (car x) (car y)) (< (car x) (car y)))
                                                 ((not (ed:AF:eq (cadr x) (cadr y))) (< (cadr x) (cadr y)))
                                                 (T (< (caddr x) (caddr y)))))))
  (foreach s srt
    (if (and cur (= (car cur) (car s)) (ed:AF:eq (cadr cur) (cadr s)) (<= (caddr s) (+ (cadddr cur) ed:AF:*tol*)))
      (setq cur (list (car cur) (cadr cur) (caddr cur) (max (cadddr cur) (cadddr s))))
      (progn (if cur (setq out (cons cur out))) (setq cur s))))
  (if cur (setq out (cons cur out)))
  (reverse out)
)
;;; 선분 s 를 나눌 자리: 직각 선분의 끝(또는 걸침)이 s 위에 있는 곳 + 추가 자리 ts → 조각 목록
(defun ed:AF:split-at (s segs ts / k c a b cut)
  (setq k (car s) c (cadr s) a (caddr s) b (cadddr s))
  (foreach o segs
    (if (and (/= (car o) k) (> (cadr o) (+ a ed:AF:*tol*)) (< (cadr o) (- b ed:AF:*tol*))
             (<= (- (caddr o) ed:AF:*tol*) c) (>= (+ (cadddr o) ed:AF:*tol*) c))
      (setq cut (cons (cadr o) cut))))
  (foreach x ts (if (and (> x (+ a ed:AF:*tol*)) (< x (- b ed:AF:*tol*))) (setq cut (cons x cut))))
  (setq cut (vl-sort (cons a (cons b cut)) '<))
  (ed:AF:pieces k c cut)
)
(defun ed:AF:pieces (k c cut / out x0)
  (foreach x cut
    (if (and x0 (> (- x x0) ed:AF:*tol*)) (setq out (cons (list k c x0 x) out)))
    (if (or (null x0) (> (- x x0) ed:AF:*tol*)) (setq x0 x)))
  (reverse out)
)

;;; ---------- 콘크리트 안팎 ----------
;;; 실무 도면은 벽 선이 기둥 사각과 겹치고 윤곽이 닫혀 있지 않아 홀짝 판정이 깨짐 (01.dxf: 조각 59개)
;;; → 콘크리트 = 구조 두께(200 또는 외벽 종류의 구조 두께, 0.2.6) 떨어져 나란한 COL 두 선 사이 띠
;;;   (겹친 구간, 양 끝 그 두께까지 늘림 = L자 모서리 칸) + 닫힌 COL 폴리선(기둥)
;;; 벽 띠 목록 → ((k c1 c2 lo hi) …)
(defun ed:AF:strips (col / out lo hi d)
  (foreach a col
    (foreach b col
      (if (and (= (car a) (car b)) (< (cadr a) (cadr b))
               (ed:AF:st-p (setq d (- (cadr b) (cadr a)))))
        (progn
          (setq lo (max (caddr a) (caddr b)) hi (min (cadddr a) (cadddr b)))
          (if (> (- hi lo) ed:AF:*tol*)
            (setq out (cons (list (car a) (cadr a) (cadr b)
                                  (max (min (caddr a) (caddr b)) (- lo d))
                                  (min (max (cadddr a) (cadddr b)) (+ hi d)))
                            out)))))))
  out
)
;;; 거리 d 가 구조 두께 목록(*sts*) 중 하나인가 (0.2.6)
(defun ed:AF:st-p (d) (vl-some '(lambda (x) (ed:AF:eq d x)) ed:AF:*sts*))
;;; 외벽 종류에서 구조 두께 목록을 다시 채움 (0.2.6)
(defun ed:AF:sts-set (w) (setq ed:AF:*sts* (ed:AF:sts w)))
;;; 점이 닫힌 다각형(점 목록) 안인가 (홀짝)
(defun ed:AF:inpoly (x y pts / r n i p q)
  (setq n (length pts) i 0)
  (while (< i n)
    (setq p (nth i pts) q (nth (rem (1+ i) n) pts))
    (if (and (/= (> (cadr p) y) (> (cadr q) y))
             (< x (+ (car p) (/ (* (- y (cadr p)) (- (car q) (car p))) (- (cadr q) (cadr p))))))
      (setq r (not r)))
    (setq i (1+ i)))
  r
)
;;; 점 (x y) 가 콘크리트 안인가 — bodies = (띠 목록 . 기둥 다각형 목록)
(defun ed:AF:concrete (x y bodies / u v)
  (or (vl-some '(lambda (b) (if (= (car b) 0) (setq u x v y) (setq u y v x))
                  (and (< (cadr b) v (caddr b)) (< (nth 3 b) u (nth 4 b))))
               (car bodies))
      (vl-some '(lambda (pg) (ed:AF:inpoly x y pg)) (cdr bodies)))
)
;;; 조각의 열린 쪽 → 1 / -1 / 'in(양쪽 콘크리트: 겹친 선·접합부) / 'out(양쪽 밖: 홀로 있는 선)
(defun ed:AF:open-side (s bodies / k c m cp cm)
  (setq k (car s) c (cadr s) m (/ (+ (caddr s) (cadddr s)) 2.0))
  (if (= k 0)
    (setq cp (ed:AF:concrete m (+ c 1.0) bodies) cm (ed:AF:concrete m (- c 1.0) bodies))
    (setq cp (ed:AF:concrete (+ c 1.0) m bodies) cm (ed:AF:concrete (- c 1.0) m bodies)))
  (cond ((and cp cm) 'in) (cm 1) (cp -1) (T 'out))
)

;;; ---------- 끝 판정 구역 ----------
;;; 선분 p-q 가 상자 (x0 y0 x1 y1) 안에 걸친 길이 (Liang-Barsky)
(defun ed:AF:clip-len (p q x0 y0 x1 y1 / dx dy t0 t1 ok r1 r2)
  (setq dx (- (car q) (car p)) dy (- (cadr q) (cadr p)) t0 0.0 t1 1.0 ok T)
  (foreach r (list (list (- dx) (- (car p) x0)) (list dx (- x1 (car p))) (list (- dy) (- (cadr p) y0)) (list dy (- y1 (cadr p))))
    (setq r1 (car r) r2 (cadr r))
    (cond
      ((< (abs r1) 1e-12) (if (< r2 0) (setq ok nil)))
      ((< r1 0) (setq t0 (max t0 (/ r2 r1))))
      (T (setq t1 (min t1 (/ r2 r1))))))
  (if (and ok (> t1 t0)) (* (- t1 t0) (distance (list (car p) (cadr p)) (list (car q) (cadr q)))) 0.0)
)
;;; 끝막음 조각 cp(k c a b) 의 열린 쪽 s 판정 구역 → 'free(비어 있음) / 'blk(막힘) / 'amb(짧은 조각만)
;;;  구역 = 끝막음 바깥 깊이 *zone-d* × (끝막음 + 양옆 25), 테두리에 닿기만 한 선은 셈하지 않음 (0.5 안쪽)
(defun ed:AF:zone (cp s blk / k c a b u0 u1 v0 v1 bx mx l)
  (setq k (car cp) c (cadr cp) a (caddr cp) b (cadddr cp)
        u0 (+ (- a ed:AF:*fin*) ed:AF:*tol*) u1 (- (+ b ed:AF:*fin*) ed:AF:*tol*)
        v0 (+ c (* s ed:AF:*tol*)) v1 (+ c (* s ed:AF:*zone-d*))
        bx (if (= k 0) (list u0 (min v0 v1) u1 (max v0 v1)) (list (min v0 v1) u0 (max v0 v1) u1))
        mx 0.0)
  (foreach g blk
    (setq l (ed:AF:clip-len (car g) (cadr g) (nth 0 bx) (nth 1 bx) (nth 2 bx) (nth 3 bx)))
    (if (> l mx) (setq mx l)))
  (cond ((<= mx 1e-6) 'free) ((< mx ed:AF:*zone-short*) 'amb) (T 'blk))
)

;;; ---------- 조각 판정 ----------
;;; 열린 쪽에 나란한 WAL 거리 → (거리 외벽종류) / (거리 nil) / nil
;;;  거리 30 초과 ~ 가장 큰 T + *ext-more* 안의 WAL 중 외벽 종류의 T 와 맞는 것을 먼저, 없으면 가장 가까운 것
;;;  0.1.6: WAL 끝에서 직각 WAL 이 바깥(열린 쪽)으로 꺾이면(안쪽 모서리) 그 끝을 거리 d 만큼 늘려 봄
;;;        → 모서리 칸(WAL 모서리 ~ COL 모서리) 조각도 외벽 (03 안쪽 모서리 단열이 만나지 않던 문제)
;;;  aty = 적용할 외벽 종류 (0.1.9, 대화창에서 선택) — 있으면 T 로 종류를 찾지 않고, 바깥쪽 가장 먼 선을 최외부 선으로 봄
;;;        → (거리 (이름 거리 단열 마감 레이어)) — 단열 + 마감이 들어갈 두께(최외부 선을 옮기면 종류 T, 안 옮기면 지금 거리)보다 크면 (거리 nil)
;;;        (0.1.9 첫 판은 옮기기를 켜도 지금 거리로 검사해, 150 벽에 단열 + 마감 > 150 인 종류를 고르면 CHK 만 남았음)
(defun ed:AF:ext-of (pc s wal tys maxd aty / k c m d hit best ty a b far)
  (setq k (car pc) c (cadr pc) m (/ (+ (caddr pc) (cadddr pc)) 2.0))
  (foreach o wal
    (if (= (car o) k)
      (progn
        (setq d (* s (- (cadr o) c)) a (caddr o) b (cadddr o))
        (if (> d 0)
          (progn
            (if (member s (ed:AF:dirs k (cadr o) a wal)) (setq a (- a d)))
            (if (member s (ed:AF:dirs k (cadr o) b wal)) (setq b (+ b d)))))
        (if (and (<= (- a ed:AF:*tol*) m) (>= (+ b ed:AF:*tol*) m) (> d (+ ed:AF:*fin* 5.0)) (<= d maxd))
          (progn
            (if aty
              (if (or (null far) (> d far)) (setq far d))
              (progn
                (setq ty (vl-some '(lambda (x) (if (ed:AF:eq (cadr x) d) x)) tys))
                (cond
                  (ty (if (or (null hit) (< d (car hit))) (setq hit (list d ty))))
                  ((or (null best) (< d (car best))) (setq best (list d nil)))))))))))
  (cond
    ((and aty far)
      (list far (if (ed:AF:type-ok (if (nth 7 aty) (cadr aty) far) (caddr aty) (cadddr aty)) (list (car aty) far (caddr aty) (cadddr aty) (nth 4 aty)))))
    (aty nil)
    (hit)
    (best))
)
;;; 직각 COL 선이 점 (te, c) 에서 뻗는 방향 목록 (+1 / -1) — k 는 기준 조각의 방향
(defun ed:AF:dirs (k c te col / out)
  (foreach o col
    (if (and (/= (car o) k) (ed:AF:eq (cadr o) te) (<= (- (caddr o) ed:AF:*tol*) c) (>= (+ (cadddr o) ed:AF:*tol*) c))
      (progn
        (if (< (caddr o) (- c ed:AF:*tol*)) (setq out (cons -1 out)))
        (if (> (cadddr o) (+ c ed:AF:*tol*)) (setq out (cons 1 out))))))
  out
)
;;; 끝막음인가: 길이 = 구조 두께(200 또는 외벽 종류의 구조 두께, 0.2.6) + 양 끝에서 직각 COL 이 콘크리트 쪽(−s)으로 뻗음
(defun ed:AF:cap-p (pc s col)
  (and (ed:AF:st-p (- (cadddr pc) (caddr pc)))
       (member (- s) (ed:AF:dirs (car pc) (cadr pc) (caddr pc) col))
       (member (- s) (ed:AF:dirs (car pc) (cadr pc) (cadddr pc) col)))
)
;;; 조각 기록 (k c a b s 종류 외벽종류) 목록 + CHK 목록
;;;  종류: fin 실내 / ext 외벽 / blk 끝 막힘 / amb 애매 / mis 외벽 간격 다름
;;;  외벽 끝막음(WAL 이 감쌈)은 0.1.6 부터 ext — 단열(INS·ISL)을 벽 끝으로 감음 (11-11 관리자, 이전 결정 15 '단열선 안 돌림'을 바꿈)
(defun ed:AF:classify (col wal blk tys force bodies aty / maxd out chk ts pcs s ex cat cp z)
  (setq maxd (+ (apply 'max (mapcar 'cadr (if aty (cons aty tys) tys))) ed:AF:*ext-more*))
  (foreach sg col
    (setq ts nil)
    (foreach o wal
      (if (and (= (car o) (car sg)) (> (abs (- (cadr o) (cadr sg))) ed:AF:*tol*) (<= (abs (- (cadr o) (cadr sg))) maxd))
        (setq ts (cons (caddr o) (cons (cadddr o) ts)))))
    (setq pcs (ed:AF:split-at sg col ts))
    (foreach pc pcs
      (setq s (ed:AF:open-side pc bodies))
      (cond
        ((member s '(in out)) nil)
        (T
          (setq ex (ed:AF:ext-of pc s wal tys maxd aty) cp (ed:AF:cap-p pc s col))
          (setq cat
            (cond
              ((and cp (cadr ex)) 'ext)
              ((and cp (vl-some '(lambda (f) (and (= (car f) (car pc)) (ed:AF:eq (cadr f) (cadr pc))
                                                   (ed:AF:eq (caddr f) (caddr pc)) (ed:AF:eq (cadddr f) (cadddr pc)))) force))
                'fin)
              (cp (setq z (ed:AF:zone pc s blk))
                  (cond ((= z 'free) 'fin) ((= z 'amb) 'amb) (T 'blk)))
              ((cadr ex) 'ext)
              (ex 'mis)
              (T 'fin)))
          (cond
            ((= cat 'amb) (setq chk (cons (list (ed:AF:mid pc) "벽 끝 판정 애매 (끝막음 찍기로 감기)") chk)))
            ((= cat 'mis) (setq chk (cons (list (ed:AF:mid pc) (if aty (strcat "외벽 간격 " (ed:AF:str (car ex)) " < 단열 + 마감")
                                                                  (strcat "외벽 간격 " (ed:AF:str (car ex)) " = 외벽 종류에 없음"))) chk))))
          (setq out (cons (list (car pc) (cadr pc) (caddr pc) (cadddr pc) s cat (cadr ex)) out))))))
  (list out chk)
)
(defun ed:AF:mid (pc) (ed:AF:opt (car pc) (cadr pc) (/ (+ (caddr pc) (cadddr pc)) 2.0)))
;;; 같은 줄·같은 열린 쪽·같은 종류 조각을 이은 '면' 목록
(defun ed:AF:runs (recs / srt out cur r)
  (setq srt (vl-sort recs '(lambda (x y) (cond ((/= (car x) (car y)) (< (car x) (car y)))
                                                 ((not (ed:AF:eq (cadr x) (cadr y))) (< (cadr x) (cadr y)))
                                                 (T (< (caddr x) (caddr y)))))))
  (foreach r srt
    (if (and cur (= (car cur) (car r)) (ed:AF:eq (cadr cur) (cadr r)) (= (nth 4 cur) (nth 4 r))
             (eq (nth 5 cur) (nth 5 r)) (equal (nth 6 cur) (nth 6 r)) (ed:AF:eq (cadddr cur) (caddr r)))
      (setq cur (list (car cur) (cadr cur) (caddr cur) (cadddr r) (nth 4 cur) (nth 5 cur) (nth 6 cur)))
      (progn (if cur (setq out (cons cur out))) (setq cur r))))
  (if cur (setq out (cons cur out)))
  (reverse out)
)
;;; 면 끝 te 의 모서리 → 'cc(안쪽: 줄임) / 바깥 이웃의 종류(fin ext …) / 'cv(바깥, 이웃 조각 없음) / nil(이웃 없음)
;;;  모서리 방향은 판정된 면 조각(recs)으로 봄 — 홀로 지나가는 COL 선(보 선 등)은 벽으로 보지 않음 (01.dxf 기둥)
(defun ed:AF:corner (run te col recs / k c s ds nb)
  (setq k (car run) c (cadr run) s (nth 4 run) ds (ed:AF:dirs k c te recs))
  (cond
    ((member s ds) 'cc)
    ((member (- s) ds)
      (setq nb (vl-some '(lambda (r) (if (and (/= (car r) k) (ed:AF:eq (cadr r) te)
                                               (or (ed:AF:eq (caddr r) c) (ed:AF:eq (cadddr r) c))) r)) recs))
      (if nb (nth 5 nb) 'cv))
    (T nil))
)
;;; 면 끝 te 에서 직각으로 만나는 이웃 면의 종류 (fin ext …) / nil
(defun ed:AF:nbcat (run te recs / nb)
  (if (setq nb (ed:AF:nb run te recs)) (nth 5 nb))
)
;;; 면 끝 te 에서 직각으로 만나는 이웃 조각 기록 / nil
(defun ed:AF:nb (run te recs / k c)
  (setq k (car run) c (cadr run))
  (vl-some '(lambda (r) (if (and (/= (car r) k) (ed:AF:eq (cadr r) te)
                                 (or (ed:AF:eq (caddr r) c) (ed:AF:eq (cadddr r) c))) r)) recs)
)
;;; 외벽 선(ISL·마감 안쪽 선·INS)의 안쪽 모서리: 이웃 면도 외벽일 때만 'cc (서로 만나게 줄임)
;;;  이웃이 실내 면 등이면 줄이지 않음 → ISL 이 INS 와 같은 자리에서 시작 (0.1.3, 01 튀어나온 기둥 양 옆)
(defun ed:AF:cc-ext (cn run te recs) (if (and (eq cn 'cc) (not (eq (ed:AF:nbcat run te recs) 'ext))) nil cn))
;;; 끝 조정량 (늘림 +, 줄임 −): 안쪽 −d, 바깥 + 같은 종류 +d
(defun ed:AF:adj (cn cat d) (cond ((= cn 'cc) (- d)) ((eq cn cat) d) (T 0.0)))

;;; ---------- 창 측면 마감선 (참고 리습 window-returns + 25 보정) ----------
;;; 실내 마감 면 끝 te (방향 dr ±1) 에서 창틀 WID 를 찾음 → 창틀 좌표 / nil
;;;  창틀 = 면과 나란한 WID 선(블록 밖), 길이 200 이상, 마감선 뒤(콘크리트 쪽) 39~175,
;;;         개구부 안쪽으로 −5~126 에서 시작해 110 넘게 뻗음
(defun ed:AF:frame (run te dr wid / k f s best bd o dd st)
  (setq k (car run) s (nth 4 run) f (+ (cadr run) (* s ed:AF:*fin*)))
  (foreach w wid
    (setq o (cdr w))
    (if (and (= (car o) k) (>= (- (cadddr o) (caddr o)) 200.0))
      (progn
        (setq dd (* s (- f (cadr o)))
              st (if (> dr 0) (- (caddr o) te) (- te (cadddr o))))
        (if (and (>= dd 39.0) (<= dd 175.0) (>= st -5.0) (<= st 126.0)
                 (if (> dr 0) (> (cadddr o) (+ te 110.0)) (< (caddr o) (- te 110.0)))
                 (or (null bd) (< dd bd)))
          (setq best (cadr o) bd dd)))))
  best
)

;;; ---------- 칸막이 (WAL 두 선, 칸막이 두께) ----------
;;; 칸막이 두께 목록 (0.2.0): ED_AF.txt pt = "100,200" (쉼표로 여러 개) / 빈칸이면 ED_WALL.txt part 하나 (AW·AI 와 같은 값)
(defun ed:AF:pt-nums (s / out v)
  (foreach x (ed:AF:split (cond (s) ("")) ",")
    (if (setq v (distof (vl-string-trim " " x) 2)) (setq out (cons v out))))
  (reverse out)
)
(defun ed:AF:pt-list (cfg w / l)
  (if (setq l (vl-remove-if-not '(lambda (v) (> v 0)) (ed:AF:pt-nums (ed:c1:cfg-get cfg "pt"))))
    l
    (list (ed:AF:num w "part" 100.0)))
)
;;; 칸막이 두께 칸 검사 → 안내 / nil (빈칸 = ED_WALL part)
(defun ed:AF:pt-bad (s / xs)
  (setq s (vl-string-trim " " (cond (s) (""))))
  (cond
    ((= s "") nil)
    ((vl-some '(lambda (x / v) (setq v (distof (vl-string-trim " " x) 2)) (not (and v (> v ed:AF:*fin*))))
              (setq xs (ed:AF:split s ",")))
      "칸막이 두께는 25 보다 큰 숫자를 쉼표로 나눠 넣으세요 (예: 100,200).")
    ((> (length xs) 6) "칸막이 두께는 6개까지 넣을 수 있습니다."))
)
;;; 칸막이 두께 칸 → 설정 문자열 ("100,200", 같은 값 한 번만)
(defun ed:AF:pt-norm (s / out)
  (foreach v (ed:AF:pt-nums s) (if (not (vl-some '(lambda (x) (ed:AF:eq x v)) out)) (setq out (cons v out))))
  (ed:AF:join (mapcar 'ed:AF:str (reverse out)) ",")
)
;;; → ((k c1 c2 lo hi) …) 겹친 길이 150 넘는 짝 — 두 선 간격이 칸막이 두께 목록 pts 의 하나와 같을 때 (0.2.0 여러 두께)
(defun ed:AF:parts (wal pts / out)
  (foreach a wal
    (foreach b wal
      (if (and (= (car a) (car b)) (< (cadr a) (cadr b))
               (vl-some '(lambda (pt) (ed:AF:eq (- (cadr b) (cadr a)) pt)) pts)
               (> (- (min (cadddr a) (cadddr b)) (max (caddr a) (caddr b))) 150.0))
        (setq out (cons (list (car a) (cadr a) (cadr b) (max (caddr a) (caddr b)) (min (cadddr a) (cadddr b))) out)))))
  out
)
;;; 칸막이 선인가 (외벽 판정에서 뺌)
(defun ed:AF:part-line-p (o parts)
  (vl-some '(lambda (p) (and (= (car p) (car o)) (or (ed:AF:eq (cadr p) (cadr o)) (ed:AF:eq (caddr p) (cadr o))))) parts)
)
;;; 마감선 f(k c a b) 에서 칸막이 접합부를 뺌: 칸막이 끝이 f 에서 26 안이거나 f 를 가로지르면 (c1−25 ~ c2+25) 제거
;;;  strict = T (칸막이 자신의 마감선): 칸막이가 f 를 실제로 가로지를 때만 — 칸막이 끝을 감는 마감선은 남김
(defun ed:AF:cut-parts (f parts strict / out p g)
  (setq out (list f) g (if strict ed:AF:*tol* 26.0))
  (foreach p parts
    (if (and (/= (car p) (car f)) (<= (- (nth 3 p) g) (cadr f)) (>= (+ (nth 4 p) g) (cadr f)))
      (setq out (apply 'append (mapcar '(lambda (g) (ed:AF:sub g (- (cadr p) ed:AF:*fin*) (+ (caddr p) ed:AF:*fin*))) out)))))
  out
)
;;; 칸막이 윤곽 선: 칸막이 두 선(칸막이 구간 ± 두께로 자름) + 칸막이 끝을 닫는 짧은 WAL 선 (0.1.6)
;;;  0.2.0: 옆면으로 볼 때는 그 칸막이 구간(± 두께)과 겹치는 선만 — 끝 닫는 선이 다른 칸막이 옆면과 한 줄에 있으면
;;;         (01 욕실 문 옆 200 칸막이 끝 = 위 100 칸막이 옆면 줄) 옆면으로 잘못 봐 끝 닫는 선에서 빠졌음
(defun ed:AF:part-outline (wal parts / out lo hi w)
  (foreach o wal
    (setq lo nil hi nil)
    (foreach p parts
      (if (and (= (car p) (car o)) (or (ed:AF:eq (cadr p) (cadr o)) (ed:AF:eq (caddr p) (cadr o)))
               (< (- (nth 3 p) (- (caddr p) (cadr p))) (- (cadddr o) ed:AF:*tol*))
               (> (+ (nth 4 p) (- (caddr p) (cadr p))) (+ (caddr o) ed:AF:*tol*)))
        (setq w (- (caddr p) (cadr p))
              lo (if lo (min lo (- (nth 3 p) w)) (- (nth 3 p) w))
              hi (if hi (max hi (+ (nth 4 p) w)) (+ (nth 4 p) w)))))
    (cond
      (lo (if (> (- (min hi (cadddr o)) (max lo (caddr o))) ed:AF:*tol*)
            (setq out (cons (list (car o) (cadr o) (max lo (caddr o)) (min hi (cadddr o))) out))))
      ((vl-some '(lambda (p) (and (/= (car p) (car o)) (or (ed:AF:eq (nth 3 p) (cadr o)) (ed:AF:eq (nth 4 p) (cadr o)))
                                  (ed:AF:eq (cadr p) (caddr o)) (ed:AF:eq (caddr p) (cadddr o))))
                parts)
        (setq out (cons o out)))))
  out
)
;;; 점 (x y) 가 칸막이 몸체(두 선 사이) 안인가
(defun ed:AF:in-part (x y parts / u v)
  (vl-some '(lambda (p) (if (= (car p) 0) (setq u x v y) (setq u y v x))
              (and (< (cadr p) v (caddr p)) (< (nth 3 p) u (nth 4 p))))
           parts)
)
;;; 윤곽 선의 열린 쪽 (+1 / -1 / nil) — 선 위 다섯 점에서 한쪽만 몸체인 쪽의 반대 (T 접합에서도 판정되게)
(defun ed:AF:part-side (o parts / i tt p q sp sm)
  (setq sp 0 sm 0 i 1)
  (while (<= i 5)
    (setq tt (+ (caddr o) (* (- (cadddr o) (caddr o)) (/ i 6.0)))
          p (ed:AF:in-part (car (ed:AF:opt (car o) (+ (cadr o) 1.0) tt)) (cadr (ed:AF:opt (car o) (+ (cadr o) 1.0) tt)) parts)
          q (ed:AF:in-part (car (ed:AF:opt (car o) (- (cadr o) 1.0) tt)) (cadr (ed:AF:opt (car o) (- (cadr o) 1.0) tt)) parts))
    (cond ((and p (not q)) (setq sm (1+ sm))) ((and q (not p)) (setq sp (1+ sp))))
    (setq i (1+ i)))
  (cond ((> sp sm) 1) ((> sm sp) -1))
)
;;; 윤곽 선 끝 te 조정: 이웃 윤곽 선이 열린 쪽으로 가면 안쪽 모서리(−25), 몸체 쪽으로만 가면 바깥 모서리·끝(+25), 없으면 0
(defun ed:AF:part-end (o s te outl / ds)
  (setq ds (ed:AF:dirs (car o) (cadr o) te outl))
  (cond ((member s ds) (- ed:AF:*fin*)) ((member (- s) ds) ed:AF:*fin*) (T 0.0))
)
;;; 칸막이 마감선 목록 (k c a b)
(defun ed:AF:part-fins (wal parts / outl out s)
  (setq outl (ed:AF:part-outline wal parts))
  (foreach o outl
    (if (setq s (ed:AF:part-side o parts))
      (setq out (cons (list (car o) (+ (cadr o) (* s ed:AF:*fin*))
                            (- (caddr o) (ed:AF:part-end o s (caddr o) outl))
                            (+ (cadddr o) (ed:AF:part-end o s (cadddr o) outl)))
                      out))))
  out
)
;;; 선분에서 구간 (u v) 를 뺌 → 남은 선분 목록 (1 이하 조각은 버림)
(defun ed:AF:sub (g u v / out)
  (if (or (>= u (cadddr g)) (<= v (caddr g)))
    (list g)
    (progn
      (if (> (- u (caddr g)) 1.0) (setq out (cons (list (car g) (cadr g) (caddr g) u) out)))
      (if (> (- (cadddr g) v) 1.0) (setq out (cons (list (car g) (cadr g) v (cadddr g)) out)))
      out))
)
;;; 칸막이 마감선 끝을 26 안의 직각 마감선에 맞춤 (참고 리습 trim-finish)
(defun ed:AF:snap (g fins / a b x)
  (setq a (caddr g) b (cadddr g))
  (foreach f fins
    (if (and (/= (car f) (car g)) (<= (- (caddr f) 26.0) (cadr g)) (>= (+ (cadddr f) 26.0) (cadr g)))
      (progn
        (if (<= (abs (- (cadr f) (caddr g))) 26.0) (setq a (cadr f)))
        (if (<= (abs (- (cadr f) (cadddr g))) 26.0) (setq b (cadr f))))))
  (list (car g) (cadr g) a b)
)

;;; ---------- 계산 전체 (도면은 바꾸지 않음) ----------
;;; → (('FIN 선분…) ('ISL …) ('INW (레이어 선분)…) ('INS (p q 법선 두께)…) ('RET 선분…) ('CHK (점 사유)…) ('WRAP n) ('WID (e . 선분)…))
(defun ed:AF:solve (rd w cfg force / zs col wal blk wid tys parts cl recs runs fin isl inw ins ret chk wrap k c s cat ty
                     ea eb a b d da db fr te dr pf widr o mate x nb pfin)
  (ed:AF:sts-set w)
  (setq col (ed:AF:merge (car rd)) wid (nth 5 rd) blk (caddr rd)
        tys (ed:AF:types w) parts (ed:AF:parts (ed:AF:merge (cadr rd)) (ed:AF:pt-list cfg w))
        wal (vl-remove-if '(lambda (o) (ed:AF:part-line-p o parts)) (ed:AF:merge (cadr rd)))
        cl (ed:AF:classify col wal blk tys force (cons (ed:AF:strips col) (nth 6 rd)) (ed:AF:aty cfg w)) recs (car cl) chk (cadr cl) runs (ed:AF:runs recs) wrap 0)
  (foreach g (nth 3 rd) (setq chk (cons (list (list (/ (+ (car (car g)) (car (cadr g))) 2.0) (/ (+ (cadr (car g)) (cadr (cadr g))) 2.0))
                                              "사선·곡선 벽 (0.1판 제외)") chk)))
  ;; 외벽 단열 구역 (외벽 면 ~ T): 이 안에 들어가는 실내 마감 면은 그리지 않음 (01.dxf 바깥으로 튀어나온 기둥 옆 벽 토막)
  (setq zs (mapcar '(lambda (r) (list (car r) (cadr r) (+ (cadr r) (* (nth 4 r) (cadr (nth 6 r)))) (caddr r) (cadddr r)))
                   (vl-remove-if-not '(lambda (r) (eq (nth 5 r) 'ext)) runs)))
  (foreach r runs
    (setq k (car r) c (cadr r) a (caddr r) b (cadddr r) s (nth 4 r) cat (nth 5 r) ty (nth 6 r)
          ea (ed:AF:corner r a col recs) eb (ed:AF:corner r b col recs))
    (if (and (= cat 'fin)
             (vl-some '(lambda (z / m u v) (setq m (ed:AF:opt k (+ c (* s ed:AF:*fin*)) (/ (+ a b) 2.0)))
                         (if (= (car z) 0) (setq u (car m) v (cadr m)) (setq u (cadr m) v (car m)))
                         (and (< (min (cadr z) (caddr z)) v (max (cadr z) (caddr z))) (< (nth 3 z) u (nth 4 z))))
                      zs))
      (setq cat 'skip))
    (cond
      ((= cat 'fin)
        (if (ed:AF:cap-p r s col) (setq wrap (1+ wrap)))
        (setq da (ed:AF:adj ea 'fin ed:AF:*fin*) db (ed:AF:adj eb 'fin ed:AF:*fin*))
        ;; 창 측면 마감선: 바깥 모서리인데 늘리지 않은 끝에서 창틀을 찾으면 25 늘리고 창 측면 마감선
        (if (ed:AF:yes-p cfg "ret")
          (foreach te (list (list a -1) (list b 1))
            (if (and (or (member (setq x (ed:AF:corner r (car te) col recs)) '(blk amb cv))
                         ;; WAL 이 감싼 외벽 끝막음 (0.1.5 까지 nox) 옆 끝도 창틀을 찾음
                         (and (eq x 'ext) (setq nb (ed:AF:nb r (car te) recs)) (ed:AF:cap-p nb (nth 4 nb) col)))
                     (setq fr (ed:AF:frame r (car te) (cadr te) wid)))
              (progn
                (setq pf (+ c (* s ed:AF:*fin*)) dr (cadr te))
                (if (< dr 0) (setq da ed:AF:*fin*) (setq db ed:AF:*fin*))
                (setq ret (cons (list (- 1 k) (+ (car te) (* dr ed:AF:*fin*)) (min pf fr) (max pf fr)) ret))))))
        (if (> (- (+ b db) (- a da)) 1.0) (setq fin (cons (list k (+ c (* s ed:AF:*fin*)) (- a da) (+ b db)) fin))))
      ((= cat 'ext)
        (setq ea (ed:AF:cc-ext ea r a recs) eb (ed:AF:cc-ext eb r b recs))
        ;; ISL (단열 바깥 경계) · 마감 안쪽 선 (f > 0) · INS (가로 면만 모서리에서 늘리고 줄임 → 모서리 한 번만)
        (foreach x (list (list (caddr ty) "ISL") (if (> (cadddr ty) 0) (list (- (cadr ty) (cadddr ty)) (nth 4 ty))))
          (if (and x (> (car x) 0))
            (progn
              (setq d (car x) da (ed:AF:adj ea 'ext d) db (ed:AF:adj eb 'ext d))
              (if (> (- (+ b db) (- a da)) 1.0)
                (if (= (cadr x) "ISL")
                  (setq isl (cons (list k (+ c (* s d)) (- a da) (+ b db)) isl))
                  (setq inw (cons (list (cadr x) (list k (+ c (* s d)) (- a da) (+ b db))) inw)))))))
        (if (> (caddr ty) 0)
          (progn
            (setq d (caddr ty) da (if (= k 0) (ed:AF:adj ea 'ext d) 0.0) db (if (= k 0) (ed:AF:adj eb 'ext d) 0.0))
            (if (> (- (+ b db) (- a da)) 1.0)
              (setq ins (cons (list (ed:AF:opt k c (- a da)) (ed:AF:opt k c (+ b db)) (ed:AF:opt (- 1 k) 0.0 (float s)) d) ins))))))))
  ;; 칸막이 마감 (0.1.6): 칸막이 WAL 윤곽(두 선 + 끝을 닫는 선)을 바깥으로 25 띄움 — 바깥 모서리·닫힌 끝은 늘려 감고,
  ;;  안쪽 모서리·T 접합은 줄임 (0.1.5 까지는 칸막이 구간 양면만 그려 바깥 모서리·끝이 비었음, 02 오른쪽 칸막이)
  (setq fin (apply 'append (mapcar '(lambda (f) (ed:AF:cut-parts f parts nil)) fin))
        pfin (apply 'append (mapcar '(lambda (f) (ed:AF:cut-parts f parts T)) (ed:AF:part-fins (ed:AF:merge (cadr rd)) parts))))
  (setq fin (append (mapcar '(lambda (g) (ed:AF:snap g (append fin pfin))) pfin) fin))
  ;; 창호선(WID) 보고: 벽 면과 한 줄로 이어진 창 안쪽 선 (참고 리습 wid-candidates) — 마감 25 만큼 안쪽으로 옮길 대상
  (foreach x wid
    (setq o (cdr x))
    (if (and (car x) (>= (- (cadddr o) (caddr o)) 300.0) (<= (- (cadddr o) (caddr o)) 2000.0)
             (vl-some '(lambda (q) (and (= (car q) (car o)) (ed:AF:eq (cadr q) (cadr o))
                                        (or (ed:AF:eq (caddr o) (cadddr q)) (ed:AF:eq (cadddr o) (caddr q))))) col)
             (setq mate (vl-some '(lambda (y) (if (and (= (car (cdr y)) (car o)) (<= 149.5 (abs (- (cadr (cdr y)) (cadr o))) 400.5)
                                                       (> (- (min (cadddr o) (cadddr (cdr y))) (max (caddr o) (caddr (cdr y)))) (* 0.5 (- (cadddr o) (caddr o)))))
                                                  (cdr y))) wid)))
      (setq widr (cons (list (car x) o (if (> (cadr mate) (cadr o)) -1.0 1.0)) widr))))
  (list (cons 'FIN (ed:AF:merge fin)) (cons 'ISL (ed:AF:merge isl)) (cons 'INW inw) (cons 'INS ins) (cons 'RET (ed:AF:merge ret))
        (cons 'CHK chk) (cons 'WRAP wrap) (cons 'WID widr))
)

;;; ---------- 도면에 쓰기 (겹치지 않게) ----------
;;; 직교 선분 g 를 레이어 lay 에: 같은 줄의 기존 선이 덮으면 건너뜀, 겹치거나 이어지면 그 선을 늘림, 아니면 새로
;;;  olds = 레이어별 기존 목록 (객체 . 선분) — 바뀐 목록을 돌려줌. 결과 수는 ed:AF:*n* 에 더함
(defun ed:AF:put (g lay olds key / fl hit o u)
  (setq fl (cdr (assoc lay olds)))
  (setq hit (vl-some '(lambda (x) (setq o (cdr x))
                        (if (and (= (car o) (car g)) (ed:AF:eq (cadr o) (cadr g))
                                 (<= (caddr o) (+ (cadddr g) ed:AF:*tol*)) (>= (cadddr o) (- (caddr g) ed:AF:*tol*)))
                          x))
                     fl))
  (cond
    ((and hit (<= (caddr (cdr hit)) (+ (caddr g) ed:AF:*tol*)) (>= (cadddr (cdr hit)) (- (cadddr g) ed:AF:*tol*)))
      (ed:AF:cnt 'same))
    (hit
      (setq u (list (car g) (cadr (cdr hit)) (min (caddr g) (caddr (cdr hit))) (max (cadddr g) (cadddr (cdr hit)))))
      (if (ed:AF:set-line (car hit) u)
        (progn (setq olds (ed:AF:old+ (ed:AF:old- olds lay (car hit)) lay (car hit) u)) (ed:AF:cnt key))))
    (T
      (setq o (ed:AF:line (ed:AF:opt (car g) (cadr g) (caddr g)) (ed:AF:opt (car g) (cadr g) (cadddr g)) (ed:AF:mklay lay)))
      (if o (progn (setq olds (ed:AF:old+ olds lay o g)) (ed:AF:cnt key)))))
  olds
)
(defun ed:AF:cnt (key / x)
  (setq x (assoc key ed:AF:*n*))
  (setq ed:AF:*n* (if x (subst (cons key (1+ (cdr x))) x ed:AF:*n*) (cons (cons key 1) ed:AF:*n*)))
)
(defun ed:AF:n (key) (cond ((cdr (assoc key ed:AF:*n*))) (0)))
(defun ed:AF:old- (olds lay e / fl)
  (setq fl (assoc lay olds))
  (if fl (subst (cons lay (vl-remove-if '(lambda (x) (eq (car x) e)) (cdr fl))) fl olds) olds)
)
;;; 선 객체를 직교 선분 g 로 (원래 방향 유지)
(defun ed:AF:set-line (e g / ed p q a b x)
  (setq ed (entget e) p (cdr (assoc 10 ed)) q (cdr (assoc 11 ed))
        a (ed:AF:opt (car g) (cadr g) (caddr g)) b (ed:AF:opt (car g) (cadr g) (cadddr g)))
  (if (> (if (= (car g) 0) (car p) (cadr p)) (if (= (car g) 0) (car q) (cadr q))) (setq x a a b b x))
  (entmod (subst (cons 11 (list (car b) (cadr b) (caddr q))) (assoc 11 ed)
                 (subst (cons 10 (list (car a) (cadr a) (caddr p))) (assoc 10 ed) ed)))
)

;;; ---------- 검토 표시 CHK (트루컬러, 플롯 안 됨) ----------
(defun ed:AF:chk-lay (/ rgb ly tc)
  (setq rgb ed:AF:*chk-rgb*)
  (if (not (tblsearch "LAYER" "CHK"))
    (entmakex (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") '(100 . "AcDbLayerTableRecord") '(2 . "CHK") '(70 . 0)
                    '(62 . 30) (cons 420 (+ (* 65536 (car rgb)) (* 256 (cadr rgb)) (caddr rgb))) '(6 . "Continuous") '(290 . 0))))
  ;; entmake 가 안 되면 vla 로 (색·플롯 안 됨)
  (if (not (tblsearch "LAYER" "CHK"))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (ed:AF:doc)) "CHK")))
      (if (not (vl-catch-all-error-p ly))
        (progn
          (vl-catch-all-apply 'vla-put-Plottable (list ly :vlax-false))
          (setq tc (vl-catch-all-apply 'vla-get-TrueColor (list ly)))
          (if (not (vl-catch-all-error-p tc))
            (progn (vl-catch-all-apply 'vla-SetRGB (list tc (car rgb) (cadr rgb) (caddr rgb)))
                   (vl-catch-all-apply 'vla-put-TrueColor (list ly tc))))))))
  (if (tblsearch "LAYER" "CHK") "CHK" (getvar "CLAYER"))
)
;;; 원 + 사유 (같은 자리 원이 있으면 건너뜀)
(defun ed:AF:chk (p why olds / r h lay)
  (if (not (vl-some '(lambda (x) (< (distance (list (car (cdr x)) (cadr (cdr x))) p) 1.0)) (cdr (assoc "CHK" olds))))
    (progn
      (setq r (* ed:AF:*chk-r* (ed:AF:scl)) h (* ed:AF:*chk-h* (ed:AF:scl)) lay (ed:AF:chk-lay))
      (entmakex (list '(0 . "CIRCLE") (cons 8 lay) (cons 10 (ed:AF:3 p)) (cons 40 r)))
      (entmakex (list '(0 . "TEXT") (cons 8 lay) (cons 10 (list (+ (car p) (* 1.2 r)) (- (cadr p) (/ h 2.0)) 0.0)) (cons 40 h) (cons 1 why)))
      (ed:AF:cnt 'chk)
      (ed:AF:old+ olds "CHK" nil p))
    olds)
)

;;; ---------- 선택한 종류로 적용 (0.1.9, 관리자 Q4 A안 2026-11-11) ----------
;;;  대화창에서 선택한 외벽 종류(cfg aty)를 선택한 벽의 외벽 면 모두에 적용
;;;   1. 외벽 면 찾기: 콘크리트 바깥쪽 WAL·종류 레이어 선 가운데 가장 먼 선 = 최외부 선 (거리 = 지금 두께)
;;;   2. 옛 구성 정리: 그 면의 ISL·INS·마감 안쪽 선 가운데 새 구성 자리와 다른 것을 지움
;;;   3. 최외부 선 옮기기 (mv = 1, 기본): 선 끝점마다 그 점이 놓인 외벽 면의 이동량을 더함
;;;      → 모서리는 두 방향 모두, 벽 끝을 닫는 선은 한쪽 끝만 따라와 길이가 바뀜. 옮긴 선은 종류 레이어로
;;;   4. 벽 끝 마감 감기 (끝 닫는 선이 있고 마감 > 0): 최외부 선 끝을 개구부 쪽으로 f 늘리고, 끝 + f 자리에 감는 선(콘크리트 면 ~ 최외부 선)
;;;      끝 닫는 선·마감 안쪽 선은 벽 끝에 그대로. 창대 외부선(옛 최외부 선 줄의 WID 선)은 새 최외부 선 줄로, 끝은 감는 선에 맞춤
;;;   5. 다시 읽어 평소처럼 그림 (단열 i · 마감 안쪽 T−f · INS)
;;;  폴리선으로 그린 최외부 선은 옮기지 않음 (LINE 만)
;;; → (이름 T 단열 마감 레이어 구조종류 구조두께 최외부선옮기기) / nil  (0.2.6 — 옮기기 표시는 nth 7)
(defun ed:AF:aty (cfg w / nm ty)
  (setq nm (ed:c1:cfg-get cfg "aty"))
  (if (and nm (/= nm "") (setq ty (assoc nm (ed:AF:types w))))
    (append ty (list (ed:AF:yes-p cfg "mv"))))
)
;;; 같은 값 (허용 1 — 창대·끝 닫는 선은 0.3 정도 어긋난 도면이 있음, 01.dxf)
(defun ed:AF:eq1 (a b) (<= (abs (- a b)) 1.0))
;;; 점 p 가 직교 선분 o (k c a b) 위에 있는가
(defun ed:AF:on-seg (p o / u v)
  (if (= (car o) 0) (setq u (car p) v (cadr p)) (setq u (cadr p) v (car p)))
  (and (ed:AF:eq v (cadr o)) (<= (- (caddr o) ed:AF:*tol*) u) (<= u (+ (cadddr o) ed:AF:*tol*)))
)
(defun ed:AF:apply-prep (rd w cfg aty / olds col parts wal runs lays tl ii ff mvp faces k c a b s d0 te lo hi e o x dist ed ok vs
                         p q dx dy f np nq nd ends rets nv)
  (ed:AF:sts-set w)
  (setq olds (nth 4 rd)
        col (ed:AF:merge (car rd))
        parts (ed:AF:parts (ed:AF:merge (cadr rd)) (ed:AF:pt-list cfg w))
        wal (vl-remove-if '(lambda (o) (ed:AF:part-line-p o parts)) (ed:AF:merge (cadr rd)))
        runs (vl-remove-if-not '(lambda (r) (and (eq (nth 5 r) 'ext) (nth 6 r)))
               (ed:AF:runs (car (ed:AF:classify col wal (caddr rd) (ed:AF:types w) nil (cons (ed:AF:strips col) (nth 6 rd)) aty))))
        lays (cons "WAL" (ed:AF:xlays w))
        tl (strcase (nth 4 aty)) ii (caddr aty) ff (cadddr aty) mvp (ed:AF:yes-p cfg "mv"))
  (foreach r runs
    (setq k (car r) c (cadr r) a (caddr r) b (cadddr r) s (nth 4 r) d0 (cadr (nth 6 r))
          te (if mvp (cadr aty) d0) lo (- a d0 1.0) hi (+ b d0 1.0))
    ;; 2. 옛 ISL (단열 두께 자리가 아니면) · 옛 마감 안쪽 선 (T−f 자리·종류 레이어가 아니면) 지움
    (foreach lay (cons "ISL" lays)
      (foreach x (cdr (assoc lay olds))
        (setq e (car x) o (cdr x))
        (if (and e (= (car o) k) (> (min hi (cadddr o)) (max lo (caddr o))))
          (progn
            (setq dist (* s (- (cadr o) c)))
            (if (and (> dist ed:AF:*tol*)
                     (if (= lay "ISL") (<= dist (+ (max d0 te) ed:AF:*tol*)) (< dist (- d0 ed:AF:*tol*)))
                     (not (if (= lay "ISL")
                            (ed:AF:eq dist ii)
                            (and (> ff 0) (= lay tl) (ed:AF:eq dist (- te ff))))))
              (progn (entdel e) (setq olds (ed:AF:old- olds lay e)) (ed:AF:cnt 'del)))))))
    ;; 옛 단열재: 두께(곡선 = 가장 먼 꼭짓점, BATTING = 가운데 줄의 2배)나 모양이 다르면 지움
    (foreach x (cdr (assoc "INS" olds))
      (setq e (car x) o (cdr x))
      (if (and e (= (car o) k) (> (min hi (cadddr o)) (max lo (caddr o)))
               (> (setq dist (* s (- (cadr o) c))) 0.0) (< dist d0))
        (progn
          (setq ed (entget e))
          (setq ok (if (= (cdr (assoc 0 ed)) "LWPOLYLINE")
                     (and (/= (ed:c1:cfg-get w "ins") "b")
                          (setq vs (mapcar '(lambda (y / pt) (setq pt (ed:AF:ocs (cdr y) ed)) (* s (- (if (= k 0) (cadr pt) (car pt)) c)))
                                           (vl-remove-if-not '(lambda (y) (= (car y) 10)) ed)))
                          (ed:AF:eq (apply 'max vs) ii))
                     (and (= (ed:c1:cfg-get w "ins") "b") (ed:AF:eq (* 2.0 dist) ii))))
          (if (not ok) (progn (entdel e) (setq olds (ed:AF:old- olds "INS" e)) (ed:AF:cnt 'del))))))
    ;; 3. 이 면의 최외부 선 (지금 두께 d0 자리) — (객체 선분 이동량). 이동량 0 이어도 넣음 (벽 끝 감기 때문)
    (foreach lay lays
      (foreach x (cdr (assoc lay olds))
        (setq e (car x) o (cdr x))
        (if (and e (= (car o) k) (ed:AF:eq (* s (- (cadr o) c)) d0) (> (min hi (cadddr o)) (max lo (caddr o)))
                 (not (assoc e faces)))
          (setq faces (cons (list e o (* s (- te d0))) faces)))))
    ;; 4. 면 끝 (축 k, 콘크리트 면 c, 바깥 s, 끝 위치, 개구부 쪽 방향, d0, te, 끝 닫는 선 있음)
    ;;    끝 닫는 선 = 끝에서 직각, 콘크리트 면 c ~ 최외부 선 c+s·d0 인 WAL·종류 레이어 선 (AW '외벽 끝에서 최외부 마감선 닫기')
    (foreach en (list (list a -1) (list b 1))
      (setq ends (cons (list k c s (car en) (cadr en) d0 te
                             (vl-some '(lambda (lay)
                                         (vl-some '(lambda (x / o) (setq o (cdr x))
                                                     (and (car x) (/= (car o) k) (ed:AF:eq1 (cadr o) (car en))
                                                          (ed:AF:eq1 (caddr o) (min c (+ c (* s d0))))
                                                          (ed:AF:eq1 (cadddr o) (max c (+ c (* s d0))))))
                                                  (cdr (assoc lay olds))))
                                      lays))
                       ends))))
  ;; 마감 감기 끝 (끝 닫는 선이 있는 끝 — 마감 0 이면 최외부 선 끝을 벽 끝으로 되돌림) — 0.1.9 관리자 화면 검토: 창 옆 벽 끝에서 마감이 개구부 쪽으로 감김
  (setq rets (vl-remove-if-not '(lambda (n) (nth 7 n)) ends))
  ;; 옛 감는 선 지움: 끝에서 개구부 쪽 (0, d0] 안의 직각 WAL·종류 레이어 선 (콘크리트 면 ~ 최외부 선) 가운데 새 자리(끝 + f)가 아닌 것
  (foreach n (vl-remove-if-not '(lambda (n) (nth 7 n)) ends)
    (foreach lay lays
      (foreach x (cdr (assoc lay olds))
        (setq e (car x) o (cdr x) dist (* (nth 4 n) (- (cadr o) (nth 3 n))))
        (if (and e (/= (car o) (car n)) (> dist 1.0) (<= dist (+ (nth 5 n) 1.0))
                 (ed:AF:eq1 (caddr o) (min (cadr n) (+ (cadr n) (* (nth 2 n) (nth 5 n)))))
                 (ed:AF:eq1 (cadddr o) (max (cadr n) (+ (cadr n) (* (nth 2 n) (nth 5 n)))))
                 (not (and (> ff 0) (ed:AF:eq1 dist ff))))
          (progn (entdel e) (setq olds (ed:AF:old- olds lay e)) (ed:AF:cnt 'del))))))
  ;; 5. 끝점 옮기기: 외벽 면 위의 점은 그 면의 이동량만큼 (가로 면 y, 세로 면 x)
  ;;    최외부 선 자신의 끝이 마감 감기 끝에 있으면 끝 + f 로 (개구부 쪽으로 마감 두께만큼 늘림)
  (foreach lay lays
    (foreach x (cdr (assoc lay olds))
      (setq e (car x))
      (if (and e (setq ed (entget e)) (= (cdr (assoc 0 ed)) "LINE"))
        (progn
          (setq p (cdr (assoc 10 ed)) q (cdr (assoc 11 ed)) np p nq q f (assoc e faces))
          (foreach pt (list 'p 'q)
            (setq nd (eval pt) dx 0.0 dy 0.0)
            (foreach g faces
              (if (ed:AF:on-seg nd (cadr g))
                (if (= (car (cadr g)) 0) (setq dy (caddr g)) (setq dx (caddr g)))))
            (setq nd (list (+ (car nd) dx) (+ (cadr nd) dy) (caddr nd)))
            (if f
              (foreach n rets
                (if (and (= (car n) (car (cadr f))) (ed:AF:eq1 (cadr (cadr f)) (+ (cadr n) (* (nth 2 n) (nth 5 n))))
                         (<= -1.0 (* (nth 4 n) (- (if (= (car n) 0) (car (eval pt)) (cadr (eval pt))) (nth 3 n))) (+ (nth 5 n) 1.0)))
                  (setq nd (if (= (car n) 0)
                             (list (+ (nth 3 n) (* (nth 4 n) ff)) (cadr nd) (caddr nd))
                             (list (car nd) (+ (nth 3 n) (* (nth 4 n) ff)) (caddr nd)))))))
            (if (= pt 'p) (setq np nd) (setq nq nd)))
          (if (not (and (equal np p 1e-9) (equal nq q 1e-9)))
            (progn
              (entmod (subst (cons 8 (ed:AF:mklay (nth 4 aty))) (assoc 8 ed)
                             (subst (cons 11 nq) (assoc 11 ed) (subst (cons 10 np) (assoc 10 ed) ed))))
              (ed:AF:cnt 'mv)))))))
  ;; 6. 감는 선: 끝 + f 자리, 콘크리트 면 ~ 최외부 선(te) — 이미 있으면 건너뜀
  (foreach n (if (> ff 0) rets)
    (setq olds (ed:AF:put (list (- 1 (car n)) (+ (nth 3 n) (* (nth 4 n) ff))
                                (min (cadr n) (+ (cadr n) (* (nth 2 n) (nth 6 n)))) (max (cadr n) (+ (cadr n) (* (nth 2 n) (nth 6 n)))))
                          tl olds 'rtn)))
  ;; 7. 창대 외부선 (WID): 옛 최외부 선 줄(d0)에서 면 끝에 붙은 WID 선 → 줄 전체를 새 최외부 선 줄(te)로
  ;;    끝 닫는 선이 있는 면 끝에 붙은 끝은 감는 선(끝 + f)에 맞춤. 한 끝만 붙어 있어도 줄 전체를 옮김 (비스듬해지지 않게)
  (foreach x (nth 5 rd)
    (setq e (car x) o (cdr x))
    (if (and e (setq ed (entget e)) (= (cdr (assoc 0 ed)) "LINE"))
      (progn
        (setq p (cdr (assoc 10 ed)) q (cdr (assoc 11 ed)) np p nq q nv nil)
        ;; 새 줄 위치 (붙은 면 끝이 하나라도 있으면)
        (foreach pt (list p q)
          (foreach n ends
            (if (and (= (car o) (car n)) (ed:AF:eq1 (* (nth 2 n) (- (cadr o) (cadr n))) (nth 5 n))
                     (<= -1.0 (* (nth 4 n) (- (if (= (car n) 0) (car pt) (cadr pt)) (nth 3 n))) (+ (nth 5 n) 1.0)))
              (setq nv (+ (cadr n) (* (nth 2 n) (nth 6 n)))))))
        (if nv
          (progn
            (foreach pt (list 'p 'q)
              (setq nd (eval pt))
              (setq nd (if (= (car o) 0) (list (car nd) nv (caddr nd)) (list nv (cadr nd) (caddr nd))))
              (foreach n ends
                (if (and (nth 7 n) (= (car o) (car n)) (ed:AF:eq1 (* (nth 2 n) (- (cadr o) (cadr n))) (nth 5 n))
                         (<= -1.0 (* (nth 4 n) (- (if (= (car n) 0) (car (eval pt)) (cadr (eval pt))) (nth 3 n))) (+ (nth 5 n) 1.0)))
                  (setq nd (if (= (car n) 0)
                             (list (+ (nth 3 n) (* (nth 4 n) ff)) (cadr nd) (caddr nd))
                             (list (car nd) (+ (nth 3 n) (* (nth 4 n) ff)) (caddr nd))))))
              (if (= pt 'p) (setq np nd) (setq nq nd)))
            (if (not (and (equal np p 1e-6) (equal nq q 1e-6)))
              (progn
                (entmod (subst (cons 11 nq) (assoc 11 ed) (subst (cons 10 np) (assoc 10 ed) ed)))
                (ed:AF:cnt 'sill))))))))
  (princ)
)
;;; ---------- 실행 ----------
;;; 객체 목록 → 계산 → 도면에 씀 → 결과 수 목록 (ed:AF:*n*)
;;;  force = 끝막음 찍기(E)로 감을 끝막음 선분 목록
;;; 외벽 종류 레이어 이름 (대문자, WAL·FIN·ISL·INS·COL·WID·CHK 빼고, 겹침 없이)
(defun ed:AF:xlays (w / out nm)
  (foreach ty (ed:AF:types w)
    (setq nm (strcase (nth 4 ty)))
    (if (and (not (member nm '("WAL" "FIN" "ISL" "INS" "COL" "WID" "CHK"))) (not (member nm out)))
      (setq out (cons nm out))))
  out
)
(defun ed:AF:run (lst w cfg force / rd res olds e g x ex gs aty)
  (setq ed:AF:*n* nil aty (ed:AF:aty cfg w))
  ;; 선택한 종류로 적용 (0.1.9): 옛 구성 선을 정리하고 최외부 선을 T 자리로 옮긴 뒤 다시 읽음
  (if aty
    (progn
      (ed:AF:apply-prep (ed:AF:read-in lst (ed:AF:xlays w)) w cfg aty)
      (setq lst (vl-remove-if-not 'entget lst))))
  (setq rd (ed:AF:read-in lst (ed:AF:xlays w)) olds (nth 4 rd) res (ed:AF:solve rd w cfg force))
  (foreach g (cdr (assoc 'FIN res)) (setq olds (ed:AF:put g "FIN" olds 'fin)))
  (foreach g (cdr (assoc 'RET res)) (setq olds (ed:AF:put g "FIN" olds 'ret)))
  (foreach g (cdr (assoc 'ISL res)) (setq olds (ed:AF:put g "ISL" olds 'isl)))
  (foreach x (cdr (assoc 'INW res)) (setq olds (ed:AF:put (cadr x) (strcase (car x)) olds 'inw)))
  ;; 단열재: 띠 안(안쪽 가장자리 ~ 바깥 가장자리)에 같은 방향 INS 가 길이 반 넘게 있으면 건너뜀
  ;;  0.1.6 까지는 띠 가운데 줄만 봐서 곡선 폴리선(첫·끝 점이 가장자리)을 못 찾고 다시 그렸음 (G6 AF-3B·14B, 0.1.7)
  (foreach x (cdr (assoc 'INS res))
    (setq g (ed:AF:oseg (ed:AF:mv (car x) (caddr x) (/ (cadddr x) 2.0)) (ed:AF:mv (cadr x) (caddr x) (/ (cadddr x) 2.0)))
          gs (list (cadr (ed:AF:oseg (car x) (cadr x)))
                   (cadr (ed:AF:oseg (ed:AF:mv (car x) (caddr x) (cadddr x)) (ed:AF:mv (cadr x) (caddr x) (cadddr x))))))
    (setq ex (vl-some '(lambda (y / o) (setq o (cdr y))
                         (and (= (car o) (car g))
                              (>= (+ (cadr o) ed:AF:*tol*) (apply 'min gs)) (<= (- (cadr o) ed:AF:*tol*) (apply 'max gs))
                              (> (- (min (cadddr o) (cadddr g)) (max (caddr o) (caddr g))) (* 0.5 (- (cadddr g) (caddr g))))))
                      (cdr (assoc "INS" olds))))
    (if ex
      (ed:AF:cnt 'same)
      (if (setq e (ed:AF:ins (car x) (cadr x) (caddr x) (cadddr x) w))
        (progn (ed:AF:cnt 'ins) (if (= (cadr e) "c!") (ed:AF:cnt 'ins!)) (setq olds (ed:AF:old+ olds "INS" (car e) g))))))
  ;; 창호선: 보고만(CHK) / 고침(25 안쪽으로 옮기고 양 끝 25 줄임, 참고 리습 wid-candidates)
  (foreach x (cdr (assoc 'WID res))
    (setq g (cadr x))
    (if (ed:AF:yes-p cfg "wid")
      (if (and (> (- (cadddr g) (caddr g)) 150.0)
               (ed:AF:set-line (car x) (list (car g) (+ (cadr g) (* 25.0 (caddr x))) (+ (caddr g) 25.0) (- (cadddr g) 25.0))))
        (ed:AF:cnt 'wid))
      (if (ed:AF:yes-p cfg "chk")
        (setq olds (ed:AF:chk (ed:AF:mid g) "창호선: 마감 25 맞춤 확인" olds)))))
  (if (ed:AF:yes-p cfg "chk")
    (foreach x (cdr (assoc 'CHK res)) (setq olds (ed:AF:chk (car x) (cadr x) olds))))
  (ed:AF:cnt-set 'wrap (cdr (assoc 'WRAP res)))
  ed:AF:*n*
)
(defun ed:AF:cnt-set (key v) (setq ed:AF:*n* (cons (cons key v) (vl-remove (assoc key ed:AF:*n*) ed:AF:*n*))))
(defun ed:AF:report (/ s)
  (setq s (strcat "[ED_AF] 마감 FIN " (itoa (ed:AF:n 'fin)) " · 창 측면 마감 " (itoa (ed:AF:n 'ret))
                  " · 단열 경계 ISL " (itoa (ed:AF:n 'isl)) " · 단열재 INS " (itoa (ed:AF:n 'ins))
                  " · 마감 안쪽 선 " (itoa (ed:AF:n 'inw)) " (벽 끝 감기 " (itoa (ed:AF:n 'wrap)) "곳)"))
  (ed:c1:say s)
  (if (> (ed:AF:n 'mv) 0) (ed:c1:say (strcat "  → 최외부 선 옮김 " (itoa (ed:AF:n 'mv)))))
  (if (> (ed:AF:n 'rtn) 0) (ed:c1:say (strcat "  → 벽 끝 마감 감기 " (itoa (ed:AF:n 'rtn)))))
  (if (> (ed:AF:n 'sill) 0) (ed:c1:say (strcat "  → 창대 외부선 옮김 " (itoa (ed:AF:n 'sill)))))
  (if (> (ed:AF:n 'del) 0) (ed:c1:say (strcat "  → 옛 구성 선 지움 " (itoa (ed:AF:n 'del)))))
  (if (> (ed:AF:n 'same) 0) (ed:c1:say (strcat "  → 이미 있어 건너뜀 " (itoa (ed:AF:n 'same)))))
  (if (> (ed:AF:n 'wid) 0) (ed:c1:say (strcat "  → 창호선 고침 " (itoa (ed:AF:n 'wid)))))
  (if (> (ed:AF:n 'ins!) 0) (ed:c1:say "  → BATTING 을 불러오지 못해 곡선으로 그림"))
  (if (> (ed:AF:n 'chk) 0) (ed:c1:say (strcat "  → 검토 표시 CHK " (itoa (ed:AF:n 'chk)) "곳 (플롯 안 됨, [CHK 지우기] 로 지움)")))
)

;;; ---------- 설정 대화창 (0.1.8 — 명령을 치면 먼저 뜸, 외벽 종류 추가·수정·삭제) ----------
;;;  외벽 종류 목록은 ED_WALL.txt (AW·AI 와 공통). 목록에서 선택한 종류 = 적용할 외벽 구성 (cfg aty, 0.1.9)
;;;   같은 T 인 종류도 만들 수 있음 (0.1.8 의 같은 T 금지는 0.1.9 에서 없앰 — 선택해 적용하므로)
;;;  AW 의 '지금 쓰는 종류'(cur)는 목록에서 선택만 해서는 바꾸지 않음 (이름을 고치거나 지울 때만 따라감)
;;;  대화창 철칙: 버튼에서는 값만 읽고 바꿈. 벽 선택·그리기·설정 저장은 창이 닫힌 뒤
(defun ed:AF:show (cfg w / ty)
  (strcat (if (setq ty (ed:AF:aty cfg w)) (strcat "외벽 " (ed:AF:type-s ty) (if (ed:AF:yes-p cfg "mv") "" " (최외부 선 그대로)"))
            (strcat "외벽 종류 " (itoa (length (ed:AF:types w))) "개 (두께로 알아봄)"))
          " · " (if (= (ed:c1:cfg-get w "ins") "b") "BATTING" "곡선")
          " · 칸막이 " (ed:AF:join (mapcar 'ed:AF:str (ed:AF:pt-list cfg w)) ",")
          (if (ed:AF:yes-p cfg "wid") " · 창호선 고침" " · 창호선 보고만"))
)
(setq ed:AF:*dcl*
  '("ed_af : dialog {"
    "  label = \"벽 마감선·단열선 (ED_AF)\";"
    "  : boxed_column {"
    "    label = \"외벽 구성 - 선택한 종류로 선택한 벽의 외벽을 모두 정리합니다\";"
    "    : list_box { key = \"lst\"; height = 6; width = 72; tabs = \"13 26 33 42 50 59\"; }"
    "    : row {"
    "      : edit_box { key = \"nm\"; label = \"이름\"; edit_width = 12; }"
    "      : edit_box { key = \"tt\"; label = \"두께 T\"; edit_width = 6; }"
    "      : edit_box { key = \"ii\"; label = \"단열\"; edit_width = 6; }"
    "      : edit_box { key = \"ff\"; label = \"마감\"; edit_width = 6; }"
    "      : edit_box { key = \"ly\"; label = \"레이어\"; edit_width = 8; }"
    "    }"
    "    : row {"
    "      : text { key = \"hint\"; width = 46; }"
    "      : button { key = \"add\"; label = \"추가\"; width = 8; fixed_width = true; }"
    "      : button { key = \"mod\"; label = \"수정\"; width = 8; fixed_width = true; }"
    "      : button { key = \"del\"; label = \"삭제\"; width = 8; fixed_width = true; }"
    "    }"
    "    : text { label = \"콘크리트 바깥면 → 단열 → 공간 → 마감(레이어) → 최외부 선(T). 종류는 AW·AI 와 함께 씁니다.\"; }"
    "  }"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"sty\"; label = \"단열재 모양\";"
    "      : radio_button { key = \"c\"; label = \"곡선\"; }"
    "      : radio_button { key = \"b\"; label = \"BATTING\"; }"
    "    }"
    "    : text { label = \"BATTING 크기는 단열 두께와 LTSCALE 에 맞춰 자동\"; }"
    "  }"
    "  : row {"
    "    : edit_box { key = \"pt\"; label = \"칸막이(WAL) 두께\"; edit_width = 14; fixed_width = true; }"
    "    : text { label = \"쉼표로 여러 개 (예: 100,200). 이 간격의 WAL 두 선에 실내 마감 FIN 을 그립니다.\"; }"
    "  }"
    "  : toggle { key = \"mv\"; label = \"최외부 선을 종류 두께 T 자리로 옮기기 (끄면 지금 자리 그대로, 그 안에 단열·마감)\"; }"
    "  : row {"
    "    : toggle { key = \"ret\"; label = \"창 측면 마감선 그리기\"; }"
    "    : toggle { key = \"wid\"; label = \"창호선 고침 (끄면 CHK 보고만)\"; }"
    "    : toggle { key = \"chk\"; label = \"검토 표시 CHK\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 72; }"
    "  : text { label = \"[종료]: 대화창에서 바꾼 내용(종류 목록 포함)을 저장하지 않습니다.\"; }"
    "  : row {"
    "    : button { key = \"go\"; label = \"벽 선택해 그리기\"; is_default = true; }"
    "    : button { key = \"force\"; label = \"끝막음 찍기\"; }"
    "    : button { key = \"clr\"; label = \"CHK 지우기\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
(defun ed:AF:g (al k) (cdr (assoc k al)))
;;; 빈 칸 = 0 (단열·마감), 아니면 0 이상 숫자 / nil
(defun ed:AF:n0e (s) (if (= (vl-string-trim " " s) "") 0.0 (ed:AF:n0 (vl-string-trim " " s))))
;;; 입력 칸 (이름 T 단열 마감 레이어 — 문자열) → 종류 (이름 T i f 레이어) / 안내 문자열. 레이어 빈 칸 = WAL
;;;  구조 종류·두께는 tedit 이 붙임 (0.2.6)
(defun ed:AF:trec (rec / nm tt ii ff ly)
  (setq nm (vl-string-trim " " (nth 0 rec)) tt (ed:AF:n0 (vl-string-trim " " (nth 1 rec)))
        ii (ed:AF:n0e (nth 2 rec)) ff (ed:AF:n0e (nth 3 rec)) ly (vl-string-trim " " (nth 4 rec)))
  (if (= ly "") (setq ly "WAL"))
  (cond
    ((= nm "") "이름을 적으세요.")
    ((or (vl-string-search "," nm) (vl-string-search ";" nm)) "이름에 쉼표(,)·쌍반점(;)은 쓸 수 없습니다.")
    ((not (and tt (> tt 0))) "전체 두께 T 는 0보다 큰 숫자로 적으세요.")
    ((not (and ii ff)) "단열·마감 두께는 0 이상 숫자로 적으세요 (없으면 0).")
    ((not (ed:AF:type-ok tt ii ff)) "단열 + 마감이 전체 두께 T 보다 큽니다 (공간이 0 미만).")
    ((<= tt (+ ed:AF:*fin* 5.0)) "전체 두께 T 는 30 보다 커야 합니다 (실내 마감 25 와 구별).")
    ((or (vl-string-search "," ly) (vl-string-search ";" ly) (not (snvalid ly))) "레이어 이름으로 쓸 수 없는 글자가 있습니다.")
    ((member (strcase ly) '("FIN" "ISL" "INS" "COL" "WID" "CHK")) (strcat "레이어 " ly " 는 AF 가 따로 쓰는 레이어라 마감 레이어로 쓸 수 없습니다."))
    (T (list nm tt ii ff ly)))
)
;;; 목록 상자 줄 (탭으로 칸 나눔) — AW 와 같은 모양
(defun ed:AF:titems (w)
  (mapcar '(lambda (x) (strcat (car x) "\t" (ed:AF:tsk x) " " (ed:AF:str (ed:AF:tss x))
                               "\tT " (ed:AF:str (cadr x)) "\t단열 " (ed:AF:str (caddr x))
                               "\t마감 " (ed:AF:str (cadddr x)) "\t공간 " (ed:AF:str (- (cadr x) (caddr x) (cadddr x)))
                               "\t" (nth 4 x)))
          (ed:AF:types w))
)
;;; 같은 T 인 종류 이름 짝 → ("가·나" …) / nil
(defun ed:AF:same-t (lst / out r)
  (while lst
    (setq r (car lst) lst (cdr lst))
    (foreach x lst (if (ed:AF:eq (cadr x) (cadr r)) (setq out (cons (strcat (car r) "·" (car x)) out)))))
  (reverse out)
)
;;; 종류 목록 고치기 → (성공 새-w 안내 새-번호)  op "A" 추가 / "M" 고친 값으로 바꾸기 / "D" 지우기
(defun ed:AF:tedit (w op idx rec / lst n it new cur dup)
  (setq lst (ed:AF:types w) n (length lst) cur (ed:c1:cfg-get w "cur"))
  (if (null cur) (setq cur ""))
  (if (not (and idx (>= idx 0) (< idx n))) (setq idx 0))
  (setq it (nth idx lst))
  (cond
    ((= op "D")
      (if (< n 2)
        (list nil w "종류는 하나 이상 있어야 합니다 — 마지막 종류는 지울 수 없습니다." idx)
        (progn
          (setq lst (vl-remove it lst))
          (if (= (strcase cur) (strcase (car it))) (setq cur (car (car lst))))
          (list T (ed:c1:cfg-set (ed:c1:cfg-set w "types" (ed:AF:types-str lst)) "cur" cur)
                (strcat "[" (car it) "] 종류를 지웠습니다.") (max 0 (1- idx))))))
    (T
      (setq new (ed:AF:trec rec))
      ;; 구조 종류·두께 (0.2.6): AF 대화창에는 칸이 없음 — 수정은 그 종류의 값 그대로, 추가는 기본(콘크리트 200). 고치기는 AW 대화창
      (if (listp new)
        (setq new (append new (if (= op "M") (list (ed:AF:tsk it) (ed:AF:tss it)) (list ed:AF:*sk* ed:AF:*st*)))))
      (cond
        ((= (type new) 'STR) (list nil w new idx))
        ((vl-some '(lambda (x) (and (= (strcase (car x)) (strcase (car new))) (or (= op "A") (not (eq x it))))) lst)
          (list nil w (strcat "같은 이름 [" (car new) "] 이(가) 이미 있습니다.") idx))
        (T
          (if (and (= op "M") (= (strcase cur) (strcase (car it)))) (setq cur (car new)))
          (setq lst (if (= op "A") (append lst (list new)) (subst new it lst)))
          (list T (ed:c1:cfg-set (ed:c1:cfg-set w "types" (ed:AF:types-str lst)) "cur" cur)
                (strcat "[" (car new) "] " (if (= op "A") "종류를 추가했습니다." "종류를 고쳤습니다."))
                (if (= op "A") (1- (length lst)) idx))))))
)
;;; 입력 칸 아래 안내 (공간 = T − 단열 − 마감)
(defun ed:AF:hint (rec / tt ii ff)
  (setq tt (ed:AF:n0 (vl-string-trim " " (nth 1 rec))) ii (ed:AF:n0e (nth 2 rec)) ff (ed:AF:n0e (nth 3 rec)))
  (if (and tt ii ff)
    (strcat "공간 = T − 단열 − 마감 = " (ed:AF:str (- tt ii ff)) (if (< (- tt ii ff) -1e-9) "  ← 0 미만, 저장 안 됨" ""))
    "T = 콘크리트 바깥면 → 최외부 선, 그 안에 단열·마감 (빈 칸 = 0)")
)
;;; BATTING 축척 기준 값 검사 → 안내 / nil (LTSCALE 100·두께 100 일 때 객체 선종류 축척)
;;;  0.2.3 부터 대화창에 칸이 없음 (크기는 두께·LTSCALE 로 자동, 공통 bs 그대로) — 값 검사 함수만 남김
(defun ed:AF:bs-bad (s / v)
  (setq v (distof (vl-string-trim " " s) 2))
  (if (not (and v (> v 0))) "BATTING 축척 기준은 0보다 큰 숫자로 넣으세요 (기본 0.05).")
)
(defun ed:AF:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
(defun ed:AF:dlg-rec () (mapcar 'get_tile '("nm" "tt" "ii" "ff" "ly")))
(defun ed:AF:fill (it)
  (set_tile "nm" (car it)) (set_tile "tt" (ed:AF:str (cadr it))) (set_tile "ii" (ed:AF:str (caddr it)))
  (set_tile "ff" (ed:AF:str (cadddr it))) (set_tile "ly" (nth 4 it))
)
;;; 창의 단열 모양·켬끔·칸막이 두께 → S (칸막이 두께가 잘못이면 그대로 두고 그리기 버튼에서 막음)
(defun ed:AF:dlg-read (S / cfg w)
  (setq cfg (ed:AF:g S "cfg") w (ed:AF:g S "w"))
  (setq w (ed:c1:cfg-set w "ins" (if (= (get_tile "sty") "b") "b" "c")))
  (foreach k '("ret" "wid" "chk" "mv") (setq cfg (ed:c1:cfg-set cfg k (if (= (get_tile k) "1") "1" "0"))))
  (if (not (ed:AF:pt-bad (get_tile "pt"))) (setq cfg (ed:c1:cfg-set cfg "pt" (ed:AF:pt-norm (get_tile "pt")))))
  (ed:c1:cfg-set (ed:c1:cfg-set S "cfg" cfg) "w" w)
)
;;; 창 다시 그리기 (타일 값만). fill = T 이면 입력 칸을 선택한 종류 값으로
(defun ed:AF:render (S fill / cfg w idx lst)
  (setq cfg (ed:AF:g S "cfg") w (ed:AF:g S "w") lst (ed:AF:types w) idx (min (ed:AF:g S "idx") (1- (length lst))))
  (ed:AF:set-list "lst" (ed:AF:titems w) (itoa idx))
  (if fill (ed:AF:fill (nth idx lst)))
  (set_tile "sty" (if (= (ed:c1:cfg-get w "ins") "b") "b" "c"))
  (if fill (set_tile "pt" (ed:AF:join (mapcar 'ed:AF:str (ed:AF:pt-list cfg w)) ",")))
  (foreach k '("ret" "wid" "chk" "mv") (set_tile k (if (ed:AF:yes-p cfg k) "1" "0")))
  (set_tile "hint" (ed:AF:hint (ed:AF:dlg-rec)))
  (set_tile "msg" (ed:AF:g S "msg"))
  ;; 목록에서 선택한 종류 = 적용할 종류
  (ed:c1:cfg-set (ed:c1:cfg-set S "idx" idx) "cfg" (ed:c1:cfg-set cfg "aty" (car (nth idx lst))))
)
;;; 버튼 하나의 처리 → 새 S (도면은 고치지 않음)
(defun ed:AF:on1 (key S / r fill)
  (setq S (ed:c1:cfg-set (ed:AF:dlg-read S) "msg" ""))
  (cond
    ((= key "lst") (setq S (ed:c1:cfg-set S "idx" (atoi (get_tile "lst"))) fill T))
    ((member key '("add" "mod" "del"))
      (setq r (ed:AF:tedit (ed:AF:g S "w") (cdr (assoc key '(("add" . "A") ("mod" . "M") ("del" . "D"))))
                          (atoi (get_tile "lst")) (ed:AF:dlg-rec)))
      (setq S (ed:c1:cfg-set S "msg" (caddr r)))
      (if (car r) (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "w" (cadr r)) "idx" (cadddr r)) fill T)))
    ((member key '("go" "force" "clr" "pt"))
      (if (setq r (ed:AF:pt-bad (get_tile "pt"))) (setq S (ed:c1:cfg-set S "msg" r)))))
  (ed:AF:render S fill)
)
;;; 오류가 나도 창이 닫히지 않고 안내 칸에 보임
(defun ed:AF:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:AF:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " — 이 문구를 관리자에게 알려 주세요."))
      S)
    r)
)
;;; 그리기 버튼: 칸막이 두께가 맞을 때만 닫음
(defun ed:AF:close (S n) (if (not (ed:AF:pt-bad (get_tile "pt"))) (done_dialog n)) S)
;;; 대화창 → (상태 cfg w)  1 = 벽 선택해 그리기, 2 = 끝막음 찍기, 3 = CHK 지우기, 0 = 취소
(defun ed:AF:dialog (cfg w / id st S path nms)
  (setq st 0 nms (mapcar '(lambda (x) (strcase (car x))) (ed:AF:types w))
        S (list (cons "cfg" cfg) (cons "w" w) (cons "msg" "")
                (cons "idx" (cond ((vl-position (strcase (cond ((ed:c1:cfg-get cfg "aty")) (""))) nms))
                                  ((vl-position (strcase (cond ((ed:c1:cfg-get w "cur")) (""))) nms))
                                  (0)))))
  (setq path (ed:c1:dcl-write ed:AF:*dcl*))
  (if (null path)
    (ed:c1:say "[ED_AF] 대화창 파일을 만들 수 없습니다.")
    (progn
      (setq id (load_dialog path))
      (if (or (< id 0) (not (new_dialog "ed_af" id)))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED_AF] 대화창을 열 수 없습니다."))
        (progn
          (setq S (ed:AF:render S T))
          (foreach k '("lst" "add" "mod" "del" "tt" "ii" "ff" "sty" "pt" "ret" "wid" "chk" "mv")
            (action_tile k (strcat "(setq S (ed:AF:on \"" k "\" S))")))
          (action_tile "go" "(setq S (ed:AF:close (ed:AF:on \"go\" S) 1))")
          (action_tile "force" "(setq S (ed:AF:close (ed:AF:on \"force\" S) 2))")
          (action_tile "clr" "(setq S (ed:AF:close (ed:AF:on \"clr\" S) 3))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id)))))
  (ed:c1:dcl-delete path)
  (list st (ed:AF:g S "cfg") (ed:AF:g S "w"))
)
;;; 대화창 열기 → (상태 cfg w). 버튼이면 설정 저장, 취소면 원래 cfg w 그대로
(defun ed:AF:ask (cfg w / res)
  (setq res (ed:AF:dialog cfg w))
  (if (> (car res) 0)
    (progn (ed:c1:cfg-save "ED_AF" (cadr res)) (ed:AF:wsave (caddr res)) res)
    (list 0 cfg w))
)
;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험)
(defun ed:AF:no-dlg-p () (= 4 (logand 4 (getvar "CMDACTIVE"))))
;;; CHK 지우기 → 지운 수
(defun ed:AF:chk-clear (/ s n)
  (setq s (ssget "_X" '((8 . "CHK"))) n 0)
  (foreach e (ed:AF:ss-list s) (if (not (ed:c1:locked-p e)) (progn (entdel e) (setq n (1+ n)))))
  n
)
;;; 끝막음 찍기: COL 선(길이 = 구조 두께, 기본 200)을 골라 그 끝을 감음 → 주변 객체로 실행
(defun ed:AF:force (cfg w / sel g o p d s)
  (ed:AF:sts-set w)
  (setq sel (entsel "\n감을 벽 끝의 끝막음 선(COL, 구조 두께) 선택: "))
  (cond
    ((null sel) nil)
    ((or (/= (strcase (cdr (assoc 8 (entget (car sel))))) "COL") (not (= (cdr (assoc 0 (entget (car sel)))) "LINE"))
         (not (setq o (ed:AF:oseg (cdr (assoc 10 (entget (car sel)))) (cdr (assoc 11 (entget (car sel))))))) (= o 'diag)
         (not (ed:AF:st-p (- (cadddr o) (caddr o)))))
      (ed:c1:say (strcat "  → COL 레이어의 끝막음 선(LINE, 길이 = 구조 두께 "
                         (ed:AF:join (mapcar 'ed:AF:str ed:AF:*sts*) "·") ")을 선택하세요.")))
    (T
      (setq d (+ (apply 'max (mapcar 'cadr (ed:AF:types w))) 1000.0)
            p (ed:AF:mid o)
            s (ssget "_C" (trans (list (- (car p) d) (- (cadr p) d)) 0 1) (trans (list (+ (car p) d) (+ (cadr p) d)) 0 1)))
      (if s (ed:AF:run (ed:AF:ss-list s) w cfg (list o)))
      (ed:AF:report)
      T))
)

;;; ---------- 명령 ----------
;;;  명령을 치면 대화창이 먼저 뜸 (0.1.8). [벽 선택해 그리기] → 벽 객체 선택 (빈 Enter = 대화창 다시) → 그리고 끝
;;;  [끝막음 찍기] → 끝막음 선 선택 (빈 Enter = 대화창 다시) / [CHK 지우기] → 지우고 대화창 다시 / [종료] = 끝
;;;  스크립트 실행 중에는 대화창 없이 전처럼 명령창 (Enter = 벽 객체 선택 / E / X)
(defun c:ED_AF (/ *error* st cfg w kw s r go)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_AF] 오류: " msg)))
    (princ))
  (setq cfg (ed:AF:fix (ed:c1:cfg-load "ED_AF" ed:AF:*defaults*) '(("chk" "1" "0") ("ret" "1" "0") ("wid" "1" "0") ("mv" "1" "0")))
        w (ed:AF:wcfg))
  (setq st (ed:c1:begin '("CMDECHO")))
  (setvar "CMDECHO" 0)
  (setq go T)
  (if (ed:AF:no-dlg-p)
    (while go
      (initget "E X")
      (setq kw (getkword (strcat "\n[ED_AF " (ed:AF:show cfg w) "] Enter = 벽 객체 선택 또는 [끝막음 찍기(E)/CHK 지우기(X)] <선택>: ")))
      (cond
        ((null kw)
          (ed:c1:say "벽 객체 선택 (COL·WAL·WID·창호 블록, 창 선택 권장): ")
          (if (setq s (ssget))
            (progn (ed:AF:run (ed:AF:ss-list s) w cfg nil) (ed:AF:report)))
          (setq go nil))
        ((= kw "E") (ed:AF:force cfg w) (setq go nil))
        ((= kw "X") (ed:c1:say (strcat "  → CHK " (itoa (ed:AF:chk-clear)) "개 지움")))))
    (while go
      (setq r (ed:AF:ask cfg w) cfg (cadr r) w (caddr r))
      (cond
        ((= (car r) 1)
          (ed:c1:say (strcat "[ED_AF " (ed:AF:show cfg w) "]"))
          (ed:c1:say "벽 객체 선택 (COL·WAL·WID·창호 블록, 창 선택 권장 / 빈 Enter = 대화창으로): ")
          (if (setq s (ssget))
            (progn (ed:AF:run (ed:AF:ss-list s) w cfg nil) (ed:AF:report) (setq go nil))))
        ((= (car r) 2) (if (ed:AF:force cfg w) (setq go nil)))
        ((= (car r) 3) (ed:c1:say (strcat "  → CHK " (itoa (ed:AF:chk-clear)) "개 지움")))
        (T (setq go nil)))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 벽 마감선·단열선 자동 생성 로드 완료 — 명령: ED_AF")
(princ)
