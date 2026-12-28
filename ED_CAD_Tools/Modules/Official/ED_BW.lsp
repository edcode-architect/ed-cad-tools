;;;@ID        ED_BW
;;;@이름      벽 구간 끊고 닫기
;;;@분류      Architecture
;;;@명령      ED_BW
;;;@유형      A
;;;@버전      0.2.16
;;;@기준버전  0.2.15
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 BW·G4)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.16 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.15 문구만 바꿈 - 대화창의 '찍어 고름'·'다시 고름'을 '찍어 선택'·'다시 선택'으로 (동작 같음, 관리자 요청 2026-12-24) / 0.2.14 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-24), 동작은 0.2.13 그대로 / 0.2.13 곡선 단열재(ED_AW·AI·AF 가 그리는, 원호가 좌우로 번갈아 휘는 열린 폴리선)도 끊음 - 단열재 바로 바깥 선(단열 경계선 등)과 같은 자리에서 끊어 마감 정리로 물러나거나 나온 만큼 함께 움직임, 원호·사선이 끊는 선을 여러 번 넘나들므로 처음 만나는 점 ~ 마지막 만나는 점 사이를 끊음 (관리자 2026-12-24) / 0.2.12 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-22), 동작은 0.2.11 그대로 / 0.2.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.10 닫는 선 자리의 '이미 있는 선' 은 닫는 선과 같은 레이어 선만 셈 - 구조체 끝은 구조체 레이어 선, 마감 끝은 그 마감 레이어 선만. 다른 레이어 선이 있어도 닫는 선을 그림 (ED_WDR 0.1.5 와 같음, 관리자 2026-12-21) / 0.2.9 벽 끝 닫는 선 자리에 이미 선이 있으면 그리지 않음 - 닫는 선과 같은 줄에 겹친 선(선·경량 폴리선의 곧은 구간, 닫힌 폴리선 포함, 제외 레이어 빼고)이 덮은 부분은 건너뛰고 남은 부분만 그림, 모두 덮이면 그 닫는 선은 안 그림. 지금 화면에 보이는 선으로 찾음. 명령창 결과에 '이미 선이 있어 안 그림' 개수 (관리자 2026-12-14) / 0.2.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.5 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-12-09 '구현 완료 부분은 실행한 것으로 한다') / 0.2.4 마감 정리를 끄면 실내 쪽 마감은 닫지 않음 - 벽 한쪽의 선이 모두 실내 마감 레이어(기본 FIN, 대화창 칸)이면 그 쪽은 끊기만, 외부 쪽(단열·외부 마감)만 가장 바깥 선에서 구조체 면까지 닫음. 머리말 설명 줄 끝에 마침표 (사용설명서 문장 붙음, 관리자 2026-12-06) / 0.2.3 마감 정리를 끄면 마감도 감싸지 않고 벽 끝 면(찍은 두 점)에서 닫음 - 벽 한쪽의 가장 바깥 선에서 구조체 면까지 닫는 선을 그음 (0.2.2 까지는 구조체만 닫고 마감 끝은 열어 둠, 관리자 2026-12-06) / 0.2.2 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.1 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.0 대화창 - 명령을 치면 대화창(끊는 방식·이격 거리·개구부 폭·마감 정리·벽 구조체 구분과 다시 고르기·간격 한도·제외 레이어)이 먼저 뜨고, 끊기 전 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰, 끊을 자리의 T·O·D·W 는 그대로 (관리자 2026-11-11) / 0.1.5 기능 이름만 바꿈 - '벽 두 점 사이 끊기' → '벽 구간 끊고 닫기' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.4 머리말만 바꿈 - @분류 Modify → Architecture (메뉴 건축 그리기로 옮김, 동작 같음, 관리자 2026-11-07) / 0.1.3 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.2 명령 실행 공통(CMD) 블록 갱신 — ED_BP 0.1.4와 같은 수정 (이 명령의 동작은 바뀌지 않음)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 벽 선(마감선 포함)을 두 점 사이에서 끊고, 벽 끝을 닫고 마감을 정리합니다 (개구부 내기).
;;; 사용법 : ED_BW → 대화창(방식·이격 거리·개구부 폭·마감 정리·구분·간격 한도·제외 레이어) → [벽 선 선택]
;;;          → 시작점 → 끝점 (계속 …) Enter = 다음 선택. 끊기 전 빈 Enter = 대화창 다시 (스크립트 실행 중에는 대화창 없이)
;;; 두 점  : 벽 구조체 끝 위치 (개구부 폭은 구조체 기준, 마감은 개구부 안으로 두께만큼 나옴)
;;;          O = 시작점 + 이격 거리 + 개구부 폭 + 방향점 방식 (T 로 되돌림)
;;; 마감   : 벽 한쪽에 선 1개(마감) = 벽 끝을 마감 두께만큼 감쌈 (양쪽 1개씩이면 ㄷ자로 이음).
;;;          벽 한쪽에 선 2개 이상 = 가장 바깥 선은 벽 끝 면에서 닫고, 안쪽 선(단열재 등)은
;;;          가장 바깥 겹 두께만큼 물러나 닫음. 구조체 두 선 사이의 선은 벽 끝 면에서 끊기만.
;;;          마감 정리 끔 = 감싸지 않음. 모든 선을 벽 끝 면에서 끊고, 구조체와 외부 쪽 마감 끝을
;;;          벽 끝 면에서 닫음 (가장 바깥 선 → 구조체 면). 실내 쪽 마감(실내 마감 레이어, 기본 FIN)은 닫지 않음.
;;; 닫는 선: 그 자리(같은 줄)에 닫는 선과 같은 레이어 선이 이미 있으면 겹친 부분은 그리지 않음 (다른 레이어·제외 레이어 선은 없는 것으로 봄).
;;; 구분   : 벽 구조체는 레이어(또는 보이는 색)로 — 처음 한 번 선을 찍어 기억 (대화창에서 다시)
;;; 대상   : 선, 열린 경량 폴리선의 곧은 구간, 곡선 단열재(AW·AI·AF 가 그린 폴리선 — 바로 바깥 선과 같은 자리에서 끊음). 닫힌 폴리선·호는 끊지 않음 (폭파 후 사용)
;;; 기억   : 방식, 이격 거리·개구부 폭(기본 100·900), 마감 정리, 실내 마감 레이어, 구분 기준, 벽 구조체, 간격 한도, 제외 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [명령 실행 공통 CMD]은 ED_BP·BT·HB·BW·BDC가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:BW: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_BW — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 명령 실행 공통 (CMD — 그룹 4 묶음 1b, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_BP·BT·HB·BW·BDC)을 함께 고칩니다.

;;; CAD 명령 실행 → T / nil. command-s 를 vl-catch-all-apply 로 감싸 오류가 나도 멈추지 않음
;;; (LT 2027 사전 확인 시험 ED_MODPROBE 0.1.1: BREAK·BREAKATPOINT·DRAWORDER 동작 확인)
(defun ed:BW:cmd (args)
  (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args))))
)

;;; BREAK: 객체 e 를 월드 좌표 점 p1 ~ p2 사이에서 끊음 (p2 가 nil 이면 한 점) → T / nil
;;;  0.1.0~0.1.1 은 (BREAK e "_F" "_non" p1 "_non" p2) 로 넘겨 객체마다 "유효하지 않은 점"이
;;;  한 번씩 나왔음 (끊기는 됨, 관리자 CAD 시험 2026-10-31). 원인 토큰은 확정 못함
;;;  → AutoLISP 표준 방식: 객체를 (객체 첫점) 으로 넘기면 그 점이 첫 끊기점이 됨. "_F"·"_non" 을 쓰지 않음
;;;  → 점이 오스냅에 끌려가지 않게 명령 동안만 OSMODE 0, 끝나면 바로 되돌림
;;;  2026-11-01: 둘째 점이 없을 때 "@"(= LASTPOINT) 대신 첫 점을 다시 넘김 — getpoint 는 LASTPOINT 를
;;;  바꾸지 않아, 직전 명령의 마지막 점까지 엉뚱한 범위가 잘렸음 (자동 시험 LP-X1·BP-X2)
(defun ed:BW:brk (e p1 p2 / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (ed:BW:cmd (list "_.BREAK" (list e (trans p1 0 1)) (trans (if p2 p2 p1) 0 1))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록 (속성·정점 같은 하위 객체 제외)
(defun ed:BW:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

;;; 끊을 수 있는 곡선인가: 선·호·열린 폴리선·스플라인·타원호 (원·닫힌 객체는 closed 로 따로)
;;;  → 'open / 'closed / nil
(defun ed:BW:curve-kind (e / ed tp)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((wcmatch tp "LINE,ARC") 'open)
    ((= tp "CIRCLE") 'closed)
    ((wcmatch tp "LWPOLYLINE,POLYLINE,SPLINE")
      (if (= 1 (logand 1 (cdr (assoc 70 ed)))) 'closed 'open))
    ((= tp "ELLIPSE")
      (if (equal (rem (abs (- (cdr (assoc 42 ed)) (cdr (assoc 41 ed)))) (* 2.0 pi)) 0.0 1e-9) 'closed 'open)))
)

;;; 곡선 위 점 p 에서 앞뒤로 d 만큼 떨어진 두 점 (곡선 길이 기준) → (p1 p2) / nil
;;;  열린 곡선은 끝을 넘지 않게 자름. 닫힌 곡선은 시작점을 넘으면 한 바퀴 돌려 이어감
;;;  (2026-11-01: 닫힌 곡선도 끝에서 잘라 시작점 근처의 틈이 한쪽만 생겼음 — 자동 시험 BP-X1)
(defun ed:BW:around (e p d / q dist len a b)
  (setq q (vlax-curve-getClosestPointTo e p)
        dist (vlax-curve-getDistAtPoint e q)
        len (vlax-curve-getDistAtParam e (vlax-curve-getEndParam e)))
  (if (and dist len)
    (progn
      (setq a (- dist d) b (+ dist d))
      (if (and (vlax-curve-isClosed e) (< (* 2.0 d) len))
        (progn
          (if (< a 0.0) (setq a (+ a len)))
          (if (> b len) (setq b (- b len))))
        (setq a (max 0.0 a) b (min len b)))
      (if (> (abs (- b a)) 1e-9)
        (list (vlax-curve-getPointAtDist e a) (vlax-curve-getPointAtDist e b)))))
)
;;; ---------- 명령 실행 공통 끝 ----------

;;; 기본 설정 (키 . 문자열 값) — 모두 기억함 (사무소마다 거의 고정된 값)
;;;   mode  : two = 두 점 / open = 시작점 + 이격 거리 + 개구부 폭 + 방향점
;;;   gap·wid : 이격 거리·개구부 폭 (도면 단위, 기본 100·900)
;;;   key   : lay = 벽·마감 구분을 레이어로 / col = 보이는 색으로
;;;   wall  : 벽 구조체 선의 레이어(또는 색) — 처음 한 번 선을 찍어 기억, 설정 W 로 다시 고름
;;;   wrap  : 1 = 마감 정리(감쌈) / 0 = 감싸지 않음 (모든 선을 벽 끝 면에서 끊고, 구조체·외부 쪽 마감 끝을 벽 끝 면에서 닫음)
;;;   fin   : 실내 마감 레이어 (와일드카드, 쉼표로 여러 개, 기본 FIN — AW·AF 의 실내 마감). 마감 정리 끔일 때
;;;           벽 한쪽의 선이 모두 이 레이어면 실내 쪽으로 보고 닫지 않음 (0.2.4)
;;;   excl  : 제외 레이어 (와일드카드, 쉼표로 여러 개)
;;;   lim   : 한 벽으로 보는 이웃 선 사이 최대 간격 (기본 1000 — 방 폭보다 작게, 벽 두께보다 크게)
(setq ed:BW:*defaults* '(("mode" . "two") ("gap" . "100") ("wid" . "900") ("key" . "lay") ("wall" . "")
                         ("wrap" . "1") ("fin" . "FIN") ("excl" . "*CEN*,*CNTL*") ("lim" . "1000")))
(setq ed:BW:*filter* '((0 . "LINE,LWPOLYLINE")))
(setq ed:BW:*hl* nil)
;;; 같은 위치로 보는 거리, 평행으로 보는 각도의 사인 값
(setq ed:BW:*tol* 1e-4)
(setq ed:BW:*par* 1e-3)
;;; 닫는 선 자리에 이미 있는 선으로 보는 거리 (같은 줄에서 이만큼 안, 도면 단위 — 0.2.9)
;;;  이보다 짧게 남는 부분도 그리지 않음
(setq ed:BW:*on* 0.5)
;;; 곡선 단열재로 보는 가장 큰 두께 (0.2.13)
(setq ed:BW:*wave-max* 400.0)

;;; ---------- 계산 (순수 함수 — 모의 시험 대상) ----------
;;; 좌표: 벽 방향 s (u), 벽 두께 방향 o (n). 행(row) = (o 구분값 객체)

;;; 2차원 벡터
(defun ed:BW:sub (a b) (list (- (car a) (car b)) (- (cadr a) (cadr b))))
(defun ed:BW:dot (a b) (+ (* (car a) (car b)) (* (cadr a) (cadr b))))
(defun ed:BW:unit (v / l)
  (setq l (sqrt (ed:BW:dot v v)))
  (if (> l 1e-9) (list (/ (car v) l) (/ (cadr v) l)))
)
(defun ed:BW:cross (a b) (- (* (car a) (cadr b)) (* (cadr a) (car b))))

;;; 점 p 에서 선분 a-b 까지 거리 (2차원)
(defun ed:BW:seg-dist (p a b / d l k)
  (setq d (ed:BW:sub b a) l (ed:BW:dot d d))
  (setq k (if (> l 1e-12) (max 0.0 (min 1.0 (/ (ed:BW:dot (ed:BW:sub p a) d) l))) 0.0))
  (distance (list (car p) (cadr p)) (list (+ (car a) (* (car d) k)) (+ (cadr a) (* (cadr d) k))))
)

;;; 한 벽 묶음: o 순으로 정렬한 행 중 o0 에 가장 가까운 행에서 시작해, 이웃 간격이 lim 이하인 동안 넓힘
(defun ed:BW:cluster (rows o0 lim / srt n i k lo hi best)
  (setq srt (vl-sort rows '(lambda (a b) (< (car a) (car b)))) n (length srt) i 0 k 0 best nil)
  (foreach r srt
    (if (or (null best) (< (abs (- (car r) o0)) best)) (setq best (abs (- (car r) o0)) k i))
    (setq i (1+ i)))
  (setq lo k hi k)
  (while (and (> lo 0) (<= (- (car (nth lo srt)) (car (nth (1- lo) srt))) lim)) (setq lo (1- lo)))
  (while (and (< hi (1- n)) (<= (- (car (nth (1+ hi) srt)) (car (nth hi srt))) lim)) (setq hi (1+ hi)))
  (if srt
    (progn
      (setq i lo k nil)
      (while (<= i hi) (setq k (cons (nth i srt) k) i (1+ i)))
      (reverse k)))
)

;;; o 값 목록에서 같은 값(허용 오차)을 하나로
(defun ed:BW:uniq-o (vals / v out)
  (foreach v vals
    (if (not (vl-some '(lambda (q) (equal q v ed:BW:*tol*)) out)) (setq out (cons v out))))
  (reverse out)
)
;;; o 위치의 첫 행
(defun ed:BW:row-at (rows o)
  (car (vl-remove-if-not '(lambda (x) (equal (car x) o ed:BW:*tol*)) rows))
)
;;; 값 v 가 목록 vals 에서 몇 번째인가 (0부터)
(defun ed:BW:pos (v vals / i k)
  (setq i 0)
  (foreach x vals (if (and (null k) (equal x v ed:BW:*tol*)) (setq k i)) (setq i (1+ i)))
  k
)

;;; 실내 쪽인가: 행 목록이 있고 모두 실내 마감 레이어(pat, 와일드카드·쉼표)면 T (0.2.4)
(defun ed:BW:inner-p (rs pat)
  (and rs pat (/= pat "")
       (vl-every '(lambda (x) (and (entget (caddr x))
                                   (wcmatch (strcase (cdr (assoc 8 (entget (caddr x))))) (strcase pat))))
                 rs))
)

;;; 끊기 계획 (관리자 기준 그림 2026-10-31, 찍은 두 점 = 구조체 벽 끝)
;;;  rows : 한 벽 묶음, wkey : 구조체 구분값, s1 < s2 : 개구부 (구조체 기준), wrap : T = 마감 정리
;;;  각 선의 '밀기' p (개구부 쪽 +) — 왼쪽 끝 s1 + p, 오른쪽 끝 s2 − p 에서 끊음
;;;   구조체·구조체 사이 선 : 0 (벽 끝 면)
;;;   벽 한쪽에 선 1개(마감) : + 마감 두께 → 벽 끝을 감쌈. 양쪽 모두 1개면 두꺼운 쪽 두께로 맞춤
;;;                           개구부가 그 두께의 2배 이하면 감싸지 않고 0 (벽 끝 면에서 구조체 면까지 닫음)
;;;   벽 한쪽에 선 2개 이상 : 가장 바깥 선 0 (벽 끝 면에서 닫음),
;;;                           나머지(단열재 등) − 가장 바깥 겹 두께 (물러나 닫음 → 바깥 겹이 감쌈)
;;;   벽 한쪽의 선 개수는 위치(o) 기준 — 같은 자리에 겹친 선은 하나로 셈
;;;   wrap 이 nil (마감 정리 끔) : 모든 선 0. 닫는 선 = 구조체 + 벽 한쪽마다 가장 바깥 선 → 구조체 면 (0.2.3)
;;;     단 그 쪽 선이 모두 실내 마감 레이어(fin)면 실내 쪽 — 닫지 않음 (0.2.4)
;;;  → (끊기목록 닫는선목록) / 문자열(안내)
;;;     끊기 = (o 왼쪽 오른쪽 객체), 닫는 선 = (s o1 o2 본뜰객체)
(defun ed:BW:plan (rows wkey s1 s2 wrap fin / tol w oa ob la lb ka kb eA eB tA tB nA nB iA iB cuts cls x p k sE sg)
  (setq tol ed:BW:*tol*
        w (vl-remove-if-not '(lambda (x) (= (cadr x) wkey)) rows))
  (cond
    ((< (length w) 2) "구조체(벽) 선이 2개가 안 됩니다")
    (T
      (setq oa (apply 'min (mapcar 'car w)) ob (apply 'max (mapcar 'car w)))
      (if (< (- ob oa) tol)
        "구조체(벽) 선 두 개가 한 줄 위에 있습니다"
        (progn
          ;; 벽 한쪽의 선 위치 — 구조체에 가까운 것부터
          (setq la (ed:BW:uniq-o (vl-sort (vl-remove-if-not '(lambda (v) (< v (- oa tol))) (mapcar 'car rows)) '>))
                lb (ed:BW:uniq-o (vl-sort (vl-remove-if-not '(lambda (v) (> v (+ ob tol))) (mapcar 'car rows)) '<))
                ka (length la) kb (length lb))
          (if (= ka 1) (setq eA (- oa (car la))))
          (if (= kb 1) (setq eB (- (car lb) ob)))
          (if (and eA eB) (setq eA (max eA eB) eB eA))
          ;; 개구부가 감쌀 마감 두께의 2배보다 좁으면 감싸지 않고 벽 끝 면에서 끊어 구조체 면까지 닫음
          ;; (0.1.0 은 마감을 끊지 못한 채 감싸는 선만 그어 서로 엇갈렸음 — CAD 시험 BW-8)
          (if (and eA (<= (- s2 s1) (+ (* 2.0 eA) tol))) (setq eA nil nA T))
          (if (and eB (<= (- s2 s1) (+ (* 2.0 eB) tol))) (setq eB nil nB T))
          (if (>= ka 2) (setq tA (- (nth (- ka 2) la) (last la))))
          (if (>= kb 2) (setq tB (- (last lb) (nth (- kb 2) lb))))
          ;; 실내 쪽: 벽 한쪽의 선이 모두 실내 마감 레이어 (마감 정리 끔일 때 닫지 않음, 0.2.4)
          (setq iA (ed:BW:inner-p (vl-remove-if-not '(lambda (x) (< (car x) (- oa tol))) rows) fin)
                iB (ed:BW:inner-p (vl-remove-if-not '(lambda (x) (> (car x) (+ ob tol))) rows) fin))
          ;; 선마다 밀기 값
          (foreach x rows
            (setq p (cond ((not wrap) 0.0)
                          ((setq k (ed:BW:pos (car x) la)) (cond (eA eA) ((= k (1- ka)) 0.0) (T (- tA))))
                          ((setq k (ed:BW:pos (car x) lb)) (cond (eB eB) ((= k (1- kb)) 0.0) (T (- tB))))
                          (T 0.0)))
            (setq cuts (cons (list (car x) (+ s1 p) (- s2 p) (caddr x)) cuts)))
          ;; 닫는 선 (양 끝)
          (foreach sE (list (list s1 1.0) (list s2 -1.0))
            (setq sg (cadr sE) sE (car sE))
            (setq cls (cons (list sE oa ob (caddr (ed:BW:row-at w oa))) cls))
            (if wrap
              (progn
                (cond
                  ((and eA eB) (setq cls (cons (list (+ sE (* sg eA)) (car la) (car lb) (caddr (ed:BW:row-at rows (car la)))) cls)))
                  (eA (setq cls (cons (list (+ sE (* sg eA)) (car la) ob (caddr (ed:BW:row-at rows (car la)))) cls)))
                  (eB (setq cls (cons (list (+ sE (* sg eB)) (car lb) oa (caddr (ed:BW:row-at rows (car lb)))) cls))))
                (if nA (setq cls (cons (list sE (car la) oa (caddr (ed:BW:row-at rows (car la)))) cls)))
                (if nB (setq cls (cons (list sE (car lb) ob (caddr (ed:BW:row-at rows (car lb)))) cls)))
                (if tA
                  (setq cls (cons (list sE (last la) oa (caddr (ed:BW:row-at rows (last la)))) cls)
                        cls (cons (list (- sE (* sg tA)) oa (nth (- ka 2) la) (caddr (ed:BW:row-at rows (nth (- ka 2) la)))) cls)))
                (if tB
                  (setq cls (cons (list sE (last lb) ob (caddr (ed:BW:row-at rows (last lb)))) cls)
                        cls (cons (list (- sE (* sg tB)) ob (nth (- kb 2) lb) (caddr (ed:BW:row-at rows (nth (- kb 2) lb)))) cls))))
              ;; 마감 정리 끔 (0.2.3): 감싸지 않고 마감 끝도 벽 끝 면에서 닫음 — 가장 바깥 선 → 구조체 면
              ;; 실내 쪽(iA·iB)은 닫지 않음 (0.2.4)
              (progn
                (if (and (> ka 0) (not iA)) (setq cls (cons (list sE (last la) oa (caddr (ed:BW:row-at rows (last la)))) cls)))
                (if (and (> kb 0) (not iB)) (setq cls (cons (list sE (last lb) ob (caddr (ed:BW:row-at rows (last lb)))) cls))))))
          (list (reverse cuts) (reverse cls))))))
)

;;; 벽 좌표 (s o) → 월드 점. fr = (원점 u n z)
(defun ed:BW:W (fr s o / org u n)
  (setq org (car fr) u (cadr fr) n (caddr fr))
  (list (+ (car org) (* (car u) s) (* (car n) o)) (+ (cadr org) (* (cadr u) s) (* (cadr n) o)) (cadddr fr))
)

;;; ---------- 도면 다루기 ----------
(defun ed:BW:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))
(defun ed:BW:onoff (cfg key) (if (ed:BW:yes-p cfg key) "켬" "끔"))
(defun ed:BW:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if (and v (> v 0.0)) v def)
)
(defun ed:BW:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn (setq s (vl-string-right-trim "0" s)) (setq s (vl-string-right-trim "." s))))
  s
)
(defun ed:BW:hl (lst on / e)
  (foreach e lst (vl-catch-all-apply 'redraw (list e (if on 3 4))))
)
(defun ed:BW:excl-p (e pat)
  (and pat (/= pat "") (wcmatch (strcase (cdr (assoc 8 (entget e)))) (strcase pat)))
)

;;; 벽·마감 구분값: 레이어 이름 또는 보이는 색 (ByLayer 면 레이어 색, 트루컬러 구분)
(defun ed:BW:key (e cfg / ed c ld)
  (setq ed (entget e))
  (if (= (ed:c1:cfg-get cfg "key") "col")
    (cond
      ((assoc 420 ed) (strcat "RGB" (itoa (cdr (assoc 420 ed)))))
      ((and (setq c (cdr (assoc 62 ed))) (/= c 256)) (itoa (if (= c 0) 7 c)))
      (T
        (setq ld (entget (tblobjname "LAYER" (cdr (assoc 8 ed)))))
        (if (assoc 420 ld) (strcat "RGB" (itoa (cdr (assoc 420 ld)))) (itoa (abs (cdr (assoc 62 ld)))))))
    (strcase (cdr (assoc 8 ed))))
)
(defun ed:BW:key-txt (k cfg)
  (cond ((= (ed:c1:cfg-get cfg "key") "lay") (strcat "레이어 " k))
        ((= (substr k 1 3) "RGB") "트루컬러")
        (T (strcat "색 " k)))
)

;;; 객체의 곧은 구간 목록 ((a b) …), 월드. 선, 열린 경량 폴리선의 볼록 0 구간
(defun ed:BW:segs (e / ed tp pts bs z i out x)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)))))
    ((and (= tp "LWPOLYLINE") (= 0 (logand 1 (cdr (assoc 70 ed)))))
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)))
      (foreach x ed
        (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x) z) pts) bs (cons 0.0 bs)))
              ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
      (setq pts (reverse pts) bs (reverse bs) i 0)
      (while (< i (1- (length pts)))
        (if (equal (nth i bs) 0.0 1e-9) (setq out (cons (list (nth i pts) (nth (1+ i) pts)) out)))
        (setq i (1+ i)))
      (reverse out)))
)

;;; 기준 구간: 점 p 에서 lim 안의 구간 중 방향 d 와 가장 나란한 것 (같으면 가까운 것) → (객체 a b)
(defun ed:BW:pick-ref (lst p d lim / e sg best bs bd sc dd du)
  (setq du (ed:BW:unit d))
  (foreach e lst
    (if (entget e)
      (foreach sg (ed:BW:segs e)
        (setq dd (ed:BW:seg-dist p (car sg) (cadr sg)))
        (if (and du (<= dd lim) (ed:BW:unit (ed:BW:sub (cadr sg) (car sg))))
          (progn
            (setq sc (abs (ed:BW:dot du (ed:BW:unit (ed:BW:sub (cadr sg) (car sg))))))
            (if (or (null best) (> sc (+ bs 1e-6)) (and (> sc (- bs 1e-6)) (< dd bd)))
              (setq best (list e (car sg) (cadr sg)) bs sc bd dd)))))))
  best
)

;;; 개구부 가운데 smid 를 지나는, 벽 방향과 나란한 구간 → 행 목록 ((o 구분값 객체) …)
(defun ed:BW:rows (lst org u n smid cfg / e sg a b sa sb out)
  (foreach e lst
    (if (entget e)
      (foreach sg (ed:BW:segs e)
        (setq a (car sg) b (cadr sg))
        (if (and (ed:BW:unit (ed:BW:sub b a))
                 (< (abs (ed:BW:cross u (ed:BW:unit (ed:BW:sub b a)))) ed:BW:*par*))
          (progn
            (setq sa (ed:BW:dot (ed:BW:sub a org) u) sb (ed:BW:dot (ed:BW:sub b org) u))
            (if (<= (- (min sa sb) ed:BW:*tol*) smid (+ (max sa sb) ed:BW:*tol*))
              (setq out (cons (list (/ (+ (ed:BW:dot (ed:BW:sub a org) n) (ed:BW:dot (ed:BW:sub b org) n)) 2.0)
                                    (ed:BW:key e cfg) e)
                              out))))))))
  out
)

;;; 벽 구조체 구분값 정하기: 묶음에 하나뿐이면 그것, 기억한 값이 있으면 그것, 아니면 선을 찍어 정하고 기억
;;;  → (cfg . 구분값) / (cfg . nil)
(defun ed:BW:wall-key (rows cfg / ks x s k)
  (foreach x rows (if (not (member (cadr x) ks)) (setq ks (cons (cadr x) ks))))
  (cond
    ((= (length ks) 1) (cons cfg (car ks)))
    ((member (ed:c1:cfg-get cfg "wall") ks) (cons cfg (ed:c1:cfg-get cfg "wall")))
    (T
      (ed:c1:say "  벽 구조체 선(예: 콘크리트·조적 벽선)을 하나 찍으세요. 다음부터 기억합니다.")
      (setq s (entsel "\n벽 구조체 선 선택: "))
      (setq k (if s (ed:BW:key (car s) cfg)))
      (cond ((null k) (cons cfg nil))
            ((member k ks)
              (setq cfg (ed:c1:cfg-set cfg "wall" k))
              (ed:c1:cfg-save "ED_BW" cfg)
              (cons cfg k))
            (T (ed:c1:say "  → 이 벽에 없는 레이어(색)의 선입니다.") (cons cfg nil)))))
)

;;; 끊기 실행: 행의 o 에서 왼쪽~오른쪽 사이를 BREAK → (상태 새조각목록) 상태 = 'ok / 'none(끊을 것 없음) / 'fail
(defun ed:BW:do-cut (lst c fr / e hit pm q1 q2 e0)
  (setq pm (ed:BW:W fr (/ (+ (cadr c) (caddr c)) 2.0) (car c)))
  (foreach e (cons (cadddr c) lst)
    (if (and (not hit) (entget e)
             (< (distance (ed:BW:p2 pm) (ed:BW:p2 (vlax-curve-getClosestPointTo e pm))) ed:BW:*tol*))
      (setq hit e)))
  (if hit
    (progn
      (setq q1 (vlax-curve-getClosestPointTo hit (ed:BW:W fr (cadr c) (car c)))
            q2 (vlax-curve-getClosestPointTo hit (ed:BW:W fr (caddr c) (car c))))
      (if (> (distance q1 q2) ed:BW:*tol*)
        (progn
          (setq e0 (entlast))
          (if (ed:BW:brk hit q1 q2) (list 'ok (ed:BW:after e0)) (list 'fail nil)))
        (list 'none nil)))
    (list 'none nil))
)
(defun ed:BW:p2 (p) (list (car p) (cadr p)))

;;; 객체의 곧은 구간 전부 ((a b) …), 월드 — 이미 있는 선 찾기용 (0.2.9)
;;;  ed:BW:segs 와 달리 닫힌 경량 폴리선도 넣고, 닫는 구간(끝 → 처음)까지 넣음
(defun ed:BW:segs-any (e / ed tp pts bs z i n out x)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (cond
    ((= tp "LINE") (list (list (cdr (assoc 10 ed)) (cdr (assoc 11 ed)))))
    ((= tp "LWPOLYLINE")
      (setq z (cond ((cdr (assoc 38 ed))) (0.0)))
      (foreach x ed
        (cond ((= (car x) 10) (setq pts (cons (list (cadr x) (caddr x) z) pts) bs (cons 0.0 bs)))
              ((and (= (car x) 42) bs) (setq bs (cons (cdr x) (cdr bs))))))
      (setq pts (reverse pts) bs (reverse bs) n (length pts) i 0)
      (while (< i n)
        (if (and (or (< i (1- n)) (= 1 (logand 1 (cdr (assoc 70 ed)))))
                 (equal (nth i bs) 0.0 1e-9))
          (setq out (cons (list (nth i pts) (nth (rem (1+ i) n) pts)) out)))
        (setq i (1+ i)))
      (reverse out)))
)

;;; 선분 a-b(월드) 자리에 이미 있는 선이 덮은 구간 → ((t1 t2) …), t = a 에서 잰 거리 (0.2.9)
;;;  같은 줄(평행, 거리 ed:BW:*on* 이하)에 겹친 곧은 구간만. 끝점만 닿은 선은 셈에 넣지 않음
;;;  0.2.10 레이어 lay 의 선만 셈 (닫는 선과 같은 레이어 — 다른 레이어 선이 있어도 닫는 선을 그림)
;;;  찾기는 지금 화면의 걸침 선택(ssget _C, 사용자 좌표) — 화면 밖 선은 못 찾고 전처럼 그림
(defun ed:BW:covered (a b excl lay / on u len c1 c2 ss i e sg p q ta tb out)
  (setq on ed:BW:*on* u (ed:BW:unit (ed:BW:sub b a)) len (distance (ed:BW:p2 a) (ed:BW:p2 b))
        c1 (trans a 0 1) c2 (trans b 0 1))
  (if u
    (setq ss (vl-catch-all-apply 'ssget
               (list "_C"
                     (list (- (min (car c1) (car c2)) on) (- (min (cadr c1) (cadr c2)) on))
                     (list (+ (max (car c1) (car c2)) on) (+ (max (cadr c1) (cadr c2)) on))
                     '((0 . "LINE,LWPOLYLINE"))))))
  (if (and ss (not (vl-catch-all-error-p ss)))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (if (and (not (ed:BW:excl-p e excl)) (= (strcase (cdr (assoc 8 (entget e)))) (strcase lay)))
          (foreach sg (ed:BW:segs-any e)
            (setq p (car sg) q (cadr sg))
            (if (and (ed:BW:unit (ed:BW:sub q p))
                     (< (abs (ed:BW:cross u (ed:BW:unit (ed:BW:sub q p)))) ed:BW:*par*)
                     (<= (abs (ed:BW:cross u (ed:BW:sub p a))) on))
              (progn
                (setq ta (ed:BW:dot (ed:BW:sub p a) u) tb (ed:BW:dot (ed:BW:sub q a) u))
                (setq p (max 0.0 (min ta tb)) q (min len (max ta tb)))
                (if (> (- q p) on) (setq out (cons (list p q) out))))))))))
  out
)

;;; 0~len 에서 덮인 구간 cov 를 뺀 나머지 → ((t1 t2) …), ed:BW:*on* 보다 긴 것만 (0.2.9)
(defun ed:BW:gaps (len cov / cur x out)
  (setq cur 0.0)
  (foreach x (vl-sort cov '(lambda (m k) (< (car m) (car k))))
    (if (> (car x) (+ cur ed:BW:*on*)) (setq out (cons (list cur (car x)) out)))
    (setq cur (max cur (cadr x))))
  (if (> len (+ cur ed:BW:*on*)) (setq out (cons (list cur len) out)))
  (reverse out)
)

;;; 닫는 선 그리기: 본뜰 객체의 레이어·색·선종류·선종류 축척·선가중치를 그대로
;;;  0.2.9 그 자리에 이미 선이 있으면 덮인 부분은 그리지 않음 (excl = 제외 레이어 — 없는 선으로 봄)
;;;  → (그은 선 수 안그림) 안그림 = 1 (모두 덮여 하나도 안 그음) / 0
(defun ed:BW:do-close (c fr excl / ed a b x len u g n pa pb ly)
  (setq ed (if (entget (cadddr c)) (entget (cadddr c)))
        a (ed:BW:W fr (car c) (cadr c)) b (ed:BW:W fr (car c) (caddr c)) n 0
        ly (if ed (cdr (assoc 8 ed)) (getvar "CLAYER")))
  (if (> (distance a b) ed:BW:*tol*)
    (progn
      (setq len (distance (ed:BW:p2 a) (ed:BW:p2 b)) u (ed:BW:unit (ed:BW:sub b a))
            g (ed:BW:gaps len (ed:BW:covered a b excl ly)))
      (foreach x g
        (setq pa (if (equal (car x) 0.0 1e-9) a
                   (list (+ (car a) (* (car u) (car x))) (+ (cadr a) (* (cadr u) (car x))) (caddr a)))
              pb (if (equal (cadr x) len 1e-9) b
                   (list (+ (car a) (* (car u) (cadr x))) (+ (cadr a) (* (cadr u) (cadr x))) (caddr a))))
        (if (entmakex (append (list '(0 . "LINE") (cons 8 ly))
                              (if ed (vl-remove-if-not '(lambda (x) (member (car x) '(6 62 370 48 420))) ed))
                              (list (cons 10 pa) (cons 11 pb))))
          (setq n (1+ n))))
      (list n (if g 0 1)))
    (list 0 0))
)

;;; ---------- 곡선 단열재 알아보기 (WV) — ED_WDR·BW·WFL 이 같은 코드 (접두사만 다름). 고칠 때는 함께 고칩니다 ----------
;;; 폴리선 꼭짓점 → 벽 좌표 ((s o 볼록값) …). fr = (원점 u n z)
(defun ed:BW:pl-v (e fr / x d out)
  (foreach x (entget e)
    (cond ((= (car x) 10)
            (setq d (ed:BW:sub (cdr x) (car fr)) out (cons (list (ed:BW:dot d (cadr fr)) (ed:BW:dot d (caddr fr)) 0.0) out)))
          ((and (= (car x) 42) out) (setq out (cons (list (car (car out)) (cadr (car out)) (cdr x)) (cdr out))))))
  (reverse out)
)
;;; 곡선 단열재 모양인가 (두께는 안 봄): 도면 평면에 놓인 열린 경량 폴리선, 원호 둘 이상이 번갈아 반대로 휘고
;;;  원호 사이 곧은 구간은 하나까지 (모서리를 둥글린 폴리선은 같은 쪽으로 휘어 걸러짐)
(defun ed:BW:wave-p (e / ed bs b last n ln ok)
  (setq ed (entget e))
  (if (and (= (cdr (assoc 0 ed)) "LWPOLYLINE") (= 0 (logand 1 (cdr (assoc 70 ed))))
           (or (null (assoc 210 ed)) (equal (cdr (assoc 210 ed)) '(0.0 0.0 1.0) 1e-9)))
    (progn
      (setq bs (mapcar 'caddr (ed:BW:pl-v e '((0.0 0.0) (1.0 0.0) (0.0 1.0) 0.0))) n 0 ln 0 ok T)
      (while (and ok (cdr bs))
        (setq b (car bs) bs (cdr bs))
        (cond
          ((equal b 0.0 1e-9) (setq ln (1+ ln)) (if (> ln 1) (setq ok nil)))
          ((and last (> (* last b) 0.0)) (setq ok nil))
          (T (setq last b n (1+ n) ln 0))))
      (and ok (>= n 2))))
)
;;; 벽 방향 틀 fr 에서 곡선 단열재의 두께 범위 → (o최소 o최대 객체) / nil (모양이 아니거나 wave-max 보다 두꺼움)
(defun ed:BW:wave (e fr / v a b os)
  (if (ed:BW:wave-p e)
    (progn
      (setq v (ed:BW:pl-v e fr) os (mapcar 'cadr v))
      (while (cdr v)
        (setq a (car v) b (cadr v) v (cdr v))
        ;; 원호 가운데 점의 o = 현 가운데에서 볼록 값만큼 현의 오른쪽
        (setq os (cons (- (/ (+ (cadr a) (cadr b)) 2.0) (* 0.5 (caddr a) (- (car b) (car a)))) os)))
      (if (<= (- (apply 'max os) (apply 'min os)) ed:BW:*wave-max*)
        (list (apply 'min os) (apply 'max os) e))))
)
;;; 꼭짓점 목록 v 의 폴리선이 s = c 와 만나는 점들 → ((매개변수 s o) …), 매개변수 = 구간 번호 + 구간 안 비율(0~1)
(defun ed:BW:wave-xs (v c / i a b d ch th sg r h cx cy k a0 ac f ph out)
  (setq i 0)
  (while (cdr v)
    (setq a (car v) b (cadr v) v (cdr v) d (ed:BW:sub b a) ch (sqrt (ed:BW:dot d d)))
    (cond
      ((< ch 1e-9))
      ((equal (caddr a) 0.0 1e-9)
        (if (and (> (abs (car d)) 1e-9) (<= 0.0 (setq f (/ (- c (car a)) (car d))) 1.0))
          (setq out (cons (list (+ i f) c (+ (cadr a) (* f (cadr d)))) out))))
      (T
        (setq th (* 4.0 (atan (abs (caddr a)))) sg (if (> (caddr a) 0.0) 1.0 -1.0)
              r (/ ch (* 2.0 (sin (/ th 2.0)))) h (* sg r (cos (/ th 2.0)))
              cx (- (/ (+ (car a) (car b)) 2.0) (* (/ (cadr d) ch) h))
              cy (+ (/ (+ (cadr a) (cadr b)) 2.0) (* (/ (car d) ch) h))
              k (/ (- c cx) r))
        (if (<= (abs k) 1.0)
          (progn
            (setq a0 (atan (- (cadr a) cy) (- (car a) cx)) ac (atan (sqrt (max 0.0 (- 1.0 (* k k)))) k))
            (foreach ph (list ac (- ac))
              (setq f (* sg (- ph a0)))
              (while (< f -1e-9) (setq f (+ f (* 2.0 pi))))
              (while (>= f (- (* 2.0 pi) 1e-9)) (setq f (- f (* 2.0 pi))))
              (if (<= f (+ th 1e-9))
                (setq out (cons (list (+ i (max 0.0 (min 1.0 (/ f th)))) c (+ cy (* r (sin ph)))) out))))))))
    (setq i (1+ i)))
  out
)
;;; ---------- 곡선 단열재 알아보기 끝 ----------
;;; ---------- 곡선 단열재 끊기 (WVC) — ED_WDR·BW 가 같은 코드 (접두사만 다름). 고칠 때는 함께 고칩니다 ----------
;;; 곡선 단열재 e 를 벽 좌표 s1 ~ s2 에서 끊음 → 'ok / 'none / 'fail
;;;  원호·사선이 끊는 선을 여러 번 넘나들므로 처음 만나는 점 ~ 마지막 만나는 점 사이를 없앰 (AW 의 띠 끝 자르기와 같은 모양)
;;;  끝이 s1 ~ s2 안에 있으면 그 끝까지, 모두 안에 있으면 지움
(defun ed:BW:wave-cut (e fr s1 s2 / v z a b ina inb xs p q)
  (setq v (ed:BW:pl-v e fr) z (cond ((cdr (assoc 38 (entget e)))) (0.0))
        a (car v) b (last v)
        ina (< (+ s1 ed:BW:*tol*) (car a) (- s2 ed:BW:*tol*)) inb (< (+ s1 ed:BW:*tol*) (car b) (- s2 ed:BW:*tol*))
        xs (vl-sort (append (ed:BW:wave-xs v s1) (ed:BW:wave-xs v s2)) '(lambda (m k) (< (car m) (car k)))))
  (cond
    ((and ina inb) (if xs 'none (if (entdel e) 'ok 'fail)))
    ((null xs) 'none)
    (T
      (setq p (if ina a (cdr (car xs))) q (if inb b (cdr (last xs)))
            p (ed:BW:W fr (car p) (cadr p)) q (ed:BW:W fr (car q) (cadr q))
            p (list (car p) (cadr p) z) q (list (car q) (cadr q) z))
      (cond ((<= (distance p q) ed:BW:*tol*) 'none)
            ((ed:BW:brk e p q) 'ok)
            (T 'fail))))
)
;;; ---------- 곡선 단열재 끊기 끝 ----------
;;; 개구부 자리를 지나는 곡선 단열재와 끊을 자리 (0.2.13) → ((객체 왼쪽 오른쪽) …)
;;;  rows = 한 벽 묶음, cuts = 끊기 계획의 (o 왼쪽 오른쪽 객체) 목록. 구조체 바깥 단열재는 바로 바깥 선과 같은 자리,
;;;  구조체 두 선 사이이거나 바깥 선이 없으면 벽 끝 면 (s1 ~ s2)
(defun ed:BW:wave-cuts (lst fr rows wkey cuts s1 s2 lim / os oa ob e x m c k out)
  (setq os (mapcar 'car (vl-remove-if-not '(lambda (x) (= (cadr x) wkey)) rows))
        oa (apply 'min os) ob (apply 'max os) os (mapcar 'car rows))
  (foreach e lst
    (if (and (entget e) (setq x (ed:BW:wave e fr))
             (<= (car x) (+ (apply 'max os) lim)) (>= (cadr x) (- (apply 'min os) lim))
             (ed:BW:wave-xs (ed:BW:pl-v e fr) (/ (+ s1 s2) 2.0)))
      (progn
        (setq m (/ (+ (car x) (cadr x)) 2.0) c nil)
        (foreach k cuts
          (cond
            ((and (< m oa) (<= (car k) (+ (car x) ed:BW:*on*)) (< (car k) (- oa ed:BW:*tol*)))
              (if (or (null c) (> (car k) (car c))) (setq c k)))
            ((and (> m ob) (>= (car k) (- (cadr x) ed:BW:*on*)) (> (car k) (+ ob ed:BW:*tol*)))
              (if (or (null c) (< (car k) (car c))) (setq c k)))))
        (setq out (cons (list e (if c (cadr c) s1) (if c (caddr c) s2)) out)))))
  out
)

;;; 한 자리 끊기: 점 p1·방향점 d (월드), 개구부 s1~s2 (s2 가 nil 이면 d 를 벽 방향에 투영한 거리)
;;;  → (cfg 끊음수 닫는선수 실패수 새조각목록 안그린닫는선수) / 안내 문자열
(defun ed:BW:cut-at (lst p1 d s1 s2 cfg / lim ref u n org fr rows cl wk plan res c r nc nl fail ns x wv ln e0)
  (setq lim (ed:BW:num cfg "lim" 1000.0)
        ref (ed:BW:pick-ref lst p1 (ed:BW:sub d p1) lim))
  (if (null ref)
    "찍은 점 가까이에 벽 선이 없습니다"
    (progn
      (setq u (ed:BW:unit (ed:BW:sub (caddr ref) (cadr ref))))
      (if (< (ed:BW:dot u (ed:BW:sub d p1)) 0.0) (setq u (list (- (car u)) (- (cadr u)))))
      (setq n (list (- (cadr u)) (car u))
            org (ed:BW:p2 p1)
            fr (list org u n (cond ((caddr (cadr ref))) (0.0))))
      ;; 두 점 방식: 끝점을 벽 방향에 투영 (대각선으로 찍어도 개구부 폭은 벽 방향 길이)
      (if (null s2) (setq s2 (ed:BW:dot (ed:BW:sub d org) u)))
      (setq rows (ed:BW:rows lst org u n (/ (+ s1 s2) 2.0) cfg)
            cl (ed:BW:cluster rows (ed:BW:dot (ed:BW:sub (cadr ref) org) n) lim))
      (cond
        ((< (- s2 s1) ed:BW:*tol*) "두 점이 벽 방향으로 떨어져 있지 않습니다")
        ((< (length cl) 2) "개구부 자리를 지나는 벽 선이 2개가 안 됩니다")
        ((null (cdr (setq wk (ed:BW:wall-key cl cfg)))) "벽 구조체를 정하지 못했습니다")
        ((= (type (setq plan (ed:BW:plan cl (cdr wk) s1 s2 (ed:BW:yes-p cfg "wrap") (ed:c1:cfg-get cfg "fin")))) 'STR) plan)
        (T
          (setq nc 0 nl 0 fail 0 ns 0 res nil
                wv (ed:BW:wave-cuts lst fr cl (cdr wk) (car plan) s1 s2 lim)
                ln (vl-remove-if '(lambda (e) (assoc e wv)) lst))
          (foreach c (car plan)
            (if (> (- (caddr c) (cadr c)) ed:BW:*tol*)
              (progn
                ;; 이번 자리에서 먼저 끊어 생긴 조각도 찾음 (한 폴리선이 벽 양쪽을 지날 때)
                (setq r (ed:BW:do-cut (append ln res) c fr))
                (cond ((eq (car r) 'ok) (setq nc (1+ nc) res (append res (cadr r))))
                      ((eq (car r) 'fail) (setq fail (1+ fail)))))
              (setq fail (1+ fail))))
          ;; 0.2.13 곡선 단열재
          (foreach c wv
            (setq e0 (entlast)
                  r (if (> (- (caddr c) (cadr c)) ed:BW:*tol*) (ed:BW:wave-cut (car c) fr (cadr c) (caddr c)) 'fail))
            (cond ((eq r 'ok) (setq nc (1+ nc) res (append res (ed:BW:after e0))))
                  ((eq r 'fail) (setq fail (1+ fail)))))
          ;; 0.2.9 닫는 선 자리에 이미 선이 있으면 그 부분은 그리지 않음
          (foreach c (cadr plan)
            (setq x (ed:BW:do-close c fr (ed:c1:cfg-get cfg "excl"))
                  nl (+ nl (car x)) ns (+ ns (cadr x))))
          (list (car wk) nc nl fail res ns)))))
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [벽 선 선택] → 명령창에서 벽 선 선택 → 끊을 자리, 끊기 전 빈 Enter = 대화창 다시
(setq ed:BW:*dcl*
  '("ed_bw : dialog {"
    "  label = \"벽 구간 끊고 닫기 (ED_BW)\";"
    "  : boxed_radio_column {"
    "    key = \"mode\"; label = \"끊는 방식 (명령창에서 T·O 로도 바꿈)\";"
    "    : radio_button { key = \"two\"; label = \"두 점 - 벽 구조체 끝 위치 두 곳\"; }"
    "    : radio_button { key = \"open\"; label = \"이격 거리 + 개구부 폭 - 시작점과 개구부 쪽 방향점\"; }"
    "  }"
    "  : row { fixed_width = true; alignment = left;"
    "    : edit_box { key = \"gap\"; label = \"이격 거리\"; edit_width = 8; fixed_width = true; }"
    "    : edit_box { key = \"wid\"; label = \"개구부 폭\"; edit_width = 8; fixed_width = true; }"
    "  }"
    "  : toggle { key = \"wrap\"; label = \"마감 정리 - 벽 끝을 마감 두께만큼 감쌈 (끄면 감싸지 않고 벽 끝 면에서 외부 마감까지 닫음)\"; }"
    "  : edit_box { key = \"fin\"; label = \"실내 마감 레이어 (마감 정리 끔일 때 이 쪽 끝은 닫지 않음, 쉼표로 여러 개)\"; edit_width = 16; }"
    "  : boxed_column { label = \"벽 구조체 구분\";"
    "    : radio_row { key = \"key\";"
    "      : radio_button { key = \"lay\"; label = \"레이어로\"; }"
    "      : radio_button { key = \"col\"; label = \"보이는 색으로\"; }"
    "    }"
    "    : text { key = \"wallt\"; width = 60; }"
    "    : toggle { key = \"wreset\"; label = \"다음에 끊을 때 벽 구조체 선을 다시 찍어 선택\"; }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lim\"; label = \"한 벽으로 보는 선 간격 한도\"; edit_width = 8; fixed_width = true; }"
    "      : text { label = \"벽 두께보다 크게, 방 폭보다 작게\"; }"
    "    }"
    "  }"
    "  : edit_box { key = \"excl\"; label = \"제외 레이어 (쉼표로 여러 개, * 사용, 비우면 없음)\"; edit_width = 30; }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"벽 선 선택\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:BW:*nodlg* 를 켬
(defun ed:BW:no-dlg-p () (or ed:BW:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

(defun ed:BW:dlg-sync (cfg / k)
  (foreach k '("gap" "wid") (mode_tile k (if (= (get_tile "mode") "open") 0 1)))
  (set_tile "wallt"
    (cond ((/= (get_tile "key") (ed:c1:cfg-get cfg "key")) "지금 벽 구조체: (구분을 바꿨으므로 다음에 끊을 때 다시 선택)")
          ((= (ed:c1:cfg-get cfg "wall") "") "지금 벽 구조체: (처음 끊을 때 선을 찍어 선택)")
          (T (strcat "지금 벽 구조체: " (ed:BW:key-txt (ed:c1:cfg-get cfg "wall") cfg)))))
)

(defun ed:BW:dlg-init (cfg / k)
  (set_tile "mode" (if (= (ed:c1:cfg-get cfg "mode") "open") "open" "two"))
  (set_tile "key" (if (= (ed:c1:cfg-get cfg "key") "col") "col" "lay"))
  (foreach k '("gap" "wid" "lim" "excl" "fin") (set_tile k (ed:c1:cfg-get cfg k)))
  (set_tile "wrap" (if (ed:BW:yes-p cfg "wrap") "1" "0"))
  (set_tile "wreset" "0")
  (set_tile "msg" "")
  (ed:BW:dlg-sync cfg)
  (action_tile "mode" "(ed:BW:dlg-sync cfg)")
  (action_tile "key" "(ed:BW:dlg-sync cfg)")
)

;;; 대화창 칸 → cfg (검사 없이). 구분을 바꾸거나 '다시 찍어 선택'이면 벽 구조체 기억을 지움
(defun ed:BW:dlg-grab (cfg / v k)
  (if (member (setq v (get_tile "mode")) '("two" "open")) (setq cfg (ed:c1:cfg-set cfg "mode" v)))
  (setq v (get_tile "key"))
  (if (and (member v '("lay" "col")) (/= v (ed:c1:cfg-get cfg "key")))
    (setq cfg (ed:c1:cfg-set (ed:c1:cfg-set cfg "key" v) "wall" "")))
  (if (= (get_tile "wreset") "1") (setq cfg (ed:c1:cfg-set cfg "wall" "")))
  (foreach k '("gap" "wid" "lim" "excl" "fin") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (ed:c1:cfg-set cfg "wrap" (if (= (get_tile "wrap") "1") "1" "0"))
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:BW:dlg-check (cfg / v)
  (cond
    ((and (= (ed:c1:cfg-get cfg "mode") "open")
          (not (and (setq v (distof (ed:c1:cfg-get cfg "gap") 2)) (> v 0.0))))
      "이격 거리는 0보다 큰 숫자로 넣으세요 (0 이면 두 점 방식을 쓰세요).")
    ((and (= (ed:c1:cfg-get cfg "mode") "open")
          (not (and (setq v (distof (ed:c1:cfg-get cfg "wid") 2)) (> v 0.0))))
      "개구부 폭은 0보다 큰 숫자로 넣으세요.")
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "lim") 2)) (> v 0.0))) "선 간격 한도는 0보다 큰 숫자로 넣으세요.")
    (T nil))
)

;;; 대화창 → 고친 cfg (기억함) / nil (취소·열지 못함)
(defun ed:BW:dlg (cfg / path id st er k)
  (setq path (ed:c1:dcl-write ed:BW:*dcl*) st -1 id -1)
  (if path (setq id (load_dialog path)))
  (if (and (>= id 0) (new_dialog "ed_bw" id))
    (progn
      (ed:BW:dlg-init cfg)
      (action_tile "accept" "(setq cfg (ed:BW:dlg-grab cfg) er (ed:BW:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
      (action_tile "cancel" "(done_dialog 0)")
      (setq st (start_dialog)))
    (ed:c1:say "[ED_BW] 대화창을 열 수 없습니다."))
  (if (>= id 0) (unload_dialog id))
  (ed:c1:dcl-delete path)
  (if (= st 1)
    (progn
      (foreach k '(("gap" . 100.0) ("wid" . 900.0) ("lim" . 1000.0))
        (if (distof (ed:c1:cfg-get cfg (car k)) 2)
          (setq cfg (ed:c1:cfg-set cfg (car k) (ed:BW:str (distof (ed:c1:cfg-get cfg (car k)) 2))))
          (setq cfg (ed:c1:cfg-set cfg (car k) (ed:BW:str (cdr k))))))
      (ed:c1:cfg-save "ED_BW" cfg)
      cfg))
)

;;; 끊을 자리 묻기 → (p1 방향점 s1 s2) 월드 / 'next (다음 선택) / cfg 를 바꾼 경우 (cfg . 새cfg)
(defun ed:BW:ask (cfg / p q d g w v)
  (if (= (ed:c1:cfg-get cfg "mode") "open")
    (progn
      (setq g (ed:BW:num cfg "gap" 100.0) w (ed:BW:num cfg "wid" 900.0))
      (initget "T D W")
      (setq p (getpoint (strcat "\n이격 거리 개구부 시작점 지정 또는 [두 점(T)/이격거리(D)<" (ed:BW:str g)
                                ">/개구부폭(W)<" (ed:BW:str w) ">] <다음 선택>: ")))
      (cond
        ((null p) 'next)
        ((= p "T") (cons 'cfg (ed:c1:cfg-set cfg "mode" "two")))
        ((= p "D") (initget 4)
          (if (setq v (getdist (strcat "\n이격 거리 <" (ed:BW:str g) ">: ")))
            (cons 'cfg (ed:c1:cfg-set cfg "gap" (ed:BW:str v))) (cons 'cfg cfg)))
        ((= p "W") (initget 6)
          (if (setq v (getdist (strcat "\n개구부 폭 <" (ed:BW:str w) ">: ")))
            (cons 'cfg (ed:c1:cfg-set cfg "wid" (ed:BW:str v))) (cons 'cfg cfg)))
        ((setq d (getpoint p "\n개구부 방향점 지정 (시작점에서 개구부 쪽 아무 점): "))
          (list (trans p 1 0) (trans d 1 0) g (+ g w)))
        (T 'next)))
    (progn
      (initget "O")
      (setq p (getpoint "\n끊기 시작점 지정 — 벽 구조체 끝 위치 또는 [이격 거리 개구부(O)] <다음 선택>: "))
      (cond
        ((null p) 'next)
        ((= p "O") (cons 'cfg (ed:c1:cfg-set cfg "mode" "open")))
        ((setq q (getpoint p "\n끊기 끝점 지정 — 반대쪽 벽 구조체 끝 위치: "))
          (list (trans p 1 0) (trans q 1 0) 0.0 nil))
        (T 'next))))
)

;;; ---------- 명령 ----------
(defun c:ED_BW (/ *error* st cfg c2 run ss i e lst skip n excl a r done fail worked nl ns)
  (defun *error* (msg)
    (ed:BW:hl ed:BW:*hl* nil)
    (setq ed:BW:*hl* nil)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_BW] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_BW" ed:BW:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE")))
  (setvar "CMDECHO" 0)
  (setq done 0 skip 0 fail 0 nl 0 ns 0 run T worked nil)
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (cond ((ed:BW:no-dlg-p))
        ((setq c2 (ed:BW:dlg cfg)) (setq cfg c2))
        (T (setq run nil)))
  (while run
    (ed:c1:say (strcat "[ED_BW] 벽 구간 끊고 닫기 — " (if (= (ed:c1:cfg-get cfg "mode") "open") "이격·개구부" "두 점")
                       " · 마감 정리 " (if (ed:BW:yes-p cfg "wrap") "감쌈" "감싸지 않음")
                       " · 제외 레이어 " (ed:c1:cfg-get cfg "excl")
                       " — 벽 선(마감선 포함) 선택 (빈 상태 Enter = " (if worked "끝" "대화창") ")"))
    (setq ss (ssget ed:BW:*filter*))
    (if ss
      (progn
        (setq lst nil i 0 n 0 excl (ed:c1:cfg-get cfg "excl"))
        (repeat (sslength ss)
          (setq e (ssname ss i) i (1+ i))
          (cond ((ed:c1:locked-p e) (setq skip (1+ skip)))
                ((ed:BW:excl-p e excl) (setq n (1+ n)))
                ((ed:BW:segs e) (setq lst (cons e lst)))
                (T (setq n (1+ n)))))
        (if (> n 0) (ed:c1:say (strcat "  → 제외 레이어·닫힌 폴리선·곡선만인 객체 " (itoa n) "개는 끊지 않음")))
        (if lst
          (progn
            (ed:BW:hl lst T)
            (setq ed:BW:*hl* lst)
            (while (and lst (not (eq (setq a (ed:BW:ask cfg)) 'next)))
              (if (eq (car a) 'cfg)
                (progn (setq cfg (cdr a)) (ed:c1:cfg-save "ED_BW" cfg))
                (progn
                  (ed:BW:hl lst nil)
                  (setq r (ed:BW:cut-at lst (car a) (cadr a) (caddr a) (cadddr a) cfg))
                  (if (= (type r) 'STR)
                    (ed:c1:say (strcat "  → " r))
                    (progn
                      (setq cfg (car r) worked T
                            done (+ done (cadr r)) nl (+ nl (caddr r)) fail (+ fail (cadddr r))
                            ns (+ ns (nth 5 r))
                            lst (append (vl-remove-if-not 'entget lst) (nth 4 r)))
                      (ed:c1:say (strcat "  → 끊은 선 " (itoa (cadr r)) " · 닫는 선 " (itoa (caddr r))
                                         (if (> (nth 5 r) 0) (strcat " · 이미 선이 있어 안 그림 " (itoa (nth 5 r))) "")
                                         (if (> (cadddr r) 0) (strcat " · 끊지 못함 " (itoa (cadddr r)) " (개구부가 마감 두께보다 좁거나 BREAK 실패)") "")))))
                  (setq ed:BW:*hl* lst)
                  (ed:BW:hl lst T))))
            (ed:BW:hl lst nil)
            (setq ed:BW:*hl* nil))))
      ;; 끊기 전 빈 Enter = 대화창 다시 (취소 = 끝), 끊은 뒤 = 끝
      (cond (worked (setq run nil))
            ((ed:BW:no-dlg-p) (setq run nil))
            ((setq c2 (ed:BW:dlg cfg)) (setq cfg c2))
            (T (setq run nil)))))
  (if worked
    (progn
      (ed:c1:say (strcat "[ED_BW] 닫는 선 " (itoa nl) (if (> ns 0) (strcat " · 이미 선이 있어 안 그림 " (itoa ns)) "")))
      (ed:c1:report "ED_BW" done skip fail)))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 벽 구간 끊고 닫기 로드 완료 — 명령: ED_BW")
(princ)
