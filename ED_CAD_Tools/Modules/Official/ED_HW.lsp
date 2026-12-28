;;;@ID        ED_HW
;;;@이름      벽 사이 칸 해치
;;;@분류      Architecture
;;;@명령      ED_HW
;;;@유형      A
;;;@버전      0.2.11
;;;@기준버전  0.2.10
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.2.11 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.2.10 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.2.9 경계 레이어 - 대화창에 '경계 레이어' 칸(쉼표로 여러 개, [선을 찍어 정함...])을 더함. 선택한 선 중 경계 레이어 선은 벽 끝을 막는 경계로만 쓰고(경계 찾기 후보에 넣음) 후보 점은 만들지 않음 - 벽 선에서 수직으로 가장 가까운 선이 경계 선이면 후보 없음(창호·문틀 칸). 벽 선은 경계 선과 만나는 자리에서 나눠 조각마다 후보 점. 찾은 칸이 경계 선만으로 둘러싸인 칸(평균 폭이 검색 거리 이하, 기둥 등) 안이면 해치하지 않음. 같은 레이어를 벽·경계 두 칸에 넣으면 안내. 경계 레이어가 비면 0.2.8 과 같음 (관리자 요청 2026-12-15) / 0.2.8 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 · 해치 만들기 - GstarCAD 의 -HATCH 는 속성(P) 에서 패턴 축척·각도를 넘기면 해치가 생기지 않고 명령이 끊겼음 → GstarCAD 에서 SOLID 가 아닌 패턴은 해치 변수(HPNAME·HPSCALE·HPANG)를 잠시 바꾸고 객체 선택만 넘김 · 해치 패턴 목록 - GstarCAD 의 기본 패턴 파일(gcadiso.pat·gcad.pat)을 찾지 못해 기본 15개만 보였음 → GstarCAD 일 때만 이 두 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.2.7 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.2.6 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.2.5 BricsCAD 에서는 만든 해치의 섬 방식을 '바깥쪽'으로 바꿔 다시 계산 - BricsCAD -HATCH 는 늘 '일반'으로 만들어 벽 고리 속 다른 벽 고리까지 칠해지던 문제 (AutoCAD·LT 는 그대로, 대안 CAD 시험 2026-12-09) / 0.2.4 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.2.3 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.2.2 경계 찾기를 늘 선택한 벽 선만으로 - 첫 후보가 선택한 선만으로 닫히지 않으면 그 뒤를 모두 '화면 전체 객체'로 바꿔 찾던 장치를 없앰. 바뀐 뒤에는 벽 가운데 중심선 위의 후보 점이 '점이 객체상에 있습니다'로 실패하고 중심선·다른 레이어 선이 경계가 되어 해치가 대부분 빠졌음 (관리자 2026-11-12) / 0.2.1 대화창 패턴 목록에 등록된 해치 패턴을 모두 보임 (기본 패턴 파일 + 지원 경로의 .pat, 해치 공통 HT — HS 와 같이, 관리자 2026-11-11) / 0.2.0 대화창 - 명령을 치면 대화창(패턴·축척·각도·레이어·검색 거리·최소 벽 두께·벽 레이어)이 먼저 뜨고, 벽 선 선택 때 빈 Enter 도 대화창. 명령창 설정 메뉴는 없앰 (해치 공통 HT 에 대화창 칸 — HS 와 같이, 관리자 2026-11-11) / 0.1.7 기능 이름만 바꿈 - '벽체 닫힌 부분 찾아 해치' → '벽 사이 칸 해치' (다른 도구 명령 제목과 겹치지 않게, 명령·동작 같음, 관리자 2026-11-09) / 0.1.6 안내 문구만 바꿈 - 레이어 객체 선택 안내 다시 씀 (동작 같음, 관리자 2026-11-09) / 0.1.5 머리말만 바꿈 - @분류 Modify → Architecture (메뉴 건축 그리기로 옮김, 동작 같음, 관리자 2026-11-07) / 0.1.4 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 ·@상태 '관리자 시험' → '관리자 시험' (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.1.3 만든 해치를 맨 뒤로 보냄(DRAWORDER 뒤로 — ED_HB 와 같은 방식, 관리자 2026-11-05 12:23)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 고른 벽 선들 사이의 닫힌 칸(벽 속)을 찾아 해치합니다.
;;; 사용법 : ED_HW → 대화창에서 특성·벽 찾기 설정 → [벽 선 선택] → 벽 선 선택 → 자동으로 찾아 해치
;;;          선택 전 빈 Enter = 대화창 다시 (스크립트 실행 중에는 대화창 없이)
;;; 동작   : 선마다 수직으로 가장 가까운 짝 선의 가운데 점 → -BOUNDARY(고른 선만 경계 후보) → 해치 → 해치를 맨 뒤로
;;;          평균 폭이 검색 거리보다 넓은 영역(방 등)은 뺌. 벽 끝(문틀 등)이 닫혀 있어야 함
;;; 검색 거리: 기본 1500 — 벽 두께·기둥보다 크게. 너무 크면 떨어진 다른 벽 선이 걸릴 수 있음
;;; 최소 벽 두께: 기본 0(끔). 켜면 이보다 가까운 선(창호 두 줄·마감선 등)은 짝으로 보지 않고 그다음 선을 짝으로
;;;          (주의: 벽 레이어 없이 도곽 전체를 고른 채 켜면 CAD '내부 고립영역 분석 오류' 창이 반복될 수 있음)
;;; 벽 레이어: 대화창에서 선을 찍어 레이어를 기억하면 고른 것 중 그 레이어 선만 씀 (도곽 전체를 골라도 됨). 빈 값 = 고른 선 모두
;;; 경계 레이어: 창호·문틀·기둥 등. 선택한 것 중 그 레이어 선은 벽 끝을 막는 경계로만 쓰고, 경계 선으로 둘러싸인 칸은 해치 안 함 (0.2.9). 빈 값 = 쓰지 않음
;;; 주의   : 선이 아주 많으면 느림 → 해치할 벽만 고르세요 (또는 벽 레이어 기억)
;;; 기억   : 패턴(기본 SOLID)·축척·각도·레이어, 검색 거리, 최소 벽 두께, 벽 레이어, 경계 레이어
;;; 되돌리기: U 한 번으로 이번 실행 전체
;;;
;;; [해치 공통 HT]은 ED_HS·HW가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:HW: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_HW — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- 해치 공통 (HT — 그룹 4 묶음 2, 접두사만 바꿈) ----------
;;; 고칠 때는 이 블록을 쓰는 파일(ED_HS·HW)을 함께 고칩니다.
;;; 해치는 CAD -HATCH 객체 선택(S), 닫힌 영역 찾기는 -BOUNDARY 내부 점 (LT 2027 사전 시험 P5·P6 확인)
;;; 해치 기본값(HPNAME·HPSCALE·HPANG)은 명령이 끝나면 원래대로 돌아옴 (ed:c1:begin 변수 목록)

(defun ed:HW:obj (e / o)
  (setq o (vl-catch-all-apply 'vlax-ename->vla-object (list e)))
  (if (vl-catch-all-error-p o) nil o)
)

;;; CAD 명령 실행 → T / nil. 명령 동안만 객체 스냅을 끔 (넘기는 점이 스냅에 끌려가지 않게)
(defun ed:HW:cmd (args / os ok)
  (setq os (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setq ok (not (vl-catch-all-error-p (vl-catch-all-apply 'ed:c1:cmd-s (list args)))))
  (setvar "OSMODE" os)
  ok
)

;;; 객체 e0 다음에 새로 생긴 주 객체 목록
(defun ed:HW:after (e0 / e r)
  (setq e (if e0 (entnext e0) (entnext)))
  (while e
    (if (not (wcmatch (cdr (assoc 0 (entget e))) "ATTRIB,VERTEX,SEQEND"))
      (setq r (cons e r)))
    (setq e (entnext e)))
  (reverse r)
)

(defun ed:HW:ss (lst / ss e)
  (setq ss (ssadd))
  (foreach e lst (if (and e (entget e)) (ssadd e ss)))
  ss
)
(defun ed:HW:kill (lst / e)
  (foreach e lst (if (and e (entget e)) (entdel e)))
  nil
)

(defun ed:HW:wcs (p) (if p (trans p 1 0)))
(defun ed:HW:p2 (p) (list (car p) (cadr p)))
(defun ed:HW:yes-p (cfg key) (= (ed:c1:cfg-get cfg key) "1"))

;;; 설정 값(문자열) → 숫자, 읽지 못하면 def
(defun ed:HW:num (cfg key def / v)
  (setq v (distof (ed:c1:cfg-get cfg key) 2))
  (if v v def)
)

;;; 숫자 → 설정·명령용 문자열 (소수 6자리 후 끝 0 제거)
(defun ed:HW:str (v / s)
  (setq s (rtos v 2 6))
  (if (vl-string-search "." s)
    (progn
      (setq s (vl-string-right-trim "0" s))
      (setq s (vl-string-right-trim "." s))))
  s
)

(defun ed:HW:solid-p (cfg) (= (strcase (ed:c1:cfg-get cfg "pat")) "SOLID"))

;;; 해치 특성 한 줄
(defun ed:HW:props (cfg / l)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (strcat "패턴 " (ed:c1:cfg-get cfg "pat")
          (if (ed:HW:solid-p cfg) ""
            (strcat " · 축척 " (ed:HW:str (ed:HW:num cfg "sc" 1.0)) " · 각도 " (ed:HW:str (ed:HW:num cfg "ang" 0.0))))
          " · 레이어 " (if (= l "") "현재" l))
)

;;; 해치를 넣을 레이어 준비 → T / nil (없으면 만들고, 잠김·동결이면 안내)
(defun ed:HW:lay-ready (cfg / l tb o)
  (setq l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((= l "") T)
    (T
      (if (null (tblsearch "LAYER" l))
        (progn
          (setq o (vl-catch-all-apply 'vla-Add
                    (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) l)))
          (if (not (vl-catch-all-error-p o))
            (ed:c1:say (strcat "  → 해치 레이어 \"" l "\" 를 새로 만들었습니다.")))))
      (setq tb (tblsearch "LAYER" l))
      (cond
        ((null tb) (ed:c1:say (strcat "  → 레이어 \"" l "\" 를 만들 수 없습니다.")) nil)
        ((/= 0 (logand 5 (cdr (assoc 70 tb))))
          (ed:c1:say (strcat "  → 레이어 \"" l "\" 가 잠겼거나 동결되어 해치를 넣을 수 없습니다.")) nil)
        (T T))))
)

;;; BricsCAD 인가 (0.2.5)
(defun ed:HW:bcad-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*"))
;;; 경계 객체 목록으로 해치 하나 → 해치 / nil
;;;  -HATCH 속성(P) 패턴 [축척 각도] → 객체 선택(S) (사전 시험 P5와 같은 순서). 섬(안쪽 닫힌 경계)은 CAD 기본 방식
;;; GstarCAD 인가 (2026-12-10)
(defun ed:HW:gcad-p () (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*"))
(defun ed:HW:hatch (lst cfg / e0 args h hv ok)
  (setq e0 (entlast))
  (if (and (ed:HW:gcad-p) (not (ed:HW:solid-p cfg)))
    ;; GstarCAD 의 -HATCH 는 속성(P) 에서 패턴 축척·각도를 넘기면 해치가 생기지 않고 명령·스크립트가 끊김 (2026-12-10 확인)
    ;;  → 해치 변수 HPNAME·HPSCALE·HPANG(라디안) 를 잠시 바꾸고 객체 선택(S) 만 넘김, 끝나면 되돌림. 그 밖 CAD 는 그대로
    (progn
      (setq hv (mapcar '(lambda (v) (cons v (getvar v))) '("HPNAME" "HPSCALE" "HPANG")))
      (if (and (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPNAME" (ed:c1:cfg-get cfg "pat")))))
               (= (strcase (getvar "HPNAME")) (strcase (ed:c1:cfg-get cfg "pat")))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPSCALE" (ed:HW:num cfg "sc" 1.0)))))
               (not (vl-catch-all-error-p (vl-catch-all-apply 'setvar (list "HPANG" (* pi (/ (ed:HW:num cfg "ang" 0.0) 180.0)))))))
        (setq args (list "_.-HATCH" "_S" (ed:HW:ss lst) "" ""))))
    (setq args (append (list "_.-HATCH" "_P" (ed:c1:cfg-get cfg "pat"))
                       (if (not (ed:HW:solid-p cfg))
                         (list (ed:HW:str (ed:HW:num cfg "sc" 1.0)) (ed:HW:str (ed:HW:num cfg "ang" 0.0))))
                       (list "_S" (ed:HW:ss lst) "" ""))))
  (setq ok (and args (ed:HW:cmd args)))
  (foreach p hv (vl-catch-all-apply 'setvar (list (car p) (cdr p))))
  (if ok
    (progn
      (setq h (car (vl-remove-if-not '(lambda (x) (= (cdr (assoc 0 (entget x))) "HATCH")) (ed:HW:after e0))))
      (if (and h (/= (ed:c1:cfg-get cfg "lay") ""))
        (vl-catch-all-apply 'vla-put-Layer (list (ed:HW:obj h) (ed:c1:cfg-get cfg "lay"))))
      ;; BricsCAD 의 -HATCH 는 섬 찾기 설정과 상관없이 '일반'(안쪽 고리를 번갈아 칠함)으로 만듦
      ;;  → LT 기본과 같은 '바깥쪽'으로 바꿔 다시 계산 (벽 고리 속 다른 벽 고리까지 칠해지던 문제, 0.2.5)
      (if (and h (ed:HW:bcad-p))
        (vl-catch-all-apply '(lambda (/ o) (setq o (ed:HW:obj h)) (vla-put-HatchStyle o 1) (vla-Evaluate o))))
      h))
)

;;; 내부 점 p(월드)로 닫힌 경계 만들기 → 새 폴리선 목록 (바깥 경계 + 안쪽 섬)
;;;  bset 이 있으면 그 객체들만 경계 후보로 씀: 고급(A) → 경계 세트(B) → 새로(N) → 객체 → 끝
;;;  (bset 순서는 사전 시험에 없음 — 묶음 2 CAD 시험 대상)
(defun ed:HW:boundary (p bset / e0 args)
  (setq e0 (entlast)
        args (append (list "_.-BOUNDARY")
                     (if bset (list "_A" "_B" "_N" bset "" ""))
                     (list (trans p 0 1) "")))
  (if (ed:HW:cmd args)
    (vl-remove-if-not '(lambda (x) (wcmatch (cdr (assoc 0 (entget x))) "LWPOLYLINE,POLYLINE")) (ed:HW:after e0)))
)

;;; 닫힌 곡선 → 점 목록 (구간마다 ed:HW:*div* 개로 나눔 — 호 구간도 근사)
(setq ed:HW:*div* 8)
(defun ed:HW:poly-pts (e / en i k out)
  (setq en (vlax-curve-getEndParam e) i 0)
  (while (< i en)
    (setq k 0)
    (repeat ed:HW:*div*
      (setq out (cons (ed:HW:p2 (vlax-curve-getPointAtParam e (+ i (/ (float k) ed:HW:*div*)))) out) k (1+ k)))
    (setq i (1+ i)))
  (reverse out)
)

;;; 점 p 가 다각형(점 목록) 안인가 (짝홀 규칙)
(defun ed:HW:in-poly (p pts / n i j a b x y in)
  (setq x (car p) y (cadr p) n (length pts) i 0 j (1- n) in nil)
  (while (< i n)
    (setq a (nth i pts) b (nth j pts))
    (if (and (/= (> (cadr a) y) (> (cadr b) y))
             (< x (+ (car a) (/ (* (- (car b) (car a)) (- y (cadr a))) (- (cadr b) (cadr a))))))
      (setq in (not in)))
    (setq j i i (1+ i)))
  in
)

;;; 점 p 가 영역(바깥 경계 + 섬, 점 목록들) 안인가 — 홀수 개의 경계 안이면 영역 안
(defun ed:HW:in-region (p loops / c l)
  (setq c 0)
  (foreach l loops (if (ed:HW:in-poly p l) (setq c (1+ c))))
  (= 1 (rem c 2))
)

;;; 점 목록 → 닫힌 폴리선 (임시 경계). v = ((점 . 볼록) …)
(defun ed:HW:mkpoly (v / d x)
  (setq d (list '(0 . "LWPOLYLINE") '(100 . "AcDbEntity") (cons 8 (getvar "CLAYER"))
                '(100 . "AcDbPolyline") (cons 90 (length v)) '(70 . 1)))
  (foreach x v
    (setq d (append d (list (list 10 (car (car x)) (cadr (car x))) (cons 42 (cdr x))))))
  (entmakex d)
)

;;; ---- 해치 특성 대화창 칸 (HT, 0.2.0 대화창 — 관리자 2026-11-11 '옵션이 많아 대화창') ----
;;; 모듈 대화창 정의 안에 넣는 '해치 특성' 칸. 키: pat·patl·sc·ang·lay·layl·layo·htp
;;;  htp(해치에서 가져오기)·layo(객체에서 레이어)는 대화창을 닫고 도면에서 고른 뒤 다시 띄움 (돌려준 번호 2·3)
;;; 패턴 목록: 대화창을 열 때마다 등록된 패턴 파일을 모두 읽음 (ed:HW:ht-patnames, 0.2.1 관리자 2026-11-11)
;;;  패턴 파일을 하나도 찾지 못하면 아래 기본 목록
(setq ed:HW:*ht-pats-def* '("SOLID" "ANSI31" "ANSI32" "ANSI37" "AR-CONC" "AR-SAND" "AR-B816" "BRICK" "CROSS"
                            "DOTS" "EARTH" "GRAVEL" "HONEY" "INSUL" "NET"))
(setq ed:HW:*ht-pats* ed:HW:*ht-pats-def*)

;;; 해치 패턴 파일: 기본 파일(acadltiso·acadlt·acadiso·acad.pat) 먼저, 그다음 지원 경로(ACADPREFIX)의 .pat 모두
(defun ed:HW:ht-patfiles (/ s p d f dirs out)
  (foreach f (append '("acadltiso.pat" "acadlt.pat" "acadiso.pat" "acad.pat")
                   ;; GstarCAD 의 기본 패턴 파일 이름 (12-10, GstarCAD 일 때만 — 그 밖 CAD 목록 그대로)
                   (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.pat" "gcad.pat")))
    (if (setq f (findfile f)) (setq out (append out (list (vl-string-translate "/" "\\" f))))))
  (setq s (cond ((getvar "ACADPREFIX")) ("")))
  (while (/= s "")
    (if (setq p (vl-string-search ";" s))
      (setq dirs (append dirs (list (substr s 1 p))) s (substr s (+ p 2)))
      (setq dirs (append dirs (list s)) s "")))
  (foreach d dirs
    (setq d (vl-string-right-trim "\\/" (vl-string-trim " " d)))
    (if (/= d "")
      (foreach f (vl-directory-files d "*.pat" 1)
        (setq f (strcat d "\\" f))
        (if (not (member (strcase f) (mapcar 'strcase out))) (setq out (append out (list f)))))))
  out
)

;;; 등록된 해치 패턴 이름 (SOLID 먼저, 파일 안 순서, 같은 이름은 한 번) / 파일이 없으면 기본 목록
(defun ed:HW:ht-patnames (/ out f h ln k nm)
  (setq out '("SOLID"))
  (foreach f (ed:HW:ht-patfiles)
    (if (setq h (open f "r"))
      (progn
        (while (setq ln (read-line h))
          (setq ln (vl-string-left-trim " \t" ln))
          (if (and (= (substr ln 1 1) "*") (setq k (vl-string-search "," ln)))
            (progn
              (setq nm (strcase (vl-string-trim " \t" (substr ln 2 (1- k)))))
              (if (and (/= nm "") (not (member nm out))) (setq out (cons nm out))))))
        (close h))))
  (if (cdr out) (reverse out) ed:HW:*ht-pats-def*)
)
(setq ed:HW:*ht-dcl*
  '("  : boxed_column { label = \"해치 특성\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"pat\"; label = \"패턴\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"patl\"; width = 24; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"sc\"; label = \"축척\"; edit_width = 8; fixed_width = true; }"
    "      : edit_box { key = \"ang\"; label = \"각도(도)\"; edit_width = 6; fixed_width = true; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"lay\"; label = \"레이어\"; edit_width = 14; fixed_width = true; }"
    "      : popup_list { key = \"layl\"; width = 24; fixed_width = true; }"
    "      : button { key = \"layo\"; label = \"객체에서...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"레이어 칸이 비면 현재 레이어, 도면에 없는 이름이면 새로 만듭니다. SOLID 는 축척·각도를 쓰지 않습니다.\"; }"
    "    : button { key = \"htp\"; label = \"도면의 해치에서 가져오기...\"; fixed_width = true; alignment = left; }"
    "  }"))

;;; 대화창 없이 진행: 스크립트 실행 중(CMDACTIVE 4 — 자동 시험) 또는 ed:HW:*nodlg* 를 켬
(defun ed:HW:no-dlg-p () (or ed:HW:*nodlg* (= 4 (logand 4 (getvar "CMDACTIVE")))))

;;; 도면 레이어 이름 (외부참조 레이어 뺌, 이름 순)
(defun ed:HW:ht-lays (/ d out)
  (setq d (tblnext "LAYER" T))
  (while d
    (if (not (vl-string-search "|" (cdr (assoc 2 d)))) (setq out (cons (cdr (assoc 2 d)) out)))
    (setq d (tblnext "LAYER")))
  (acad_strlsort out)
)

(defun ed:HW:ht-fill (key lst) (start_list key) (mapcar 'add_list lst) (end_list))

;;; SOLID 이면 축척·각도 칸을 흐리게
(defun ed:HW:ht-sync (/ off)
  (setq off (= (strcase (vl-string-trim " " (get_tile "pat"))) "SOLID"))
  (foreach k '("sc" "ang") (mode_tile k (if off 1 0)))
)

;;; 목록에서 고르면 옆 칸에 넣고 목록은 첫 줄로
(defun ed:HW:ht-on-list (key v / i)
  (setq i (atoi v))
  (cond ((= i 0) nil)
        ((= key "patl") (set_tile "pat" (nth (1- i) ed:HW:*ht-pats*)) (ed:HW:ht-sync))
        ((= i 1) (set_tile "lay" ""))
        (T (set_tile "lay" (nth (- i 2) ed:HW:*ht-laylist*))))
  (set_tile key "0")
)

;;; 해치 특성 칸 채우기
(defun ed:HW:ht-init (cfg)
  (setq ed:HW:*ht-laylist* (ed:HW:ht-lays) ed:HW:*ht-pats* (ed:HW:ht-patnames))
  (ed:HW:ht-fill "patl" (cons (strcat "등록된 패턴에서... (" (itoa (length ed:HW:*ht-pats*)) "개)") ed:HW:*ht-pats*))
  (ed:HW:ht-fill "layl" (append '("도면 레이어에서..." "(현재 레이어)") ed:HW:*ht-laylist*))
  (set_tile "patl" "0")
  (set_tile "layl" "0")
  (foreach k '("pat" "sc" "ang" "lay") (set_tile k (ed:c1:cfg-get cfg k)))
  (ed:HW:ht-sync)
  (action_tile "pat" "(ed:HW:ht-sync)")
  (action_tile "patl" "(ed:HW:ht-on-list \"patl\" $value)")
  (action_tile "layl" "(ed:HW:ht-on-list \"layl\" $value)")
)

;;; 해치 특성 칸 → cfg (검사 없이 그대로)
(defun ed:HW:ht-grab (cfg / k)
  (foreach k '("pat" "sc" "ang" "lay")
    (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  (ed:c1:cfg-set cfg "pat" (strcase (ed:c1:cfg-get cfg "pat")))
)

;;; 해치 특성 값 검사 → 안내 글 / nil (문제 없음)
;;;  기본 패턴 파일에 없는 이름은 안내 뒤 같은 이름으로 한 번 더 누르면 씀
(setq ed:HW:*ht-pat-ok* nil)
(defun ed:HW:ht-check (cfg / p v l)
  (setq p (ed:c1:cfg-get cfg "pat") l (ed:c1:cfg-get cfg "lay"))
  (cond
    ((= p "") "패턴 이름을 넣으세요.")
    ((and (/= p "SOLID") (not (and (setq v (distof (ed:c1:cfg-get cfg "sc") 2)) (> v 0.0))))
      "축척은 0보다 큰 숫자로 넣으세요.")
    ((and (/= p "SOLID") (null (distof (ed:c1:cfg-get cfg "ang") 2))) "각도는 숫자(도)로 넣으세요.")
    ((and (/= l "") (not (ed:HW:name-ok l))) "레이어 이름에 쓸 수 없는 글자가 있습니다.")
    ((or (= p "SOLID") (ed:HW:pat-p p) (= p ed:HW:*ht-pat-ok*)) nil)
    (T (setq ed:HW:*ht-pat-ok* p)
       (strcat "\"" p "\" 패턴을 등록된 패턴 파일에서 찾지 못했습니다. 그래도 쓰려면 한 번 더 누르세요.")))
)

;;; 축척·각도를 숫자 글자로 정리 (SOLID 일 때 빈칸 등)
(defun ed:HW:ht-norm (cfg)
  (setq cfg (ed:c1:cfg-set cfg "sc" (ed:HW:str (ed:HW:num cfg "sc" 1.0))))
  (ed:c1:cfg-set cfg "ang" (ed:HW:str (ed:HW:num cfg "ang" 0.0)))
)

;;; 대화창을 닫고 도면에서 고르기: 2 = 해치에서 특성 가져오기 / 3 = 객체의 레이어
(defun ed:HW:ht-pick (cfg code / e ed)
  (cond
    ((= code 2)
      (setq e (car (entsel "\n특성을 가져올 해치 선택: ")))
      (cond ((null e) nil)
            ((= (cdr (assoc 0 (setq ed (entget e)))) "HATCH")
              (setq cfg (ed:c1:cfg-set cfg "pat" (strcase (cdr (assoc 2 ed))))
                    cfg (ed:c1:cfg-set cfg "sc" (ed:HW:str (cond ((cdr (assoc 41 ed))) (1.0))))
                    cfg (ed:c1:cfg-set cfg "ang" (ed:HW:str (* 180.0 (/ (cond ((cdr (assoc 52 ed))) (0.0)) pi))))
                    cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 ed)))))
            (T (ed:c1:say "  → 해치가 아닙니다."))))
    ((= code 3)
      (if (setq e (car (entsel "\n쓸 레이어가 있는 객체 선택: ")))
        (setq cfg (ed:c1:cfg-set cfg "lay" (cdr (assoc 8 (entget e))))))))
  cfg
)

;;; 레이어 이름 검사 (쓸 수 없는 글자)
(defun ed:HW:name-ok (s / ok c)
  (setq ok (/= (vl-string-trim " " s) ""))
  (foreach c '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "," "=" "`")
    (if (and ok (vl-string-search c s)) (setq ok nil)))
  ok
)

;;; 등록된 패턴 이름인가 (기본 패턴 파일 + 지원 경로의 .pat 파일, 0.2.1)
(defun ed:HW:pat-p (name)
  (if (member (strcase (vl-string-trim " " name)) (ed:HW:ht-patnames)) T)
)
;;; ---------- 해치 공통 끝 ----------

;;; 고른 벽 선들 사이의 닫힌 부분(벽 속)을 찾아 해치합니다.
;;; 1) 선마다 가운데에서 수직으로 가장 가까운 짝 선을 찾음 (검색 거리 안, 선 길이의 ed:HW:*len-ratio* 배 안)
;;;    → 두 선 사이 가운데 점이 벽 속 후보 (가까운 후보부터)
;;; 2) 후보 점으로 -BOUNDARY (고른 선만 경계 후보) → 닫힌 영역. 이미 찾은 영역 안의 후보는 건너뜀
;;; 3) 영역의 평균 폭(2 × 면적 ÷ 둘레)이 검색 거리보다 크면 방으로 보고 뺌
;;; 4) 영역마다 해치 하나. CAD가 만든 경계선(벽 선과 겹침)은 해치 뒤 늘 지움
;;; 5) (0.1.3) 만든 해치를 모두 맨 뒤로 (DRAWORDER 뒤로 — 벽 선·문자가 해치에 가리지 않게. ED_HB 와 같은 방식)
;;;    0.1.1: '경계선 남기기' 설정을 뺌 — 남기면 벽 선 위에 같은 선이 두 겹 (관리자 결정 2026-10-31)
;;;    0.1.2 (결함 C, 관리자 결정 2026-11-05 11:16 — 미기록 시험 HW-8): 1020 의 A-201 도곽 전체(선 606)를 고르면 창호 두 줄
;;;      (거리 1.5·5) 같은 아주 가까운 짝 후보가 앞자리를 차지해 최대 300번 안에 벽까지 못 가 해치 0 이었음
;;;      → ① 최소 벽 두께 minw: 짝 선까지 거리가 이보다 작은 선은 짝으로 보지 않음 (그다음 가까운 선을 짝으로)
;;;        ② 해치 0 이면 '벽 레이어만 고르세요' 안내  ③ 벽 레이어 기억 wlay (BW 처럼 선을 찍어 레이어 기억, 그 레이어만 씀)
;;;      ① 의 기본값은 0(끔) — 시험(2026-11-05 12:00)에서 50 + 도곽 전체 선택은 경계 찾기마다 CAD '내부 고립영역 분석 오류'
;;;        창이 떠서 멈춤. 벽 레이어(COL·WAL)만이면 50 → 해치 26개 15.04㎡, 0 → 25개 13.90㎡ (관리자 결정 12:10 '기본 0')

;;; 기본 설정 (키 . 문자열 값)
;;;   pat·sc·ang·lay : 해치 특성 (기본 SOLID, 현재 레이어)
;;;   srch : 내부 점 찾기 검색 거리 (도면 단위, 기본 1500 — 벽 두께·기둥보다 크게)
;;;   minw : 최소 벽 두께 (도면 단위, 기본 0 = 끔 — 켜면 이보다 가까운 선은 짝으로 보지 않음) (0.1.2)
;;;   wlay : 벽 레이어 (쉼표로 여러 개, 빈 값 = 고른 선 모두 씀) (0.1.2)
;;;   blay : 경계 레이어 (쉼표로 여러 개, 빈 값 = 쓰지 않음) — 벽 끝을 막는 경계로만 쓰고, 그 선으로 둘러싸인 칸은 해치 안 함 (0.2.9)
(setq ed:HW:*defaults* '(("pat" . "SOLID") ("sc" . "1") ("ang" . "0") ("lay" . "")
                         ("srch" . "1500") ("minw" . "0") ("wlay" . "") ("blay" . "")))
(setq ed:HW:*filter* '((0 . "LINE,ARC,CIRCLE,LWPOLYLINE,POLYLINE")))
;;; 짝 선까지 거리가 선 길이의 이 배를 넘으면 후보로 쓰지 않음 (문틀 같은 짧은 선이 문 너머를 잡는 것 방지)
(setq ed:HW:*len-ratio* 2.0)
;;; 자기 자신과 만나는 점으로 보는 거리
(setq ed:HW:*self-tol* 0.01)
;;; 경계 찾기 최대 횟수 (아주 큰 선택에서 멈춘 것처럼 보이지 않게)
(setq ed:HW:*max-calls* 300)

;;; ---------- 기하 (순수 계산) ----------
(defun ed:HW:norm (a)
  (while (< a 0.0) (setq a (+ a (* 2.0 pi))))
  (while (>= a (* 2.0 pi)) (setq a (- a (* 2.0 pi))))
  a
)

;;; 볼록 구간 p1→p2 (볼록 b) → ("A" 중심 반지름 시작각 끝각) (반시계 시작→끝)
(defun ed:HW:bulge-arc (p1 p2 b / th c rs ctr)
  (setq th (* 4.0 (atan b)) c (distance p1 p2)
        rs (/ c (* 2.0 (sin (/ th 2.0))))
        ctr (polar p1 (+ (angle p1 p2) (/ pi 2.0) (- (/ th 2.0))) rs))
  (if (> b 0.0)
    (list "A" ctr (abs rs) (angle ctr p1) (angle ctr p2))
    (list "A" ctr (abs rs) (angle ctr p2) (angle ctr p1)))
)

;;; 정점 목록 ((점 . 볼록) …) → 구간 목록
(defun ed:HW:vsegs (v closed / out i n a b)
  (setq n (length v) i 0)
  (while (< i (if closed n (1- n)))
    (setq a (nth i v) b (nth (rem (1+ i) n) v))
    (if (> (distance (car a) (car b)) 1e-9)
      (setq out (cons (if (equal (cdr a) 0.0 1e-12)
                        (list "L" (car a) (car b))
                        (ed:HW:bulge-arc (car a) (car b) (cdr a)))
                      out)))
    (setq i (1+ i)))
  (reverse out)
)

;;; 객체 → 구간 목록 ("L" a b) / ("A" 중심 r 시작각 끝각), 월드 2D. 기울어진 좌표계 객체는 nil
(defun ed:HW:segs (e / ed tp v x sub)
  (setq ed (entget e) tp (cdr (assoc 0 ed)))
  (if (equal (cond ((cdr (assoc 210 ed))) ('(0.0 0.0 1.0))) '(0.0 0.0 1.0) 1e-9)
    (cond
      ((= tp "LINE") (list (list "L" (ed:HW:p2 (cdr (assoc 10 ed))) (ed:HW:p2 (cdr (assoc 11 ed))))))
      ((= tp "ARC") (list (list "A" (ed:HW:p2 (cdr (assoc 10 ed))) (cdr (assoc 40 ed)) (cdr (assoc 50 ed)) (cdr (assoc 51 ed)))))
      ((= tp "CIRCLE") (list (list "A" (ed:HW:p2 (cdr (assoc 10 ed))) (cdr (assoc 40 ed)) 0.0 (* 2.0 pi))))
      ((= tp "LWPOLYLINE")
        (foreach x ed
          (cond ((= (car x) 10) (setq v (cons (cons (ed:HW:p2 (cdr x)) 0.0) v)))
                ((and (= (car x) 42) v) (setq v (cons (cons (car (car v)) (cdr x)) (cdr v))))))
        (ed:HW:vsegs (reverse v) (= 1 (logand 1 (cdr (assoc 70 ed))))))
      ((and (= tp "POLYLINE") (= 0 (logand 88 (cdr (assoc 70 ed)))))
        (setq sub (entnext e))
        (while (and sub (= (cdr (assoc 0 (setq x (entget sub)))) "VERTEX"))
          (setq v (cons (cons (ed:HW:p2 (cdr (assoc 10 x))) (cond ((cdr (assoc 42 x))) (0.0))) v)
                sub (entnext sub)))
        (ed:HW:vsegs (reverse v) (= 1 (logand 1 (cdr (assoc 70 ed))))))))
)

;;; 각 a 가 호(시작각 a0 ~ 끝각 a1, 반시계) 안인가
(defun ed:HW:in-arc (a a0 a1 / sw)
  (setq sw (ed:HW:norm (- a1 a0)))
  (if (< sw 1e-12) (setq sw (* 2.0 pi)))
  (<= (ed:HW:norm (- a a0)) (+ sw 1e-9))
)

;;; 구간의 가운데 점·수직 방향(단위)·길이 → (점 법선 길이)
(defun ed:HW:mid (s / a b l sw m)
  (if (= (car s) "L")
    (progn
      (setq a (cadr s) b (caddr s) l (distance a b))
      (list (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0))
            (list (/ (- (cadr a) (cadr b)) l) (/ (- (car b) (car a)) l))
            l))
    (progn
      (setq sw (ed:HW:norm (- (nth 4 s) (nth 3 s))))
      (if (< sw 1e-12) (setq sw (* 2.0 pi)))
      (setq m (+ (nth 3 s) (/ sw 2.0)))
      (list (polar (cadr s) m (caddr s)) (list (cos m) (sin m)) (* sw (caddr s)))))
)

;;; 점 p 에서 방향 n 으로 난 직선(길이 ±r)이 구간 s 와 만나는 자리의 거리 목록 (부호 있음)
(defun ed:HW:hits (p n r s / q x c rr b cc dd t1 out)
  (if (= (car s) "L")
    (progn
      (setq q (list (+ (car p) (* (car n) r)) (+ (cadr p) (* (cadr n) r)))
            x (inters (list (- (car p) (* (car n) r)) (- (cadr p) (* (cadr n) r))) q (cadr s) (caddr s) T))
      (if x (list (+ (* (- (car x) (car p)) (car n)) (* (- (cadr x) (cadr p)) (cadr n))))))
    (progn
      ;; |p + n t - c|² = rr²  →  t² + 2 b t + cc = 0
      (setq c (cadr s) rr (caddr s)
            b (+ (* (car n) (- (car p) (car c))) (* (cadr n) (- (cadr p) (cadr c))))
            cc (- (+ (expt (- (car p) (car c)) 2) (expt (- (cadr p) (cadr c)) 2)) (* rr rr))
            dd (- (* b b) cc))
      (if (>= dd 0.0)
        (foreach t1 (list (- (- b) (sqrt dd)) (+ (- b) (sqrt dd)))
          (if (and (<= (abs t1) r)
                   (ed:HW:in-arc (angle c (list (+ (car p) (* (car n) t1)) (+ (cadr p) (* (cadr n) t1))))
                                 (nth 3 s) (nth 4 s)))
            (setq out (cons t1 out)))))
      out))
)

;;; 구간의 외곽 사각 (minx miny maxx maxy) — 호는 원 전체로 넉넉히
(defun ed:HW:box (s / a b c r)
  (if (= (car s) "L")
    (progn
      (setq a (cadr s) b (caddr s))
      (list (min (car a) (car b)) (min (cadr a) (cadr b)) (max (car a) (car b)) (max (cadr a) (cadr b))))
    (progn
      (setq c (cadr s) r (caddr s))
      (list (- (car c) r) (- (cadr c) r) (+ (car c) r) (+ (cadr c) r))))
)
(defun ed:HW:box-hit (bx p r)
  (and (<= (- (car bx) r) (car p)) (<= (car p) (+ (caddr bx) r))
       (<= (- (cadr bx) r) (cadr p)) (<= (cadr p) (+ (cadddr bx) r)))
)

;;; 모든 구간 → 후보 점 목록 ((|거리| . 점) …) 가까운 것부터
;;;  segs = ((구간 . 외곽) …),  minw = 최소 벽 두께 — 이보다 가까운 선은 짝으로 보지 않음 (0.1.2, 0 = 끔)
;;;  (0.2.9 경계 레이어가 없을 때와 같음 — 시험 파일이 직접 부름)
(defun ed:HW:candidates (segs srch minw) (ed:HW:cands2 segs nil srch minw))

;;; 벽 구간 s 를 경계 구간과 만나는 자리에서 나눈 조각 목록 (0.2.9). 직선만 나눔, 경계가 없거나 호면 그대로
;;;  (벽 선이 기둥 등 경계를 지나가면 경계 양쪽 벽 조각마다 후보 점이 생기게)
(defun ed:HW:pieces (s bsegs / a b l p n r ts x t1 prev out)
  (if (or (null bsegs) (/= (car s) "L"))
    (list s)
    (progn
      (setq a (cadr s) b (caddr s) l (distance a b) r (/ l 2.0)
            p (list (/ (+ (car a) (car b)) 2.0) (/ (+ (cadr a) (cadr b)) 2.0))
            n (list (/ (- (car b) (car a)) l) (/ (- (cadr b) (cadr a)) l)))
      (foreach x bsegs
        (if (ed:HW:box-hit (cdr x) p r)
          (foreach t1 (ed:HW:hits p n r (car x))
            (if (< (abs t1) (- r 1e-6)) (setq ts (cons t1 ts))))))
      (if (null ts)
        (list s)
        (progn
          (setq ts (vl-sort (append (list (- r) r) ts) '<) prev (car ts))
          (foreach t1 (cdr ts)
            (if (> (- t1 prev) 1e-6)
              (setq out (cons (list "L" (list (+ (car p) (* (car n) prev)) (+ (cadr p) (* (cadr n) prev)))
                                        (list (+ (car p) (* (car n) t1)) (+ (cadr p) (* (cadr n) t1))))
                              out)
                    prev t1)))
          (reverse out)))))
)

;;; 후보 점 (0.2.9 경계 레이어): segs = 벽 구간, bsegs = 경계 구간 ((구간 . 외곽) …)
;;;  벽 구간(경계에서 나눈 조각)마다 수직으로 가장 가까운 선을 찾되, 그 선이 벽 선일 때만 후보 — 경계 선이 더 가까우면 후보 없음
;;;  (창호·문틀 같은 경계 선 사이 칸은 후보가 생기지 않음). bsegs 가 nil 이면 0.2.8 과 같음
(defun ed:HW:cands2 (segs bsegs srch minw / out m p n l best bw t1 o x pc grp)
  (foreach o segs
    (foreach pc (ed:HW:pieces (car o) bsegs)
      (setq m (ed:HW:mid pc) p (car m) n (cadr m) l (caddr m) best nil bw nil)
      (foreach grp (list (cons T segs) (cons nil bsegs))
        (foreach x (cdr grp)
          (if (ed:HW:box-hit (cdr x) p srch)
            (foreach t1 (ed:HW:hits p n srch (car x))
              (if (and (> (abs t1) ed:HW:*self-tol*) (>= (abs t1) minw) (or (null best) (< (abs t1) (abs best))))
                (setq best t1 bw (car grp)))))))
      (if (and best bw (<= (abs best) srch) (<= (abs best) (* ed:HW:*len-ratio* l)))
        (setq out (cons (cons (abs best) (list (+ (car p) (* (car n) (/ best 2.0))) (+ (cadr p) (* (cadr n) (/ best 2.0))))) out)))))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)

;;; 영역 평균 폭: 2 × (바깥 면적 − 섬 면적) ÷ 둘레 합
(defun ed:HW:width (objs / ar pe big tot o a)
  (setq tot 0.0 pe 0.0 big 0.0)
  (foreach o objs
    (setq a (vl-catch-all-apply 'vla-get-Area (list (ed:HW:obj o))))
    (if (vl-catch-all-error-p a) (setq a 0.0))
    (setq tot (+ tot a) big (max big a)
          pe (+ pe (vlax-curve-getDistAtParam o (vlax-curve-getEndParam o)))))
  (if (> pe 0.0) (/ (* 2.0 (- big (- tot big))) pe))
)

;;; ---------- 벽 레이어 (0.1.2) · 경계 레이어 (0.2.9) ----------
;;; 설정의 벽 레이어 목록 (대문자) / nil = 쓰지 않음
(defun ed:HW:wlays (cfg) (ed:HW:lays cfg "wlay"))
;;; 설정의 경계 레이어 목록 (대문자) / nil = 쓰지 않음 (0.2.9)
(defun ed:HW:blays (cfg) (ed:HW:lays cfg "blay"))
;;; 설정 key 의 쉼표 레이어 목록 (대문자)
(defun ed:HW:lays (cfg key / s p out)
  (setq s (vl-string-trim " " (cond ((ed:c1:cfg-get cfg key)) (""))))
  (while (/= s "")
    (if (setq p (vl-string-search "," s))
      (setq out (cons (strcase (vl-string-trim " " (substr s 1 p))) out) s (substr s (+ p 2)))
      (setq out (cons (strcase (vl-string-trim " " s)) out) s "")))
  (vl-remove "" (reverse out))
)
;;; 설정 한 줄의 벽 레이어 표시
(defun ed:HW:wlay-str (cfg) (if (ed:HW:wlays cfg) (ed:c1:cfg-get cfg "wlay") "선택한 선 모두"))
;;; 선택 세트 → 벽 레이어 선만 남긴 새 세트 / nil (하나도 없음). 벽 레이어를 쓰지 않으면 그대로
(defun ed:HW:wfilter (ss cfg / ls out i e)
  (if (setq ls (ed:HW:wlays cfg))
    (progn
      (setq out (ssadd) i 0)
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (if (member (strcase (cdr (assoc 8 (entget e)))) ls) (ssadd e out)))
      (if (> (sslength out) 0) out))
    ss)
)
;;; 선택 세트 → (벽 세트 경계 세트), 없는 쪽은 nil (0.2.9)
;;;  경계 레이어 선 = 경계 세트. 나머지 중 벽 레이어 선(벽 레이어가 비면 모두) = 벽 세트. 두 칸에 같은 레이어가 있으면 경계로 봄
(defun ed:HW:split-ss (ss cfg / wl bl ws bs i e l)
  (setq wl (ed:HW:wlays cfg) bl (ed:HW:blays cfg) ws (ssadd) bs (ssadd) i 0)
  (repeat (sslength ss)
    (setq e (ssname ss i) i (1+ i) l (strcase (cdr (assoc 8 (entget e)))))
    (cond ((member l bl) (ssadd e bs))
          ((or (null wl) (member l wl)) (ssadd e ws))))
  (list (if (> (sslength ws) 0) ws) (if (> (sslength bs) 0) bs))
)
;;; 두 선택 세트 합치기
(defun ed:HW:ss+ (a b / out i)
  (setq out (ssadd) i 0)
  (repeat (sslength a) (ssadd (ssname a i) out) (setq i (1+ i)))
  (if b (progn (setq i 0) (repeat (sslength b) (ssadd (ssname b i) out) (setq i (1+ i)))))
  out
)
;;; 경계 레이어 칸인가 (0.2.9): 점 c 를 경계 선만으로 둘러싼 닫힌 칸(평균 폭 ≤ 검색 거리)이 있으면 그 칸의 점 목록들 / nil
;;;  (기둥처럼 경계 선으로 둘러싸인 곳 — 벽 선이 지나가도 해치하지 않음. 방만 한 큰 칸은 경계 칸으로 보지 않음)
(defun ed:HW:barea (c bs srch / new loops w)
  (if (setq new (ed:HW:boundary c bs))
    (progn
      (setq loops (mapcar 'ed:HW:poly-pts new) w (ed:HW:width new))
      (ed:HW:kill new)
      (if (and w (<= w srch) (ed:HW:in-region c loops)) loops)))
)
;;; 레이어 정하기: 선을 찍어 그 레이어들을 key(wlay 벽 / blay 경계)에 기억 (BW 처럼). 대화창 [선을 찍어 정함...] 에서 (0.2.0, 0.2.9 경계)
(defun ed:HW:wset (cfg key / ss i ls l s what)
  (setq what (if (= key "blay") "경계" "벽"))
  (ed:c1:say (strcat "  " what " 레이어로 쓸 선을 선택하세요 (레이어마다 하나씩이면 됨)"))
  (if (setq ss (ssget ed:HW:*filter*))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq l (cdr (assoc 8 (entget (ssname ss i)))) i (1+ i))
        (if (not (member (strcase l) (mapcar 'strcase ls))) (setq ls (append ls (list l)))))
      (setq s (car ls))
      (foreach l (cdr ls) (setq s (strcat s "," l)))
      (setq cfg (ed:c1:cfg-set cfg key s))
      (ed:c1:say (strcat "  → " what " 레이어: " s))))
  cfg
)

;;; ---------- 대화창 (0.2.0 — 명령창 설정 메뉴 대신, 관리자 2026-11-11) ----------
;;;  명령을 치면 먼저 뜸. [벽 선 선택] → 명령창에서 벽 선 선택, 빈 Enter = 대화창 다시
(setq ed:HW:*dcl-head*
  '("ed_hw : dialog {"
    "  label = \"벽 사이 칸 해치 (ED_HW)\";"))
(setq ed:HW:*dcl-tail*
  '("  : boxed_column { label = \"벽 찾기\";"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"srch\"; label = \"검색 거리\"; edit_width = 8; fixed_width = true; }"
    "      : text { label = \"벽 두께·기둥보다 크게 (이보다 넓은 칸은 방으로 보고 뺌)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"minw\"; label = \"최소 벽 두께\"; edit_width = 8; fixed_width = true; }"
    "      : text { label = \"이보다 가까운 선은 짝으로 보지 않음 (0 = 끔)\"; }"
    "    }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"wlay\"; label = \"벽 레이어\"; edit_width = 30; fixed_width = true; }"
    "      : button { key = \"wpick\"; label = \"선을 찍어 정함...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"벽 레이어가 비면 선택한 선을 모두 씁니다 (쉼표로 여러 개).\"; }"
    "    : row { fixed_width = true; alignment = left;"
    "      : edit_box { key = \"blay\"; label = \"경계 레이어\"; edit_width = 30; fixed_width = true; }"
    "      : button { key = \"bpick\"; label = \"선을 찍어 정함...\"; fixed_width = true; }"
    "    }"
    "    : text { label = \"경계 레이어(창호·문틀·기둥 등) 선은 벽 끝을 막는 경계로만 쓰고, 그 선으로 둘러싸인 칸은 해치하지 않습니다.\"; }"
    "    : text { label = \"경계 레이어가 비면 쓰지 않습니다.\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 60; }"
    "  : row { fixed_width = true; alignment = centered;"
    "    : button { key = \"accept\"; label = \"벽 선 선택\"; is_default = true; width = 14; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }"
    "  }"
    "}"))

(defun ed:HW:dlg-init (cfg / k)
  (ed:HW:ht-init cfg)
  (foreach k '("srch" "minw" "wlay" "blay") (set_tile k (cond ((ed:c1:cfg-get cfg k)) (""))))
  (set_tile "msg" "")
)

;;; 대화창 칸 → cfg (검사 없이)
(defun ed:HW:dlg-grab (cfg / k)
  (setq cfg (ed:HW:ht-grab cfg))
  (foreach k '("srch" "minw" "wlay" "blay") (setq cfg (ed:c1:cfg-set cfg k (vl-string-trim " " (get_tile k)))))
  cfg
)

;;; 대화창 값 검사 → 안내 글 / nil
(defun ed:HW:dlg-check (cfg / v l)
  (cond
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "srch") 2)) (> v 0.0))) "검색 거리는 0보다 큰 숫자로 넣으세요.")
    ((not (and (setq v (distof (ed:c1:cfg-get cfg "minw") 2)) (>= v 0.0))) "최소 벽 두께는 0 이상의 숫자로 넣으세요.")
    ((progn (setq l (vl-remove-if-not '(lambda (x) (member x (ed:HW:wlays cfg))) (ed:HW:blays cfg))) l)
      (strcat "\"" (car l) "\" 레이어가 벽 레이어와 경계 레이어에 함께 있습니다. 한쪽에서 빼세요."))
    ((ed:HW:ht-check cfg)))
)

;;; 대화창 → (번호 . cfg). 1 = 벽 선 선택 / 0 = 취소 / -1 = 열지 못함
(defun ed:HW:dialog (cfg / path id st er)
  (setq st 2)
  (while (member st '(2 3 4 5))
    (setq path (ed:c1:dcl-write (append ed:HW:*dcl-head* ed:HW:*ht-dcl* ed:HW:*dcl-tail*)) st -1 id -1)
    (if path (setq id (load_dialog path)))
    (if (and (>= id 0) (new_dialog "ed_hw" id))
      (progn
        (ed:HW:dlg-init cfg)
        (action_tile "accept" "(setq cfg (ed:HW:dlg-grab cfg) er (ed:HW:dlg-check cfg)) (if er (set_tile \"msg\" er) (done_dialog 1))")
        (action_tile "htp" "(setq cfg (ed:HW:dlg-grab cfg)) (done_dialog 2)")
        (action_tile "layo" "(setq cfg (ed:HW:dlg-grab cfg)) (done_dialog 3)")
        (action_tile "wpick" "(setq cfg (ed:HW:dlg-grab cfg)) (done_dialog 4)")
        (action_tile "bpick" "(setq cfg (ed:HW:dlg-grab cfg)) (done_dialog 5)")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog)))
      (ed:c1:say "[ED_HW] 대화창을 열 수 없습니다."))
    (if (>= id 0) (unload_dialog id))
    (ed:c1:dcl-delete path)
    (cond ((member st '(2 3)) (setq cfg (ed:HW:ht-pick cfg st)))
          ((= st 4) (setq cfg (ed:HW:wset cfg "wlay")))
          ((= st 5) (setq cfg (ed:HW:wset cfg "blay")))))
  (cons st cfg)
)

;;; 대화창을 띄우고 고친 설정을 기억 → cfg / nil (취소)
(defun ed:HW:ask (cfg / r)
  (setq r (ed:HW:dialog cfg))
  (if (= (car r) 1)
    (progn
      (setq cfg (ed:HW:ht-norm (cdr r)))
      (setq cfg (ed:c1:cfg-set cfg "srch" (ed:HW:str (ed:HW:num cfg "srch" 1500.0))))
      (setq cfg (ed:c1:cfg-set cfg "minw" (ed:HW:str (ed:HW:num cfg "minw" 0.0))))
      (ed:c1:cfg-save "ED_HW" cfg)
      cfg))
)

;;; ---------- 명령 ----------
(defun c:ED_HW (/ *error* st cfg run ss i e segs s cands c groups rejects new loops w
                  calls bset h done fail wide c2 g found n0 hs r bss bsegs bl barn srch)
  (defun *error* (msg)
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_HW] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_HW" ed:HW:*defaults*))
  (setq st (ed:c1:begin '("CMDECHO" "OSMODE" "HPNAME" "HPSCALE" "HPANG" "HPBOUND" "AUNITS" "ANGBASE" "ANGDIR")))
  (setvar "CMDECHO" 0)
  (foreach c '(("HPBOUND" . 1) ("AUNITS" . 0) ("ANGBASE" . 0.0) ("ANGDIR" . 0))
    (vl-catch-all-apply 'setvar (list (car c) (cdr c))))
  (setq run T ss nil)
  (ed:c1:say "[ED_HW] 벽 사이 칸 해치 — 벽 선들 사이의 닫힌 칸을 찾아 해치합니다")
  ;; 0.2.0 대화창이 먼저 (취소 = 끝)
  (cond ((ed:HW:no-dlg-p))
        ((setq c2 (ed:HW:ask cfg)) (setq cfg c2))
        (T (setq run nil)))
  (if run (ed:c1:say "  (도면이 크면 해치할 벽만 선택하세요. 경계 찾기는 선택한 선만 봅니다)"))
  (while run
    (ed:c1:say (strcat "[ED_HW] " (ed:HW:props cfg) " · 검색 거리 " (ed:HW:str (ed:HW:num cfg "srch" 1500.0))
                       " · 최소 벽 두께 " (ed:HW:str (ed:HW:num cfg "minw" 0.0)) " · 벽 레이어 " (ed:HW:wlay-str cfg)
                       (if (ed:HW:blays cfg) (strcat " · 경계 레이어 " (ed:c1:cfg-get cfg "blay")) "")
                       " — 벽 선 선택 (선·호·원·폴리선, 빈 상태 Enter = 대화창)"))
    (setq ss (ssget ed:HW:*filter*))
    (cond (ss (setq run nil))
          ((ed:HW:no-dlg-p) (setq run nil))
          ((setq c2 (ed:HW:ask cfg)) (setq cfg c2))
          (T (setq run nil))))
  ;; 0.1.2 벽 레이어를 기억했으면 고른 것 중 그 레이어 선만 씀
  ;; 0.2.9 경계 레이어 선은 따로 모아 경계로만 씀 (후보 점을 만들지 않음)
  (if ss
    (progn
      (setq n0 (sslength ss) r (ed:HW:split-ss ss cfg) ss (car r) bss (cadr r))
      (cond
        ((not (or (ed:HW:wlays cfg) (ed:HW:blays cfg))))
        ((null ss)
          (ed:c1:say (strcat "[ED_HW] 선택한 " (itoa n0) "개 중 "
                             (if (ed:HW:wlays cfg)
                               (strcat "벽 레이어(" (ed:c1:cfg-get cfg "wlay") ") 선이 없습니다 — 대화창의 벽 레이어를 바꾸세요.")
                               "벽 선이 없습니다 (모두 경계 레이어 선)."))))
        (T
          (ed:c1:say (strcat "  → " (if (ed:HW:wlays cfg) (strcat "벽 레이어 " (ed:c1:cfg-get cfg "wlay") " 의 선만 씀") "벽 선")
                             ": 선택한 " (itoa n0) "개 중 " (itoa (sslength ss)) "개"))
          (if (ed:HW:blays cfg)
            (ed:c1:say (strcat "  → 경계 레이어 " (ed:c1:cfg-get cfg "blay")
                               (if bss (strcat " 의 선 " (itoa (sslength bss)) "개를 경계로만 씀 (그 선으로 둘러싸인 칸은 해치 안 함)")
                                       " 선이 선택에 없습니다"))))))))
  (if (and ss (ed:HW:lay-ready cfg))
    (progn
      ;; 1) 구간과 후보 점
      (setq i 0 segs nil bsegs nil srch (ed:HW:num cfg "srch" 1500.0))
      (repeat (sslength ss)
        (setq e (ssname ss i) i (1+ i))
        (foreach s (ed:HW:segs e) (setq segs (cons (cons s (ed:HW:box s)) segs))))
      (if bss
        (progn
          (setq i 0)
          (repeat (sslength bss)
            (setq e (ssname bss i) i (1+ i))
            (foreach s (ed:HW:segs e) (setq bsegs (cons (cons s (ed:HW:box s)) bsegs))))))
      (setq cands (ed:HW:cands2 segs bsegs srch (ed:HW:num cfg "minw" 0.0)))
      (ed:c1:say (strcat "  → 구간 " (itoa (length segs))
                         (if bsegs (strcat " (경계 " (itoa (length bsegs)) ")") "")
                         " / 벽 속 후보 점 " (itoa (length cands))))
      ;; 2) 닫힌 영역 찾기 (경계 후보 = 벽 선 + 경계 레이어 선)
      (setq groups nil rejects nil calls 0 wide 0 fail 0 done 0 barn 0 bset (if bss (ed:HW:ss+ ss bss) ss))
      (foreach c cands
        (setq c (cdr c) found nil)
        (foreach g groups (if (and (not found) (ed:HW:in-region c (cdr g))) (setq found T)))
        (foreach g rejects (if (and (not found) (ed:HW:in-region c g)) (setq found T)))
        (if (and (not found) (< calls ed:HW:*max-calls*))
          (progn
            ;; 0.2.2 늘 선택한 벽 선만 경계 후보 (화면 전체로 바꾸면 중심선·문틀 등 다른 선이 경계가 됨)
            (setq calls (1+ calls)
                  new (ed:HW:boundary c bset))
            (if new
              (progn
                (setq loops (mapcar 'ed:HW:poly-pts new) w (ed:HW:width new))
                (cond
                  ((not (ed:HW:in-region c loops)) (ed:HW:kill new) (setq rejects (cons loops rejects) fail (1+ fail)))
                  ((or (null w) (> w srch))
                    (ed:HW:kill new) (setq rejects (cons loops rejects) wide (1+ wide)))
                  ;; 0.2.9 경계 레이어 선만으로 둘러싸인 칸(기둥 등) 안이면 해치하지 않음
                  ((and bss (setq bl (ed:HW:barea c bss srch)))
                    (ed:HW:kill new) (setq rejects (cons loops (cons bl rejects)) barn (1+ barn)))
                  (T (setq groups (cons (cons new loops) groups)))))
              (setq fail (1+ fail))))))
      ;; 3) 해치
      (foreach g (reverse groups)
        (if (setq h (ed:HW:hatch (car g) cfg)) (setq done (1+ done) hs (cons h hs)) (setq fail (1+ fail)))
        (ed:HW:kill (car g)))
      ;; 4) 만든 해치를 맨 뒤로 (0.1.3)
      (if hs
        (if (not (ed:HW:cmd (list "_.DRAWORDER" (ed:HW:ss hs) "" "_B")))
          (ed:c1:say "  → 해치를 뒤로 보내지 못했습니다 — ED_HB 로 보내세요.")))
      (ed:c1:say (strcat "[ED_HW] 해치한 벽 영역 " (itoa done)
                         (if (> wide 0) (strcat " / 폭이 검색 거리보다 넓어 뺀 영역(방 등) " (itoa wide)) "")
                         (if (> barn 0) (strcat " / 경계 레이어 칸이라 뺀 영역 " (itoa barn)) "")
                         (if (> fail 0) (strcat " / 닫히지 않았거나 찾지 못한 후보 " (itoa fail)) "")
                         (if (>= calls ed:HW:*max-calls*) " / 최대 횟수에서 멈춤 — 나누어 선택하세요" "")))
      (if (= done 0)
        (progn
          (ed:c1:say (strcat "  → 벽 끝이 닫혀 있는지(문틀 선 등), 검색 거리가 벽 두께보다 큰지 확인하세요."
                             (if (ed:HW:blays cfg) "" " 벽 끝을 창호·문틀 선이 막으면 대화창의 경계 레이어로 정하세요.")))
          (ed:c1:say (strcat "  → 창호·마감선 등이 섞여 있으면 벽 레이어 선만 선택하세요"
                             (if (ed:HW:wlays cfg) "." " — 대화창의 벽 레이어 [선을 찍어 정함...] 으로 정해 두면 다음부터 그 레이어 선만 씁니다.")))))))
  (setq st (ed:c1:end st))
  (princ)
)

(prompt "\n[ED] 벽 사이 칸 해치 로드 완료 — 명령: ED_HW")
(princ)
