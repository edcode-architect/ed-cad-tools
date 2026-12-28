;;;@ID        ED_ESP
;;;@이름      다중 플롯
;;;@분류      Sheet
;;;@명령      ED_ESP
;;;@유형      B
;;;@버전      0.3.11
;;;@기준버전  0.3.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.11 대화창 [취소] 단추를 [종료] 로, 도면 목록 창은 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.3.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.9 용지 크기 - GstarCAD 는 용지 정식 이름(User76 등)에 크기가 없어 도곽에 맞는 용지를 찾지 못했음 → GstarCAD 일 때만 지역 이름에서 크기를 읽음 · 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.8 ZWCAD 플로터(.pc5, DWG to PDF.pc5 등)를 고르면 '파일로 저장' 이 저절로 켜지게 함 - 전에는 .pc3 만 파일 플로터로 봄 (LT 에는 .pc5 가 없어 동작 같음, 대안 CAD 2026-12-10) / 0.3.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.3.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.5 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-07 [파일 선택]·[파일 목록...], 동작 같음) / 0.3.4 대화창 글자만 바꿈 - 대상 도면 [도면 목록] → [파일 선택], 오른쪽 버튼 [도면 목록...] → [파일 목록...] (동작 같음, 관리자 2026-12-07) / 0.3.3 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) · @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-04) / 0.3.2 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.1 머리말만 - 사용설명서에 나오는 설명 문장 다듬음 ('파일' 두 줄을 한 칸으로, 판 번호 메모 뺌, 문장 끝맺음. 동작 같음) / 0.3.0 PDF 병합 (관리자 2026-11-30): 파일 칸 [PDF 한 파일로 병합] (PDF 장치·파일로 저장일 때, 기본 끔, 기억함) + '병합 파일 위치' 칸·[찾기...] (빈 칸 = 출력 폴더의 도면이름_병합.pdf, 칸 아래 줄에 실제로 저장될 곳, 같은 이름은 '같은 이름' 설정대로, 개별 PDF 폴더 칸 이름은 '출력 폴더'). 출력 폴더 [찾기...] 저장 창에 이름 '이 폴더 선택' 을 미리 넣어 폴더로 들어가 [저장] 만 누르면 됨 (전에는 아무 글자나 써야 했음) — 개별로 모두 출력한 뒤 출력 순서대로 한 파일로 합치고, 성공하면 개별 PDF 를 지움 (실패면 개별 PDF 그대로 + 까닭). 도면 목록은 모든 도면을 목록 순서로 한 파일에. 병합은 이 파일 안에 든 보조 PowerShell 을 %LOCALAPPDATA%\ED_CAD_Tools 에 써서 창 없이 부름 / 0.2.3 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.2.2 (SR 과 같은 블록) SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.2.1 @상태 CAD 실행 검증 (동작 같음, 관리자 2026-11-24) / 0.2.0 기능 ID·명령 ED_GSP → ED_ESP, 설정 파일 ED_GSP.txt → ED_ESP.txt (없으면 옛 ED_GSP.txt 를 이어 읽음), 여러 도면 기록 ED_ESP_batch·rows·used. 파일 이름 '공백 제거' 옵션 — 켜면 이름 틀로 만든 파일 이름에서 빈칸을 모두 지움 (기본 끔, 기억함) (관리자 2026-11-18) / 0.1.20 머리말만 바꿈 - @상태 CAD 실행 검증 (관리자 화면 확인, 확인표 1 도곽·출력 2026-11-13, 동작 같음) / 0.1.19 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.1.18 지난번 출력 장치 기억 - [플롯] 때 플로터·용지·플롯 스타일·파일로 저장을 기억하고 다음 실행의 처음 값으로 씀 (그 플로터가 없으면 지금 공간 설정, 용지·스타일이 없으면 그 장치의 처음 값) (관리자 2026-11-08) / 0.1.17 도곽 공통 SH (검증 GSP-3): 배치 이름의 . # [ ] @ 를 글자 그대로 비교, (검증 GSP-4) 덮어쓰기 출력이 실패하면 있던 PDF 를 그대로 둠, 주석의 개인 리습 이름 → 일반 표현 (검증 1단계 Q2·Q3) / 0.1.16 여러 도면 PB (검증 GSP-1): 열리지 않는 목록 도면(손상 등)을 스크립트에 넣지 않음, 스크립트가 다른 도면에서 이어지면 처리하지 않음 (ED_SDW 0.3.2 와 공통 블록) / 0.1.15 여러 도면 PB: 결과 파일을 만드는 까닭에서 모듈이 정한 조용한 알림(*bquiet*)을 뺌 - ED_GSP 는 다른 탭 안내만이라 동작 같음 (ED_SDW 0.3.1 과 공통 블록, 관리자 결정 J2·J4 2026-11-06)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 등록한 도곽마다 한 장씩 플롯합니다 (PDF 등 파일로 저장 / 프린터·플로터로 보냄).
;;; 사용법 : ED_ESP → 대화창(출력 목록을 보며 장치·축척·파일 이름) → [플롯]
;;; 대상 도면 : 현재 도면(처음 값) / 파일 선택 — [파일 목록...] 창에서 파일·폴더·열린 도면·마지막 분할 결과를 넣고 순서를 정함
;;;             현재 도면이 목록에 있으면 먼저 지금처럼 출력하고, 나머지 목록 도면은 스크립트로 차례로 열어(화면에 열렸다 닫힘)
;;;             모형 + 모든 배치 도곽을 출력한 뒤 저장하지 않고 닫음. 순서 = 목록 순 → 도면 안은 순서 설정
;;;             다른 탭에 열린 도면은 저장된 파일의 사본(같은 폴더 _ED출력사본_이름.dwg, 끝나면 지움)을 열어 출력 — 저장 안 한 변경은 빠짐
;;;             출력 전 미리 읽기(기본 켬): 도면별 장 수·열기 실패를 출력 목록에 보임
;;;             결과: 마지막 도면에서 알림 창, 실패·알림이 있으면 결과 파일 ED_출력결과_날짜_시각.txt (출력 폴더, 빈 칸이면 목록 첫 도면 폴더)
;;; 축척 칸 : 도곽의 축척 칸 값이 도곽 축척과 다르면 출력 목록에 ※ 경고 (출력은 도곽 축척 그대로)
;;; 장치   : 처음 값 = 지난번 [플롯] 때 쓴 플로터·용지·플롯 스타일·파일로 저장 (기억함 — 처음 쓰거나 그 플로터가 없으면 지금 공간에 저장된 플롯 설정)
;;;          도면의 플롯 설정(페이지 설정)은 바꾸지 않음
;;; 축척   : 도곽 축척 그대로(기본 — 1:40 도곽은 1:40) / 용지에 맞춤 / 고정 1:N.  특정 문자 도곽은 표준 축척으로
;;; 방향   : 도곽(용지 영역)이 가로로 길면 가로, 세로로 길면 세로. 180·270° 회전 도곽은 뒤집히지 않게 돌림
;;; 용지   : 지정 용지 / 도곽 크기에 맞는 용지 (A1 도곽 → A1, 지정 용지와 같은 계열)
;;; 파일   : 출력 폴더(빈 칸 = 도면 폴더, 도면 목록은 각 도면 폴더). [찾기...] 는 폴더로 들어가 [저장] 만 누르면 됨 (파일 이름 칸에 '이 폴더 선택' 이 미리 들어 있음, 파일은 만들지 않음)
;;;          이름 틀 {번호}_{도면명} ({원본} = 그 도곽이 든 도면 이름) — 파일 이름에 못 쓰는 글자만 지움. [공백 제거] 켜면 만든 파일 이름의 빈칸을 모두 지움 (기본 끔). 같은 이름 파일이 있으면 번호 붙임 / 덮어쓰기
;;; 선종류 : (선택, 기본 끔) 모형 도곽마다 LTSCALE = 도곽 축척 × 배수, 끝나면 원래 값
;;; 대상   : 모든 도곽 / 선택한 도곽만,  모형 + 모든 배치 / 지금 공간만,  순서 위치순 / 번호순 / 역순
;;; 미리보기 : 출력 목록에서 한 줄을 고르고 [선택도면 미리보기...]
;;; 중단   : 플롯 중 ESC — 지금 장을 마친 뒤 멈춤 (도면 목록은 그 도면을 마친 뒤 멈추고, 다음 ED_ESP 실행 때 알림) (이미 만든 장은 그대로, 플롯 설정·공간은 원래대로)
;;; PDF 병합 : [PDF 한 파일로 병합] 켜면 개별 PDF 를 모두 출력 폴더에 출력한 뒤 출력 순서대로 한 파일로 합치고 개별 PDF 는 지움.
;;;            병합 파일 위치 칸이 비면 출력 폴더에 '도면이름_병합.pdf' 로 저장. [찾기...] 로 폴더·이름을 정하고, 칸 아래 줄에 실제로 저장될 곳이 보임. 같은 이름은 '같은 이름' 설정대로.
;;;            도면 목록은 모든 도면을 목록 순서로 한 파일에 담음. 병합이 안 되면 개별 PDF 는 그대로 두고 까닭을 알림 (PDF 보기 프로그램에 열려 있음 등).
;;;            PDF 장치(AutoCAD PDF 플로터)로 파일로 저장할 때만 켤 수 있음. 창 없이 Windows PowerShell 을 잠깐 씀.
;;; 기억   : 장치(플로터·용지·플롯 스타일·파일로 저장)·축척·용지 방식·선종류·폴더·이름 틀·같은 이름·순서·대상·미리 읽기·PDF 병합·병합 파일 위치 (ED_ESP.txt), 도면 목록은 ED_DOCS.txt, 도곽 등록은 ED_SHEET.txt
;;; 도곽 등록 : [도곽 등록...] 버튼과 등록이 없을 때는 ED_SR 을 부름 (ED_SR 도 로드해 두세요)
;;; 외부참조 도곽 : 칸 값은 외부참조 안의 문자로 읽음 (외부참조 안 블록에 든 문자는 읽지 않음)
;;; 되돌리기: 도면 객체는 바꾸지 않음. 플롯 설정·공간·LTSCALE 은 끝나면(오류·ESC 여도) 원래대로
;;;   스크립트로 연 목록 도면은 출력 뒤 바뀜 표시(DBMOD)를 되돌리고 저장하지 않고 닫음
;;;
;;; [도곽 공통 SH]는 ED_SR·EDN·SL·ESP·SX·SDW 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;; [도곽 등록 창 SHR]은 ED_SR 에만 있습니다. 다른 기능의 [도곽 등록...] 버튼은 ED_SR 을 부릅니다
;;;   (ED_SR 이 로드돼 있지 않으면 "ED_SR 을 먼저 불러오세요" 안내).
;;; 도곽 등록은 ED_SHEET.txt 한 곳에 저장되고 모든 도곽 기능이 함께 씁니다.
;;; [도면 목록 MD]·[다른 도면 읽기 SHD]는 여러 도면 기능(지금 ED_ESP, 다음 ED_SDW·SL·SX)이 같은 코드입니다.
;;;   고칠 때는 함께 고칩니다 (조각 관리자 도구 mod7/MD.lsp·SHD.lsp).
;;; [여러 도면 PB]는 ED_ESP(여러 도면 출력)·ED_SDW(여러 도면 분할)가 같은 코드입니다. 모듈마다 다른 것은
;;;   모듈 정의(*bmod*·*bverb*·*btabnote*)와 고리 함수(bcur·bstep·bjkeys·mresdir·breset)로 모듈 구역에 둡니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:ESP: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_ESP — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:ESP:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
;;;  · 하는 일: 도곽 찾기(모형 + 모든 배치) → 정렬 → 칸 읽기 → 칸 쓰기(기존 문자 내용만 바꿈 / 비면 TXT 레이어에 새로)
;;;  ED_SHEET.txt (모두 기억함)
;;;    reg1~reg8 = 등록 한 개를 한 줄로:  종류|이름|기준축척|용지영역|켬|칸들
;;;      종류  B = 블록(외부참조 포함, 동적 블록은 원래 이름) / T = 특정 문자 (이름 = 문자 내용)
;;;      기준축척 = 등록한 도곽이 1:1 용지 크기면 1, 1:100 크기로 그렸으면 100 → 도곽 축척 = X 축척 × 기준축척
;;;      용지영역 = 기준 좌표계(블록 정의 / 문자 삽입점 기준) x1,y1,x2,y2
;;;      칸들 = ; 로 나눔. 칸 = 키~방식~자료 (키 no 번호 · nm 도면명 · e1~e4 기타 · s1·s2 축척 칸)
;;;               방식 R = 영역 x1,y1,x2,y2 / A = 도곽 속성 태그 / K = 영역 안 속성 블록 (블록이름,태그,x1,y1,x2,y2)
;;;             설정 = 키=값 (e1n~e4n 기타 이름, s1m·s2m 축척 칸 배수, s1p·s2p 축척 머리말, j 조각 사이 문자, h0 기준 문자 높이)
;;;    order 순서 tb 위→아래 / bt 아래→위 / lr 왼→오른 / rl 오른→왼,  basis 정렬 기준점 bl tl br tr ins
;;;    rtol 줄 오차 (빈 칸 = 가장 작은 도곽 높이 × 0.25),  hit 칸 문자 판정 c 문자 중심이 칸 안 / o 닿으면 포함
;;;  회전 도곽은 0·90·180·270°만 (그 밖은 건너뛰고 개수 안내)
;;;  외부참조 도곽 (2026-11-05 결함 A): 칸 값은 외부참조 정의 안의 문자로 읽음 (외부참조 안 블록에 든 문자는 읽지 않음).
;;;    쓰기 기능(EDN·SX)은 외부참조 도곽 칸을 건너뜀 — 그 위에 TXT 새 문자를 겹쳐 쓰지 않음. 원본 파일 고치기는 하지 않음
;;;  판이 바뀌어도 등록을 잃지 않음 (0.2.2, 관리자 2026-11-26 '설정 값이 위치에서 삭제되지 않으면 언제나 기존 설정을 읽도록'):
;;;    · 저장 자리는 바꾸지 않음 (%APPDATA%\ED_CAD_Tools\settings\ED_SHEET.txt). 줄 모양은 더하기만 하고 이미 있는 키·칸 뜻은 바꾸지 않음
;;;    · 이 판이 모르는 키·칸 조각·| 뒤 자리·읽지 못한 등록 줄도 버리지 않고 저장할 때 글자 그대로 다시 씀
;;;    · 저장할 때마다 바로 앞 내용(등록이 하나라도 있을 때)을 ED_SHEET_prev.txt 로 남기고,
;;;      ED_SHEET.txt 가 없으면 그것으로 되살림 (모든 등록을 지우고 저장한 것은 그대로 존중 — 파일이 있으면 되살리지 않음)
(setq ed:ESP:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:ESP:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:ESP:*shprev* "ED_SHEET_prev")
(setq ed:ESP:*shkeep* nil)
(setq ed:ESP:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:ESP:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:ESP:*txtlay* "TXT")
(setq ed:ESP:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:ESP:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:ESP:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:ESP:g (al k) (cdr (assoc k al)))
(defun ed:ESP:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:ESP:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:ESP:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:ESP:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:ESP:at (lst i) (if lst (nth i lst)))
(defun ed:ESP:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:ESP:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:ESP:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:ESP:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:ESP:kname (k) (cond ((cdr (assoc k ed:ESP:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:ESP:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:ESP:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:ESP:rect (s / v)
  (setq v (mapcar 'ed:ESP:num (ed:ESP:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:ESP:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:ESP:rstr (r) (ed:ESP:join (mapcar '(lambda (x) (ed:ESP:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:ESP:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:ESP:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:ESP:num (nth 2 f)) (> (ed:ESP:num (nth 2 f)) 0) (setq pa (ed:ESP:rect (nth 3 f))))
    (progn
      (foreach x (ed:ESP:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:ESP:split x "~"))) 3)
                (member (car it) ed:ESP:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:ESP:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:ESP:tailn f 6))))
)
(defun ed:ESP:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:ESP:nstr (nth 2 g)) "|" (ed:ESP:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:ESP:join (append (mapcar '(lambda (it) (ed:ESP:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:ESP:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:ESP:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:ESP:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:ESP:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:ESP:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:ESP:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:ESP:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:ESP:smul (g k / v) (setq v (ed:ESP:num (ed:ESP:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:ESP:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:ESP:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:ESP:ename-of (g k / v) (setq v (ed:ESP:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:ESP:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:ESP:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:ESP:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:ESP:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:ESP:sh-extra (cfg f / h ln pos key ls)
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h)) (setq ls (cons ln ls)))
      (close h)
      ;; UTF-8 이 아닌 파일은 인코딩 없이 다시 읽음 (ed:c1:cfg-load 와 같음, 2026-12-10)
      (if (and (vl-some '(lambda (x) (vl-string-search (chr 65533) x)) ls) (setq h (open f "r")))
        (progn (setq ls nil) (while (setq ln (read-line h)) (setq ls (cons ln ls))) (close h)))
      (foreach ln (reverse ls)
        (if (and (setq pos (vl-string-search "=" ln)) (> pos 0)
                 (not (assoc (setq key (substr ln 1 pos)) cfg)))
          (setq cfg (append cfg (list (cons key (substr ln (+ pos 2))))))))))
  cfg
)
;;; ED_SHEET.txt 에 등록이 하나라도 있나
(defun ed:ESP:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:ESP:*shdef*) i 1)
  (while (and (not ok) (<= i ed:ESP:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:ESP:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:ESP:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:ESP:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:ESP:*shdef*) f) i 1)
  (while (<= i ed:ESP:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:ESP:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:ESP:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:ESP:*shkeep* (reverse keep))
  (list (ed:ESP:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:ESP:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:ESP:*shprev*))
  (if (and (findfile f) (ed:ESP:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:ESP:reg-str regs) ed:ESP:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:ESP:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:ESP:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:ESP:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:ESP:pct (s / i out c3)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (if (= (substr s i 2) "%%")
      (progn
        (setq c3 (strcase (substr s (+ i 2) 1)))
        (cond ((member c3 '("U" "O" "K")) (setq i (+ i 3)))
              ((= c3 "D") (setq out (strcat out "°") i (+ i 3)))
              ((= c3 "P") (setq out (strcat out "±") i (+ i 3)))
              ((= c3 "C") (setq out (strcat out "Ø") i (+ i 3)))
              ((= c3 "%") (setq out (strcat out "%") i (+ i 3)))
              (T (setq out (strcat out "%%") i (+ i 2)))))
      (setq out (strcat out (substr s i 1)) i (1+ i))))
  out
)
;;; MTEXT 서식 코드 제거: \P·\~ → 공백, \S 쌓기 → a/b, \A1; \H..; \f..; \C..; 등 지움, { } 지움, \\ \{ \} → 글자
(defun ed:ESP:mclean (s / out i n c d k)
  (setq out "" i 1 n (strlen s))
  (while (<= i n)
    (setq c (substr s i 1))
    (cond
      ((and (= c "\\") (< i n))
        (setq d (substr s (1+ i) 1) i (+ i 2))
        (cond
          ((member d '("P" "~")) (setq out (strcat out " ")))
          ((member d '("\\" "{" "}")) (setq out (strcat out d)))
          ((= d "S")
            (setq k (vl-string-search ";" s (1- i)))
            (if k (setq out (strcat out (vl-string-translate "^#" "//" (substr s i (- (1+ k) i)))) i (+ k 2))))
          ((wcmatch d "[ACcfFHQTWpa]")
            (setq k (vl-string-search ";" s (1- i)))
            (setq i (if k (+ k 2) (1+ n))))
          ((wcmatch d "[LlOoKkNX]") nil)
          ((and (= d "U") (= (substr s i 1) "+"))
            (setq out (strcat out (chr (ed:ESP:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:ESP:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:ESP:clean (s mt) (vl-string-trim " " (ed:ESP:pct (if mt (ed:ESP:mclean s) s))))
(defun ed:ESP:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:ESP:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:ESP:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:ESP:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:ESP:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:ESP:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:ESP:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:ESP:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:ESP:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:ESP:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:ESP:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:ESP:num (ed:ESP:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:ESP:clean (ed:ESP:raw e) (ed:ESP:mtext-p e)) (nth 1 g)))
        (setq ins (ed:ESP:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:ESP:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:ESP:setnth fr 9 (ed:ESP:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:ESP:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:ESP:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:ESP:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:ESP:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:ESP:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:ESP:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:ESP:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:ESP:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:ESP:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:ESP:clean (ed:ESP:raw e) (ed:ESP:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:ESP:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:ESP:xref-p (fr) (if (ed:ESP:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:ESP:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:ESP:clean (ed:ESP:raw e) (ed:ESP:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:ESP:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:ESP:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:ESP:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:ESP:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:ESP:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:ESP:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:ESP:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:ESP:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:ESP:intexts (fr r txs md / b out)
  (setq b (ed:ESP:wbox fr r))
  (foreach tx txs (if (ed:ESP:inbox tx b md) (setq out (cons tx out))))
  (ed:ESP:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:ESP:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:ESP:clean (ed:ESP:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:ESP:kval (fr data / d r b ss i e p v)
  (setq d (ed:ESP:split data ","))
  (if (and (= (length d) 6) (setq r (ed:ESP:rect (ed:ESP:join (cddr d) ","))))
    (progn
      (setq b (ed:ESP:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:ESP:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:ESP:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:ESP:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:ESP:fread (fr it txs md / r out j)
  (setq j (cond ((ed:ESP:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:ESP:rect (caddr it)))
        (progn (setq out (ed:ESP:intexts fr r txs md))
               (list (ed:ESP:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:ESP:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:ESP:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:ESP:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:ESP:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:ESP:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:ESP:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:ESP:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:ESP:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:ESP:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:ESP:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:ESP:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:ESP:nat< (a b / i j ca cb na nb r)
  (if (null a) (setq a "")) (if (null b) (setq b ""))
  (cond
    ((= a b) nil)
    ((= a "") nil)
    ((= b "") T)
    (T
      (setq i 1 j 1)
      (while (and (null r) (<= i (strlen a)) (<= j (strlen b)))
        (setq ca (substr a i 1) cb (substr b j 1))
        (if (and (wcmatch ca "#") (wcmatch cb "#"))
          (progn
            (setq na (ed:ESP:digits a i) nb (ed:ESP:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:ESP:nsort (fl) (ed:ESP:sort fl '(lambda (a b) (ed:ESP:nat< (ed:ESP:fval a "no") (ed:ESP:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:ESP:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:ESP:spaces spm)
    (setq txs (ed:ESP:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:ESP:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:ESP:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:ESP:xtxloc xn)) xc)))
                   (setq ftx (ed:ESP:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:ESP:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:ESP:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:ESP:fdesc (fr)
  (strcat (if (= (ed:ESP:fval fr "no") "") "(번호 없음)" (ed:ESP:fval fr "no")) " " (ed:ESP:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:ESP:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:ESP:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:ESP:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:ESP:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:ESP:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:ESP:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:ESP:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:ESP:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:ESP:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:ESP:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:ESP:runs v t2))
      (if (equal (mapcar 'car vr) (apply 'append seq))
        (progn
          (foreach sq seq
            (setq cur "")
            (repeat (length sq) (setq cur (strcat cur (cdr (car vr))) vr (cdr vr)))
            (setq out (cons cur out)))
          (reverse out)))))
)
;;; 전체 값 v 를 조각들에 나눠 씀 → 새 조각들 / nil (나눌 수 없음 — 남는 조각을 빈 문자로 만들지 않음)
;;;  1. 숫자가 든 마지막 조각만 바꿔 앞뒤 조각이 그대로 맞으면 그 조각만         (A- 406 + A-101 → A- 101)
;;;  2. 조각 사이 문자 j 가 있으면 v 를 j 로 나눠 조각 수가 같을 때 그대로
;;;  3. 머리말이 다름 (0.1.4, 결정 Q-SX1 바꿈 2026-11-04): 덩어리 모양대로 자름 — 글자/기호/숫자 3가지로 먼저,
;;;     안 되면 글자/숫자 2가지로   (A- 406 + S-001 → S- 001,  A - 406 + S-001 → S - 001,  A- 406 + S001 → S 001)
(defun ed:ESP:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:ESP:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:ESP:join (ed:ESP:head strs k) j) post (ed:ESP:join (ed:ESP:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:ESP:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:ESP:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:ESP:shapecut strs v nil))
        ((ed:ESP:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:ESP:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:ESP:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:ESP:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:ESP:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:ESP:rect (caddr (ed:ESP:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:ESP:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:ESP:rect (caddr pit)))
           (setq pe (car (ed:ESP:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:ESP:w2l fr (ed:ESP:tanchor ed)))
      (list (ed:ESP:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:ESP:align ed)))
    (progn
      (foreach kk ed:ESP:*shkeys* (if (and (null ref) (ed:ESP:fents fr kk)) (setq ref (entget (car (ed:ESP:fents fr kk))))))
      (list (ed:ESP:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:ESP:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:ESP:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:ESP:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:ESP:mklay ed:ESP:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:ESP:*txtlay*))
      (vl-catch-all-apply 'vla-put-Color (list o 256))
      (if (and (caddr np) (tblsearch "STYLE" (caddr np))) (vl-catch-all-apply 'vla-put-StyleName (list o (caddr np))))
      (vl-catch-all-apply 'vla-put-Rotation (list o (nth 6 fr)))
      (if (/= (cadddr np) 0)
        (progn (vl-catch-all-apply 'vla-put-Alignment (list o (cadddr np)))
               (vl-catch-all-apply 'vla-put-TextAlignmentPoint (list o (vlax-3d-point (car np))))))
      (vlax-vla-object->ename o)))
)
;;; 계획 적용: 계획 = ((도곽 키 새조각들) …) 새조각들은 칸의 문자객체 순서대로, 문자객체가 없으면 (새 값 하나)
;;;  먼저 모두 바꾸고, 하나라도 실패하면 바꾼 것을 되돌리고 새로 만든 문자를 지움 (DNO 방식) → (바꾼 칸 수 실패 안내)
;;;  외부참조 도곽 칸은 계획에서 이미 빠지지만, 들어와도 쓰지 않음 (외부참조 정의 문자·겹친 새 문자 방지)
(defun ed:ESP:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:ESP:xref-p (car p))))
      (progn
        (setq ents (ed:ESP:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:ESP:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:ESP:raw e)) undo))
                  (if (not (ed:ESP:settext e s)) (setq fail (strcat (ed:ESP:fdesc (car p)) " " (ed:ESP:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:ESP:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:ESP:fdesc (car p)) " " (ed:ESP:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:ESP:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:ESP:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:ESP:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:ESP:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:ESP:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

;;; ---------- [다른 도면 읽기 SHD] 7-4 다중 도면 (2026-11-05, 결정 Q7 - 검증된 SH 는 그대로 두고 따로 둠) ----------
;;; 근거: 관리자 기록 ED_7-4_다중도면_설계_2026-11-05.md 3장·4.1, 관리자 기록 ED_7-4a_사전시험결과_2026-11-05.md
;;;  SH 엔진은 현재 도면 전용 (ssget·entget·tblsearch·handent). 다른 도면(열리지 않은 파일·다른 탭)은 ActiveX 로만 읽힘
;;;  SHD 는 SH 의 ed:ESP:scan 과 같은 결과를 다른 도면 d 에서 만듦:
;;;    도곽 기록 모양 그대로 (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;    다른 점은 객체 자리(도곽 객체·칸 문자객체·속성)가 ename 대신 vla 객체라는 것뿐
;;;  SH 의 계산 함수(clean·rect·l2w·w2l·wbox·rot-ok·intexts·rsort·order·nsort·xtxw·reg-*·split·join·sort)를 그대로 씀
;;;  칸 쓰기·새 문자는 SHD 에 없음 (SX 다중 7-4e 에서 따로)
;;;  읽기만 함: 다른 도면의 모형·배치 도곽을 그 도면 것으로 읽음 (7-4b M3). 출력은 스크립트로 그 도면을 열어 함 (7-4b — ActiveX 출력 불가)
;;;  ed:ESP:*dbo* = 블록 정의 기준점 캐시 (한 번 찾기 안에서만, 끝나면 비움)
(setq ed:ESP:*dbo* nil)
;;; 변형값·배열 → 목록
(defun ed:ESP:dv2l (v)
  (cond ((= (type v) 'VARIANT) (ed:ESP:dv2l (vlax-variant-value v)))
        ((= (type v) 'SAFEARRAY) (vlax-safearray->list v))
        (T v))
)
;;; 속성 읽기 (오류면 nil)
(defun ed:ESP:dget (o p / r)
  (setq r (vl-catch-all-apply 'vlax-get-property (list o p)))
  (if (not (vl-catch-all-error-p r)) (ed:ESP:dv2l r))
)
;;; 외곽 상자 → ((x1 y1 z1) (x2 y2 z2)) / nil
(defun ed:ESP:dbb (o / mn mx r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
  (if (not (vl-catch-all-error-p r)) (list (vlax-safearray->list mn) (vlax-safearray->list mx)))
)
(defun ed:ESP:dins-p (o) (member (vla-get-ObjectName o) '("AcDbBlockReference" "AcDbMInsertBlock")))
;;; 블록 참조의 원래 이름 (동적 블록은 원래 이름)
(defun ed:ESP:dname (o / n) (setq n (ed:ESP:dget o 'EffectiveName)) (if n n (ed:ESP:dget o 'Name)))
(defun ed:ESP:dmt-p (o) (= (vla-get-ObjectName o) "AcDbMText"))
;;; 문자 객체 → 읽는 값 (SH 의 clean 과 같은 규칙)
(defun ed:ESP:dclean (o / s) (setq s (ed:ESP:dget o 'TextString)) (ed:ESP:clean (if (= (type s) 'STR) s "") (ed:ESP:dmt-p o)))
;;; 공간 이름 → 그 공간의 블록 (모형 / 배치)
(defun ed:ESP:dblk (d sp)
  (if (= (strcase sp) "MODEL") (vla-get-ModelSpace d) (vla-get-Block (vla-Item (vla-get-Layouts d) sp)))
)
;;; 대상 공간 이름들: md "m" = 모형만, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:ESP:dspaces (d md / lst)
  (if (= md "m")
    (list "Model")
    (progn
      (vlax-for l (vla-get-Layouts d) (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:ESP:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 문자 객체 → 문자 기록 (SH txcache 와 같은 모양: 객체 중심x 중심y 상자x1 y1 x2 y2 읽는값) / nil
(defun ed:ESP:dtx (o / bb)
  (if (setq bb (ed:ESP:dbb o))
    (list o (/ (+ (car (car bb)) (car (cadr bb))) 2.0) (/ (+ (cadr (car bb)) (cadr (cadr bb))) 2.0)
          (car (car bb)) (cadr (car bb)) (car (cadr bb)) (cadr (cadr bb)) (ed:ESP:dclean o)))
)
;;; 공간 sp 를 한 번 훑음 → (블록참조들 문자기록들)
(defun ed:ESP:dcollect (d sp / ins txs x)
  (vlax-for o (ed:ESP:dblk d sp)
    (cond
      ((ed:ESP:dins-p o) (setq ins (cons o ins)))
      ((member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (if (setq x (ed:ESP:dtx o)) (setq txs (cons x txs))))))
  (list (reverse ins) txs)
)
;;; 블록 정의 기준점 (캐시)
(defun ed:ESP:dorigin (d bn / c r)
  (if (setq c (assoc bn ed:ESP:*dbo*))
    (cdr c)
    (progn
      (setq r (vl-catch-all-apply '(lambda () (ed:ESP:dv2l (vla-get-Origin (vla-Item (vla-get-Blocks d) bn)))) nil))
      (if (or (vl-catch-all-error-p r) (not (listp r))) (setq r '(0.0 0.0 0.0)))
      (setq ed:ESP:*dbo* (cons (cons bn r) ed:ESP:*dbo*))
      r))
)
;;; 문자 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점) — SH tanchor 와 같음
(defun ed:ESP:danchor (o / a)
  (if (and (= (vla-get-ObjectName o) "AcDbText") (setq a (ed:ESP:dget o 'Alignment)) (/= a 0))
    (ed:ESP:dget o 'TextAlignmentPoint)
    (ed:ESP:dget o 'InsertionPoint))
)
;;; 등록 g 와 객체 o → 도곽 / 'rot / nil  (SH mkframe 과 같음)
(defun ed:ESP:dmkframe (d g o sp / ins sx sy rot base h h0 sc fr)
  (cond
    ((ed:ESP:dins-p o)
      (if (and (= (nth 0 g) "B") (= (strcase (ed:ESP:dname o)) (strcase (nth 1 g))))
        (setq ins (ed:ESP:dget o 'InsertionPoint) sx (cond ((ed:ESP:dget o 'XScaleFactor)) (1.0))
              sy (cond ((ed:ESP:dget o 'YScaleFactor)) (1.0)) rot (cond ((ed:ESP:dget o 'Rotation)) (0.0))
              base (ed:ESP:dorigin d (ed:ESP:dget o 'Name)) sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText")))
      (setq h0 (ed:ESP:num (ed:ESP:reg-op g "h0")) h (ed:ESP:dget o 'Height))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:ESP:dclean o) (nth 1 g)))
        (setq ins (ed:ESP:danchor o) sx (/ h h0) sy sx rot (cond ((ed:ESP:dget o 'Rotation)) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:ESP:rot-ok rot)) 'rot)
    (T (setq fr (list g o sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:ESP:setnth fr 9 (ed:ESP:wbox fr (nth 3 g)))))
)
(defun ed:ESP:dframes-of (d g sp ins txs / out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:ESP:dmkframe d g (car tx) sp))) (setq out (cons x out))))
    (foreach o ins
      (if (setq x (ed:ESP:dmkframe d g o sp)) (setq out (cons x out)))))
  (reverse out)
)
;;; 외부참조 도곽이면 그 블록 이름 / nil  (SH xref-name 과 같은 판정)
(defun ed:ESP:dxref-name (d fr / o bn b)
  (setq o (nth 1 fr))
  (if (and (= (type o) 'VLA-OBJECT) (ed:ESP:dins-p o) (setq bn (ed:ESP:dget o 'Name))
           (setq b (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks d) bn)))
           (not (vl-catch-all-error-p b)) (equal (ed:ESP:dget b 'IsXRef) :vlax-true))
    bn)
)
;;; 외부참조 정의 안 문자 기록 (정의 좌표). 외부참조 안 블록에 든 문자는 읽지 않음 (SH 와 같은 한계)
(defun ed:ESP:dxtxloc (d nm / blk out x)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks d) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (and (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText")) (setq x (ed:ESP:dtx o)))
        (setq out (cons x out)))))
  (reverse out)
)
;;; 블록 참조 o 의 속성 tag → (값 (속성객체)) / nil
(defun ed:ESP:dattval (o tag / al v)
  (if (and (ed:ESP:dins-p o) (equal (ed:ESP:dget o 'HasAttributes) :vlax-true))
    (progn
      (setq al (vl-catch-all-apply '(lambda () (ed:ESP:dv2l (vla-GetAttributes o))) nil))
      (if (and (listp al) (not (vl-catch-all-error-p al)))
        (foreach a al
          (if (and (null v) (= (strcase (vla-get-TagString a)) (strcase tag)))
            (setq v (list (ed:ESP:clean (cond ((ed:ESP:dget a 'TextString)) ("")) nil) (list a))))))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) — ins = 그 공간의 블록 참조들
(defun ed:ESP:dkval (fr data ins / dd r b p v)
  (setq dd (ed:ESP:split data ","))
  (if (and (= (length dd) 6) (setq r (ed:ESP:rect (ed:ESP:join (cddr dd) ","))))
    (progn
      (setq b (ed:ESP:wbox fr r))
      (foreach o ins
        (if (and (null v) (equal (ed:ESP:dget o 'HasAttributes) :vlax-true) (= (strcase (ed:ESP:dname o)) (strcase (car dd)))
                 (setq p (ed:ESP:dget o 'InsertionPoint))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:ESP:dattval o (cadr dd)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)  (SH fread 와 같음, K 칸은 ins 에서 찾음)
(defun ed:ESP:dfread (fr it txs md ins / r out j)
  (setq j (cond ((ed:ESP:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:ESP:rect (caddr it)))
        (progn (setq out (ed:ESP:intexts fr r txs md))
               (list (ed:ESP:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:ESP:dattval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:ESP:dkval fr (caddr it) ins)) ((list "" nil))))
    (T (list "" nil)))
)
;;; ---------- 찾기 + 읽기 + 정렬 (다른 도면 d) ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = "m" 모형만 / 그 밖 모형+모든 배치.  SH scan 과 같은 순서·규칙
(defun ed:ESP:dscan (d regs cfg spm / col ins txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit") ed:ESP:*dbo* nil)
  (foreach sp (ed:ESP:dspaces d spm)
    (setq col (ed:ESP:dcollect d sp) ins (car col) txs (cadr col) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:ESP:dframes-of d g sp ins txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               (if (setq xn (ed:ESP:dxref-name d fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:ESP:dxtxloc d xn)) xc)))
                   (setq ftx (ed:ESP:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:ESP:dfread fr it ftx md ins))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:ESP:order (reverse fl) cfg))))
  (setq ed:ESP:*dbo* nil)
  (list out bad)
)
;;; ---------- [다른 도면 읽기 SHD 끝] ----------

;;; ---------- [도면 목록 MD] 7-4 여러 도면 — ED_ESP·SDW (다음 SL·SX) 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_7-4_다중도면_설계_2026-11-05.md 4.1~4.3·4.5, 관리자 기록 ED_7-4a_사전시험결과_2026-11-05.md 2·4장
;;;  · 도면 목록: 파일·폴더·현재 도면·열린 도면·마지막 분할 결과로 넣고 위로·아래로·빼기·정렬, 목록 파일(TXT) 저장·열기.
;;;    마지막 목록은 공유 설정 ED_DOCS.txt 에 기억 (ED_ESP·SDW 가 같이 씀)
;;;  · 도면 다루기 (설계 4.3)
;;;    - 현재 도면: 부르는 기능의 지금 코드(SH)로 처리 — 종류 "cur"
;;;    - 다른 탭에 열린 도면: 그 도면 객체를 씀 (다시 열면 읽기 전용 창이 하나 더 생김 — MD-3), 닫지 않음 — 종류 "tab"
;;;    - 열리지 않은 도면: 읽기 전용으로 열고(쓰기 기능은 쓰기로) 처리한 뒤 닫음 — 종류 "ga"
;;;    - 열기 실패(파일 없음·손상·다른 사람이 쓰는 중): 건너뛰고 까닭을 결과에 적음
;;;  · ★ 출력 사슬 (사전 시험 2.2, 7-4a T1·T2): 활성 아닌 도면을 출력(PlotToFile)한 뒤 바로 닫으면 LT 가 강제 종료됨.
;;;    출력한 도면은 '그 뒤에 다른 도면이 하나 열린 다음에만' 닫음:
;;;      다음 도면 열기 → 앞 도면 닫기 → 출력 … 끝: 정리용 빈 도면 열기 → 남은 도면 닫기 → 정리용 닫기
;;;    다른 탭 도면을 출력했어도 끝 정리를 함 (사용자가 나중에 그 탭을 닫을 때를 위해 — T2).
;;;    ★ (7-4a MDB 1회차, 2026-11-05 14:16) 출력 뒤 새 도면이 열리기 전에는 '출력하지 않은 도면'도 닫지 않음:
;;;      c2 출력 → 출력 안 한 c3 닫기 → 정리용 열기 → c2 닫기 순서에서 LT 강제 종료 (어느 닫기에서 꺼졌는지는 모름).
;;;      그래서 '출력 뒤 아직 새 도면이 열리지 않음' 상태(*mdpl*)를 들고, 그동안의 닫기는 모두 정리용 도면을 연 뒤로 미룸
;;;    출력하지 않은 도면(읽기·Wblock·Save 만)은 바로 닫아도 됨 (T3a·T3b) — 출력 기능만 md "p" 로 부름
;;;  · 정리용 빈 도면 %APPDATA%\ED_CAD_Tools\settings\ED_blank.dwg — 처음 한 번 현재 도면에 점 하나 → Wblock → 점 지움 (T1.
;;;    빈 선택 세트 Wblock 은 'OK' 를 돌려주지만 파일이 안 생김). 열 수 없으면 목록에서 지금 닫힌 파일 하나를 대신 엶.
;;;    그것도 안 되면 출력한 도면을 닫지 않고 남김 (LT 가 꺼지지 않게) — 부르는 기능이 사용자에게 알림
;;;  · 오류·ESC: 부르는 명령의 *error* 가 ed:ESP:md-abort 를 부름 — vla- 만 씀 (지침 4.6, *error* 안 command 금지)
;;;  · ★ 활성 아닌 도면은 ActiveX 로 출력하지 않음 — 활성 도면의 설정과 그림이 나옴 (7-4b 결과 4장). 다른 도면 출력은
;;;    스크립트로 그 도면을 실제로 열어 함 (ED_ESP [여러 도면 출력 PB]). 이 블록의 출력 사슬(md "p")은 지금 쓰는 곳이 없음 — 읽기·쓰기만 씀
;;;  · 다른 도면을 고쳐도 Saved 속성이 바뀌지 않음 (MD-4) — 쓰기 기능은 고친 도면을 결과 기록으로 알림
;;;  ED_DOCS.txt (UTF-8 로 씀, 읽기는 인코딩 인자 없이 — 사용자가 메모장으로 고쳐도 됨, 지침 7장)
;;;    [LIST] 마지막 도면 목록 / [SPLIT] 마지막 분할 결과 (ED_SDW 가 씀) / [OPT] sub=1 폴더 추가 때 하위 폴더도
;;;    ; 로 시작하는 줄은 설명. 경로 앞뒤 공백·따옴표는 지움, / 는 \ 로. 구역 표시가 없는 줄은 [LIST]
;;;  결과 기록 한 줄 = (경로 종류 장수 파일들 알림 실패까닭)  종류 "cur"·"tab"·"ga"·nil(열지 못함)
(setq ed:ESP:*mdfile* "ED_DOCS")
(setq ed:ESP:*mdblank* "ED_blank.dwg")
;;; 폴더 추가 한 번에 넣는 파일 수·하위 폴더 깊이 한도
(setq ed:ESP:*mdmax* 2000)
(setq ed:ESP:*mddepth* 10)
;;; 도면 사이에 짧은 CAD 명령(DELAY 1ms)으로 ESC 를 받음 (ESP 0.1.6 방식). 자동 시험은 nil 로 둠
(setq ed:ESP:*mdwait* T)
;;; *error* 가 알아야 하는 것 (지침 4.6):
;;;  *mdo* ED 가 연 도면 (아직 열림) / *mdp* 다음 도면이 열린 뒤에 닫을 도면 (출력했거나, 출력 뒤 닫기를 미룬 도면)
;;;  *mdpl* 출력한 뒤 아직 새 도면이 열리지 않음 (T 인 동안 어떤 도면도 닫지 않음 — 끝 정리는 정리용 도면부터 엶)
;;;  *mdrows* 결과 기록 (거꾸로) / *mdtmp* 목록 창 임시 파일
(setq ed:ESP:*mdo* nil ed:ESP:*mdp* nil ed:ESP:*mdpl* nil ed:ESP:*mdrows* nil ed:ESP:*mdtmp* nil)

;;; ---------- 작은 도구 ----------
(defun ed:ESP:md-docs () (vla-get-Documents (vlax-get-acad-object)))
(defun ed:ESP:md-act () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 경로 정리: 앞뒤 공백·탭·따옴표 지움, / → \
(defun ed:ESP:md-norm (p) (vl-string-translate "/" "\\" (vl-string-trim " \t\"" p)))
(defun ed:ESP:md-key (p) (strcase (ed:ESP:md-norm p)))
(defun ed:ESP:md-same (a b) (and (= (type a) 'STR) (= (type b) 'STR) (/= a "") (= (ed:ESP:md-key a) (ed:ESP:md-key b))))
(defun ed:ESP:md-dwg-p (p) (wcmatch (strcase p) "*.DWG"))
(defun ed:ESP:md-fname (p) (strcat (vl-filename-base p) (cond ((vl-filename-extension p)) (""))))
;;; 도면 객체 → 전체 경로 ("" = 저장한 적 없는 새 도면·닫힌 도면)
(defun ed:ESP:md-full (d / r) (setq r (vl-catch-all-apply 'vla-get-FullName (list d))) (if (= (type r) 'STR) r ""))
(defun ed:ESP:md-ro-p (d) (equal (vl-catch-all-apply 'vla-get-ReadOnly (list d)) :vlax-true))
;;; 열린 도면 중 경로 p 인 것 / nil
(defun ed:ESP:md-find (p / out)
  (vlax-for d (ed:ESP:md-docs) (if (and (null out) (ed:ESP:md-same (ed:ESP:md-full d) p)) (setq out d)))
  out
)
;;; 도면 목록 g 중 경로 p 인 것 / nil (ED 가 연 도면 찾기 — 객체 비교 대신 경로로)
(defun ed:ESP:md-in (p g / out)
  (foreach d g (if (and (null out) (ed:ESP:md-same (ed:ESP:md-full d) p)) (setq out d)))
  out
)
;;; 목록 한 줄의 상태: "현재" / "열림" / "열림(읽기 전용)" / "닫힘" / "없음"
(defun ed:ESP:md-state (p / d)
  (cond
    ((ed:ESP:md-same p (ed:ESP:md-full (ed:ESP:md-act))) "현재")
    ((setq d (ed:ESP:md-find p)) (if (ed:ESP:md-ro-p d) "열림(읽기 전용)" "열림"))
    ((findfile p) "닫힘")
    (T "없음"))
)
(defun ed:ESP:md-pad (n d / s) (setq s (itoa n)) (while (< (strlen s) d) (setq s (strcat "0" s))) s)
;;; 지금 시각 → ("20261105" "1430" "2026-11-05 14:30")  CDATE = YYYYMMDD.HHMMSS밀리초
(defun ed:ESP:md-now (/ c d s ds hm)
  (setq c (getvar "CDATE") d (fix c) s (fix (+ (* (- c d) 1000000.0) 0.0001))
        ds (itoa d) hm (ed:ESP:md-pad (/ s 100) 4))
  (list ds hm (strcat (substr ds 1 4) "-" (substr ds 5 2) "-" (substr ds 7 2) " " (substr hm 1 2) ":" (substr hm 3 2)))
)

;;; ---------- 목록 계산 (도면·파일을 바꾸지 않음 — 대화창 안에서도 부름) ----------
;;; 목록 lst 에 paths 를 넣음 (폴더가 있는 DWG 경로만, 같은 경로는 한 번 — 대소문자·/ 무시) → (새목록 넣은수 겹친수 뺀수)
(defun ed:ESP:md-add (lst paths / n dup bad p keys)
  (setq n 0 dup 0 bad 0 keys (mapcar 'ed:ESP:md-key lst))
  (foreach x paths
    (setq p (ed:ESP:md-norm x))
    (cond
      ((or (not (ed:ESP:md-dwg-p p)) (= (vl-filename-directory p) "")) (setq bad (1+ bad)))
      ((member (strcase p) keys) (setq dup (1+ dup)))
      (T (setq lst (append lst (list p)) keys (cons (strcase p) keys) n (1+ n)))))
  (list lst n dup bad)
)
;;; 목록 상자의 선택한 값 "0 3 5" → (0 3 5) (길이 n 안의 번호만, 작은 것부터)
(defun ed:ESP:md-sel (s n / out)
  (if (= (type s) 'STR)
    (foreach x (ed:ESP:split s " ")
      (if (and (wcmatch x "#*") (< (atoi x) n) (not (member (atoi x) out))) (setq out (cons (atoi x) out)))))
  (vl-sort out '<)
)
(defun ed:ESP:md-selstr (idx / s) (setq s "") (foreach i idx (setq s (strcat s (if (= s "") "" " ") (itoa i)))) s)
(defun ed:ESP:md-swap (lst i j / a b) (setq a (nth i lst) b (nth j lst)) (ed:ESP:setnth (ed:ESP:setnth lst i b) j a))
;;; 선택한 줄들을 한 칸 위(dir -1)·아래(dir 1)로 → (새목록 새번호들). 끝에 닿은 줄은 그대로 (선택한 줄끼리 순서 유지)
(defun ed:ESP:md-move (lst idx dir / v n j out)
  (setq v lst n (length lst))
  (foreach i (if (< dir 0) idx (reverse idx))
    (setq j (+ i dir))
    (if (and (>= j 0) (< j n) (not (member j out)))
      (setq v (ed:ESP:md-swap v i j) out (cons j out))
      (setq out (cons i out))))
  (list v (vl-sort out '<))
)
(defun ed:ESP:md-del (lst idx / i out)
  (setq i -1)
  (foreach x lst (if (not (member (setq i (1+ i)) idx)) (setq out (cons x out))))
  (reverse out)
)
;;; 이름순 (전체 경로 자연 순서 — A-9 < A-10, 대소문자 무시)
(defun ed:ESP:md-sortp (lst) (ed:ESP:sort lst '(lambda (a b) (ed:ESP:nat< (strcase a) (strcase b)))))
;;; 폴더 dir 의 DWG (sub = 하위 폴더도) → 경로 목록. 폴더마다 이름 자연순, 하위 폴더는 그 뒤. 최대 *mdmax* 개
(defun ed:ESP:md-folder (dir sub)
  (reverse (ed:ESP:md-folder1 (vl-string-right-trim "\\" (ed:ESP:md-norm dir)) sub 0 nil))
)
(defun ed:ESP:md-folder1 (dir sub dep acc / fs ds)
  (setq fs (ed:ESP:md-sortp (vl-remove-if-not 'ed:ESP:md-dwg-p (vl-directory-files (strcat dir "\\") "*.dwg" 1))))
  (foreach f fs (if (< (length acc) ed:ESP:*mdmax*) (setq acc (cons (strcat dir "\\" f) acc))))
  (if (and sub (< dep ed:ESP:*mddepth*))
    (progn
      (setq ds (ed:ESP:md-sortp (vl-remove-if '(lambda (x) (member x '("." ".."))) (vl-directory-files (strcat dir "\\") nil -1))))
      (foreach d ds (setq acc (ed:ESP:md-folder1 (strcat dir "\\" d) sub (1+ dep) acc)))))
  acc
)
;;; 지금 열린 도면들의 경로 (현재 도면 먼저, 저장한 적 없는 새 도면은 뺌)
(defun ed:ESP:md-opened (/ a out)
  (setq a (ed:ESP:md-full (ed:ESP:md-act)))
  (vlax-for d (ed:ESP:md-docs)
    (if (and (/= (ed:ESP:md-full d) "") (not (ed:ESP:md-same (ed:ESP:md-full d) a))) (setq out (cons (ed:ESP:md-full d) out))))
  (append (if (/= a "") (list a)) (reverse out))
)

;;; ---------- 목록 파일 (ED_DOCS.txt·사용자 TXT) ----------
(defun ed:ESP:md-cfgpath () (ed:c1:cfg-file ed:ESP:*mdfile*))
;;; 줄 하나 → 내용 / nil (빈 줄·설명 줄). 첫 줄 맨 앞 BOM 글자(65279)는 뗌
(defun ed:ESP:md-line (ln)
  (if (and ln (> (strlen ln) 0) (= (ascii (substr ln 1 1)) 65279)) (setq ln (substr ln 2)))
  (if ln (setq ln (vl-string-trim " \t\"" ln)))
  (if (and ln (/= ln "") (not (member (substr ln 1 1) '(";" "#")))) ln)
)
;;; 목록 파일 읽기 (인코딩 인자 없이 — UTF-8·ANSI 모두) → (목록 분할결과 설정들)  설정 = ((키 . 값) …)
(defun ed:ESP:md-read (f / h ln sec l s o kv x)
  (setq sec "LIST")
  (if (and f (findfile f) (setq h (open f "r")))
    (progn
      (while (setq ln (read-line h))
        (if (setq x (ed:ESP:md-line ln))
          (cond
            ((wcmatch x "`[*`]") (setq sec (strcase (vl-string-trim "[] " x))))
            ((= sec "OPT") (if (setq kv (vl-string-search "=" x)) (setq o (cons (cons (substr x 1 kv) (substr x (+ kv 2))) o))))
            ((= sec "SPLIT") (setq s (cons (ed:ESP:md-norm x) s)))
            ((= sec "LIST") (setq l (cons (ed:ESP:md-norm x) l))))))
      (close h)))
  (list (reverse l) (reverse s) (reverse o))
)
;;; 목록 파일 쓰기 (UTF-8) → T / nil.  s·o 가 nil 이면 그 구역을 쓰지 않음
(defun ed:ESP:md-write (f l s o / h)
  (if (setq h (ed:c1:open f "w" "utf8"))
    (progn
      (write-line "; ED CAD Tools 도면 목록 - 한 줄에 DWG 전체 경로 하나 (메모장으로 고쳐도 됩니다)" h)
      (write-line "[LIST]" h)
      (foreach p l (write-line p h))
      (if s (progn (write-line "[SPLIT]" h) (foreach p s (write-line p h))))
      (if o (progn (write-line "[OPT]" h) (foreach p o (write-line (strcat (car p) "=" (cdr p)) h))))
      (close h)
      T))
)
(defun ed:ESP:md-load () (ed:ESP:md-read (ed:ESP:md-cfgpath)))
(defun ed:ESP:md-sub-p (r) (= (cdr (assoc "sub" (caddr r))) "1"))
;;; 마지막 목록 기억 (분할 결과는 그대로 둠)
(defun ed:ESP:md-save-list (l sub / r)
  (setq r (ed:ESP:md-load))
  (ed:ESP:md-write (ed:ESP:md-cfgpath) l (cadr r) (list (cons "sub" (if sub "1" "0"))))
)
;;; 마지막 분할 결과 기억 (ED_SDW 여러 장 분할 뒤 — 목록은 그대로 둠)
(defun ed:ESP:md-save-split (s / r)
  (setq r (ed:ESP:md-load))
  (ed:ESP:md-write (ed:ESP:md-cfgpath) (car r) s (caddr r))
)

;;; ---------- 도면 목록 창 (B형, 지침 4.2 — 버튼은 값만 바꾸고, 파일 선택 창은 창을 닫은 뒤) ----------
(setq ed:ESP:*mddcl*
  '("ed_md : dialog {"
    "  label = \"도면 목록 (여러 도면)\";"
    "  : text { label = \"번호   상태   파일 이름   폴더  -  위에서부터 차례로 처리합니다\"; }"
    "  : list_box { key = \"lst\"; height = 16; width = 112; multiple_select = true; tabs = \"5 22 56\"; }"
    "  : text { key = \"sum\"; width = 112; }"
    "  : row {"
    "    : boxed_column {"
    "      label = \"넣기\";"
    "      : button { key = \"addf\"; label = \"파일 추가...\"; }"
    "      : button { key = \"addd\"; label = \"폴더 추가...\"; }"
    "      : toggle { key = \"sub\"; label = \"폴더 추가 때 하위 폴더도\"; }"
    "      : button { key = \"cur\"; label = \"현재 도면\"; }"
    "      : button { key = \"docs\"; label = \"열린 도면 모두\"; }"
    "      : button { key = \"split\"; label = \"마지막 분할 결과\"; }"
    "    }"
    "    : boxed_column {"
    "      label = \"정리\";"
    "      : button { key = \"up\"; label = \"위로\"; }"
    "      : button { key = \"down\"; label = \"아래로\"; }"
    "      : button { key = \"del\"; label = \"선택한 줄 빼기\"; }"
    "      : button { key = \"miss\"; label = \"없는 파일 빼기\"; }"
    "      : button { key = \"clr\"; label = \"모두 빼기\"; }"
    "      : button { key = \"sort\"; label = \"이름순 정렬\"; }"
    "    }"
    "    : boxed_column {"
    "      label = \"목록 파일 (TXT)\";"
    "      : button { key = \"load\"; label = \"목록 열기...\"; }"
    "      : button { key = \"save\"; label = \"목록 저장...\"; }"
    "      : text { label = \"한 줄에 DWG 경로 하나\"; }"
    "      : text { label = \"메모장으로 고쳐도 됩니다\"; }"
    "    }"
    "  }"
    "  : text { key = \"msg\"; width = 112; }"
    "  : row {"
    "    : button { key = \"ok\"; label = \"확인\"; is_default = true; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; }"
    "  }"
    "}"))
;;; 목록 줄 글: "번호 탭 상태 탭 파일 이름 탭 폴더"
(defun ed:ESP:md-rows (lst sts / i out)
  (setq i 0)
  (foreach p lst
    (setq i (1+ i)
          out (cons (strcat (itoa i) "\t" (nth (1- i) sts) "\t" (ed:ESP:md-fname p) "\t" (vl-filename-directory p)) out)))
  (reverse out)
)
;;; 상태별 개수 글: "도면 7개 - 현재 1 · 열림 2 · 닫힘 3 · 없음 1"
(defun ed:ESP:md-sumtxt (sts / s n)
  (setq s (strcat "도면 " (itoa (length sts)) "개"))
  (foreach k '("현재" "열림" "열림(읽기 전용)" "닫힘" "없음")
    (setq n (length (vl-remove-if-not '(lambda (x) (= x k)) sts)))
    (if (> n 0) (setq s (strcat s (if (vl-string-search " - " s) " · " " - ") k " " (itoa n)))))
  s
)
(defun ed:ESP:md-put (S lst idx) (ed:c1:cfg-set (ed:c1:cfg-set S "lst" lst) "sel" (ed:ESP:md-selstr idx)))
;;; paths 를 목록에 넣고 안내 글을 붙임 (what = 무엇을 넣었는지)
(defun ed:ESP:md-addmsg (S paths what / r)
  (setq r (ed:ESP:md-add (ed:ESP:g S "lst") paths))
  (ed:c1:cfg-set (ed:ESP:md-put S (car r) nil) "msg"
    (strcat what " - " (itoa (cadr r)) "개 넣음"
            (if (> (caddr r) 0) (strcat " / 이미 있는 " (itoa (caddr r)) "개 뺌") "")
            (if (> (cadddr r) 0) (strcat " / DWG 전체 경로가 아닌 " (itoa (cadddr r)) "개 뺌") "")))
)
;;; 창 그리기 → S (선택한 번호를 목록 길이 안으로 맞춤)
(defun ed:ESP:md-render (S / lst sts idx)
  (setq lst (ed:ESP:g S "lst") sts (mapcar 'ed:ESP:md-state lst) idx (ed:ESP:md-sel (ed:ESP:g S "sel") (length lst)))
  (ed:ESP:set-list "lst" (ed:ESP:md-rows lst sts) (if idx (ed:ESP:md-selstr idx)))
  (set_tile "sum" (ed:ESP:md-sumtxt sts))
  (set_tile "sub" (if (= (ed:ESP:g S "sub") "1") "1" "0"))
  (set_tile "msg" (cond ((ed:ESP:g S "msg")) ("")))
  (foreach k '("up" "down" "del") (mode_tile k (if idx 0 1)))
  (foreach k '("miss" "clr" "sort" "save") (mode_tile k (if lst 0 1)))
  (ed:c1:cfg-set S "sel" (ed:ESP:md-selstr idx))
)
;;; 목록 상자를 누름 — 선택한 번호만 기억 (목록을 다시 채우지 않음: 스크롤이 처음으로 가지 않게)
(defun ed:ESP:md-pick (S v / idx)
  (setq idx (ed:ESP:md-sel v (length (ed:ESP:g S "lst"))))
  (foreach k '("up" "down" "del") (mode_tile k (if idx 0 1)))
  (ed:c1:cfg-set S "sel" (ed:ESP:md-selstr idx))
)
;;; 버튼 처리 (값만 바꿈 — 지침 4.2). key "init" = 첫 그리기 (칸 값을 읽지 않음)
(defun ed:ESP:md-on1 (key S / lst idx r p)
  (if (/= key "init")
    (setq S (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "sel" (get_tile "lst")) "sub" (get_tile "sub")) "msg" "")))
  (setq lst (ed:ESP:g S "lst") idx (ed:ESP:md-sel (ed:ESP:g S "sel") (length lst)))
  (cond
    ((= key "up") (setq r (ed:ESP:md-move lst idx -1) S (ed:ESP:md-put S (car r) (cadr r))))
    ((= key "down") (setq r (ed:ESP:md-move lst idx 1) S (ed:ESP:md-put S (car r) (cadr r))))
    ((= key "del")
      (setq S (ed:c1:cfg-set (ed:ESP:md-put S (ed:ESP:md-del lst idx) nil) "msg" (strcat (itoa (length idx)) "줄 뺌"))))
    ((= key "clr") (setq S (ed:c1:cfg-set (ed:ESP:md-put S nil nil) "msg" "목록을 모두 뺌")))
    ((= key "sort") (setq S (ed:ESP:md-put S (ed:ESP:md-sortp lst) nil)))
    ((= key "miss")
      (setq r (vl-remove-if-not 'findfile lst)
            S (ed:c1:cfg-set (ed:ESP:md-put S r nil) "msg" (strcat "없는 파일 " (itoa (- (length lst) (length r))) "개 뺌"))))
    ((= key "cur")
      (if (= (setq p (ed:ESP:md-full (ed:ESP:md-act))) "")
        (setq S (ed:c1:cfg-set S "msg" "현재 도면은 저장한 적이 없는 새 도면입니다 - 먼저 저장하세요."))
        (setq S (ed:ESP:md-addmsg S (list p) "현재 도면"))))
    ((= key "docs") (setq S (ed:ESP:md-addmsg S (ed:ESP:md-opened) "열린 도면")))
    ((= key "split")
      (if (setq r (cadr (ed:ESP:md-load)))
        (setq S (ed:ESP:md-addmsg S r "마지막 분할 결과"))
        (setq S (ed:c1:cfg-set S "msg" "마지막 분할 결과가 없습니다 - ED_SDW 로 여러 장을 나눈 뒤 쓸 수 있습니다.")))))
  (ed:ESP:md-render S)
)
;;; 처리 함수를 감싸 오류가 나도 창이 닫히지 않게 함 (지침 4.2)
(defun ed:ESP:md-on (key S / r)
  (setq r (vl-catch-all-apply 'ed:ESP:md-on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요.")) S)
    r)
)
;;; 창 한 번 → (상태 S)  1 확인, 0 취소, 2 파일 추가, 3 폴더 추가, 4 목록 열기, 5 목록 저장
(defun ed:ESP:md-dialog (S / id st)
  (setq st 0 ed:ESP:*mdtmp* (ed:c1:dcl-write ed:ESP:*mddcl*))
  (if ed:ESP:*mdtmp*
    (progn
      (setq id (load_dialog ed:ESP:*mdtmp*))
      (if (and (>= id 0) (new_dialog "ed_md" id))
        (progn
          (setq S (ed:ESP:md-on "init" S))
          (foreach k '("up" "down" "del" "miss" "clr" "sort" "cur" "docs" "split")
            (action_tile k (strcat "(setq S (ed:ESP:md-on \"" k "\" S))")))
          (action_tile "lst" "(setq S (ed:ESP:md-pick S $value))")
          (action_tile "sub" "(setq S (ed:c1:cfg-set S \"sub\" $value))")
          (action_tile "addf" "(setq S (ed:ESP:md-on \"addf\" S)) (done_dialog 2)")
          (action_tile "addd" "(setq S (ed:ESP:md-on \"addd\" S)) (done_dialog 3)")
          (action_tile "load" "(setq S (ed:ESP:md-on \"load\" S)) (done_dialog 4)")
          (action_tile "save" "(setq S (ed:ESP:md-on \"save\" S)) (done_dialog 5)")
          (action_tile "ok" "(setq S (ed:ESP:md-on \"ok\" S)) (done_dialog 1)")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED] 도면 목록 창을 열 수 없습니다.")))))
  (setq ed:ESP:*mdtmp* (ed:c1:dcl-delete ed:ESP:*mdtmp*))
  (list st S)
)
;;; 파일 선택 창의 처음 폴더 (끝에 \)
(defun ed:ESP:md-startdir (lst) (if lst (strcat (vl-filename-directory (car lst)) "\\") (getvar "DWGPREFIX")))
;;; 도면 목록 창 (부르는 기능의 [도면 목록...] 버튼 — 그 기능의 창이 닫힌 뒤에 부름)
;;;  lst = 지금 목록 → (T . 새목록) 확인 / nil 취소.  확인하면 ED_DOCS.txt 에 기억
(defun ed:ESP:md-edit (lst / S r st go out dir fs)
  (setq r (ed:ESP:md-load) go T
        S (list (cons "lst" lst) (cons "sel" "") (cons "sub" (if (ed:ESP:md-sub-p r) "1" "0")) (cons "msg" "")))
  (while go
    (setq r (ed:ESP:md-dialog S) st (car r) S (cadr r) dir (ed:ESP:md-startdir (ed:ESP:g S "lst")))
    (cond
      ((= st 0) (setq go nil out nil))
      ((= st 1)
        (setq go nil out (cons T (ed:ESP:g S "lst")))
        (ed:ESP:md-save-list (cdr out) (= (ed:ESP:g S "sub") "1")))
      ((= st 2)
        (if (setq r (getfiled "도면 추가 - DWG 하나를 선택하세요 (여러 개는 [파일 추가...]를 다시 누름)" dir "dwg" 0))
          (setq S (ed:ESP:md-addmsg S (list r) (ed:ESP:md-fname r)))))
      ((= st 3)
        (if (setq r (getfiled "폴더 추가 - 그 폴더의 DWG 하나를 선택하면 폴더 안 DWG 를 모두 넣습니다" dir "dwg" 0))
          (progn
            (setq fs (ed:ESP:md-folder (vl-filename-directory r) (= (ed:ESP:g S "sub") "1"))
                  S (ed:ESP:md-addmsg S fs (strcat "폴더 " (vl-filename-directory r) (if (= (ed:ESP:g S "sub") "1") " (하위 폴더 포함)" ""))))
            (if (>= (length fs) ed:ESP:*mdmax*)
              (setq S (ed:c1:cfg-set S "msg" (strcat (ed:ESP:g S "msg") " - 한 번에 " (itoa ed:ESP:*mdmax*) "개까지만 넣었습니다")))))))
      ((= st 4)
        (if (setq r (getfiled "목록 열기 - 한 줄에 DWG 경로 하나인 TXT" dir "txt" 0))
          (setq S (ed:ESP:md-addmsg S (car (ed:ESP:md-read r)) (strcat "목록 파일 " (ed:ESP:md-fname r))))))
      ((= st 5)
        (if (setq r (getfiled "목록 저장" (strcat dir "도면목록.txt") "txt" 1))
          (setq S (ed:c1:cfg-set S "msg" (if (ed:ESP:md-write r (ed:ESP:g S "lst") nil nil)
                                            (strcat "목록을 저장했습니다: " r) (strcat "저장하지 못했습니다: " r))))))))
  out
)

;;; ---------- 정리용 빈 도면 ----------
(defun ed:ESP:md-objarr (objs / a)
  (setq a (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))))
  (vlax-safearray-fill a objs)
  a
)
;;; 현재 도면에 점 하나(0 레이어) → Wblock → 점 지움 (T1). 0 레이어가 잠겨 있으면 잠깐 풀었다 되잠금
(defun ed:ESP:md-mkblank (p / doc ly lk pt sets ss)
  (setq doc (ed:ESP:md-act) ly (vla-Item (vla-get-Layers doc) "0") lk (vla-get-Lock ly))
  (if (equal lk :vlax-true) (vla-put-Lock ly :vlax-false))
  (setq pt (vl-catch-all-apply 'vla-AddPoint (list (vla-get-ModelSpace doc) (vlax-3d-point '(0.0 0.0 0.0)))))
  (if (not (vl-catch-all-error-p pt))
    (progn
      (vl-catch-all-apply 'vla-put-Layer (list pt "0"))
      (setq sets (vla-get-SelectionSets doc) ss (vl-catch-all-apply 'vla-Item (list sets "ED_MD_BLANK")))
      (if (not (vl-catch-all-error-p ss)) (vl-catch-all-apply 'vla-Delete (list ss)))
      (setq ss (vl-catch-all-apply 'vla-Add (list sets "ED_MD_BLANK")))
      (if (not (vl-catch-all-error-p ss))
        (progn
          (vl-catch-all-apply 'vla-AddItems (list ss (ed:ESP:md-objarr (list pt))))
          (vl-catch-all-apply 'vla-Wblock (list doc p ss))
          (vl-catch-all-apply 'vla-Delete (list ss))))
      (vl-catch-all-apply 'vla-Delete (list pt))))
  (if (equal lk :vlax-true) (vl-catch-all-apply 'vla-put-Lock (list ly :vlax-true)))
  p
)
(defun ed:ESP:md-fok (p) (and p (findfile p) (> (cond ((vl-file-size p)) (0)) 0)))
;;; 정리용 빈 도면 경로 / nil (없으면 만듦)
(defun ed:ESP:md-blank (/ p)
  (setq p (strcat (vl-filename-directory (ed:ESP:md-cfgpath)) "\\" ed:ESP:*mdblank*))
  (if (not (ed:ESP:md-fok p)) (vl-catch-all-apply 'ed:ESP:md-mkblank (list p)))
  (if (ed:ESP:md-fok p) p)
)

;;; ---------- 열기·닫기 사슬 ----------
(defun ed:ESP:md-open-ro (p / r)
  (setq r (vl-catch-all-apply 'vla-open (list (ed:ESP:md-docs) p :vlax-true)))
  (if (not (vl-catch-all-error-p r)) r)
)
;;; ED 가 연 도면 닫기 (저장하지 않음) → T / nil
(defun ed:ESP:md-close (d / r)
  (setq ed:ESP:*mdo* (vl-remove d ed:ESP:*mdo*) ed:ESP:*mdp* (vl-remove d ed:ESP:*mdp*)
        r (vl-catch-all-apply 'vla-close (list d :vlax-false)))
  (not (vl-catch-all-error-p r))
)
;;; 출력 뒤 닫기를 기다리던 도면을 닫음 — 다른 도면이 하나 새로 열린 직후에만 부름 (사슬 규칙)
(defun ed:ESP:md-flush () (foreach d ed:ESP:*mdp* (ed:ESP:md-close d)))
;;; 목록의 도면 p 를 얻음 → (도면 종류 안내).  wr = 쓰기 기능
;;;  종류 "cur" 현재 도면 / "tab" 다른 탭에 열린 도면 / "ga" ED 가 연 도면 / nil 열지 못함 (안내 = 까닭)
;;;  쓰기인데 읽기 전용으로 열려 있으면 도면과 안내를 함께 돌려줌 (부르는 쪽은 쓰지 않고 실패로 적음)
(defun ed:ESP:md-get (p wr / d r)
  (setq p (ed:ESP:md-norm p))
  (cond
    ((ed:ESP:md-same p (ed:ESP:md-full (ed:ESP:md-act)))
      (list (ed:ESP:md-act) "cur" (if (and wr (ed:ESP:md-ro-p (ed:ESP:md-act))) "읽기 전용으로 열려 있음 (현재 도면)")))
    ((setq d (ed:ESP:md-in p ed:ESP:*mdo*)) (list d "ga" nil))
    ((setq d (ed:ESP:md-find p)) (list d "tab" (if (and wr (ed:ESP:md-ro-p d)) "읽기 전용으로 열려 있음 (다른 탭)")))
    ((not (findfile p)) (list nil nil "파일 없음"))
    (T
      (setq r (vl-catch-all-apply 'vla-open (list (ed:ESP:md-docs) p (if wr :vlax-false :vlax-true))))
      (if (vl-catch-all-error-p r)
        (list nil nil (strcat "열기 실패 - " (vl-catch-all-error-message r)))
        (progn
          ;; 새 도면이 열렸으므로 출력 뒤 기다리던 도면은 이제 닫아도 됨
          (setq ed:ESP:*mdpl* nil)
          (ed:ESP:md-flush)
          (setq ed:ESP:*mdo* (cons r ed:ESP:*mdo*))
          (if (and wr (ed:ESP:md-ro-p r))
            (progn (ed:ESP:md-close r) (list nil nil "다른 사람이 쓰는 중 (읽기 전용으로만 열림)"))
            (list r "ga" nil))))))
)
;;; 도면 하나를 끝냄: 출력했을 수 있는 ED 도면(*mdp*)은 사슬로 닫으므로 그대로, 그 밖의 ED 도면은 바로 닫음.
;;;  출력 뒤 아직 새 도면이 열리지 않았으면(*mdpl*) 바로 닫지 않고 *mdp* 에 넣어 미룸
(defun ed:ESP:md-done (d kind)
  (if (and (= kind "ga") (not (member d ed:ESP:*mdp*)))
    (if ed:ESP:*mdpl* (setq ed:ESP:*mdp* (cons d ed:ESP:*mdp*)) (ed:ESP:md-close d)))
)
(defun ed:ESP:md-rec (row) (setq ed:ESP:*mdrows* (cons row ed:ESP:*mdrows*)))
;;; 여러 도면 작업 시작 — 지난 작업이 정리되지 않았으면 먼저 정리, 결과 기록을 비움
(defun ed:ESP:md-begin ()
  (if (or ed:ESP:*mdo* ed:ESP:*mdp* ed:ESP:*mdpl*) (ed:ESP:md-abort))
  (setq ed:ESP:*mdrows* nil)
  T
)
;;; 목록 도면마다 fn 을 부름 → 결과 기록들 (목록 순)
;;;  md "r" 읽기: 열리지 않은 도면은 읽기 전용으로 열고 끝나면 바로 닫음 (미리 읽기·분할 Wblock)
;;;     "w" 쓰기: 쓰기로 엶. 저장은 fn 이 함 (ED 가 닫을 때 저장하지 않음). 읽기 전용으로만 열리면 건너뜀
;;;     "p" 출력: 읽기 전용으로 열고 닫기는 사슬 규칙 — 끝나면 부르는 쪽이 ed:ESP:md-finish 를 꼭 부름
;;;  fn = (lambda (도면 종류 경로) …) → (장수 파일들 알림 실패까닭)
;;;  fn 의 오류는 그 도면의 실패로 적고 다음 도면으로. ESC(취소)면 멈추고 남은 도면은 '하지 않음' 으로 적음
(defun ed:ESP:md-each (lst md fn / k g d r stop)
  (setq k 0)
  (foreach p lst
    (setq k (1+ k))
    (if stop
      (ed:ESP:md-rec (list p nil 0 nil nil "멈춤 - 하지 않음"))
      (progn
        ;; 도면 사이 ESC 받기 (ESP 0.1.6 방식). command 는 vl-catch-all-apply 로 부를 수 없음 (지침 6장 5항)
        (if (and ed:ESP:*mdwait* (> k 1)) (command "_.DELAY" 1))
        (setq g (ed:ESP:md-get p (= md "w")) d (car g))
        (if (or (null d) (caddr g))
          (ed:ESP:md-rec (list p (cadr g) 0 nil nil (caddr g)))
          (progn
            (if (and (= md "p") (= (cadr g) "ga") (not (member d ed:ESP:*mdp*))) (setq ed:ESP:*mdp* (cons d ed:ESP:*mdp*)))
            (setq r (vl-catch-all-apply fn (list d (cadr g) p)))
            ;; 출력 기능: fn 이 출력했다고 봄 (오류로 끝났어도 — 출력 뒤 오류일 수 있음). 현재·다른 탭 도면도 같음
            (if (= md "p") (setq ed:ESP:*mdpl* T))
            (if (vl-catch-all-error-p r)
              (progn
                (setq r (vl-catch-all-error-message r))
                (if (ed:c1:cancel-p r) (setq stop T))
                (setq r (list 0 nil nil (if stop "취소함" (strcat "오류 - " r))))))
            (if (not (listp r)) (setq r nil))
            (ed:ESP:md-rec (list p (cadr g) (if (numberp (car r)) (car r) 0) (cadr r) (caddr r) (cadddr r)))
            (ed:ESP:md-done d (cadr g)))))))
  (reverse ed:ESP:*mdrows*)
)
;;; 정리용으로 열 다른 도면 → 도면 / nil.  정리용 빈 도면, 안 되면 이번 목록에서 지금 닫혀 있는 파일
(defun ed:ESP:md-other (/ b out)
  (if (setq b (ed:ESP:md-blank)) (setq out (ed:ESP:md-open-ro b)))
  (foreach row ed:ESP:*mdrows*
    (if (and (null out) (car row) (findfile (car row)) (null (ed:ESP:md-find (car row))))
      (setq out (ed:ESP:md-open-ro (car row)))))
  out
)
;;; 끝 정리 (사슬 끝) → 닫지 못하고 남긴 도면 경로들 (nil = 모두 정리)
;;;  출력 뒤 아직 새 도면이 열리지 않았으면(*mdpl* — 현재·다른 탭 도면 출력 포함) 또는 닫기를 미룬 도면(*mdp*)이 있으면
;;;    다른 도면 하나를 읽기 전용으로 먼저 열고 → ED 가 연 도면 모두 닫기 → 그 도면 닫기 (7-4a MDB 1회차)
;;;  그 밖에는 ED 가 연 도면을 바로 닫음
;;;  열 도면이 없으면: 출력 뒤 새 도면이 열리지 않은 상태면 ED 가 연 도면을 하나도 닫지 않고 남김,
;;;    새 도면이 열린 뒤면(*mdpl* nil) 모두 닫아도 됨 (다음 ED 실행의 시작에서 남은 것을 다시 정리)
(defun ed:ESP:md-finish (/ e left)
  (if (or ed:ESP:*mdpl* ed:ESP:*mdp*)
    (if (setq e (ed:ESP:md-other))
      (progn
        (setq ed:ESP:*mdpl* nil)
        (foreach d ed:ESP:*mdo* (ed:ESP:md-close d))
        (vl-catch-all-apply 'vla-close (list e :vlax-false)))
      (if ed:ESP:*mdpl*
        (setq left (mapcar 'ed:ESP:md-full ed:ESP:*mdo*))
        (foreach d ed:ESP:*mdo* (ed:ESP:md-close d))))
    (foreach d ed:ESP:*mdo* (ed:ESP:md-close d)))
  (if (null left) (setq ed:ESP:*mdo* nil ed:ESP:*mdp* nil ed:ESP:*mdpl* nil))
  left
)
;;; 오류·ESC 정리 — 부르는 명령의 *error* 가 부름 (vla- 만 씀, 지침 4.6) → 남긴 도면 경로들
(defun ed:ESP:md-abort ()
  (setq ed:ESP:*mdtmp* (ed:c1:dcl-delete ed:ESP:*mdtmp*))
  (ed:ESP:md-finish)
)
;;; 남긴 도면 안내 (끝 정리를 못 했을 때)
(defun ed:ESP:md-leftmsg (title left)
  (if left
    (progn
      (ed:c1:say (strcat "[" title "] 도면 " (itoa (length left)) "개를 닫지 않고 열어 두었습니다 (출력 뒤 정리용 도면을 열지 못함)."))
      (ed:c1:say "  LT 가 꺼지지 않게 하려면 다른 도면을 하나 연 다음에 이 도면들을 닫으세요:")
      (foreach p left (ed:c1:say (strcat "    " p)))))
)

;;; ---------- 결과 보고 (명령창 요약 + 결과 파일, 결정 Q6) ----------
;;; → (도면수 장수 실패도면수 알림도면수 첫실패기록)
(defun ed:ESP:md-tally (rows / n f a ff)
  (setq n 0 f 0 a 0)
  (foreach r rows
    (if (numberp (nth 2 r)) (setq n (+ n (nth 2 r))))
    (if (nth 5 r) (progn (setq f (1+ f)) (if (null ff) (setq ff r))))
    (if (nth 4 r) (setq a (1+ a))))
  (list (length rows) n f a ff)
)
;;; 명령창 요약 한 줄 — [ED_ESP] 12개 도면 / 47장 출력 / 실패 1 (A-301.dwg: 파일 없음) / 알림 2개 도면
(defun ed:ESP:md-sumline (title unit rows / tl ff)
  (setq tl (ed:ESP:md-tally rows) ff (nth 4 tl))
  (strcat "[" title "] " (itoa (car tl)) "개 도면 / " (itoa (cadr tl)) "장 " unit
          (if ff (strcat " / 실패 " (itoa (nth 2 tl)) " (" (ed:ESP:md-fname (car ff)) ": " (nth 5 ff) (if (> (nth 2 tl) 1) " 외" "") ")") "")
          (if (> (nth 3 tl) 0) (strcat " / 알림 " (itoa (nth 3 tl)) "개 도면") ""))
)
(defun ed:ESP:md-kindtxt (k) (cond ((= k "cur") "  (현재 도면)") ((= k "tab") "  (열린 탭)") (T "")))
;;; 결과 파일 (폴더 dir 에 ED_<nm>_YYYYMMDD_HHMM.txt, UTF-8) → 경로 / nil
;;;  head = 첫 줄 (예 "[ED_ESP] 여러 도면 출력 결과"), nm = 이름 가운데 (예 "출력결과"), unit = "출력"·"저장"
(defun ed:ESP:md-report (dir nm head unit rows / now p h i tl k)
  (setq dir (if (member (substr dir (strlen dir)) '("\\" "/")) dir (strcat dir "\\"))
        now (ed:ESP:md-now) p (strcat dir "ED_" nm "_" (car now) "_" (cadr now) ".txt") k 1)
  (while (findfile p) (setq k (1+ k) p (strcat dir "ED_" nm "_" (car now) "_" (cadr now) "_" (itoa k) ".txt")))
  (setq tl (ed:ESP:md-tally rows))
  (if (setq h (ed:c1:open p "w" "utf8"))
    (progn
      (write-line head h)
      (write-line (strcat "시각 " (caddr now)) h)
      (write-line (strcat "도면 " (itoa (car tl)) "개 / " (itoa (cadr tl)) "장 " unit " / 실패 " (itoa (nth 2 tl)) " / 알림 " (itoa (nth 3 tl))) h)
      (write-line "------------------------------------------------------------" h)
      (setq i 0)
      (foreach r rows
        (setq i (1+ i))
        (write-line (strcat (itoa i) ". " (itoa (if (numberp (nth 2 r)) (nth 2 r) 0)) "장 " unit (if (nth 5 r) " / 실패" "")
                            "  " (car r) (ed:ESP:md-kindtxt (nth 1 r))) h)
        (foreach f (nth 3 r) (write-line (strcat "     " f) h))
        (if (nth 4 r) (write-line (strcat "     알림: " (nth 4 r)) h))
        (if (nth 5 r) (write-line (strcat "     까닭: " (nth 5 r)) h)))
      (close h)
      p))
)
;;; ---------- [도면 목록 MD 끝] ----------

;;; ---------- [플롯 PL] ED_ESP 플롯 엔진 ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 2.2 ESP·2.3 B1·B6, 사전 시험 G7P (S1·S3, 결정 G7-D3)
;;;  · 기존 출력 리습의 플롯 부분을 옮김 (원본은 고치지 않음): 배치 플롯 설정 저장·복원, BACKGROUNDPLOT 0,
;;;    창 + 사용자 축척 + PlotToFile
;;;  · 고친 것: 축척은 도곽 축척 그대로 (B1 — 반올림으로 도곽이 잘리던 것),
;;;            파일 이름 금지 문자는 파일 이름을 만들 때만 지움 (B6 — 목록·CSV 에는 원래 값)
;;;  · 방향 (G7-D3, 사전 시험 S3 확인): 창(용지 영역)이 가로로 길면 가로, 세로로 길면 세로로 출력.
;;;    도곽 회전이 180·270° 이면 180° 더 돌려 글자가 뒤집히지 않게 함
;;;  · 배치 공간 도곽은 그 배치로 바꿔 플롯하고, 끝나면(오류·ESC 여도) 처음 공간·플롯 설정·LTSCALE 을 되돌림 (S1b·S1c)
;;;  · (0.1.8, 7-4b) 이 엔진은 늘 '현재 도면'만 출력함. 여러 도면 출력은 스크립트가 도면을 실제로 열어(활성 도면)
;;;    이 엔진을 부름 — 활성 아닌 도면을 ActiveX 로 출력하면 활성 도면의 설정과 그림이 나옴 (7-4b 결과 4장)
;;;    여러 도면 때만 쓰는 값: 파일 이름 {원본}·{도면}, 폴더 빈 칸 = 원본 도면 폴더, 도면 사이 같은 이름 번호
;;;  · (0.1.8) 축척 칸 경고: 도곽 축척 칸(s1·s2) 값 × 배수가 도곽 축척과 1% 넘게 다르면 출력 목록에 ※ — 출력은 도곽 축척 그대로
;;; 표준 축척 — 특정 문자 도곽처럼 축척이 계산값일 때 필요 값 이상 중 가장 작은 것 (허용 0.5%)
(setq ed:ESP:*stdsc* '(1 1.5 2 2.5 3 4 5 6 7.5 8 10 12 12.5 15 20 25 30 40 50 60 75 80 100 120 125 150 200 250 300
                     400 500 600 750 800 1000 1200 1250 1500 2000 2500 3000 4000 5000 6000 10000))
(setq ed:ESP:*sctol* 0.005)
;;; 용지보다 큰지 볼 때 허용 (mm)
(setq ed:ESP:*fitmm* 0.5)
;;; 축척 칸 경고 허용 (비율)
(setq ed:ESP:*celltol* 0.01)
;;; 파일 이름에 쓸 수 없는 글자 (윈도우)
(setq ed:ESP:*badch* '("\\" "/" ":" "*" "?" "\"" "<" ">" "|"))
;;; 장치 이름 → 파일 확장자 (앞에서부터 먼저 맞는 것, 없으면 .plt)
(setq ed:ESP:*exts* '(("*PDF*" . ".pdf") ("*DWFX*" . ".dwfx") ("*DWF*" . ".dwf") ("*PNG*" . ".png")
                    ("*JPG*,*JPEG*" . ".jpg") ("*TIF*" . ".tif") ("*BMP*" . ".bmp")))
;;; 플롯 중 되돌릴 것 (*error* 가 쓸 수 있게 전역): (시스템변수 저장값 ((공간 배치 저장값) …) 처음배치)
;;;  UNDO 묶음(ed:c1:begin/end)은 명령 함수 ED_ESP 가 듦 (0.1.5, 지침 4.3). 이 엔진은 묶음 없이 되돌리기만 스스로 함
(setq ed:ESP:*rest* nil)
;;; 플롯하는 동안 바꾸는 시스템 변수 (끝나면 원래 값)
(setq ed:ESP:*sysv* '("BACKGROUNDPLOT" "LTSCALE" "CMDECHO"))
;;; 여러 도면 출력 (0.1.8) 때만 쓰는 값 — 평소에는 nil (현재 도면 기준)
;;;  *fsrc* {원본} = 그 도곽이 든 도면 이름 (다른 탭 도면은 사본을 열어도 원래 이름)
;;;  *fcur* {도면} = ED_ESP 를 시작한 도면 이름,  *fdir* 폴더 빈 칸일 때 = 원본 도면 폴더
;;;  *pmulti* T 이면 *pused* (앞 도면들이 쓴 파일 경로)와도 겹치지 않게 번호를 붙이고, 이번 도면 것을 *pused* 에 더함
(setq ed:ESP:*fsrc* nil ed:ESP:*fcur* nil ed:ESP:*fdir* nil ed:ESP:*pused* nil ed:ESP:*pmulti* nil)

;;; ---------- 작은 도구 ----------
(defun ed:ESP:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:ESP:curspace () (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
;;; 공간 이름 → 배치 객체 (모형 = "Model")
(defun ed:ESP:lay (sp) (vla-Item (vla-get-Layouts (ed:ESP:doc)) sp))
(defun ed:ESP:pt2 (x y / a) (setq a (vlax-make-safearray vlax-vbDouble '(0 . 1))) (vlax-safearray-fill a (list x y)) a)
;;; ActiveX 배열(변형) → 목록 / nil (빈 배열 포함)
(defun ed:ESP:arr (v / r)
  (setq r (vl-catch-all-apply 'vlax-safearray->list (list (if (= (type v) 'VARIANT) (vlax-variant-value v) v))))
  (if (vl-catch-all-error-p r) nil r)
)
(defun ed:ESP:idx (v lst / i) (if (setq i (vl-position v lst)) (itoa i)))
(defun ed:ESP:pad0 (n d / s) (setq s (itoa n)) (while (< (strlen s) d) (setq s (strcat "0" s))) s)
;;; 문자열 안의 old 를 모두 new 로 (바꾼 자리 뒤부터 다시 찾음)
(defun ed:ESP:repl (s old new / p i)
  (setq i 0)
  (while (setq p (vl-string-search old s i))
    (setq s (strcat (substr s 1 p) new (substr s (+ p 1 (strlen old)))) i (+ p (strlen new))))
  s
)
;;; 파일로 내보내는 플로터인가 (AutoCAD .pc3 · ZWCAD .pc5 — LT 에는 .pc5 가 없어 동작 같음, 2026-12-10)
(defun ed:ESP:filedev-p (dev) (wcmatch (strcase dev) "*.PC3,*.PC5"))
(defun ed:ESP:ext (dev / r)
  (foreach x ed:ESP:*exts* (if (and (null r) (wcmatch (strcase dev) (car x))) (setq r (cdr x))))
  (cond (r) (".plt"))
)
;;; 출력 폴더 (빈 칸 = 도면 폴더 — 여러 도면 출력 때는 원본 도면 폴더 *fdir*), 끝에 \ 를 붙여 돌려줌
(defun ed:ESP:outdir (cfg / d)
  (setq d (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")))
  (if (= d "") (setq d (cond (ed:ESP:*fdir*) ((getvar "DWGPREFIX")))))
  (if (member (substr d (strlen d)) '("\\" "/")) d (strcat d "\\"))
)
(defun ed:ESP:dir-ok (d)
  (if (> (strlen d) 3) (setq d (vl-string-right-trim "\\/" d)))
  (vl-file-directory-p d)
)

;;; ---------- 축척·방향·용지 (계산만 — 도면을 바꾸지 않음) ----------
(defun ed:ESP:stdsc (need / r)
  (if (< need (- 1.0 ed:ESP:*sctol*))
    need
    (progn
      (foreach s ed:ESP:*stdsc* (if (and (null r) (>= s (* need (- 1.0 ed:ESP:*sctol*)))) (setq r (float s))))
      (cond (r) (need))))
)
;;; 도곽의 출력 축척: 블록 도곽은 도곽 축척 그대로, 특정 문자 도곽은 표준 축척으로 (Q-GSP1)
(defun ed:ESP:fscale (fr) (if (= (car (car fr)) "T") (ed:ESP:stdsc (nth 8 fr)) (nth 8 fr)))
;;; 축척 칸 경고 (0.1.8): 축척 칸 값 × 배수 ≠ 도곽 축척 (1% 넘게) → "축척 칸 1:n ≠ 도곽 1:m" / nil.  칸이 없거나 숫자가 아니면 nil
(defun ed:ESP:cellwarn (fr / out v m e)
  (foreach k '("s1" "s2")
    (if (and (null out) (setq v (ed:ESP:cellnum (ed:ESP:fval fr k))))
      (progn
        (setq m (ed:ESP:smul (car fr) k) e (* (nth 8 fr) m))
        (if (and (> e 0) (> (abs (- v e)) (* e ed:ESP:*celltol*)))
          (setq out (strcat "축척 칸 1:" (ed:ESP:nstr v) (if (/= m 1.0) (strcat "(×" (ed:ESP:nstr m) ")") "")
                            " ≠ 도곽 1:" (ed:ESP:nstr (nth 8 fr)) " - 도곽 축척으로 출력"))))))
  out
)
;;; 출력 회전 (G7-D3): 창이 용지(본래 방향 pw×ph)와 같은 방향이면 0, 아니면 1(90°).
;;;  도곽 회전 r(라디안)이 180·270° 이면 2 를 더함.  b = 창 상자 (x1 y1 x2 y2)
(defun ed:ESP:prot (b pw ph r / k)
  (setq k (rem (fix (+ (/ r (/ pi 2.0)) 0.5)) 4))
  (if (< k 0) (setq k (+ k 4)))
  (rem (+ (if (eq (< pw ph) (< (- (caddr b) (car b)) (- (cadddr b) (cadr b)))) 0 1) (if (>= k 2) 2 0)) 4)
)
;;; 정식 용지 이름의 크기 "…_(297.00_x_420.00_MM)" / "…_(11.00_x_17.00_Inches)" → (w h) mm / nil (픽셀 등)
(defun ed:ESP:msize (n / p q s w h u)
  (if (setq p (vl-string-position 40 n nil T))
    (progn
      (setq s (substr n (+ p 2)))
      (if (setq q (vl-string-search "_x_" s))
        (progn
          (setq w (ed:ESP:num (substr s 1 q)) s (substr s (+ q 4)))
          (if (setq q (vl-string-search "_" s))
            (setq h (ed:ESP:num (substr s 1 q)) u (strcase (vl-string-right-trim ")" (substr s (+ q 2))))))
          (cond ((and w h (= u "MM")) (list w h))
                ((and w h (= u "INCHES")) (list (* 25.4 w) (* 25.4 h))))))))
)
;;; 용지 이름 계열 (첫 숫자 앞까지, 끝 영문자 뺌): ISO_full_bleed_A3_(…) → ISO_full_bleed_
(defun ed:ESP:mfam (n / i)
  (setq i 1)
  (while (and (<= i (strlen n)) (not (wcmatch (substr n i 1) "#"))) (setq i (1+ i)))
  (vl-string-right-trim "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz" (substr n 1 (1- i)))
)
;;; 도곽 용지 크기 fw×fh(mm)와 같은 크기(±1mm)의 용지 → 정식 이름 / nil.  meds = ((정식 지역 (w h)) …)
;;;  지금 용지 cur 와 같은 계열(+2)·같은 방향(+1)을 먼저 고름
(defun ed:ESP:pickmed (meds cur fw fh / fam cz best bs sc z)
  (setq fam (ed:ESP:mfam cur) cz (caddr (assoc cur meds)) bs -1)
  (foreach m meds
    (if (and (setq z (caddr m))
             (<= (abs (- (max (car z) (cadr z)) (max fw fh))) 1.0)
             (<= (abs (- (min (car z) (cadr z)) (min fw fh))) 1.0))
      (progn
        (setq sc (+ (if (= (ed:ESP:mfam (car m)) fam) 2 0) (if (and cz (eq (< (car z) (cadr z)) (< (car cz) (cadr cz)))) 1 0)))
        (if (> sc bs) (setq bs sc best (car m))))))
  best
)
;;; 파일 이름 (확장자 없음): 틀의 {번호} {도면명} {기타1}~{기타4} {도면} {원본} {순번} 을 값으로 바꾸고
;;;  {도면} = ED_ESP 를 시작한 도면 이름, {원본} = 그 도곽이 든 도면 이름 (현재 도면 출력이면 둘 다 현재 도면)
;;;  금지 문자·줄바꿈은 여기서만 지움 (B6). 비거나 _ - . 공백만 남으면 도곽_순번
;;;  nsp (0.2.0) = 공백 제거 켬 → 값을 넣은 뒤 빈칸(반각·전각)을 모두 지움 (틀에 적은 빈칸 포함)
(defun ed:ESP:fname (tpl fr i nsp / s me)
  (setq s tpl me (vl-filename-base (getvar "DWGNAME")))
  (foreach x (list (cons "{번호}" (ed:ESP:fval fr "no")) (cons "{도면명}" (ed:ESP:fval fr "nm"))
                   (cons "{기타1}" (ed:ESP:fval fr "e1")) (cons "{기타2}" (ed:ESP:fval fr "e2"))
                   (cons "{기타3}" (ed:ESP:fval fr "e3")) (cons "{기타4}" (ed:ESP:fval fr "e4"))
                   (cons "{도면}" (cond (ed:ESP:*fcur*) (me))) (cons "{원본}" (cond (ed:ESP:*fsrc*) (me)))
                   (cons "{순번}" (ed:ESP:pad0 i 3)))
    (setq s (ed:ESP:repl s (car x) (cdr x))))
  (foreach c ed:ESP:*badch* (setq s (ed:ESP:repl s c "")))
  (setq s (vl-string-trim " ." (vl-string-translate "\t\n\r" "   " s)))
  (if nsp (setq s (vl-string-trim "." (ed:ESP:repl (ed:ESP:repl s " " "") "　" ""))))
  (if (= (vl-string-trim " ._-" s) "") (strcat "도곽_" (ed:ESP:pad0 i 3)) s)
)

;;; ---------- 출력 계획 (도면·파일을 바꾸지 않음 — 대화창 안에서도 부름) ----------
;;;  fl = 출력 순서의 도곽들, D = 장치 정보 (ed:ESP:devinfo 결과), file = 파일로 저장, dev = 장치 이름
;;;  여러 도면 출력이면(*pmulti*) 앞 도면들이 쓴 이름(*pused*)과도 겹치지 않게 번호를 붙임
;;;  → (작업들 미리보기줄들 경고수).  작업 = (도곽 축척(0 = 용지에 맞춤) 회전 용지 경로(nil = 장치로) 경고)
(defun ed:ESP:plan (fl cfg D file dev / meds med ps dir ext used i jobs rows nw b w h fs sc pa z pw ph ppw pph rot nm path k warn sm cw)
  (setq meds (nth 1 D) med (nth 3 D) ps (nth 4 D) dir (ed:ESP:outdir cfg) ext (ed:ESP:ext dev) i 0 nw 0
        sm (ed:c1:cfg-get cfg "smode") used (if ed:ESP:*pmulti* ed:ESP:*pused*))
  (foreach fr fl
    (setq i (1+ i) b (nth 9 fr) warn nil fs (ed:ESP:fscale fr) pa med
          w (- (caddr b) (car b)) h (- (cadddr b) (cadr b))
          sc (cond ((= sm "f") 0.0) ((= sm "x") (ed:ESP:num (ed:c1:cfg-get cfg "fsc"))) (T fs)))
    ;; 용지: 지정 용지 / 도곽 크기에 맞는 용지 (도곽 용지 크기 = 창 ÷ 도곽 축척)
    (if (= (ed:c1:cfg-get cfg "pap") "a")
      (if (setq z (ed:ESP:pickmed meds med (/ w fs) (/ h fs))) (setq pa z) (setq warn "맞는 용지 없음 - 지정 용지")))
    (if (= pa med)
      (setq pw (car ps) ph (cadr ps) ppw (caddr ps) pph (cadddr ps))
      (setq z (caddr (assoc pa meds)) pw (car z) ph (cadr z) ppw pw pph ph))
    (setq rot (ed:ESP:prot b pw ph (nth 6 fr)))
    ;; 용지(인쇄 가능 영역)보다 큰가 — 축척이 정해진 때만
    (if (and (> sc 0)
             (if (= (rem rot 2) 0)
               (or (> (/ w sc) (+ ppw ed:ESP:*fitmm*)) (> (/ h sc) (+ pph ed:ESP:*fitmm*)))
               (or (> (/ w sc) (+ pph ed:ESP:*fitmm*)) (> (/ h sc) (+ ppw ed:ESP:*fitmm*)))))
      (setq warn (strcat (if warn (strcat warn ", ") "") "용지보다 큼 - 잘림 (용지에 맞춤을 선택하세요)")))
    ;; 축척 칸 오타 경고 (0.1.8) — 출력은 바꾸지 않음
    (if (setq cw (ed:ESP:cellwarn fr)) (setq warn (strcat (if warn (strcat warn ", ") "") cw)))
    ;; 파일 이름: 이번 출력 안에서 같은 이름은 늘 번호, 이미 있는 파일은 설정대로 (번호 붙임 / 덮어쓰기)
    (setq nm (ed:ESP:fname (ed:c1:cfg-get cfg "name") fr i (= (ed:c1:cfg-get cfg "nsp") "1")) path (strcat dir nm ext) k 0)
    (if file
      (while (or (member (strcase path) used) (and (= (ed:c1:cfg-get cfg "dup") "n") (findfile path)))
        (setq k (1+ k) path (strcat dir nm "(" (itoa k) ")" ext))))
    (setq used (cons (strcase path) used))
    (if warn (setq nw (1+ nw)))
    (setq jobs (cons (list fr sc rot pa (if file path) warn) jobs)
          rows (cons (strcat (itoa i) ". " (ed:ESP:fdesc fr) "  → " (if file (strcat nm (if (> k 0) (strcat "(" (itoa k) ")") "") ext) "장치로")
                             "  " (cond ((= sc 0) "맞춤 ") ((equal sc (nth 8 fr) 1e-9) "") (T (strcat "1:" (ed:ESP:nstr sc) " ")))
                             (if (> w h) "가로" "세로") (if (/= pa med) (strcat " " (cadr (assoc pa meds))) "")
                             (if warn (strcat "   ※ " warn) ""))
                     rows)))
  (if ed:ESP:*pmulti* (setq ed:ESP:*pused* used))
  (list (reverse jobs) (reverse rows) nw)
)

;;; ---------- 플롯 설정 저장·복원 (기존 출력 리습의 GetPlotSettings·RestorePlotSettings + 창) ----------
(defun ed:ESP:pget (lo / n d a b w)
  (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-GetCustomScale (list lo 'n 'd))) (setq n 1.0 d 1.0))
  (setq w (vl-catch-all-apply 'vla-GetWindowToPlot (list lo 'a 'b)))
  (list (vla-get-ConfigName lo) (vla-get-CanonicalMediaName lo) (vla-get-PlotType lo) (vla-get-PlotRotation lo)
        (vla-get-CenterPlot lo) (vla-get-UseStandardScale lo) (vla-get-StandardScale lo) n d
        (vla-get-StyleSheet lo) (vla-get-PlotWithPlotStyles lo) (vla-get-PlotWithLineweights lo) (vla-get-PaperUnits lo)
        (if (vl-catch-all-error-p w) nil (list a b)))
)
(defun ed:ESP:pset (lo s)
  (vl-catch-all-apply 'vla-put-ConfigName (list lo (nth 0 s)))
  (vl-catch-all-apply 'vla-RefreshPlotDeviceInfo (list lo))
  (vl-catch-all-apply 'vla-put-CanonicalMediaName (list lo (nth 1 s)))
  (vl-catch-all-apply 'vla-put-PaperUnits (list lo (nth 12 s)))
  (if (nth 13 s) (vl-catch-all-apply 'vla-SetWindowToPlot (list lo (car (nth 13 s)) (cadr (nth 13 s)))))
  (vl-catch-all-apply 'vla-put-PlotType (list lo (nth 2 s)))
  (vl-catch-all-apply 'vla-put-PlotRotation (list lo (nth 3 s)))
  (vl-catch-all-apply 'vla-put-CenterPlot (list lo (nth 4 s)))
  (vl-catch-all-apply 'vla-SetCustomScale (list lo (nth 7 s) (nth 8 s)))
  (if (equal (nth 5 s) :vlax-true) (vl-catch-all-apply 'vla-put-StandardScale (list lo (nth 6 s))))
  (vl-catch-all-apply 'vla-put-UseStandardScale (list lo (nth 5 s)))
  (vl-catch-all-apply 'vla-put-StyleSheet (list lo (nth 9 s)))
  (vl-catch-all-apply 'vla-put-PlotWithPlotStyles (list lo (nth 10 s)))
  (vl-catch-all-apply 'vla-put-PlotWithLineweights (list lo (nth 11 s)))
)

;;; ---------- 장치 정보 (배치 lo 의 설정을 잠시 바꿨다가 되돌림 — U 한 번) ----------
;;; 지금 용지의 크기·인쇄 가능 크기 (mm, 용지 본래 방향) → (w h pw ph)
(defun ed:ESP:psize (lo / w h a b r)
  (vla-put-PaperUnits lo 1)
  (vla-GetPaperSize lo 'w 'h)
  (setq r (vl-catch-all-apply 'vla-GetPaperMargins (list lo 'a 'b)))
  (if (or (vl-catch-all-error-p r) (null (setq a (ed:ESP:arr a))) (null (setq b (ed:ESP:arr b))))
    (list w h w h)
    (list w h (- w (car a) (car b)) (- h (cadr a) (cadr b))))
)
(defun ed:ESP:devset (lo dev)
  (if (/= (strcase dev) (strcase (vla-get-ConfigName lo))) (vla-put-ConfigName lo dev))
  (vla-RefreshPlotDeviceInfo lo)
)
(defun ed:ESP:devinfo1 (lo dev med / devs ctbs names meds r ps)
  (setq devs (ed:ESP:arr (vla-GetPlotDeviceNames lo)) ctbs (ed:ESP:arr (vla-GetPlotStyleTableNames lo)))
  (setq r (vl-catch-all-apply 'ed:ESP:devset (list lo dev)))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq names (ed:ESP:arr (vla-GetCanonicalMediaNames lo)))
      (if (member med names) (vla-put-CanonicalMediaName lo med) (setq med (vla-get-CanonicalMediaName lo)))
      (setq meds (mapcar '(lambda (n / l) (setq l (vl-catch-all-apply 'vla-GetLocaleMediaName (list lo n)))
                            ;; GstarCAD 는 정식 이름이 User76 처럼 크기 없이 나옴 → 지역 이름 'ISO A3 (420.00 x 297.00 MM)' 에서 크기를 읽음 (그 밖 CAD 그대로)
                            (list n (if (vl-catch-all-error-p l) n l)
                                  (cond ((ed:ESP:msize n))
                                        ((and (= (type l) 'STR) (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
                                         (ed:ESP:msize (vl-string-translate " " "_" l))))))
                         names)
            ps (vl-catch-all-apply 'ed:ESP:psize (list lo)))))
  (list devs meds ctbs (if meds med "") (if (and meds (not (vl-catch-all-error-p ps))) ps '(0.0 0.0 0.0 0.0)))
)
;;; → (장치목록 용지목록 스타일목록 지금용지 (w h 인쇄w 인쇄h)) / 오류 문자열.  용지목록 = ((정식 지역 (w h)) …)
(defun ed:ESP:devinfo (lo dev med / st sv r)
  (setq st (ed:c1:begin '("CMDECHO")) sv (ed:ESP:pget lo))
  (setq r (vl-catch-all-apply 'ed:ESP:devinfo1 (list lo dev med)))
  (ed:ESP:pset lo sv)
  (ed:c1:end st)
  (if (vl-catch-all-error-p r) (vl-catch-all-error-message r) r)
)

;;; ---------- 플롯 ----------
;;; 한 장 (배치 lo 에 작업 j 를 설정하고 플롯) → nil 성공 / 실패 안내.  n 매수, pv = T 이면 미리보기만
(defun ed:ESP:plot1 (doc lo j n pv / b pl path r bk)
  (setq b (nth 9 (car j)) path (nth 4 j) pl (vla-get-Plot doc))
  (vla-put-CanonicalMediaName lo (nth 3 j))
  (vla-put-PaperUnits lo 1)
  (vla-SetWindowToPlot lo (ed:ESP:pt2 (car b) (cadr b)) (ed:ESP:pt2 (caddr b) (cadddr b)))
  (vla-put-PlotType lo 4)
  (if (> (nth 1 j) 0)
    (progn (vla-put-UseStandardScale lo :vlax-false) (vla-SetCustomScale lo 1.0 (float (nth 1 j))))
    (progn (vla-put-UseStandardScale lo :vlax-true) (vla-put-StandardScale lo 0)))
  (vla-put-CenterPlot lo :vlax-true)
  (vla-put-PlotRotation lo (nth 2 j))
  (vl-catch-all-apply 'vla-put-QuietErrorMode (list pl :vlax-true))
  (cond
    (pv (vla-DisplayPlotPreview pl 1) nil)
    (path
      ;; (0.1.17 검증 GSP-4) 덮어쓸 때 있던 파일을 먼저 지우지 않고 임시 이름으로 옮겨 둠 → 출력되면 지우고, 실패하면 되돌림
      (setq bk (strcat path ".ed_old"))
      (if (findfile bk) (vl-file-delete bk))
      (cond
        ((and (findfile path) (not (vl-file-rename path bk))) "있던 파일을 지울 수 없음 (PDF 보기 프로그램에서 열려 있는지 확인)")
        (T (vla-PlotToFile pl path)
           (if (and (findfile path) (> (vl-file-size path) 0))
             (progn (if (findfile bk) (vl-file-delete bk)) nil)
             (progn
               (if (findfile path) (vl-file-delete path))
               (if (findfile bk) (vl-file-rename bk path))
               "파일이 만들어지지 않음 (있던 파일은 그대로 둠)")))))
    (T
      (vl-catch-all-apply 'vla-put-NumberOfCopies (list pl n))
      (setq r (vla-PlotToDevice pl))
      (if (equal r :vlax-false) "장치로 보내지 못함" nil)))
)
;;; 선종류 축척 (바뀔 때만 바꾸고 다시 그림)
(defun ed:ESP:setlts (v)
  (if (and v (> v 0) (not (equal (getvar "LTSCALE") v 1e-9)))
    (progn (setvar "LTSCALE" v) (vl-catch-all-apply 'vla-Regen (list (ed:ESP:doc) 1))))
)
;;; 작업 하나: 처음 쓰는 배치는 설정을 저장하고 장치·스타일을 넣음 → 공간 바꾸기 → LTSCALE → 플롯
(defun ed:ESP:plot-one (doc j dev ctb n lm pv / sp lo)
  (setq sp (nth 2 (car j)) lo (ed:ESP:lay sp))
  (if (not (assoc sp (cadr ed:ESP:*rest*)))
    (progn
      (setq ed:ESP:*rest* (list (car ed:ESP:*rest*) (cons (list sp lo (ed:ESP:pget lo)) (cadr ed:ESP:*rest*)) (caddr ed:ESP:*rest*)))
      (ed:ESP:devset lo dev)
      (if (= ctb "")
        (vla-put-PlotWithPlotStyles lo :vlax-false)
        (progn (vla-put-StyleSheet lo ctb) (vla-put-PlotWithPlotStyles lo :vlax-true)))))
  (if (/= (strcase (vla-get-Name (vla-get-ActiveLayout doc))) (strcase sp)) (vla-put-ActiveLayout doc lo))
  ;; 모형 도곽만 LTSCALE = 도곽 축척 × 배수, 배치 도곽은 처음 값
  (if lm (ed:ESP:setlts (if (= (strcase sp) "MODEL") (* (nth 8 (car j)) lm) (cdr (assoc "LTSCALE" (car ed:ESP:*rest*))))))
  (ed:ESP:plot1 doc lo j n pv)
)
;;; 되돌리기: 배치 플롯 설정 → 처음 공간 → 시스템 변수 (오류·ESC 때 *error* 도 부름 — 그다음 *error* 가 UNDO 묶음을 닫음)
;;;  → T (되돌린 것이 있음 = 플롯 도중이었음) / nil
(defun ed:ESP:restore (/ r)
  (if (setq r ed:ESP:*rest*)
    (progn
      (setq ed:ESP:*rest* nil)
      (foreach x (cadr r) (vl-catch-all-apply 'ed:ESP:pset (list (cadr x) (caddr x))))
      (vl-catch-all-apply 'vla-put-ActiveLayout (list (ed:ESP:doc) (caddr r)))
      (foreach p (car r) (vl-catch-all-apply 'setvar (list (car p) (cdr p))))
      T))
)
;;; 작업들 실행 (pv = T 이면 미리보기) → (성공 수 실패목록).  lm = LTSCALE 배수 (nil = 바꾸지 않음)
;;;  하나가 실패해도 다음 장을 계속, ESC 면 멈춤. 끝나면 늘 되돌림
;;;  ESC (0.1.6, 관리자 사용자 시험 P-9 '중간에 멈춰지지 않음'): 플롯(ActiveX) 중에는 LISP 가 ESC 를 받지 못함.
;;;   장과 장 사이에 짧은 CAD 명령(DELAY 1ms)을 넣어, 그동안 눌린 ESC 를 CAD 가 받게 함 → 명령이 취소되며
;;;   ED_ESP 의 *error* 가 플롯 설정·공간·시스템 변수를 되돌리고 UNDO 묶음을 닫음 (지침 4.3·4.6)
(defun ed:ESP:run (jobs dev ctb n lm pv) (ed:ESP:run1 jobs dev ctb n lm pv T))
;;; wait = nil 이면 장 사이 DELAY 를 넣지 않음 (0.1.8 — 스크립트가 연 도면: vl-catch-all-apply 안에서 부르므로 command 를 피함.
;;;  ESC 는 도면과 도면 사이 스크립트 줄에서 받음)
;;; (0.3.0) 돌려주는 값에 셋째 = 성공한 작업들 (PDF 병합이 이 장들만 합침 — 실패해 되살린 옛 파일·멈춘 뒤 장은 빠짐)
(defun ed:ESP:run1 (jobs dev ctb n lm pv wait / doc ok bad okj k r stop)
  (setq doc (ed:ESP:doc) ok 0 k 0
        ed:ESP:*rest* (list (mapcar '(lambda (v) (cons v (getvar v))) ed:ESP:*sysv*) nil (vla-get-ActiveLayout doc)))
  (setvar "CMDECHO" 0)
  (setvar "BACKGROUNDPLOT" 0)
  (foreach j jobs
    (if (not stop)
      (progn
        (setq k (1+ k) r (vl-catch-all-apply 'ed:ESP:plot-one (list doc j dev ctb n lm pv)))
        (if (vl-catch-all-error-p r)
          (progn (setq r (vl-catch-all-error-message r)) (if (ed:c1:cancel-p r) (setq stop T r "취소함"))))
        (if r (setq bad (cons (strcat (ed:ESP:fdesc (car j)) " : " r) bad)) (setq ok (1+ ok) okj (cons j okj)))
        (if (not pv)
          (ed:c1:say (strcat "  " (itoa k) "/" (itoa (length jobs)) " " (ed:ESP:fdesc (car j)) (if r (strcat " … 실패: " r) " … 완료"))))
        ;; 장 사이 ESC 받기 (마지막 장 뒤·미리보기는 하지 않음). command 는 vl-catch-all-apply 로 부를 수 없음 (지침 6장 5항)
        (if (and wait (not pv) (not stop) (< k (length jobs))) (command "_.DELAY" 1)))))
  (ed:ESP:restore)
  (list ok (reverse bad) (reverse okj))
)
;;; ---------- [플롯 PL 끝] ----------

;;; ---------- [여러 도면 PB] 모듈 공통 — ED_ESP 여러 도면 출력·ED_SDW 여러 도면 분할이 같은 코드 (고칠 때 함께) ----------
;;; (0.1.13, 7-4c) 모듈마다 다른 것은 모듈 조각이 정함 — PB 는 '모듈 정의' 값과 '고리 함수'만 씀
;;;  · 모듈 정의 (모듈 조각 맨 위에서 setq 한 뒤 (ed:ESP:bnames) 를 부름 — PB 가 모듈 조각보다 앞에 있으므로 불러도 됨)
;;;      *bmod*  모듈 이름 "ED_ESP" — 안내 머리 [ED_ESP]·파일 이름 ED_ESP_batch.txt 등·scr 이 불러올 ED_ESP.lsp
;;;      *bverb* 동작 "출력" (ED_SDW 는 "분할") — '…출력합니다'·'장 출력'·'출력결과' 같은 글과 사본 머리 _ED출력사본_
;;;      *btabnote* 다른 탭 도면 안내 (결과 기록의 알림 — 이 안내만 있는 도면은 결과 파일을 만드는 까닭이 되지 않음)
;;;      *bquiet*  결과 파일을 만드는 까닭이 아닌 알림의 머리글 목록 (7-4c J2 — ED_ESP nil, ED_SDW 도곽 밖 객체·같은 이름)
;;;  · 고리 함수 (모듈 조각이 정의 — 조각 안 이름 ed:ESP: 는 그 모듈 이름으로 바뀌므로 모듈마다 제 것을 부름)
;;;      (ed:ESP:bcur S cur)  현재 도면 처리 — cur 는 그 경로, 현재 도면이 목록에 없으면 nil (그래도 늘 부름 — 기록 파일 준비)
;;;                          → (장수 파일들 알림 실패까닭) / nil
;;;      (ed:ESP:bstep J k e orig)  스크립트가 연 k 번째 도면 처리 (e = bent, orig = 원본 경로) → (장수 파일들 알림 실패까닭)
;;;                          오류는 batch 가 받아 그 도면 실패로 적음. 다른 탭 사본 알림은 PB(bdo)가 더함
;;;      (ed:ESP:bjkeys S)  설정 파일에 더할 모듈 키 → (앞 키들 . 뒤 키들), 키들 = ((키 . 값) …) — 앞 키들 다음에 PB 의 alert,
;;;                          그다음 뒤 키들 (ED_ESP 0.1.12 와 파일 줄 순서가 같게). 스크립트가 연 도면의 bstep 이 읽음
;;;      (ed:ESP:mresdir S) 결과 파일 폴더 (ED_ESP: 출력 폴더, 빈 칸이면 목록 첫 도면 폴더) — blaunch 가 부름
;;;      (ed:ESP:breset)    한 도면이 끝날 때 정리 (오류여도 부름 — ED_ESP: 플롯 설정·공간 되돌림, 여러 도면 값 비움)
;;;  · 아래 이력은 ED_ESP 0.1.8 스크립트 방식 (7-4b, 2026-11-05 결정 Q10 = A) — 출력 기준으로 적음
;;; 근거: 관리자 기록 ED_7-4b_결과_2026-11-05.md 4장(활성 아닌 도면 출력 불가)·8장(스크립트 방식 사전 시험·설계),
;;;       관리자 기록 ED_인수인계_7-4b_스크립트_2026-11-05.md 2장. 결정 Q11 = A, Q12 = A (2026-11-05 15:31)
;;;  · [플롯] (도면 목록): 현재 도면이 목록에 있으면 먼저 지금 엔진으로 출력 → 설정 파일·결과 기록 → 임시 .scr (ANSI)
;;;    → ED_ESP 명령이 끝난 뒤 SCRIPT. scr 은 목록 도면마다  OPEN → (ED_ESP 가 없으면 load) → (ed:ESP:batch k) → CLOSE
;;;    ed:ESP:batch 는 그 도면이 '현재 도면'이 된 상태에서 지금(CAD 실행 검증된) 엔진으로 모형 + 모든 배치 도곽을 출력
;;;  · 다른 탭에 열린 도면 (Q11 A): 스크립트 OPEN 은 이미 열린 파일에서 명령줄 질문이 나와 사슬이 어긋남 (8장 1회차) →
;;;    저장된 파일의 사본(같은 폴더 _ED출력사본_이름.dwg — 상대 경로 외부참조가 그대로 맞게, 안 되면 임시 폴더)을 열어 출력.
;;;    저장 안 한 변경은 빠짐 (결과에 알림). 파일 이름 {원본} 은 원래 이름. 사본은 끝나면 지움 (열려 있으면 다음 ED_ESP 실행 때)
;;;  · 끝 알림 (Q12 A): 마지막 도면에서 알림 창 (도면 수·장 수·실패·결과 파일) + 결과 파일 ED_출력결과_날짜_시각.txt.
;;;    스크립트가 끝나면 처음 도면으로 돌아오지만 그 뒤 줄은 실행되지 않으므로 (미기록 시험 S4b) 알림은 마지막 도면에서 함
;;;  · 출력 뒤 DBMOD 를 되돌려(acad-push-dbmod / acad-pop-dbmod — LT 2027 에 있음, 8.1 P5) CLOSE 가 저장을 묻지 않게 함
;;;  · 한 도면의 오류는 그 도면 실패로 적고 다음 도면으로 (vl-catch-all-apply — 8.1 P7). 그래서 장 사이 DELAY 는 넣지 않음
;;;  · ESC 로 스크립트가 멈추면: 설정 파일에 '진행 중'이 남음 → 다음 ED_ESP 실행 때 알림 + 그때까지의 결과 파일
;;;  · 파일 (모두 %APPDATA%\ED_CAD_Tools\settings): ED_ESP_batch.txt 설정(UTF-8, 키=값), ED_ESP_rows.txt 도면별 결과 기록,
;;;    ED_ESP_used.txt 이미 쓴 출력 경로(도면 사이 같은 이름 번호), ED_ESP_batch.scr (ANSI — 한글 경로, 8.1 P6)
;;;  · 알려진 제약: 스크립트가 도는 동안 도면이 차례로 열렸다 닫힘 (도면마다 여는 시간). 목록 도면은 읽기·쓰기로 열림
;;;    (다른 사람이 쓰는 중인 파일에서 OPEN 이 무엇을 묻는지는 시험하지 않음 — 모름)
;;;  결과 기록 한 줄 = (경로 종류 장수 파일들 알림 실패까닭) — [도면 목록 MD] 의 md-report 와 같은 모양
;;; 모듈 정의 → 파일 이름 등 (ED_ESP: ED_ESP_batch.txt·ED_ESP_rows.txt·ED_ESP_used.txt·ED_ESP_batch.scr, 사본 머리 _ED출력사본_,
;;;  안내 머리 "[ED_ESP] ", scr 이 불러올 파일 ED_ESP.lsp) — 모듈 조각이 *bmod*·*bverb* 를 정한 뒤 부름
(defun ed:ESP:bnames ()
  (setq ed:ESP:*btag* (strcat "[" ed:ESP:*bmod* "] ")
        ed:ESP:*bjob* (strcat ed:ESP:*bmod* "_batch") ed:ESP:*brows* (strcat ed:ESP:*bmod* "_rows")
        ed:ESP:*bused* (strcat ed:ESP:*bmod* "_used") ed:ESP:*bscr* (strcat ed:ESP:*bmod* "_batch")
        ed:ESP:*bcopy* (strcat "_ED" ed:ESP:*bverb* "사본_") ed:ESP:*bsrcfile* (strcat ed:ESP:*bmod* ".lsp"))
)
;;; 시험용 (평소 값 그대로 둠): *bsrc* scr 이 불러올 모듈 파일 (ED_ESP) / *balert* nil 이면 끝 알림 창 없이 명령창만 / *bquit* T 이면 마지막 줄 QUIT
(setq ed:ESP:*bsrc* nil ed:ESP:*balert* T ed:ESP:*bquit* nil)

;;; ---------- 설정 파일·기록 파일 ----------
(defun ed:ESP:bpath (nm ext) (strcat (vl-filename-directory (ed:c1:cfg-file nm)) "\\" nm ext))
;;; 키=값 파일 쓰기 (UTF-8) → T / nil
(defun ed:ESP:bjwrite (al / h)
  (if (setq h (ed:c1:open (ed:ESP:bpath ed:ESP:*bjob* ".txt") "w" "utf8"))
    (progn (foreach x al (write-line (strcat (car x) "=" (cdr x)) h)) (close h) T))
)
;;; 키=값 파일 읽기 → ((키 . 값) …) 파일 순서 / nil
(defun ed:ESP:bjread (/ f h ln p out)
  (setq f (ed:ESP:bpath ed:ESP:*bjob* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (if (setq p (vl-string-search "=" ln)) (setq out (cons (cons (substr ln 1 p) (substr ln (+ p 2))) out))))
      (close h)))
  (reverse out)
)
(defun ed:ESP:bjget (J k) (cdr (assoc k J)))
(defun ed:ESP:bjset (k v / J) (setq J (ed:ESP:bjread)) (ed:ESP:bjwrite (ed:c1:cfg-set J k v)))
;;; 결과 기록 한 줄 더함 — 줄 = (목록번호 경로 종류 장수 파일들 알림 실패까닭) 을 LISP 글로
(defun ed:ESP:browadd (i row / h)
  (if (setq h (ed:c1:open (ed:ESP:bpath ed:ESP:*brows* ".txt") "a" "utf8"))
    (progn (write-line (vl-prin1-to-string (cons i row)) h) (close h)))
)
;;; 결과 기록 읽기 → ((목록번호 . 기록) …) 번호순 (같은 번호는 나중 것)
(defun ed:ESP:browsread (/ f h ln x out)
  (setq f (ed:ESP:bpath ed:ESP:*brows* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (setq x (vl-catch-all-apply 'read (list ln)))
        (if (and (not (vl-catch-all-error-p x)) (listp x) (numberp (car x)))
          (setq out (cons x (vl-remove-if '(lambda (y) (= (car y) (car x))) out)))))
      (close h)))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)
(defun ed:ESP:busedread (/ f h ln out)
  (setq f (ed:ESP:bpath ed:ESP:*bused* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn (while (setq ln (read-line h)) (if (/= ln "") (setq out (cons ln out)))) (close h)))
  out
)
(defun ed:ESP:busedwrite (lst / h)
  (if (setq h (ed:c1:open (ed:ESP:bpath ed:ESP:*bused* ".txt") "w" "utf8"))
    (progn (foreach p lst (write-line p h)) (close h)))
)
;;; 지난 작업 파일 지우기 (설정 파일은 새로 씀)
(defun ed:ESP:bclear ()
  (foreach nm (list ed:ESP:*brows* ed:ESP:*bused*)
    (if (findfile (ed:ESP:bpath nm ".txt")) (vl-file-delete (ed:ESP:bpath nm ".txt"))))
)
;;; 설정 파일의 '사본' 들을 지움 (지금 열린 도면은 그대로 두고 남은 것을 돌려줌)
(defun ed:ESP:bdelcopies (J / left)
  (foreach x J
    (if (and (wcmatch (car x) "c#*") (findfile (cdr x)))
      (if (or (ed:ESP:md-find (cdr x)) (not (vl-file-delete (cdr x)))) (setq left (cons (cdr x) left)))))
  (reverse left)
)
;;; 설정 파일에서 사본 줄을 남은 것만으로 바꿔 씀
(defun ed:ESP:bputcopies (J left / i)
  (setq J (vl-remove-if '(lambda (x) (wcmatch (car x) "c#*")) J) i 0)
  (foreach p left (setq i (1+ i) J (append J (list (cons (strcat "c" (itoa i)) p)))))
  (ed:ESP:bjwrite J)
)

;;; ---------- 다른 탭 도면의 사본 (Q11 A) ----------
;;; 저장된 파일 p 를 같은 폴더에 _ED출력사본_이름.dwg 로 복사 (안 되면 임시 폴더) → (사본경로 임시폴더인가) / nil
(defun ed:ESP:bcopy (p / dst tmp)
  (setq dst (strcat (vl-filename-directory p) "\\" ed:ESP:*bcopy* (vl-filename-base p) ".dwg"))
  (if (and (findfile dst) (not (ed:ESP:md-find dst))) (vl-file-delete dst))
  (if (and (not (findfile dst)) (vl-file-copy p dst) (findfile dst))
    (list dst nil)
    (progn
      (setq tmp (strcat (getvar "TEMPPREFIX") ed:ESP:*bmod*))
      (vl-mkdir tmp)
      (setq dst (strcat tmp "\\" ed:ESP:*bcopy* (vl-filename-base p) ".dwg"))
      (if (and (findfile dst) (not (ed:ESP:md-find dst))) (vl-file-delete dst))
      (if (and (not (findfile dst)) (vl-file-copy p dst) (findfile dst)) (list dst T))))
)

;;; 알림 둘 잇기
(defun ed:ESP:bnote (a b) (cond ((and a b) (strcat a " / " b)) (a) (b)))

;;; (검증 GSP-1) 닫힌 파일 p 를 읽기 전용으로 열어 보고 바로 닫음 → nil (열림) / 까닭 문자열 (열리지 않음)
;;;  출력·분할을 하기 전에만 부름 (지침 9.2-9: 읽기만 한 도면은 바로 닫아도 됨)
(defun ed:ESP:bopenerr (p / r)
  (setq r (vl-catch-all-apply 'vla-open (list (ed:ESP:md-docs) (ed:ESP:md-norm p) :vlax-true)))
  (if (vl-catch-all-error-p r)
    (strcat "열기 실패 - " (vl-catch-all-error-message r) " (스크립트에서 뺌)")
    (progn (vl-catch-all-apply 'vla-close (list r :vlax-false)) nil))
)

;;; 스크립트가 연 도면에서 불러올 모듈 파일 경로 (0.1.10, ED_ESP 는 ED_ESP.lsp — *bsrcfile*)
;;;  스크립트로 연 도면에는 ED 가 명령 이름만 미리 걸어 두고 파일은 명령을 칠 때 불러오는 경우가 있어 ed:ESP:batch 가 없음 →
;;;  scr 이 이 경로의 파일을 불러옴. ★ 0.1.8·0.1.9 결함 (관리자 화면 시험 2026-11-05 16:48): cond 줄을 ((and 있음 경로)) 로 써서
;;;  경로 대신 T 가 나와 scr 이 (load "T") → 오류로 스크립트가 두 번째 도면에서 멈춤. 자동 시험은 시험용 경로(*bsrc*)를 써서 못 잡음
(defun ed:ESP:bsrcpath (/ h p)
  (cond
    (ed:ESP:*bsrc*)
    ((and (setq h (getenv "ED_TOOLS_HOME")) (setq p (findfile (strcat (vl-string-right-trim "\\/" h) "/Modules/Official/" ed:ESP:*bsrcfile*)))) p)
    ((findfile ed:ESP:*bsrcfile*))
    (T ed:ESP:*bsrcfile*))
)

;;; ---------- 시작 — 현재 도면에서 (ED_ESP 는 [플롯], 명령 함수의 UNDO 묶음 안) ----------
;;; S 모듈 대화창 상태 — 도면 목록은 S 의 "mlst" (모듈 공통 약속), 결과 파일 폴더는 고리 (ed:ESP:mresdir S)
;;;   (고리 bcur·bjkeys 에도 S 를 넘김. 인자는 0.1.12 와 같이 S 하나 — 시험 GSPB 가 이렇게 부름)
;;; → scr 경로 (명령이 끝난 뒤 SCRIPT 로 시작) / nil (스크립트로 열 도면 없음 — 여기서 끝냄)
(defun ed:ESP:blaunch (S / lst dir cur cname i ents rows curi rr c J k h scr src n kind cp cl kv oe)
  (setq lst (ed:ESP:g S "mlst") cur (ed:ESP:md-full (ed:ESP:md-act))
        cname (vl-filename-base (getvar "DWGNAME")) dir (ed:ESP:mresdir S) i 0)
  ;; 1. 나누기: 현재 도면 / 다른 탭 / 닫힌 파일 / 없음
  ;;    (검증 GSP-1) 닫힌 파일은 먼저 읽기 전용으로 열어 봄 — 열리지 않는 파일(손상 등)은 스크립트에서 뺌.
  ;;    빼지 않으면 scr 의 _.OPEN 에서 멈추고, 이어지는 줄이 시작 도면에서 돌 수 있음. 출력 전에 확인 (지침 9.2-9 순서)
  (foreach p lst
    (setq i (1+ i))
    (cond
      ((ed:ESP:md-same p cur) (setq curi i))
      ((ed:ESP:md-find p) (setq ents (cons (list i p "tab") ents)))
      ((findfile p)
        (if (setq oe (ed:ESP:bopenerr p))
          (setq rows (cons (list i p nil 0 nil nil oe) rows))
          (setq ents (cons (list i p "ga") ents))))
      (T (setq rows (cons (list i p nil 0 nil nil "파일 없음") rows)))))
  (setq ents (reverse ents))
  (ed:ESP:bclear)
  ;; 2. 현재 도면 먼저 — 모듈 고리 bcur (ED_ESP: 지금 엔진 그대로, 찾을 곳 설정대로, 장 사이 ESC 받음). 목록에 없어도 부름
  (setq rr (ed:ESP:bcur S (if curi cur)))
  (if curi (setq rows (cons (append (list curi cur "cur") rr) rows)))
  ;; 3. 다른 탭 도면은 저장된 파일의 사본 (Q11 A)
  (setq k 0)
  (foreach e ents
    (if (= (caddr e) "tab")
      (if (setq cp (ed:ESP:bcopy (cadr e)))
        (setq k (1+ k) c (cons (cons (strcat "c" (itoa k)) (car cp)) c)
              ents (subst (list (car e) (cadr e) "tab" (car cp) (cadr cp)) e ents))
        (setq rows (cons (list (car e) (cadr e) "tab" 0 nil nil "다른 탭에 열린 도면 - 저장된 파일의 사본을 만들지 못함") rows)
              ents (vl-remove e ents)))))
  (foreach r rows (ed:ESP:browadd (car r) (cdr r)))
  ;; 4. 설정 파일 (스크립트가 연 도면들이 읽음)
  (setq n (length ents) k 0
        src (ed:ESP:bsrcpath)
        J (list (cons "state" (if (> n 0) "run" "done")) (cons "n" (itoa n)) (cons "done" "0") (cons "total" (itoa (length lst)))
                (cons "time" (caddr (ed:ESP:md-now))) (cons "cur" cname) (cons "resdir" dir))
        ;; 모듈 키 (고리 bjkeys — ED_ESP: dev·med·ctb·file·ncopy) 다음 alert, 그다음 모듈 키 나머지 (ED_ESP: cfg.*)
        ;;  — 0.1.12 와 파일 안 줄 순서까지 같게: bjkeys 는 (앞 키들 . 뒤 키들) 을 돌려줌
        J (append J (car (setq kv (ed:ESP:bjkeys S))) (list (cons "alert" (if ed:ESP:*balert* "1" "0"))) (cdr kv)))
  (setq i 0)
  (foreach p lst (setq i (1+ i) J (append J (list (cons (strcat "p" (itoa i)) p)))))
  (foreach e ents
    (setq k (1+ k) J (append J (list (cons (strcat "s" (itoa k))
                                           (strcat (itoa (car e)) "|" (cond ((nth 3 e)) ((cadr e))) "|" (caddr e) "|" (if (nth 4 e) "1" "0")))))))
  (setq J (append J (reverse c)))
  (ed:ESP:bjwrite J)
  (if (= n 0)
    (progn (ed:ESP:bfinish nil) nil)
    (progn
      ;; 5. scr (ANSI — 한글 경로). 불러올 모듈(ED_ESP) 경로는 / 로 (LISP 글 안 \ 를 피함)
      (setq scr (ed:ESP:bpath ed:ESP:*bscr* ".scr") src (vl-string-translate "\\" "/" src) k 0)
      (if (setq h (open scr "w"))
        (progn
          ;; (0.1.11) 마지막 도면이 다른 탭의 사본이면 출력이 끝나도 그 사본이 열려 있어 지우지 못함 (관리자 시험 2026-11-05 17:02 —
          ;;  Fixture 에 _ED출력사본_1105.dwg 가 남음) → 정리용 빈 도면을 하나 더 열어 사본을 지우고 닫음
          ;; ★ (and …) 는 T/nil 만 돌려줌 — 경로가 필요하므로 if (0.1.11 첫 판 결함: cl = T → scr 이 _.OPEN 에서 끊김, 실제 흐름 시험 GR 17:14)
          (setq cl (if (and (= (caddr (last ents)) "tab") (nth 3 (last ents))) (ed:ESP:md-blank)))
          (foreach e ents
            (setq k (1+ k))
            (write-line "_.OPEN" h)
            (write-line (strcat "\"" (cond ((nth 3 e)) ((cadr e))) "\"") h)
            ;; load 둘째 인자 nil = 불러오지 못해도 오류 대신 nil (오류면 스크립트가 멈춤 — 0.1.10)
            (write-line (strcat "(if (not ed:ESP:batch) (load \"" src "\" nil))") h)
            (write-line (strcat "(if ed:ESP:batch (ed:ESP:batch " (itoa k) ") (princ \"\\n" ed:ESP:*btag* ed:ESP:*bmod*
                                " 를 불러오지 못해 이 도면은 " ed:ESP:*bverb* "하지 않았습니다\"))") h)
            (write-line (if (and (= k n) ed:ESP:*bquit* (not cl)) "_.QUIT" "_.CLOSE") h))
          (if cl
            (progn
              (write-line "_.OPEN" h)
              (write-line (strcat "\"" cl "\"") h)
              (write-line (strcat "(if (not ed:ESP:bclean) (load \"" src "\" nil))") h)
              (write-line "(if ed:ESP:bclean (ed:ESP:bclean))" h)
              (write-line (if ed:ESP:*bquit* "_.QUIT" "_.CLOSE") h)))
          (close h)
          (ed:c1:say (strcat ed:ESP:*btag* "목록 도면 " (itoa n) "개를 차례로 열어 " ed:ESP:*bverb* "합니다 (스크립트 - 도면이 열렸다 닫힘, 멈추려면 ESC)"))
          scr)
        (progn
          (ed:ESP:bjset "state" "done")
          (ed:c1:say (strcat ed:ESP:*btag* "스크립트 파일을 쓰지 못했습니다: " scr))
          nil))))
)

;;; ---------- 스크립트가 연 도면마다 (대화창 없음) ----------
;;; 설정 J 의 k 번째 스크립트 도면 → (목록번호 연경로 종류 임시폴더사본인가) / nil
(defun ed:ESP:bent (J k / v f)
  (if (setq v (ed:ESP:bjget J (strcat "s" (itoa k))))
    (progn (setq f (ed:ESP:split v "|")) (list (atoi (car f)) (cadr f) (caddr f) (= (cadddr f) "1"))))
)
;;; 스크립트가 연 k 번째 도면 하나: 모듈 고리 bstep → 다른 탭 사본이면 알림을 더함 → 기록 (경로 종류 장수 파일들 알림 실패까닭)
(defun ed:ESP:bdo (J k / e orig r)
  (setq e (ed:ESP:bent J k) orig (ed:ESP:bjget J (strcat "p" (itoa (car e)))))
  (setq r (ed:ESP:bstep J k e orig))
  (if (= (caddr e) "tab")
    (setq r (ed:ESP:setnth r 2 (ed:ESP:bnote ed:ESP:*btabnote*
                                         (ed:ESP:bnote (if (cadddr e) "사본을 임시 폴더에 만듦 - 상대 경로 외부참조는 빠질 수 있음") (nth 2 r))))))
  (append (list orig (caddr e)) r)
)
;;; scr 이 부름: k 번째 도면 처리(ED_ESP 출력) → 기록 → (마지막이면) 끝 보고·알림 창
(defun ed:ESP:batch (k / J e push r here)
  (setq J (ed:ESP:bjread) e (ed:ESP:bent J k))
  ;; (검증 GSP-1) 지금 열린 도면이 k 번째 도면인가 — 아니면(그 도면 OPEN 이 실패해 다른 도면에서 이어짐) 처리하지 않음
  (setq here (and e (ed:ESP:md-same (cadr e) (ed:ESP:md-full (ed:ESP:md-act)))))
  (setq push (and acad-push-dbmod acad-pop-dbmod))
  (if push (acad-push-dbmod))
  (setq r (cond ((null e) "설정 파일에 이 도면이 없음")
                ((not here) "이 도면이 열리지 않아 처리하지 않음 (지금 열린 도면이 다른 도면)")
                (T (vl-catch-all-apply 'ed:ESP:bdo (list J k)))))
  ;; 모듈 고리 breset (ED_ESP: 플롯 설정·공간 되돌림, 여러 도면 값 비움)
  (ed:ESP:breset)
  (if push (acad-pop-dbmod))
  (if e
    (ed:ESP:browadd (car e)
      (cond ((vl-catch-all-error-p r)
              (list (ed:ESP:bjget J (strcat "p" (itoa (car e)))) (caddr e) 0 nil nil (strcat "오류 - " (vl-catch-all-error-message r))))
            ((= (type r) 'STR) (list (ed:ESP:bjget J (strcat "p" (itoa (car e)))) (caddr e) 0 nil nil r))
            (T r))))
  (ed:ESP:bjset "done" (itoa k))
  (if (>= k (atoi (cond ((ed:ESP:bjget J "n")) ("0"))))
    (if (vl-catch-all-error-p (setq r (vl-catch-all-apply 'ed:ESP:bfinish (list T))))
      (ed:c1:say (strcat ed:ESP:*btag* "결과를 정리하지 못했습니다: " (vl-catch-all-error-message r)))))
  (princ)
)

;;; ---------- 끝 보고 ----------
;;; 결과 기록 → 목록 순 기록들 (기록 없는 도면은 why 로)
(defun ed:ESP:brows (J why / rs i p out x)
  (setq rs (ed:ESP:browsread) i 0)
  (while (setq p (ed:ESP:bjget J (strcat "p" (itoa (setq i (1+ i))))))
    (setq out (cons (if (setq x (assoc i rs)) (cdr x) (list p nil 0 nil nil why)) out)))
  (reverse out)
)
;;; 결과 파일을 만들 까닭이 있는가 — 실패한 도면 또는 조용한 알림 말고 다른 알림이 있는 도면 (0.1.11)
;;;  (7-4c J2, 2026-11-06) 알림은 " / " 로 이어 붙인 한 줄 → 조각마다 봄 (bloud). 조용한 알림 = *btabnote* 와 같은 조각,
;;;  또는 모듈 정의 *bquiet* 의 머리글로 시작하는 조각. 알림 창·명령창에는 조용한 알림도 그대로 보임
(defun ed:ESP:bloud (s)
  (vl-some '(lambda (x) (not (or (= x ed:ESP:*btabnote*) (vl-some '(lambda (q) (= (substr x 1 (strlen q)) q)) ed:ESP:*bquiet*))))
           (ed:ESP:split s " / "))
)
(defun ed:ESP:bneed (rows)
  (vl-some '(lambda (r) (or (nth 5 r) (and (nth 4 r) (ed:ESP:bloud (nth 4 r))))) rows)
)
;;; 알림 창에 넣을 알림 줄 (앞에서 m 개, 결과 파일이 없을 때도 무엇이었는지 보이게 — 0.1.11)
(defun ed:ESP:bnotes (rows m / out k)
  (setq out "" k 0)
  (foreach r rows
    (if (and (nth 4 r) (< k m))
      (setq k (1+ k) out (strcat out "\n· " (ed:ESP:md-fname (car r)) ": " (nth 4 r)))))
  (if (= out "") "" (strcat "\n" out))
)
;;; 정리용 빈 도면에서 부름: 남은 다른 탭 사본을 지움 (0.1.11 — 마지막 도면이 사본일 때)
(defun ed:ESP:bclean (/ J)
  (setq J (ed:ESP:bjread))
  (ed:ESP:bputcopies J (ed:ESP:bdelcopies J))
  (princ)
)
;;; 끝: 결과 파일 + 명령창 요약 (+ win = T 이면 알림 창 — 설정 alert=1 일 때) + 사본 지우기 → 결과 파일 경로 / nil
(defun ed:ESP:bfinish (win / J rows dir rp tl i msg need)
  (setq J (ed:ESP:bjread) rows (ed:ESP:brows J (strcat ed:ESP:*bverb* " 기록 없음 (그 도면에서 " ed:ESP:*bmod* " 가 실행되지 않음)"))
        dir (ed:ESP:bjget J "resdir"))
  (ed:c1:say (ed:ESP:md-sumline ed:ESP:*bmod* ed:ESP:*bverb* rows))
  (setq i 0)
  (foreach r rows
    (setq i (1+ i))
    (if (nth 4 r) (ed:c1:say (strcat "  " (itoa i) ". " (ed:ESP:md-fname (car r)) " 알림: " (nth 4 r))))
    (if (nth 5 r) (ed:c1:say (strcat "  " (itoa i) ". " (ed:ESP:md-fname (car r)) " 실패: " (nth 5 r)))))
  ;; (0.1.11, 관리자 결정 2026-11-05 17:04) 결과 파일은 실패·알림이 있을 때만 (다른 탭 안내·*bquiet* 알림만 있으면 만들지 않음 — 7-4c J2). 멈춘 작업(bcheck)은 늘 만듦
  (setq need (ed:ESP:bneed rows)
        rp (if need (ed:ESP:md-report dir (strcat ed:ESP:*bverb* "결과") (strcat ed:ESP:*btag* "여러 도면 " ed:ESP:*bverb* " 결과") ed:ESP:*bverb* rows)))
  (ed:c1:say (cond (rp (strcat "  결과 파일: " rp)) (need (strcat "  결과 파일을 쓰지 못했습니다: " dir))
                   (T "  실패·알림이 없어 결과 파일은 만들지 않았습니다")))
  (ed:ESP:bputcopies (ed:c1:cfg-set (ed:c1:cfg-set J "state" "done") "result" (if rp rp "")) (ed:ESP:bdelcopies J))
  (setq tl (ed:ESP:md-tally rows)
        msg (strcat ed:ESP:*bmod* " 여러 도면 " ed:ESP:*bverb* "이 끝났습니다.\n\n"
                    "도면 " (itoa (car tl)) "개 / " (itoa (cadr tl)) "장 " ed:ESP:*bverb*
                    (if (> (nth 2 tl) 0) (strcat " / 실패 " (itoa (nth 2 tl)) "개 도면") "")
                    (if (> (nth 3 tl) 0) (strcat " / 알림 " (itoa (nth 3 tl)) "개 도면") "")
                    (if (nth 4 tl) (strcat "\n첫 실패: " (ed:ESP:md-fname (car (nth 4 tl))) " - " (nth 5 (nth 4 tl))) "")
                    (ed:ESP:bnotes rows 3)
                    (cond (rp (strcat "\n\n결과 파일:\n" rp)) (need "\n\n결과 파일을 쓰지 못했습니다") (T ""))
                    (if win "\n\n[확인]을 누르면 이 도면을 닫고 처음 도면으로 돌아갑니다." "")))
  (setq ed:ESP:*blast* msg)
  (if (and win (= (ed:ESP:bjget J "alert") "1")) (alert msg))
  rp
)
(setq ed:ESP:*blast* nil)
;;; 모듈 명령(ED_ESP)을 시작할 때: 지난 여러 도면 작업(출력)이 멈춘 채 남았으면 알림 + 그때까지의 결과 파일, 남은 사본 지우기
(defun ed:ESP:bcheck (/ J k n rows rp e nm)
  (setq J (ed:ESP:bjread))
  (cond
    ((null J) nil)
    ((= (ed:ESP:bjget J "state") "run")
      (setq k (atoi (cond ((ed:ESP:bjget J "done")) ("0"))) n (atoi (cond ((ed:ESP:bjget J "n")) ("0")))
            e (ed:ESP:bent J (1+ k)) nm (if e (ed:ESP:md-fname (ed:ESP:bjget J (strcat "p" (itoa (car e))))) "?")
            rows (ed:ESP:brows J "멈춤 - 하지 않음")
            rp (ed:ESP:md-report (ed:ESP:bjget J "resdir") (strcat ed:ESP:*bverb* "결과") (strcat ed:ESP:*btag* "여러 도면 " ed:ESP:*bverb* " 결과 (멈춤)") ed:ESP:*bverb* rows))
      (ed:ESP:bputcopies (ed:c1:cfg-set (ed:c1:cfg-set J "state" "done") "result" (if rp rp "")) (ed:ESP:bdelcopies J))
      (ed:c1:say (strcat ed:ESP:*btag* "지난 여러 도면 " ed:ESP:*bverb* "(" (ed:ESP:bjget J "time") ")이 " (itoa (1+ k)) "번째 스크립트 도면(" nm ")에서 멈췄습니다."))
      (ed:c1:say (ed:ESP:md-sumline ed:ESP:*bmod* ed:ESP:*bverb* rows))
      (if rp (ed:c1:say (strcat "  결과 파일: " rp)))
      (setq ed:ESP:*blast* (strcat "지난 여러 도면 " ed:ESP:*bverb* "(" (ed:ESP:bjget J "time") ")이 끝나지 않았습니다.\n\n"
                                 (itoa k) "/" (itoa n) "개 도면을 " ed:ESP:*bverb* "한 뒤 " nm " 에서 멈췄습니다 (ESC 등).\n"
                                 "이미 만든 장은 그대로입니다.\n\n"
                                 "그 도면이 아직 열려 있으면 저장하지 말고 닫으세요.\n\n"
                                 "결과 파일:\n" (if rp rp "(쓰지 못함)")))
      (if ed:ESP:*balert* (alert ed:ESP:*blast*)))
    (T (if (vl-some '(lambda (x) (wcmatch (car x) "c#*")) J) (ed:ESP:bputcopies J (ed:ESP:bdelcopies J)))))
  (princ)
)
;;; ---------- [여러 도면 PB 끝] ----------

;;; ---------- ED_ESP 다중 플롯 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 2.2 GSP·6장 (결정 G7-D1: Q-GSP1~3, Q-ROT), 사전 시험 G7P (G7-D3)
;;;  · 등록한 도곽(ED_SHEET)을 찾아 도곽마다 한 장씩 플롯 (PDF 등 파일 / 장치)
;;;  · 장치·용지·플롯 스타일의 처음 값 = 지금 공간에 저장된 플롯 설정 (기억하지 않음 — 도면마다 다름)
;;;  · 축척: 도곽 축척 그대로(기본) / 용지에 맞춤 / 고정 1:N.  용지: 지정 용지 / 도곽 크기에 맞는 용지
;;;  · 선종류 축척(선택, 기본 끔): 모형 도곽마다 LTSCALE = 도곽 축척 × 배수, 끝나면 원래 값 (Q-GSP3)
;;;  · 파일 이름 틀 {번호}_{도면명} — 금지 문자만 지움. 같은 이름: 번호 붙임(기본) / 덮어쓰기
;;;  · PDF 합치기는 LISP 로 할 수 없음 (사전 시험 S9 — Q-GSP2) → (0.3.0) 보조 PowerShell 로 병합 [PDF 병합 PM] (관리자 2026-11-30)
;;;  · (0.1.8, 7-4b) 여러 도면 출력 — [대상 도면: 현재 도면 / 도면 목록] (결정 Q2, 처음 값 현재 도면 — 이번 실행만)
;;;    근거: 관리자 기록 ED_7-4_다중도면_설계_2026-11-05.md 4장, 관리자 기록 ED_7-4a_사전시험결과_2026-11-05.md 4장·8.4,
;;;          관리자 기록 ED_7-4b_결과_2026-11-05.md 4장·8장 (스크립트 방식 — 결정 Q10 A, Q11 A, Q12 A)
;;;    목록 순 → 도면 안은 지금 순서 설정 (Q4). 현재 도면은 찾을 곳 설정대로, 목록의 다른 도면은 모형 + 모든 배치
;;;    (스크립트로 실제로 열어 출력하므로 배치 도곽도 출력됨 — Q8 제약이 없어짐, 8.1 P4)
;;;    출력 전 미리 읽기 (Q5, 기본 켬 — 기억함): 목록 도면을 읽기 전용으로 열어 장 수·열기 실패를 표로 (읽기는 정확 — 7-4b M3)
;;;    출력은 [여러 도면 PB] 블록 (스크립트 — 0.1.13 부터 모듈 공통, 출력 부분은 아래 고리 함수). 결과: 마지막 도면의 알림 창 + 명령창 요약 + 결과 파일 (Q6·Q12)
;;;    이름 틀 {원본} = 그 도곽이 든 도면 이름, {도면} = ED_ESP 를 시작한 도면 이름. 폴더 빈 칸 = 그 도면의 폴더
;;;    ESC: 현재 도면은 장 사이, 목록 도면은 도면 사이(스크립트 줄)에서 받음 — 멈추면 다음 ED_ESP 실행 때 알림
;;;  설정 ED_ESP.txt (기억함 — 대화창에서 매번 봄): smode k/f/x, fsc 고정 축척, pap s/a, lts 0/1, ltm 배수,
;;;       dir 폴더(빈 칸 = 도면 폴더), name 이름 틀, dup n/o, nsp 1/0 파일 이름 공백 제거 (0.2.0, 기본 0), srt p 위치순 / n 번호순 / r 역순,
;;;       tgt a 모든 도곽 / s 선택한 도곽만, sp a 모형+모든 배치 / c 지금 공간, pre 1/0 도면 목록 출력 전 미리 읽기
;;;       (0.1.18) pdev 플로터, pmed 용지(정식 이름), pctb 플롯 스타일("" 없음), pfile 1/0 파일로 저장 — [플롯] 때 기억.
;;;       pdev 가 빈 칸이거나 이 PC 장치 목록에 없으면 지금 공간 설정. 용지가 그 장치에 없으면 장치 처음 용지(load-dev), 스타일이 없으면 지금 공간 스타일
;;;       (0.3.0) mrg 1/0 PDF 한 파일로 병합 (기본 0), mfile 병합 파일 위치 칸 (빈 칸 = 출력 폴더\도면이름_병합.pdf) — [PDF 병합 PM]
;;;  이번 실행만: 매수(1), 대상 도면(현재 도면)
;;;  도면 목록은 공유 설정 ED_DOCS.txt (도면 목록 창 [확인] 때 기억 — MD 블록)
(setq ed:ESP:*defaults* '(("smode" . "k") ("fsc" . "100") ("pap" . "s") ("lts" . "0") ("ltm" . "1") ("dir" . "")
                       ("name" . "{번호}_{도면명}") ("dup" . "n") ("nsp" . "0") ("srt" . "p") ("tgt" . "a") ("sp" . "a") ("pre" . "1")
                       ("pdev" . "") ("pmed" . "") ("pctb" . "") ("pfile" . "") ("mrg" . "0") ("mfile" . "")))
(setq ed:ESP:*rules* '(("smode" "k" "f" "x") ("pap" "s" "a") ("lts" "0" "1") ("dup" "n" "o") ("nsp" "0" "1") ("srt" "p" "n" "r")
                    ("tgt" "a" "s") ("sp" "a" "c") ("pre" "1" "0") ("mrg" "0" "1")))
;;; 대화창 라디오 단추 키의 머리 (키 = 머리 + 값)
(setq ed:ESP:*radio* '(("smode" . "s") ("pap" . "p") ("dup" . "d") ("srt" . "r") ("tgt" . "t") ("sp" . "sp")))
(setq ed:ESP:*tmp* nil)
;;; 출력 폴더가 없을 때 안내 머리 (0.1.9 — 이 글로 시작하는 안내는 막지 않음: 출력 목록을 그리고 [플롯] 때 폴더를 만듦)
(setq ed:ESP:*nodir* "출력 폴더가 없습니다: ")
;;; (0.3.0) 출력 폴더 [찾기...] 저장 창의 파일 이름 칸에 미리 넣는 이름 (폴더만 쓰고 파일은 만들지 않음)
(setq ed:ESP:*dirpick* "이 폴더 선택")
;;; 여러 도면 미리 읽기 (0.1.8) — 도면 목록 사슬의 fn 이 쓰는 값 (*error* 도 씀):
;;;  *mS* 대화창 상태, *mreg* 도곽 등록 (sh-load), *mpre* 미리 읽기 모음, *mrun* nil / "pre" 미리 읽기 중
(setq ed:ESP:*mS* nil ed:ESP:*mreg* nil ed:ESP:*mpre* nil ed:ESP:*mrun* nil)
;;; [여러 도면 PB] 모듈 정의 (0.1.13 — PB 는 모듈 공통, ED_SDW 는 "ED_SDW"·"분할") → 파일 이름 ED_ESP_batch.txt 등·사본 머리 _ED출력사본_
(setq ed:ESP:*bmod* "ED_ESP" ed:ESP:*bverb* "출력")
;;; 다른 탭 도면 안내 (0.1.11 — 이 안내만 있는 도면은 결과 파일을 만드는 까닭이 되지 않음: 매번 나오는 정보)
(setq ed:ESP:*btabnote* "다른 탭에 열린 도면 - 저장된 파일로 출력함 (저장 안 한 변경은 빠짐)")
;;; 결과 파일을 만드는 까닭이 아닌 알림의 머리글 (0.1.15, PB bneed — 0.2.x 까지 없음)
;;;  (0.3.0) PDF 병합 성공 안내 (마지막 도면의 알림에 붙음 — 매번 나오는 정보). 병합 실패는 'PDF 병합 실패' 라 결과 파일을 만듦
(setq ed:ESP:*bquiet* '("PDF 병합 완료"))
(ed:ESP:bnames)

(defun ed:ESP:fix (cfg / v)
  (foreach k ed:ESP:*rules*
    (if (not (member (ed:c1:cfg-get cfg (car k)) (cdr k))) (setq cfg (ed:c1:cfg-set cfg (car k) (cadr k)))))
  (foreach k '(("fsc" . "100") ("ltm" . "1"))
    (setq v (ed:ESP:num (ed:c1:cfg-get cfg (car k))))
    (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg (car k) (cdr k)))))
  (if (= (vl-string-trim " " (ed:c1:cfg-get cfg "name")) "") (setq cfg (ed:c1:cfg-set cfg "name" "{번호}_{도면명}")))
  cfg
)

;;; ---------- 대화창 ----------
(setq ed:ESP:*dcl*
  '("ed_esp : dialog {"
    "  label = \"다중 플롯 (ED_ESP)\";"
    "  : boxed_row {"
    "    label = \"대상 도면\";"
    "    : radio_row {"
    "      key = \"dtg\";"
    "      : radio_button { key = \"dc\"; label = \"현재 도면\"; }"
    "      : radio_button { key = \"dl\"; label = \"파일 선택\"; }"
    "    }"
    "    : button { key = \"mdl\"; label = \"파일 목록...\"; width = 14; fixed_width = true; }"
    "    : toggle { key = \"pre\"; label = \"출력 전 미리 읽기\"; }"
    "    : text { key = \"mdn\"; width = 44; }"
    "  }"
    "  : boxed_column {"
    "    label = \"출력 장치 (처음 값 = 지난번 출력 장치, 처음이면 지금 공간의 플롯 설정)\";"
    "    : popup_list { key = \"dev\"; label = \"플로터\"; width = 72; }"
    "    : popup_list { key = \"med\"; label = \"용지\"; width = 72; }"
    "    : popup_list { key = \"ctb\"; label = \"플롯 스타일\"; width = 72; }"
    "    : radio_row {"
    "      key = \"pap\";"
    "      : radio_button { key = \"ps\"; label = \"지정 용지\"; }"
    "      : radio_button { key = \"pa\"; label = \"도곽 크기에 맞는 용지 (A1 도곽 → A1, 같은 계열)\"; }"
    "    }"
    "    : row {"
    "      : toggle { key = \"file\"; label = \"파일로 저장 (PDF 등)\"; }"
    "      : edit_box { key = \"ncopy\"; label = \"매수 (장치로 보낼 때)\"; edit_width = 3; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"축척\";"
    "    : row {"
    "      : radio_row {"
    "        key = \"smode\";"
    "        : radio_button { key = \"sk\"; label = \"도곽 축척 그대로\"; }"
    "        : radio_button { key = \"sf\"; label = \"용지에 맞춤\"; }"
    "        : radio_button { key = \"sx\"; label = \"고정  1 :\"; }"
    "      }"
    "      : edit_box { key = \"fsc\"; edit_width = 6; }"
    "    }"
    "    : row {"
    "      : toggle { key = \"lts\"; label = \"모형 도곽마다 선종류 축척 LTSCALE = 도곽 축척 ×\"; }"
    "      : edit_box { key = \"ltm\"; edit_width = 5; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"파일\";"
    "    : row {"
    "      : edit_box { key = \"dir\"; label = \"출력 폴더 (빈 칸 = 도면 폴더)\"; edit_width = 52; }"
    "      : button { key = \"dirb\"; label = \"찾기...\"; width = 10; fixed_width = true; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"name\"; label = \"이름\"; edit_width = 28; }"
    "      : toggle { key = \"nsp\"; label = \"공백 제거\"; }"
    "      : text { label = \"{번호} {도면명} {기타1}~{기타4} {도면} {원본} {순번}\"; }"
    "    }"
    "    : radio_row {"
    "      key = \"dup\";"
    "      : radio_button { key = \"dn\"; label = \"같은 이름 파일이 있으면 번호 붙임 (1)\"; }"
    "      : radio_button { key = \"do\"; label = \"덮어쓰기\"; }"
    "    }"
    "    : row {"
    "      : toggle { key = \"mrg\"; label = \"PDF 한 파일로 병합 (병합한 뒤 개별 PDF 는 지움)\"; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"mfile\"; label = \"병합 파일 위치\"; edit_width = 52; }"
    "      : button { key = \"mfb\"; label = \"찾기...\"; width = 10; fixed_width = true; }"
    "    }"
    "    : text { key = \"mfh\"; width = 100; }"
    "  }"
    "  : row {"
    "    : boxed_radio_row {"
    "      key = \"srt\"; label = \"순서\";"
    "      : radio_button { key = \"rp\"; label = \"위치순\"; }"
    "      : radio_button { key = \"rn\"; label = \"번호순\"; }"
    "      : radio_button { key = \"rr\"; label = \"역순\"; }"
    "    }"
    "    : boxed_radio_row {"
    "      key = \"tgt\"; label = \"대상\";"
    "      : radio_button { key = \"ta\"; label = \"모든 도곽\"; }"
    "      : radio_button { key = \"ts\"; label = \"선택한 도곽만\"; }"
    "    }"
    "    : button { key = \"pick\"; label = \"도곽 선택...\"; width = 14; fixed_width = true; }"
    "    : boxed_radio_row {"
    "      key = \"sp\"; label = \"찾을 곳\";"
    "      : radio_button { key = \"spa\"; label = \"모형 + 모든 배치\"; }"
    "      : radio_button { key = \"spc\"; label = \"지금 공간만\"; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"출력 목록 (번호 도면명 [공간 도곽 축척] → 파일 이름 방향,  ■ = 목록 도면)\";"
    "    : list_box { key = \"pv\"; height = 12; width = 100; }"
    "    : text { key = \"sum\"; width = 100; }"
    "  }"
    "  : text { key = \"msg\"; width = 100; }"
    "  : row {"
    "    : button { key = \"reg\"; label = \"도곽 등록...\"; }"
    "    : button { key = \"prev\"; label = \"선택도면 미리보기...\"; }"
    "    : button { key = \"ok\"; label = \"플롯\"; is_default = true; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
;;; 목록 상자·내림 목록의 선택한 번호 → 값 / nil
(defun ed:ESP:pick-of (key lst / v) (setq v (get_tile key)) (if (and v (wcmatch v "#*")) (ed:ESP:at lst (atoi v))))
(defun ed:ESP:dlg-read (S / cfg v D)
  (setq cfg (ed:ESP:g S "cfg") D (ed:ESP:g S "D"))
  (foreach r ed:ESP:*radio*
    (setq v (get_tile (car r)))
    (if (and (> (strlen v) (strlen (cdr r))) (= (substr v 1 (strlen (cdr r))) (cdr r))
             (member (substr v (1+ (strlen (cdr r)))) (cdr (assoc (car r) ed:ESP:*rules*))))
      (setq cfg (ed:c1:cfg-set cfg (car r) (substr v (1+ (strlen (cdr r))))))))
  (foreach k '("fsc" "ltm" "dir" "name" "mfile") (setq cfg (ed:c1:cfg-set cfg k (get_tile k))))
  (setq cfg (ed:c1:cfg-set cfg "lts" (if (= (get_tile "lts") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "mrg" (if (= (get_tile "mrg") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "nsp" (if (= (get_tile "nsp") "1") "1" "0"))
        cfg (ed:c1:cfg-set cfg "pre" (if (= (get_tile "pre") "1") "1" "0"))
        S (ed:c1:cfg-set S "dtg" (if (= (get_tile "dtg") "dl") "l" "c"))
        S (ed:c1:cfg-set S "file" (if (= (get_tile "file") "1") "1" "0"))
        S (ed:c1:cfg-set S "ncopy" (get_tile "ncopy")))
  (if (setq v (ed:ESP:pick-of "dev" (car D))) (setq S (ed:c1:cfg-set S "dev" v)))
  (if (setq v (ed:ESP:pick-of "med" (mapcar 'car (nth 1 D)))) (setq S (ed:c1:cfg-set S "med" v)))
  (if (setq v (ed:ESP:pick-of "ctb" (cons "" (nth 2 D)))) (setq S (ed:c1:cfg-set S "ctb" v)))
  (ed:c1:cfg-set S "cfg" cfg)
)
;;; 입력 검사 → 안내 문자열 / nil
(defun ed:ESP:check (S / cfg D v)
  (setq cfg (ed:ESP:g S "cfg") D (ed:ESP:g S "D"))
  (cond
    ((and (ed:ESP:mlist-p S) (null (ed:ESP:g S "mlst"))) "도면 목록이 비었습니다 - [파일 목록...] 으로 도면을 넣으세요.")
    ((null (nth 1 D)) "이 플로터는 용지 목록이 없습니다 - 다른 플로터를 선택하세요.")
    ((and (= (ed:c1:cfg-get cfg "smode") "x") (not (and (setq v (ed:ESP:num (ed:c1:cfg-get cfg "fsc"))) (> v 0))))
      "고정 축척은 0보다 큰 숫자로 적으세요.")
    ((and (= (ed:c1:cfg-get cfg "lts") "1") (not (and (setq v (ed:ESP:num (ed:c1:cfg-get cfg "ltm"))) (> v 0))))
      "선종류 축척 배수는 0보다 큰 숫자로 적으세요.")
    ((and (= (ed:ESP:g S "file") "1") (not (ed:ESP:dir-ok (ed:ESP:outdir cfg))))
      (strcat ed:ESP:*nodir* (ed:ESP:outdir cfg) " - [플롯] 하면 이 폴더를 만듭니다 (경로가 맞는지 확인하세요)"))
    ((and (/= (ed:ESP:g S "file") "1")
          (not (and (setq v (ed:ESP:num (ed:ESP:g S "ncopy"))) (= v (fix v)) (>= v 1) (<= v 99))))
      "매수는 1~99 로 적으세요.")
    (T nil))
)
;;; 대상 도곽 (선택한 도곽만이면 선택한 것만) → 출력 순서대로
(defun ed:ESP:targets (S / cfg fl sel)
  (setq cfg (ed:ESP:g S "cfg") fl (ed:ESP:g S "fl") sel (ed:ESP:g S "sel"))
  (if (= (ed:c1:cfg-get cfg "tgt") "s") (setq fl (vl-remove-if-not '(lambda (fr) (member (nth 1 fr) sel)) fl)))
  (cond ((= (ed:c1:cfg-get cfg "srt") "n") (ed:ESP:nsort fl)) ((= (ed:c1:cfg-get cfg "srt") "r") (reverse fl)) (T fl))
)
(defun ed:ESP:render (S / cfg D er hard pl fl file sm pvi lm mv pdf mg)
  (setq cfg (ed:ESP:g S "cfg") D (ed:ESP:g S "D") file (= (ed:ESP:g S "file") "1") lm (ed:ESP:mlist-p S)
        sm (ed:c1:cfg-get cfg "smode") pdf (and file (ed:ESP:g S "dev") (= (ed:ESP:ext (ed:ESP:g S "dev")) ".pdf"))
        mg (ed:ESP:mg-on cfg file (ed:ESP:g S "dev")))
  (ed:ESP:set-list "dev" (car D) (ed:ESP:idx (ed:ESP:g S "dev") (car D)))
  (ed:ESP:set-list "med" (mapcar 'cadr (nth 1 D)) (ed:ESP:idx (nth 3 D) (mapcar 'car (nth 1 D))))
  (ed:ESP:set-list "ctb" (cons "(없음)" (nth 2 D)) (ed:ESP:idx (ed:ESP:g S "ctb") (cons "" (nth 2 D))))
  (foreach r ed:ESP:*radio* (set_tile (car r) (strcat (cdr r) (ed:c1:cfg-get cfg (car r)))))
  (foreach k '("fsc" "ltm" "dir" "name" "lts" "pre" "nsp" "mrg" "mfile") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "dtg" (if lm "dl" "dc"))
  (set_tile "mdn" (strcat "목록 " (itoa (length (ed:ESP:g S "mlst"))) "개 도면 · 차례로 열어 출력 (스크립트)"))
  (set_tile "file" (ed:ESP:g S "file"))
  (set_tile "ncopy" (ed:ESP:g S "ncopy"))
  (mode_tile "fsc" (if (= sm "x") 0 1))
  (mode_tile "ltm" (if (= (ed:c1:cfg-get cfg "lts") "1") 0 1))
  (mode_tile "ncopy" (if file 1 0))
  (foreach k '("dir" "dirb" "name" "nsp" "dup") (mode_tile k (if file 0 1)))
  ;; (0.3.0) PDF 병합: 파일로 저장 + PDF 장치일 때만, 병합 파일 칸은 병합을 켰을 때만
  (mode_tile "mrg" (if pdf 0 1))
  (foreach k '("mfile" "mfb") (mode_tile k (if mg 0 1)))
  ;; 병합 파일 위치 칸 아래 안내: 실제로 저장될 곳 (칸이 비면 처음 값 규칙도) — 관리자 2026-11-30 '설명이 바로 이해되지 않음'
  (set_tile "mfh" (ed:ESP:mg-hint cfg mg))
  (mode_tile "tgt" (if lm 1 0))
  (mode_tile "pick" (if (and (not lm) (= (ed:c1:cfg-get cfg "tgt") "s")) 0 1))
  ;; (0.1.9) 출력 폴더가 없어도 출력 목록은 보이고 [플롯] 때 폴더를 만듦 (관리자 시험·결정 2026-11-05 16:32·16:36 — 목록이 비어 까닭을 알기 어려웠음)
  (setq er (ed:ESP:check S) hard (and er (not (wcmatch er (strcat ed:ESP:*nodir* "*")))))
  (cond
    (hard (setq pl (list nil nil 0)) (ed:ESP:set-list "pv" nil nil))
    (lm
      ;; 도면 목록: 도면마다 머리 줄(■) + 장 줄 — 출력 계획은 미리 읽기 결과로 (도면을 열지 않음)
      (setq mv (ed:ESP:mview S) pl (list (if (nth 4 mv) '(T)) (car mv) (caddr mv)))
      (ed:ESP:set-list "pv" (car mv) nil))
    (T
      (setq fl (ed:ESP:targets S) pl (ed:ESP:plan fl cfg D file (ed:ESP:g S "dev")) pvi (ed:ESP:g S "pvi"))
      (ed:ESP:set-list "pv" (cadr pl) (if (and pvi (wcmatch pvi "#*") (< (atoi pvi) (length (cadr pl)))) pvi))))
  (set_tile "sum"
    (if lm
      (strcat (if mv (nth 3 mv) "") (if file (strcat " / 폴더 " (if (= (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")) "") "각 도면 폴더" (ed:ESP:outdir cfg))) ""))
      (strcat "도곽 " (itoa (length fl)) "개"
              (if (= (ed:c1:cfg-get cfg "tgt") "s") (strcat " (선택한 것 " (itoa (length (ed:ESP:g S "sel"))) ")") "")
              (if (> (caddr pl) 0) (strcat " / 경고 " (itoa (caddr pl)) "장 (※ 줄 확인)") "")
              (if (> (ed:ESP:g S "rot") 0) (strcat " / 회전 도곽(0·90·180·270° 아님) " (itoa (ed:ESP:g S "rot")) "개 뺌") "")
              (if file (strcat " / 폴더 " (ed:ESP:outdir cfg)) ""))))
  (set_tile "msg" (cond (er) ((ed:ESP:g S "msg")) ("")))
  (mode_tile "ok" (if (and (null hard) (car pl)) 0 1))
  (mode_tile "prev" (if (and (null hard) (car pl) (not lm)) 0 1))
  (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "jobs" (car pl)) "err" (if er er "")) "herr" (if hard er ""))
)
(defun ed:ESP:on1 (key S) (ed:ESP:render (ed:c1:cfg-set (ed:ESP:dlg-read S) "msg" "")))
(defun ed:ESP:on (key S / r)
  (setq r (vl-catch-all-apply 'ed:ESP:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      (ed:c1:cfg-set S "err" "x"))
    r)
)
;;; 대화창 한 번 → (상태 S)  1 플롯, 0 취소, 2 도곽 선택, 3 도곽 등록, 4 폴더 찾기, 5 찾을 곳 바뀜,
;;;  6 미리보기, 7 플로터·용지 바뀜 (장치 정보 다시 읽기), 8 도면 목록 창, 9 대상 도면·미리 읽기 바뀜 (창 밖에서 미리 읽기),
;;;  10 병합 파일 찾기 (0.3.0)
(defun ed:ESP:dialog (S / id st)
  (setq st 0 ed:ESP:*tmp* (ed:c1:dcl-write ed:ESP:*dcl*))
  (if ed:ESP:*tmp*
    (progn
      (setq id (load_dialog ed:ESP:*tmp*))
      (if (and (>= id 0) (new_dialog "ed_esp" id))
        (progn
          (setq S (ed:ESP:render S))
          (foreach k '("ctb" "pap" "file" "ncopy" "smode" "fsc" "lts" "ltm" "dir" "name" "nsp" "dup" "srt" "tgt" "mrg" "mfile")
            (action_tile k (strcat "(setq S (ed:ESP:on \"" k "\" S))")))
          (action_tile "pv" "(setq S (ed:c1:cfg-set S \"pvi\" $value))")
          (action_tile "dev" "(setq S (ed:ESP:on \"dev\" S)) (done_dialog 7)")
          (action_tile "med" "(setq S (ed:ESP:on \"med\" S)) (done_dialog 7)")
          (action_tile "sp" "(setq S (ed:ESP:on \"sp\" S)) (done_dialog 5)")
          (action_tile "dtg" "(setq S (ed:ESP:on \"dtg\" S)) (done_dialog 9)")
          (action_tile "pre" "(setq S (ed:ESP:on \"pre\" S)) (done_dialog 9)")
          (action_tile "mdl" "(setq S (ed:ESP:on \"mdl\" S)) (done_dialog 8)")
          (action_tile "pick" "(setq S (ed:ESP:on \"pick\" S)) (done_dialog 2)")
          (action_tile "reg" "(setq S (ed:ESP:on \"reg\" S)) (done_dialog 3)")
          (action_tile "dirb" "(setq S (ed:ESP:on \"dirb\" S)) (done_dialog 4)")
          (action_tile "mfb" "(setq S (ed:ESP:on \"mfb\" S)) (done_dialog 10)")
          (action_tile "prev" "(setq S (ed:ESP:on \"prev\" S)) (if (and (= (ed:ESP:g S \"herr\") \"\") (ed:ESP:g S \"jobs\")) (done_dialog 6))")
          (action_tile "ok" "(setq S (ed:ESP:on \"ok\" S)) (if (and (= (ed:ESP:g S \"herr\") \"\") (ed:ESP:g S \"jobs\")) (done_dialog 1))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED_ESP] 대화창을 열 수 없습니다.")))))
  (setq ed:ESP:*tmp* (ed:c1:dcl-delete ed:ESP:*tmp*))
  (list st S)
)

;;; ---------- 여러 도면 — 목록·미리 읽기 (0.1.8, 7-4b) ----------
;;; 대상이 도면 목록인가
(defun ed:ESP:mlist-p (S) (= (ed:ESP:g S "dtg") "l"))
;;; 도면 안 순서 (Q4 — 위치순은 찾은 순서 그대로, 번호순, 역순)
(defun ed:ESP:msort (fl cfg)
  (cond ((= (ed:c1:cfg-get cfg "srt") "n") (ed:ESP:nsort fl)) ((= (ed:c1:cfg-get cfg "srt") "r") (reverse fl)) (T fl))
)
;;; 도곽 기록에서 도면 객체를 뺌 (미리 읽은 도면은 닫히므로 계산에 쓰는 값만 남김 — 계획·파일 이름은 값만 씀)
(defun ed:ESP:fstrip (fr)
  (ed:ESP:setnth (ed:ESP:setnth fr 1 nil) 10 (mapcar '(lambda (f) (list (car f) (cadr f))) (nth 10 fr)))
)
(defun ed:ESP:mdirof (p) (strcat (vl-filename-directory p) "\\"))
;;; 도면 d 의 출력할 도곽 → (도곽들 회전뺀수)
;;;  현재 도면: 검증된 SH 로 찾을 곳 설정대로. 다른 도면: SHD 로 모형 + 모든 배치 (스크립트 출력과 같은 범위)
(defun ed:ESP:mframes (d kind sp / r x)
  (setq r ed:ESP:*mreg*)
  (if (= kind "cur")
    (setq x (ed:ESP:scan (cadr r) (car r) sp))
    (setq x (ed:ESP:dscan d (cadr r) (car r) "a")))
  (list (car x) (cadr x))
)
;;; 미리 읽기 결과가 지금 목록·찾을 곳과 맞는가
(defun ed:ESP:mfresh (S)
  (and (ed:ESP:g S "mpre") (equal (ed:ESP:g S "mprel") (list (ed:ESP:g S "mlst") (ed:c1:cfg-get (ed:ESP:g S "cfg") "sp"))))
)
;;; 미리 읽기 fn (도면 목록 사슬 md "r")
(defun ed:ESP:mfn-read (d kind p / r)
  (setq r (ed:ESP:mframes d kind (ed:c1:cfg-get (ed:ESP:g ed:ESP:*mS* "cfg") "sp")))
  (setq ed:ESP:*mpre* (cons (list p (mapcar 'ed:ESP:fstrip (car r)) (cadr r)) ed:ESP:*mpre*))
  (list (length (car r)) nil nil nil)
)
;;; 미리 읽기 (창이 닫힌 뒤에 부름 — 도면을 엶) → S 에 mpre = ((경로 종류 도곽들 실패까닭 회전수) …), mprel
(defun ed:ESP:mpreread (S / lst rows e pre)
  (setq lst (ed:ESP:g S "mlst"))
  (ed:c1:say (strcat "[ED_ESP] 미리 읽기 - 목록 도면 " (itoa (length lst)) "개를 읽기 전용으로 열어 도곽을 셉니다 (ESC = 멈춤)"))
  (setq ed:ESP:*mS* S ed:ESP:*mreg* (ed:ESP:sh-load) ed:ESP:*mpre* nil ed:ESP:*mrun* "pre")
  (ed:ESP:md-begin)
  (setq rows (ed:ESP:md-each lst "r" 'ed:ESP:mfn-read))
  (ed:ESP:md-finish)
  (foreach r rows
    (setq e (assoc (car r) ed:ESP:*mpre*)
          pre (cons (list (car r) (cadr r) (cadr e) (nth 5 r) (cond ((caddr e)) (0))) pre)))
  (setq ed:ESP:*mpre* nil ed:ESP:*mS* nil ed:ESP:*mrun* nil)
  (ed:c1:cfg-set (ed:c1:cfg-set S "mpre" (reverse pre)) "mprel" (list lst (ed:c1:cfg-get (ed:ESP:g S "cfg") "sp")))
)
;;; 도면 목록 보기 (창 안에서 부름 — 도면을 열지 않음) → (줄들 장수 경고수 요약 플롯할수있음)
(defun ed:ESP:mview (S / cfg D file lst pre i e st n nf nw nr rows fl pl nm cname)
  (setq cfg (ed:ESP:g S "cfg") D (ed:ESP:g S "D") file (= (ed:ESP:g S "file") "1") lst (ed:ESP:g S "mlst")
        pre (if (ed:ESP:mfresh S) (ed:ESP:g S "mpre")) i 0 n 0 nf 0 nw 0 nr 0 cname (vl-filename-base (getvar "DWGNAME"))
        ed:ESP:*pused* nil ed:ESP:*pmulti* T ed:ESP:*fcur* cname)
  (foreach p lst
    (setq i (1+ i) e (assoc p pre) st (ed:ESP:md-state p) nm (strcat "■ " (itoa i) ". " (ed:ESP:md-fname p) "  [" st "]"))
    (cond
      ((null pre) (setq rows (cons (strcat nm "  - 미리 읽기 끔: 출력할 때 읽음") rows)))
      ((null e) (setq rows (cons (strcat nm "  - 미리 읽은 뒤 목록이 바뀜") rows)))
      ((nth 3 e) (setq nf (1+ nf) rows (cons (strcat nm "  ※ " (nth 3 e)) rows)))
      (T
        (setq fl (ed:ESP:msort (nth 2 e) cfg) ed:ESP:*fsrc* (vl-filename-base p) ed:ESP:*fdir* (ed:ESP:mdirof p)
              pl (ed:ESP:plan fl cfg D file (ed:ESP:g S "dev")) ed:ESP:*fsrc* nil ed:ESP:*fdir* nil
              n (+ n (length fl)) nw (+ nw (caddr pl)) nr (+ nr (nth 4 e)))
        (setq rows (cons (strcat nm "  " (if (= (nth 1 e) "cur") "" "모형+배치 ") (itoa (length fl)) "장"
                                 (if (= (nth 1 e) "tab") " (다른 탭에 열림 - 저장된 파일로 출력, 저장 안 한 변경은 빠짐)" "")
                                 (if (> (nth 4 e) 0) (strcat " / 회전 도곽 " (itoa (nth 4 e)) "개 뺌") "")
                                 (if (null fl) "  ※ 도곽 없음" ""))
                         rows))
        (foreach x (cadr pl) (setq rows (cons (strcat "      " x) rows))))))
  (setq ed:ESP:*pused* nil ed:ESP:*pmulti* nil ed:ESP:*fcur* nil)
  (list (reverse rows) n nw
        (if pre
          (strcat "도면 " (itoa (length lst)) "개 / " (itoa n) "장 출력"
                  (if (> nf 0) (strcat " / 열기 실패 " (itoa nf)) "") (if (> nw 0) (strcat " / 경고 " (itoa nw) "장 (※ 줄 확인)") ""))
          (strcat "도면 " (itoa (length lst)) "개 (미리 읽기 끔 - 장 수는 출력할 때 셈)"))
        (if pre (> n 0) (if lst T)))
)
;;; 결과 파일 폴더: 파일 출력이고 폴더를 적었으면 그 폴더, 아니면 목록 첫 도면의 폴더 (없으면 현재 도면 폴더)
(defun ed:ESP:mresdir (S / cfg d)
  (setq cfg (ed:ESP:g S "cfg") d (car (ed:ESP:g S "mlst")))
  (cond
    ((and (= (ed:ESP:g S "file") "1") (/= (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")) "")) (ed:ESP:outdir cfg))
    ((and d (ed:ESP:dir-ok (ed:ESP:mdirof d))) (ed:ESP:mdirof d))
    (T (getvar "DWGPREFIX")))
)
;;; 오류·ESC 정리 (*error* 가 부름 — vla- 만 씀): 미리 읽기로 연 도면 정리, 여러 도면 값 비움
(defun ed:ESP:mstop (/ left)
  (setq ed:ESP:*mrun* nil left (ed:ESP:md-abort))
  (ed:ESP:md-leftmsg "ED_ESP" left)
  (setq ed:ESP:*fsrc* nil ed:ESP:*fdir* nil ed:ESP:*fcur* nil ed:ESP:*pused* nil ed:ESP:*pmulti* nil ed:ESP:*mS* nil ed:ESP:*mpre* nil)
)

;;; ---------- [여러 도면 PB] 고리 함수 — 출력 (0.1.13: 0.1.12 의 PB bplot·bcfg·bstep·blaunch 출력 부분을 옮김, 동작 같음) ----------
;;; 한 도면 출력 (현재 도면 / 스크립트가 연 도면 — 둘 다 활성 도면)
;;; fl 도곽(순서대로), rot 회전으로 뺀 수, orig 원본 경로, wait 장 사이 ESC 받기 → (장수 파일들 알림 실패까닭)
(defun ed:ESP:bplot (fl rot orig cfg D file dev ctb n lm wait / pl jobs rr files note)
  (setq ed:ESP:*fsrc* (vl-filename-base orig) ed:ESP:*fdir* (strcat (vl-filename-directory orig) "\\")
        pl (ed:ESP:plan fl cfg D file dev) jobs (car pl))
  (setq rr (if jobs (ed:ESP:run1 jobs dev ctb n lm nil wait) (list 0 nil nil)))
  (setq ed:ESP:*fsrc* nil ed:ESP:*fdir* nil ed:ESP:*mgfiles* (ed:ESP:mg-files (caddr rr)))
  (foreach j jobs (if (and (nth 4 j) (findfile (nth 4 j)) (> (cond ((vl-file-size (nth 4 j))) (0)) 0)) (setq files (cons (ed:ESP:md-fname (nth 4 j)) files))))
  (foreach x (list (if (> rot 0) (strcat "회전 도곽(0·90·180·270° 아님) " (itoa rot) "개 뺌"))
                   (if (null fl) "도곽 없음 (등록한 도곽을 찾지 못함)")
                   (if (> (caddr pl) 0) (strcat "경고 " (itoa (caddr pl)) "장 (용지·축척 칸 등 - 출력 목록의 ※)")))
    (if x (setq note (if note (strcat note " / " x) x))))
  (list (car rr) (reverse files) note
        (if (cadr rr) (strcat (itoa (length (cadr rr))) "장 실패 - " (car (cadr rr)) (if (cdr (cadr rr)) " 외" ""))))
)
;;; 고리 bcur — [플롯] (도면 목록) 때 현재 도면: 지금 엔진 그대로 (찾을 곳 설정대로, 장 사이 ESC 받음)
;;;  cur = 현재 도면 경로 (목록에 없으면 nil — 출력하지 않고 이미 쓴 출력 경로 기록만 비움) → (장수 파일들 알림 실패까닭) / nil
;;;  (0.3.0) PDF 병합 목록 파일을 비우고, 병합이 켜져 있으면 현재 도면이 만든 PDF 를 목록 번호와 함께 적음
(defun ed:ESP:bcur (S cur / cfg fl rr i ci)
  (setq ed:ESP:*pused* nil ed:ESP:*pmulti* T ed:ESP:*fcur* (vl-filename-base (getvar "DWGNAME")))
  (ed:ESP:mgl-clear)
  (if cur
    (progn
      (setq cfg (ed:ESP:g S "cfg") fl (ed:ESP:msort (ed:ESP:g S "fl") cfg))
      (ed:c1:say (strcat "[ED_ESP] " (ed:ESP:md-fname cur) " (현재 도면) - " (itoa (length fl)) "장"))
      (setq rr (ed:ESP:bplot fl (ed:ESP:g S "rot") cur cfg (ed:ESP:g S "D") (= (ed:ESP:g S "file") "1") (ed:ESP:g S "dev")
                           (ed:ESP:g S "ctb") (atoi (ed:ESP:g S "ncopy")) (ed:ESP:ltm S) T))
      (if (ed:ESP:mg-on cfg (= (ed:ESP:g S "file") "1") (ed:ESP:g S "dev"))
        (progn
          (setq i 0)
          (foreach p (ed:ESP:g S "mlst") (setq i (1+ i)) (if (and (null ci) (ed:ESP:md-same p cur)) (setq ci i)))
          (ed:ESP:mgl-add (cond (ci) (0)) ed:ESP:*mgfiles*)))))
  (ed:ESP:busedwrite ed:ESP:*pused*)
  (setq ed:ESP:*pused* nil ed:ESP:*pmulti* nil ed:ESP:*fcur* nil)
  rr
)
;;; 고리 bjkeys — 설정 파일에 더할 ED_ESP 키 (스크립트가 연 도면의 bstep 이 읽음) → (앞 키들 . 뒤 키들)
;;;  앞 = 장치·용지·스타일·파일로·매수, 뒤 = ED_ESP 설정 cfg.키 (PB 가 둘 사이에 alert 를 넣음 — 0.1.12 와 같은 줄 순서)
(defun ed:ESP:bjkeys (S / out)
  (foreach x (ed:ESP:g S "cfg") (setq out (append out (list (cons (strcat "cfg." (car x)) (cdr x))))))
  (cons (list (cons "dev" (ed:ESP:g S "dev")) (cons "med" (ed:ESP:g S "med")) (cons "ctb" (ed:ESP:g S "ctb"))
              (cons "file" (ed:ESP:g S "file")) (cons "ncopy" (ed:ESP:g S "ncopy")))
        out)
)
;;; 설정 J 의 ED_ESP 설정 (cfg.키)
(defun ed:ESP:bcfg (J / cfg)
  (setq cfg ed:ESP:*defaults*)
  (foreach x J (if (= (substr (car x) 1 4) "cfg.") (setq cfg (ed:c1:cfg-set cfg (substr (car x) 5) (cdr x)))))
  (ed:ESP:fix cfg)
)
;;; 고리 bstep — 스크립트가 연 k 번째 도면 출력 (모형 + 모든 배치). e = PB bent 값, orig = 원본 경로 → (장수 파일들 알림 실패까닭)
;;;  (0.3.0) PDF 병합이 켜져 있으면: 이 도면 PDF 를 병합 목록에 적고, 마지막 스크립트 도면(k = n)이면 목록 순서대로 병합해
;;;  결과를 이 도면의 알림에 더함 (성공 알림은 *bquiet* — 결과 파일을 만드는 까닭이 아님). 이 도면 출력이 오류여도 병합은 함
;;;  (오류는 PB 와 같은 '오류 - …' 실패 까닭으로). 알려진 제약: 마지막 목록 도면이 열리지 않으면(bstep 을 부르지 않음) 병합하지 않음
(defun ed:ESP:bstep (J k e orig / cfg r)
  (setq cfg (ed:ESP:bcfg J))
  (if (not (ed:ESP:mg-on cfg (= (ed:ESP:bjget J "file") "1") (ed:ESP:bjget J "dev")))
    (ed:ESP:bstep1 J k e orig)
    (progn
      (setq ed:ESP:*mgfiles* nil r (vl-catch-all-apply 'ed:ESP:bstep1 (list J k e orig)))
      (if (vl-catch-all-error-p r) (setq r (list 0 nil nil (strcat "오류 - " (vl-catch-all-error-message r)))))
      (ed:ESP:mgl-add (car e) ed:ESP:*mgfiles*)
      (if (>= k (atoi (cond ((ed:ESP:bjget J "n")) ("0"))))
        (setq r (ed:ESP:setnth r 2 (ed:ESP:bnote (nth 2 r) (ed:ESP:mg-batch cfg)))))
      r))
)
(defun ed:ESP:bstep1 (J k e orig / cfg lo D r sc fl lm)
  (setq cfg (ed:ESP:bcfg J)
        lm (if (= (ed:c1:cfg-get cfg "lts") "1") (ed:ESP:num (ed:c1:cfg-get cfg "ltm"))))
  (setq lo (ed:ESP:lay (ed:ESP:curspace)) D (ed:ESP:devinfo lo (ed:ESP:bjget J "dev") (ed:ESP:bjget J "med")))
  (if (= (type D) 'STR) (error (strcat "플로터 정보를 읽지 못함 - " D)))
  (setq r (ed:ESP:sh-load) sc (ed:ESP:scan (cadr r) (car r) "a") fl (ed:ESP:msort (car sc) cfg))
  (ed:c1:say (strcat "[ED_ESP] " (itoa k) "/" (ed:ESP:bjget J "n") " " (ed:ESP:md-fname orig) (if (= (caddr e) "tab") " (열린 탭 - 저장된 파일의 사본)" "")
                     " - " (itoa (length fl)) "장"))
  (setq ed:ESP:*pused* (ed:ESP:busedread) ed:ESP:*pmulti* T ed:ESP:*fcur* (ed:ESP:bjget J "cur"))
  (setq r (ed:ESP:bplot fl (cadr sc) orig cfg D (= (ed:ESP:bjget J "file") "1") (ed:ESP:bjget J "dev") (ed:ESP:bjget J "ctb")
                      (atoi (ed:ESP:bjget J "ncopy")) lm nil))
  (ed:ESP:busedwrite ed:ESP:*pused*)
  (setq ed:ESP:*pused* nil ed:ESP:*pmulti* nil ed:ESP:*fcur* nil)
  r
)
;;; 고리 breset — 스크립트 도면 하나가 끝날 때 (오류여도): 플롯 설정·공간 되돌림, 여러 도면 값 비움
(defun ed:ESP:breset ()
  (ed:ESP:restore)
  (setq ed:ESP:*fsrc* nil ed:ESP:*fdir* nil ed:ESP:*fcur* nil ed:ESP:*pused* nil ed:ESP:*pmulti* nil)
)

;;; ---------- PDF 병합 PM (0.3.0, 관리자 2026-11-30 '개별로 출력한 뒤 한 파일로 병합, 개별 파일은 지우고 병합 파일만') ----------
;;; 근거: Docs/DECISIONS.md 2026-11-30 (Q1 사무소용 병합 프로그램·Q2 개별 PDF 는 출력 폴더에 만들고 성공하면 지움·
;;;       Q3 대화창 [PDF 한 파일로 병합] + 병합 파일 칸·Q4 도면 목록은 모든 도면을 한 파일로)
;;;  · LT 의 LISP 는 PDF 를 합칠 수 없어 보조 PowerShell 을 부름. 보조는 이 파일 안에 글로 들어 있고(*mgps1*)
;;;    부를 때마다 %LOCALAPPDATA%\ED_CAD_Tools\ED_ESP_pdfmerge_1.ps1 로 씀 → 배포는 lsp 한 파일 (ED_HK 의 입력기 보조와 같은 방식)
;;;  · 사전 시험 PDFM0 (2026-11-30, LT 2027): startapp 있음 · WScript.Shell 없음(nil) → startapp 으로 띄우고 결과 파일이 생길 때까지
;;;    MILLISECS 로 기다림 (command 를 쓰지 않음 — 스크립트 도면의 bstep 은 vl-catch-all-apply 안). 17개 PDF → 17쪽 약 1초
;;;  · 창: conhost.exe --headless powershell.exe … (ED_HK 와 같음 — PowerShell 창이 보이지 않음, 관리자 화면 확인 2026-11-07)
;;;  · 보조가 하는 일: 기존 xref 표 PDF(AutoCAD PDF 플로터 출력)만 합침, 합친 것을 다시 읽어 쪽수·객체 위치를 확인한 뒤에만
;;;    병합 파일 자리에 둠. 개별 PDF 는 고치지 않음 → ED_ESP 가 결과 'OK 쪽수 크기' 를 받고 쪽수 ≥ 장수일 때만 개별 PDF 를 지움
;;;  · 실패·시간 초과면 개별 PDF 는 그대로 두고 까닭을 알림. 쪽 순서 = 출력 순서 (도면 목록은 목록 순 → 도면 안은 순서 설정)
;;;  · 보조 원본: Src\ED_ESP_pdfmerge.ps1 (관리자) — 아래 *mgps1* 는 Checks\esp_embed_ps1.ps1 이 그 파일에서 만듦 (손으로 고치지 않음).
;;;    보조 내용을 바꾸면 *mgname* 끝 번호를 올림
(setq ed:ESP:*mgname* "ED_ESP_pdfmerge_1.ps1")
;;; 기다리는 시간 (ms): 기본 + 파일마다
(setq ed:ESP:*mgwait* 30000 ed:ESP:*mgper* 2000)
;;; 병합 파일 이름 칸이 비었을 때: 출력 폴더\<도면 이름><*mgsuf*>.pdf
(setq ed:ESP:*mgsuf* "_병합")
;;; 도면 목록 병합 목록 파일 (settings\ED_ESP_mgl.txt — 한 줄 "목록번호|PDF 경로")
(setq ed:ESP:*mgl* "ED_ESP_mgl")
;;; 이번 도면 출력에서 성공한 PDF 경로들 (bplot 이 채움)
(setq ed:ESP:*mgfiles* nil)
;;; <ps1 시작 — Checks\esp_embed_ps1.ps1 이 Src\ED_ESP_pdfmerge.ps1 에서 만듦. 손으로 고치지 않음>
(setq ed:ESP:*mgps1* '(
  "# ED_ESP PDF merge (ED CAD Tools) - source of the script that ED_ESP writes to %LOCALAPPDATA%\\ED_CAD_Tools and runs"
  "#  ASCII only on purpose: Windows PowerShell 5.1 reads a BOM-less file in the ANSI code page."
  "#  Usage: powershell -NoProfile -ExecutionPolicy Bypass -File ED_ESP_pdfmerge.ps1 <list.txt> <result.txt>"
  "#   list.txt (UTF-8): line 1 = merged PDF path, next lines = input PDFs in page order"
  "#   result.txt      : \"OK <pages> <bytes>\" or \"ERR <code> <detail>\" (written last; the caller waits for it)"
  "#  Only classic-xref PDFs (AutoCAD \"PDF\" plotters) are merged. Object streams, xref streams and"
  "#  encrypted files are refused (ERR BADPDF) - the caller then keeps the single files."
  "#  The merged file is written as <out>.ed_tmp, read back and checked (page count, object offsets),"
  "#  and only then moved to <out>. Input files are never changed here (the caller deletes them)."
  "param([string]$List, [string]$Res)"
  "$ErrorActionPreference = 'Stop'"
  "$L1 = [Text.Encoding]::GetEncoding(28591)   # 1 byte = 1 char, keeps stream bytes as they are"
  ""
  "function Put-Res([string]$s) { [IO.File]::WriteAllText($Res + '.part', $s, [Text.Encoding]::ASCII); Move-Item -LiteralPath ($Res + '.part') -Destination $Res -Force }"
  ""
  "# PDF text -> objects: @{ Objs = @{num = body}; Root; Pages; Count }"
  "function Read-Pdf([string]$t, [string]$name) {"
  "  if ($t.Length -lt 8 -or $t.Substring(0, 5) -ne '%PDF-') { throw \"BADPDF not a PDF: $name\" }"
  "  if ($t -match '/ObjStm\\b' -or $t -match '/Type\\s*/XRef\\b' -or $t -match '/Encrypt\\b') { throw \"BADPDF unsupported structure: $name\" }"
  "  $offs = @{}; $bounds = New-Object 'System.Collections.Generic.List[int]'"
  "  $sx = [regex]::Matches($t, 'startxref\\s+(\\d+)')"
  "  if ($sx.Count -eq 0) { throw \"BADPDF no startxref: $name\" }"
  "  $pos = [int]$sx[$sx.Count - 1].Groups[1].Value; $trailer = $null; $seen = @{}"
  "  while ($pos -gt 0 -and -not $seen.ContainsKey($pos)) {"
  "    $seen[$pos] = 1; $bounds.Add($pos)"
  "    $m = [regex]::Match($t.Substring($pos, [Math]::Min(4000000, $t.Length - $pos)), '^xref\\s+([\\s\\S]*?)trailer\\s*(<<[\\s\\S]*?>>)\\s*startxref')"
  "    if (-not $m.Success) { throw \"BADPDF xref: $name\" }"
  "    if (-not $trailer) { $trailer = $m.Groups[2].Value }"
  "    $lines = @($m.Groups[1].Value -split '\\r\\n|\\n|\\r' | Where-Object { $_.Trim() })"
  "    $i = 0"
  "    while ($i -lt $lines.Count) {"
  "      $h = $lines[$i].Trim() -split '\\s+'; $start = [int]$h[0]; $cnt = [int]$h[1]; $i++"
  "      for ($k = 0; $k -lt $cnt; $k++) {"
  "        $e = $lines[$i + $k].Trim() -split '\\s+'"
  "        $n = $start + $k"
  "        if ($e[2] -eq 'n' -and -not $offs.ContainsKey($n)) { $offs[$n] = [int]$e[0] }"
  "      }"
  "      $i += $cnt"
  "    }"
  "    $pm = [regex]::Match($m.Groups[2].Value, '/Prev\\s+(\\d+)')"
  "    $pos = if ($pm.Success) { [int]$pm.Groups[1].Value } else { 0 }"
  "  }"
  "  $rm = [regex]::Match($trailer, '/Root\\s+(\\d+)\\s+\\d+\\s+R')"
  "  if (-not $rm.Success) { throw \"BADPDF no Root: $name\" }"
  "  $root = [int]$rm.Groups[1].Value"
  "  foreach ($v in $offs.Values) { $bounds.Add($v) }"
  "  $bounds.Add($t.Length)"
  "  $arr = @($bounds | Sort-Object -Unique)"
  "  $objs = @{}"
  "  foreach ($n in $offs.Keys) {"
  "    $o = $offs[$n]"
  "    $ix = [Array]::BinarySearch($arr, $o)"
  "    $end = if ($ix + 1 -lt $arr.Count) { $arr[$ix + 1] } else { $t.Length }"
  "    $chunk = $t.Substring($o, $end - $o)"
  "    $hm = [regex]::Match($chunk, '^\\s*(\\d+)\\s+\\d+\\s+obj')"
  "    if (-not $hm.Success -or [int]$hm.Groups[1].Value -ne $n) { throw \"BADPDF object $n offset: $name\" }"
  "    $eo = $chunk.LastIndexOf('endobj'); if ($eo -lt $hm.Length) { throw \"BADPDF object $n end: $name\" }"
  "    $objs[$n] = $chunk.Substring($hm.Length, $eo - $hm.Length)"
  "  }"
  "  if (-not $objs.ContainsKey($root)) { throw \"BADPDF Root missing: $name\" }"
  "  $pr = [regex]::Match($objs[$root], '/Pages\\s+(\\d+)\\s+\\d+\\s+R')"
  "  if (-not $pr.Success -or -not $objs.ContainsKey([int]$pr.Groups[1].Value)) { throw \"BADPDF Pages missing: $name\" }"
  "  $pages = [int]$pr.Groups[1].Value"
  "  $cm = [regex]::Match($objs[$pages], '/Count\\s+(\\d+)')"
  "  if (-not $cm.Success -or [int]$cm.Groups[1].Value -lt 1) { throw \"BADPDF no pages: $name\" }"
  "  @{ Objs = $objs; Root = $root; Pages = $pages; Count = [int]$cm.Groups[1].Value }"
  "}"
  ""
  "# renumber \"n g R\" in the dictionary part only (stream bytes stay as they are)"
  "function Renum([string]$body, [int]$base) {"
  "  $sm = [regex]::Match($body, '>>\\s*stream(\\r\\n|\\n)')"
  "  if ($sm.Success) { $head = $body.Substring(0, $sm.Index); $tail = $body.Substring($sm.Index) } else { $head = $body; $tail = '' }"
  "  $head = [regex]::Replace($head, '(\\d+)\\s+(\\d+)\\s+R\\b', { param($m) '' + ([int]$m.Groups[1].Value + $base) + ' 0 R' })"
  "  $head + $tail"
  "}"
  ""
  "try {"
  "  $lines = @([IO.File]::ReadAllLines($List, [Text.Encoding]::UTF8) | ForEach-Object { $_.Trim().TrimStart([char]0xFEFF) } | Where-Object { $_ })"
  "  if ($lines.Count -lt 2) { throw 'NOINPUT no input files' }"
  "  $out = $lines[0]; $ins = @($lines | Select-Object -Skip 1)"
  "  $tmp = $out + '.ed_tmp'"
  "  $ms = New-Object IO.MemoryStream"
  "  $W = { param([string]$s) $b = $L1.GetBytes($s); $ms.Write($b, 0, $b.Length) }"
  "  & $W (\"%PDF-1.7`n%\" + [char]0xE2 + [char]0xE3 + [char]0xCF + [char]0xD3 + \"`n\")"
  "  $newOffs = @{}; $kids = @(); $total = 0; $rootPages = 1; $cat = 2; $next = 3; $fi = 0"
  "  foreach ($f in $ins) {"
  "    $fi++"
  "    if (-not (Test-Path -LiteralPath $f)) { throw \"NOFILE $fi $f\" }"
  "    $p = Read-Pdf ($L1.GetString([IO.File]::ReadAllBytes($f))) \"$fi $f\""
  "    $base = $next - 1; $max = 0"
  "    foreach ($n in ($p.Objs.Keys | Sort-Object)) {"
  "      if ($n -gt $max) { $max = $n }"
  "      if ($n -eq $p.Root) { continue }   # each file's Catalog is replaced by one new Catalog"
  "      $body = Renum $p.Objs[$n] $base"
  "      if ($n -eq $p.Pages) { $body = ([regex]'^\\s*<<').Replace($body, ('<< /Parent ' + $rootPages + ' 0 R '), 1) }"
  "      $newOffs[$n + $base] = $ms.Position"
  "      & $W ('' + ($n + $base) + ' 0 obj' + $body + \"endobj`n\")"
  "    }"
  "    $kids += ('' + ($p.Pages + $base) + ' 0 R'); $total += $p.Count; $next = $base + $max + 1"
  "  }"
  "  $newOffs[$rootPages] = $ms.Position"
  "  & $W (\"$rootPages 0 obj`n<< /Type /Pages /Kids [ \" + ($kids -join ' ') + \" ] /Count $total >>`nendobj`n\")"
  "  $newOffs[$cat] = $ms.Position"
  "  & $W (\"$cat 0 obj`n<< /Type /Catalog /Pages $rootPages 0 R >>`nendobj`n\")"
  "  $xref = $ms.Position"
  "  $sb = New-Object Text.StringBuilder"
  "  [void]$sb.Append(\"xref`n0 $next`n0000000000 65535 f `n\")"
  "  for ($n = 1; $n -lt $next; $n++) {"
  "    if ($newOffs.ContainsKey($n)) { [void]$sb.Append((\"{0:D10} 00000 n `n\" -f $newOffs[$n])) } else { [void]$sb.Append(\"0000000000 00000 f `n\") }"
  "  }"
  "  [void]$sb.Append(\"trailer`n<< /Size $next /Root $cat 0 R >>`nstartxref`n$xref`n%%EOF`n\")"
  "  & $W $sb.ToString()"
  "  $bytes = $ms.ToArray()"
  "  # check what we made before it replaces anything"
  "  $chk = Read-Pdf ($L1.GetString($bytes)) 'merged'"
  "  if ($chk.Count -ne $total) { throw \"VERIFY pages $($chk.Count) / $total\" }"
  "  try { [IO.File]::WriteAllBytes($tmp, $bytes) } catch { throw \"WRITE $tmp\" }"
  "  if (Test-Path -LiteralPath $out) {"
  "    try { Remove-Item -LiteralPath $out -Force } catch { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue; throw \"LOCKED $out\" }"
  "  }"
  "  Move-Item -LiteralPath $tmp -Destination $out"
  "  Put-Res (\"OK $total \" + $bytes.Length)"
  "} catch {"
  "  $msg = ($_.Exception.Message -replace '[\\r\\n]+', ' ')"
  "  if ($msg -notmatch '^(NOINPUT|NOFILE|BADPDF|VERIFY|WRITE|LOCKED)\\b') { $msg = 'FAIL line ' + $_.InvocationInfo.ScriptLineNumber + ': ' + $msg }"
  "  # result file is ASCII: keep only printable ASCII (paths may have Korean)"
  "  $msg = -join ($msg.ToCharArray() | ForEach-Object { if ([int]$_ -ge 32 -and [int]$_ -lt 127) { $_ } else { '?' } })"
  "  try { Put-Res ('ERR ' + $msg) } catch { }"
  "  exit 1"
  "}"
))
;;; <ps1 끝>

;;; 병합할 수 있는가: 병합 켬 + 파일로 저장 + PDF 장치 (cfg 설정, file T/nil, dev 장치 이름)
(defun ed:ESP:mg-on (cfg file dev) (and (= (ed:c1:cfg-get cfg "mrg") "1") file dev (= (ed:ESP:ext dev) ".pdf")))
;;; 성공한 작업들 → 있는 PDF 경로들 (출력 순서)
(defun ed:ESP:mg-files (okj / out)
  (foreach j okj
    (if (and (nth 4 j) (findfile (nth 4 j)) (> (cond ((vl-file-size (nth 4 j))) (0)) 0)) (setq out (cons (nth 4 j) out))))
  (reverse out)
)
;;; 병합 파일 경로 (번호 붙이기 전) — 지금 도면에서 부름 (빈 칸·폴더만이면 이름 = 도면 이름 + _병합)
;;;  칸: 빈 칸 = 출력 폴더 / 폴더(끝 \ 또는 있는 폴더) / 이름만·상대 경로 = 출력 폴더 아래 / 전체 경로.  .pdf 는 붙여 줌
;;;  이름의 못 쓰는 글자는 지움. 공백 제거(nsp)는 칸이 비었을 때 만든 이름에만
(defun ed:ESP:mg-path (cfg / s d nm p)
  (setq s (vl-string-translate "/" "\\" (vl-string-trim " \"" (ed:c1:cfg-get cfg "mfile"))) nm "")
  (cond
    ((= s "") (setq d (ed:ESP:outdir cfg)))
    ((or (= (substr s (strlen s)) "\\") (ed:ESP:dir-ok s)) (setq d (strcat (vl-string-right-trim "\\" s) "\\")))
    (T
      (if (setq p (vl-string-position 92 s nil T)) (setq d (substr s 1 (1+ p)) nm (substr s (+ p 2))) (setq d "" nm s))
      (if (wcmatch (strcase nm) "*.PDF") (setq nm (substr nm 1 (- (strlen nm) 4))))))
  (if (not (or (wcmatch d "?:\\*") (wcmatch d "\\\\*"))) (setq d (strcat (ed:ESP:outdir cfg) d)))
  (foreach c ed:ESP:*badch* (setq nm (ed:ESP:repl nm c "")))
  (setq nm (vl-string-trim " ." nm))
  (if (= nm "")
    (progn
      (setq nm (strcat (vl-filename-base (getvar "DWGNAME")) ed:ESP:*mgsuf*))
      (if (= (ed:c1:cfg-get cfg "nsp") "1") (setq nm (ed:ESP:repl (ed:ESP:repl nm " " "") "　" "")))))
  (strcat d nm ".pdf")
)
;;; 대화창 안내 줄 (병합 파일 위치 칸 아래): 병합 끔 → 빈 글 / 칸 빈 칸 → 처음 값 규칙 + 실제 경로 / 칸에 적음 → 실제 경로
(defun ed:ESP:mg-hint (cfg mg)
  (cond
    ((not mg) "")
    ((= (vl-string-trim " \"" (ed:c1:cfg-get cfg "mfile")) "")
      (strcat "칸이 비어 있어 출력 폴더에 '도면이름_병합.pdf' 로 저장 → " (ed:ESP:mg-path cfg)))
    (T (strcat "저장할 곳 → " (ed:ESP:mg-path cfg))))
)
;;; 같은 이름: 개별 PDF 와 같은 경로면 늘 번호, 이미 있는 파일은 설정대로 (dup n 번호 붙임 / o 덮어쓰기)
(defun ed:ESP:mg-uniq (out files dup / ins base p k)
  (setq ins (mapcar 'strcase files) base (substr out 1 (- (strlen out) 4)) p out k 0)
  (while (or (member (strcase p) ins) (and (= dup "n") (findfile p)))
    (setq k (1+ k) p (strcat base "(" (itoa k) ").pdf")))
  p
)
;;; 보조 폴더 %LOCALAPPDATA%\ED_CAD_Tools\ (없으면 만듦) / nil
(defun ed:ESP:mg-dir (/ base dir)
  (setq base (getenv "LOCALAPPDATA"))
  (if (or (null base) (= base "")) (setq base (getvar "TEMPPREFIX")))
  (setq dir (strcat (vl-string-right-trim "\\/" base) "\\ED_CAD_Tools"))
  (vl-mkdir dir)
  (if (vl-file-directory-p dir) (strcat dir "\\"))
)
(defun ed:ESP:mg-read1 (p / h s) (if (setq h (open p "r")) (progn (setq s (read-line h)) (close h))) s)
;;; 보조 실행 → 결과 첫 줄 "OK 쪽수 크기" / "ERR 까닭 …"
(defun ed:ESP:mg-run (files out / dir ps1 lst res h t0 lim r s)
  (setq dir (ed:ESP:mg-dir))
  (if dir (setq ps1 (strcat dir ed:ESP:*mgname*) lst (strcat dir "ED_ESP_merge_list.txt") res (strcat dir "ED_ESP_merge_result.txt")))
  (cond
    ((null dir) "ERR NODIR")
    ((and (findfile res) (not (vl-file-delete res))) "ERR NODIR result")
    ((null (setq h (open ps1 "w"))) "ERR NODIR ps1")
    (T
      (foreach ln ed:ESP:*mgps1* (write-line ln h))
      (close h)
      (cond
        ((null (setq h (ed:c1:open lst "w" "utf8"))) "ERR NODIR list")
        (T
          (write-line out h)
          (foreach f files (write-line f h))
          (close h)
          (setq t0 (getvar "MILLISECS") lim (+ ed:ESP:*mgwait* (* ed:ESP:*mgper* (length files)))
                r (vl-catch-all-apply 'startapp
                    (list (strcat "conhost.exe --headless powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \""
                                  ps1 "\" \"" lst "\" \"" res "\""))))
          (if (and (numberp r) (> r 32))
            (while (and (not (findfile res)) (< (- (getvar "MILLISECS") t0) lim))))
          (setq s (if (findfile res) (ed:ESP:mg-read1 res)))
          (if (findfile res) (vl-file-delete res))
          (vl-file-delete lst)
          (cond (s) ((not (and (numberp r) (> r 32))) "ERR START") (T (strcat "ERR TIMEOUT " (itoa (/ lim 1000)))))))))
)
;;; 보조 결과 → 까닭 (한국어)
(defun ed:ESP:mg-why (s)
  (cond
    ((wcmatch s "ERR LOCKED*") "병합 파일이 다른 프로그램에 열려 있어 바꿀 수 없음 (PDF 보기 프로그램을 닫고 다시)")
    ((wcmatch s "ERR BADPDF*") "합칠 수 없는 PDF 형식 (AutoCAD 의 PDF 플로터로 만든 PDF 만 합침)")
    ((wcmatch s "ERR NOFILE*") "개별 PDF 를 찾지 못함")
    ((wcmatch s "ERR WRITE*") "병합 파일을 쓸 수 없음 (폴더 권한·이름 확인)")
    ((wcmatch s "ERR TIMEOUT*") (strcat "보조 프로그램이 " (substr s 13) "초 안에 끝나지 않음"))
    ((wcmatch s "ERR START*") "보조 프로그램(PowerShell)을 시작하지 못함")
    ((wcmatch s "ERR NODIR*") "보조 파일을 쓸 수 없음 (%LOCALAPPDATA%\\ED_CAD_Tools)")
    (T (strcat "보조 프로그램 오류 - " s)))
)
;;; 병합: files(출력 순서) → out. 성공이면 개별 PDF 를 지움 → (성공 안내 병합경로) — 안내는 'PDF 병합 완료: …' / 'PDF 병합 실패 - …'
(defun ed:ESP:merge (files out dup / n s pg nd d)
  (setq n (length files))
  (cond
    ((null files) (list nil "PDF 병합 안 함 - 만든 PDF 가 없음" nil))
    ((not (ed:ESP:mkdirs (setq d (vl-filename-directory out))))
      (list nil (strcat "PDF 병합 실패 - 개별 PDF " (itoa n) "개는 그대로 둠: 병합 파일 폴더를 만들 수 없음 " d) nil))
    (T
      (setq out (ed:ESP:mg-uniq out files dup) s (ed:ESP:mg-run files out))
      (if (and (wcmatch s "OK *") (>= (setq pg (atoi (substr s 4))) n) (findfile out))
        (progn
          (setq nd 0)
          (foreach f files (if (not (vl-file-delete f)) (setq nd (1+ nd))))
          (list T (strcat "PDF 병합 완료: " out " (" (itoa n) "개 → " (itoa pg) "쪽, "
                          (if (> nd 0) (strcat "개별 PDF " (itoa nd) "개는 지우지 못함") "개별 PDF 지움") ")")
                out))
        (list nil (strcat "PDF 병합 실패 - 개별 PDF " (itoa n) "개는 그대로 둠: " (ed:ESP:mg-why s)) nil))))
)
;;; 도면 목록 병합 목록 파일
(defun ed:ESP:mgl-file () (ed:ESP:bpath ed:ESP:*mgl* ".txt"))
(defun ed:ESP:mgl-clear () (if (findfile (ed:ESP:mgl-file)) (vl-file-delete (ed:ESP:mgl-file))))
(defun ed:ESP:mgl-add (i paths / h)
  (if (and paths (setq h (ed:c1:open (ed:ESP:mgl-file) "a" "utf8")))
    (progn (foreach p paths (write-line (strcat (itoa i) "|" p) h)) (close h)))
)
;;; → PDF 경로들 (목록 번호순, 같은 번호는 적은 순서)
(defun ed:ESP:mgl-read (/ f h ln p k out)
  (setq f (ed:ESP:mgl-file) k 0)
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (if (setq p (vl-string-search "|" ln))
          (setq k (1+ k) out (cons (list (atoi (substr ln 1 p)) k (substr ln (+ p 2))) out))))
      (close h)))
  (mapcar 'caddr (ed:ESP:sort out '(lambda (a b) (or (< (car a) (car b)) (and (= (car a) (car b)) (< (cadr a) (cadr b)))))))
)
;;; 도면 목록 끝 병합 (cfg 의 mfile = [플롯] 때 정한 전체 경로) → 안내 (명령창에도 씀)
(defun ed:ESP:mg-batch (cfg / r)
  (setq r (ed:ESP:merge (ed:ESP:mgl-read) (ed:c1:cfg-get cfg "mfile") (ed:c1:cfg-get cfg "dup")))
  (ed:ESP:mgl-clear)
  (ed:c1:say (strcat "[ED_ESP] " (cadr r)))
  (cadr r)
)
;;; [플롯] 때 병합 파일 폴더 (없으면 만듦) → T / nil
(defun ed:ESP:ensure-mg (S / cfg d)
  (setq cfg (ed:ESP:g S "cfg"))
  (cond
    ((not (ed:ESP:mg-on cfg (= (ed:ESP:g S "file") "1") (ed:ESP:g S "dev"))) T)
    ((ed:ESP:mkdirs (setq d (vl-filename-directory (ed:ESP:mg-path cfg)))) T)
    (T (ed:c1:say (strcat "[ED_ESP] 병합 파일 폴더를 만들 수 없습니다: " d)) nil))
)

;;; ---------- 실행 ----------
;;; 지난번 장치 (0.1.18) — 배치 lo, 지금 공간 설정 sv, 설정 cfg → (dev med ctb file 안내)
;;;  기억한 플로터가 이 PC 장치 목록에 있으면 그 플로터·용지·스타일·파일로 저장, 없으면 지금 공간 설정 (안내에 까닭)
;;;  용지는 load-dev(devinfo) 가 그 장치에 있는지 다시 봄 — 없으면 장치 처음 용지
(defun ed:ESP:start-dev (lo sv cfg / pd pm pc pf devs ctbs)
  (setq pd (ed:c1:cfg-get cfg "pdev") pm (ed:c1:cfg-get cfg "pmed") pc (ed:c1:cfg-get cfg "pctb") pf (ed:c1:cfg-get cfg "pfile"))
  (setq devs (vl-catch-all-apply 'vla-GetPlotDeviceNames (list lo))
        devs (if (vl-catch-all-error-p devs) nil (ed:ESP:arr devs))
        ctbs (vl-catch-all-apply 'vla-GetPlotStyleTableNames (list lo))
        ctbs (if (vl-catch-all-error-p ctbs) nil (ed:ESP:arr ctbs)))
  (cond
    ((or (null pd) (= pd ""))
      (list (nth 0 sv) (nth 1 sv) (nth 9 sv) (if (ed:ESP:filedev-p (nth 0 sv)) "1" "0") ""))
    ((not (member (strcase pd) (mapcar 'strcase devs)))
      (list (nth 0 sv) (nth 1 sv) (nth 9 sv) (if (ed:ESP:filedev-p (nth 0 sv)) "1" "0")
            (strcat "지난번 플로터를 찾지 못해 지금 공간의 플롯 설정을 씀: " pd)))
    (T
      (list (car (vl-member-if '(lambda (x) (= (strcase x) (strcase pd))) devs))
            (if (and pm (/= pm "")) pm (nth 1 sv))
            (cond ((or (null pc) (= pc "")) "") ((member (strcase pc) (mapcar 'strcase ctbs)) pc) (T (nth 9 sv)))
            (if (member pf '("0" "1")) pf (if (ed:ESP:filedev-p pd) "1" "0"))
            "")))
)
;;; [플롯] 때 기억할 설정 (0.1.18): cfg 에 지금 장치·용지·스타일·파일로 저장을 넣음
;;; 설정 읽기 (0.2.0): ED_ESP.txt 가 없고 옛 ED_GSP.txt (ED_GSP 0.1.20 까지) 가 있으면 그 값을 이어 씀
(defun ed:ESP:cfg-load ()
  (if (and (not (findfile (ed:c1:cfg-file "ED_ESP"))) (findfile (ed:c1:cfg-file "ED_GSP")))
    (ed:c1:cfg-load "ED_GSP" ed:ESP:*defaults*)
    (ed:c1:cfg-load "ED_ESP" ed:ESP:*defaults*))
)
(defun ed:ESP:remember (S / cfg)
  (setq cfg (ed:ESP:g S "cfg"))
  (foreach k '(("pdev" . "dev") ("pmed" . "med") ("pctb" . "ctb") ("pfile" . "file"))
    (setq cfg (ed:c1:cfg-set cfg (car k) (cond ((ed:ESP:g S (cdr k))) ("")))))
  cfg
)
;;; 도곽 찾기 → S 에 fl·rot 를 넣음 (등록이 없으면 nil)
(defun ed:ESP:load-frames (S / r sc)
  (setq r (ed:ESP:sh-load))
  (if (null (vl-remove-if-not '(lambda (g) (nth 4 g)) (cadr r)))
    nil
    (progn
      (setq sc (ed:ESP:scan (cadr r) (car r) (ed:c1:cfg-get (ed:ESP:g S "cfg") "sp")))
      (ed:c1:cfg-set (ed:c1:cfg-set S "fl" (car sc)) "rot" (cadr sc))))
)
;;; 장치 정보 읽기 → S 에 D·med·ddev (읽지 못하면 빈 목록과 안내)
(defun ed:ESP:load-dev (S / D)
  (setq D (ed:ESP:devinfo (ed:ESP:g S "lo") (ed:ESP:g S "dev") (ed:ESP:g S "med")))
  (if (= (type D) 'STR)
    (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "D" (list (list (ed:ESP:g S "dev")) nil nil "" '(0.0 0.0 0.0 0.0)))
                           "msg" (strcat "플로터 정보를 읽지 못했습니다: " D)))
    (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "D" D) "med" (nth 3 D))))
  (ed:c1:cfg-set S "ddev" (ed:ESP:g S "dev"))
)
;;; 폴더 d 와 없는 위 폴더들을 만듦 → T 있음 / nil 만들지 못함 (0.1.9)
(defun ed:ESP:mkdirs (d)
  (setq d (vl-string-right-trim "\\/" d))
  (cond
    ((vl-file-directory-p d) T)
    ((<= (strlen d) 3) nil)
    (T (ed:ESP:mkdirs (vl-filename-directory d)) (vl-mkdir d) (vl-file-directory-p d)))
)
;;; 파일로 저장하는데 출력 폴더가 없으면 만듦 → T 출력해도 됨 / nil 만들지 못함 (0.1.9, 관리자 결정 2026-11-05 16:36)
(defun ed:ESP:ensure-dir (S / d)
  (setq d (ed:ESP:outdir (ed:ESP:g S "cfg")))
  (cond
    ((/= (ed:ESP:g S "file") "1") T)
    ((ed:ESP:dir-ok d) T)
    ((ed:ESP:mkdirs d) (ed:c1:say (strcat "[ED_ESP] 출력 폴더를 만들었습니다: " d)) T)
    (T (ed:c1:say (strcat "[ED_ESP] 출력 폴더를 만들 수 없습니다: " d)) nil))
)
(defun ed:ESP:ltm (S / cfg) (setq cfg (ed:ESP:g S "cfg")) (if (= (ed:c1:cfg-get cfg "lts") "1") (ed:ESP:num (ed:c1:cfg-get cfg "ltm"))))
;;; 플롯·미리보기의 UNDO 묶음 상태 ust 는 명령 함수가 듦 (0.1.5, 지침 4.3). *error* 는 플롯 설정·공간·시스템 변수를
;;;  되돌린 뒤(ed:ESP:restore) 묶음을 닫음 (지침 4.6 순서)
;;;  여러 도면 (0.1.8): 현재 도면 출력과 설정·scr 쓰기는 묶음 안, SCRIPT 는 묶음을 닫은 뒤 맨 끝에 (scr)
(defun c:ED_ESP (/ *error* ust S go r st ss i lo sv j cfg scr mg)
  (defun *error* (msg)
    (setq ed:ESP:*tmp* (ed:c1:dcl-delete ed:ESP:*tmp*))
    (if (ed:ESP:restore) (ed:c1:say "[ED_ESP] 플롯을 멈췄습니다 - 이미 만든 장은 그대로, 플롯 설정·공간은 원래대로 되돌림"))
    ;; 미리 읽기로 연 도면을 사슬 규칙으로 정리 (vla- 만, 지침 4.6)
    (if (or ed:ESP:*mrun* ed:ESP:*mdo* ed:ESP:*mdp* ed:ESP:*mdpl* ed:ESP:*pmulti*) (ed:ESP:mstop))
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_ESP] 오류: " msg)))
    (princ))
  ;; 지난 여러 도면 출력이 멈춘 채 남았는지 (스크립트 ESC 등) — 알림 + 결과 파일, 남은 사본 지우기
  (ed:ESP:bcheck)
  ;; 처음 값 = 지난번 [플롯] 때 장치 (0.1.18 — 없으면 지금 공간에 저장된 플롯 설정)
  (setq lo (ed:ESP:lay (ed:ESP:curspace)) sv (ed:ESP:pget lo)
        cfg (ed:ESP:fix (ed:ESP:cfg-load)) j (ed:ESP:start-dev lo sv cfg))
  (setq S (list (cons "cfg" cfg) (cons "sel" nil) (cons "msg" (nth 4 j)) (cons "err" "")
                (cons "fl" nil) (cons "rot" 0) (cons "jobs" nil) (cons "pvi" "") (cons "lo" lo)
                (cons "dev" (nth 0 j)) (cons "med" (nth 1 j)) (cons "ctb" (nth 2 j))
                (cons "file" (nth 3 j)) (cons "ncopy" "1")
                (cons "dtg" "c") (cons "mlst" (car (ed:ESP:md-load))) (cons "mpre" nil) (cons "mprel" nil)))
  (setq go T)
  (if (null (setq r (ed:ESP:load-frames S)))
    (progn
      (ed:c1:say "[ED_ESP] 등록된 도곽이 없습니다.")
      (if (and (ed:ESP:sr-open) (setq r (ed:ESP:load-frames S))) (setq S r) (setq go nil)))
    (setq S r))
  (if go (setq S (ed:ESP:load-dev S)))
  (while go
    ;; 도면 목록 + 미리 읽기 켬: 목록·찾을 곳이 바뀌었으면 창을 열기 전에 미리 읽음 (도면 열기는 창 밖에서 — 지침 4.2)
    (if (and (ed:ESP:mlist-p S) (= (ed:c1:cfg-get (ed:ESP:g S "cfg") "pre") "1") (ed:ESP:g S "mlst") (not (ed:ESP:mfresh S)))
      (setq S (ed:ESP:mpreread S)))
    (setq r (ed:ESP:dialog S) st (car r) S (cadr r) cfg (ed:ESP:g S "cfg"))
    (cond
      ((= st 0) (setq go nil) (ed:c1:say "[ED_ESP] 종료 - 플롯하지 않았습니다."))
      ;; [플롯] 인데 출력 폴더를 만들지 못하면 창으로 돌아감 (0.1.9)
      ((and (= st 1) (not (ed:ESP:ensure-dir S)))
        (setq S (ed:c1:cfg-set S "msg" (strcat "출력 폴더를 만들 수 없습니다: " (ed:ESP:outdir cfg) " - 경로를 고치거나 [찾기...] 로 선택하세요"))))
      ;; (0.3.0) 병합 파일 폴더도 [플롯] 때 만듦 — 못 만들면 창으로 돌아감
      ((and (= st 1) (not (ed:ESP:ensure-mg S)))
        (setq S (ed:c1:cfg-set S "msg" (strcat "병합 파일 폴더를 만들 수 없습니다: " (vl-filename-directory (ed:ESP:mg-path cfg))
                                             " - 경로를 고치거나 [찾기...] 로 선택하세요"))))
      ((and (= st 1) (ed:ESP:mlist-p S))
        (setq go nil)
        (ed:c1:cfg-save "ED_ESP" (ed:ESP:remember S))
        (ed:c1:say (strcat "[ED_ESP] 여러 도면 출력 - 목록 " (itoa (length (ed:ESP:g S "mlst"))) "개 도면 - " (ed:ESP:g S "dev")))
        ;; (0.3.0) 병합 파일 경로는 시작 도면에서 정해 스크립트 도면들에 넘김 (설정 파일의 cfg.mfile — 저장된 ED_ESP.txt 는 칸 그대로)
        (setq mg (ed:ESP:mg-on cfg (= (ed:ESP:g S "file") "1") (ed:ESP:g S "dev")))
        (if mg (setq S (ed:c1:cfg-set S "cfg" (ed:c1:cfg-set cfg "mfile" (ed:ESP:mg-path cfg)))))
        (setq ust (ed:c1:begin '("BACKGROUNDPLOT" "LTSCALE" "CMDECHO")))
        (setq scr (ed:ESP:blaunch S))
        (setq ust (ed:c1:end ust))
        ;; 스크립트로 열 도면이 없으면(목록에 현재 도면만 등) 여기서 병합. 있으면 마지막 스크립트 도면의 bstep 이 병합
        (if (and mg (null scr)) (ed:ESP:mg-batch (ed:ESP:g S "cfg"))))
      ((= st 1)
        (setq go nil)
        (ed:c1:cfg-save "ED_ESP" (ed:ESP:remember S))
        (ed:c1:say (strcat "[ED_ESP] " (itoa (length (ed:ESP:g S "jobs"))) "장 플롯 - " (ed:ESP:g S "dev")))
        (setq ust (ed:c1:begin '("BACKGROUNDPLOT" "LTSCALE" "CMDECHO")))
        (setq r (ed:ESP:run (ed:ESP:g S "jobs") (ed:ESP:g S "dev") (ed:ESP:g S "ctb") (atoi (ed:ESP:g S "ncopy")) (ed:ESP:ltm S) nil))
        (setq ust (ed:c1:end ust))
        (ed:c1:say (strcat "[ED_ESP] 완료 " (itoa (car r)) "장 / 실패 " (itoa (length (cadr r)))
                           (if (= (ed:ESP:g S "file") "1") (strcat " - 폴더: " (ed:ESP:outdir cfg)) "")
                           " (플롯 설정·공간은 원래대로 되돌림)"))
        (foreach x (cadr r) (ed:c1:say (strcat "  실패: " x)))
        ;; (0.3.0) PDF 병합 — 성공한 장만 출력 순서대로. 실패면 알림 창 (개별 PDF 가 남았음을 알게)
        (if (ed:ESP:mg-on cfg (= (ed:ESP:g S "file") "1") (ed:ESP:g S "dev"))
          (progn
            (setq mg (ed:ESP:merge (ed:ESP:mg-files (caddr r)) (ed:ESP:mg-path cfg) (ed:c1:cfg-get cfg "dup")))
            (ed:c1:say (strcat "[ED_ESP] " (cadr mg)))
            (if (and (not (car mg)) ed:ESP:*balert*) (alert (strcat "ED_ESP\n\n" (cadr mg)))))))
      ((= st 2)
        (ed:c1:say "플롯할 도곽(블록·기준 문자)을 선택하세요.")
        (setq ss (ssget '((0 . "INSERT,TEXT,MTEXT"))) i 0 r nil)
        (while (and ss (< i (sslength ss))) (setq r (cons (ssname ss i) r) i (1+ i)))
        (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "sel" r) "msg" (strcat "선택한 객체 " (itoa (length r)) "개"))))
      ((= st 3)
        (if (not (ed:ESP:sr-open))
          (setq S (ed:c1:cfg-set S "msg" "도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).")))
        (if (setq r (ed:ESP:load-frames S)) (setq S r) (setq S (ed:c1:cfg-set S "fl" nil))))
      ((= st 4)
        ;; LT 에는 폴더만 선택하는 창이 없어 저장 창을 빌려 씀 (Shell.Application·WScript.Shell 도 LT 2027 에서 nil — 사전 시험 PDFM0 11-30).
        ;; 파일 이름 칸이 비거나 * 이면 Windows 저장 창이 [저장]을 받지 않음 — LT 2027 은 형식 "" 일 때 기본 이름을 넣어 주지 않고
        ;; 칸에 * 를 둠 (0.1.6, 관리자 사용자 시험 P-3) → 0.1.6~0.2.3 은 '아무 글자나 쓰고 [저장]'.
        ;; (0.3.0, 관리자 2026-11-30 '아무 문자나 입력해야 지정되는 것') 형식을 "pdf" 로 주고 기본 이름 *dirpick* 을 넣어 둠 → 폴더로 들어가
        ;; [저장] 만 누름 (병합 파일 [찾기...] 와 같은 방식). 33 = 1 새 파일 + 32 덮어쓰기 경고 없음. 파일은 만들지 않고 폴더만 씀
        (if (setq r (getfiled "출력 폴더 - 폴더로 들어가 [저장] 을 누르세요 (파일은 만들지 않음)"
                              (strcat (ed:ESP:outdir cfg) ed:ESP:*dirpick* ".pdf") "pdf" 33))
          (setq S (ed:c1:cfg-set S "cfg" (ed:c1:cfg-set cfg "dir" (vl-filename-directory r))))))
      ;; (0.3.0) 병합 파일 찾기 — 저장 창 (PDF, 덮어쓰기 경고 없음: 같은 이름은 '같은 이름' 설정대로). 32 + 1 새 파일
      ((= st 10)
        (if (setq r (getfiled "병합 파일 위치 - 저장할 폴더와 파일 이름" (ed:ESP:mg-path cfg) "pdf" 33))
          (setq S (ed:c1:cfg-set S "cfg" (ed:c1:cfg-set cfg "mfile" r)))))
      ((= st 5) (if (setq r (ed:ESP:load-frames S)) (setq S r)))
      ((= st 6)
        (setq j (ed:ESP:g S "pvi") j (ed:ESP:at (ed:ESP:g S "jobs") (if (and j (wcmatch j "#*")) (atoi j) 0)))
        (if j
          (progn
            (setq ust (ed:c1:begin '("BACKGROUNDPLOT" "LTSCALE" "CMDECHO")))
            (setq r (ed:ESP:run (list j) (ed:ESP:g S "dev") (ed:ESP:g S "ctb") 1 (ed:ESP:ltm S) T))
            (setq ust (ed:c1:end ust))
            (setq S (ed:c1:cfg-set S "msg" (if (cadr r) (strcat "미리보기를 열 수 없습니다 - " (car (cadr r)))
                                             (strcat "미리보기: " (ed:ESP:fdesc (car j)))))))))
      ((= st 7)
        (if (/= (ed:ESP:g S "dev") (ed:ESP:g S "ddev"))
          (setq S (ed:c1:cfg-set S "file" (if (ed:ESP:filedev-p (ed:ESP:g S "dev")) "1" "0"))))
        (setq S (ed:ESP:load-dev S)))
      ((= st 8)
        ;; 도면 목록 창 (MD 블록) — [확인] 이면 목록을 바꾸고 대상을 도면 목록으로
        (if (setq r (ed:ESP:md-edit (ed:ESP:g S "mlst")))
          (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "mlst" (cdr r)) "dtg" "l"))))
      ((= st 9) nil)))
  (setq ust (ed:c1:end ust))
  ;; 여러 도면: 목록 도면을 차례로 여는 스크립트 시작 (명령이 끝난 뒤 실행됨 — 7-4b 8.1 P0)
  (if scr (command "_.SCRIPT" scr))
  (princ)
)

(prompt "\n[ED] 다중 플롯 로드 완료 - 명령: ED_ESP")
(princ)
