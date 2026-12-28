;;;@ID        ED_SDW
;;;@이름      도곽별 DWG 저장
;;;@분류      Sheet
;;;@명령      ED_SDW
;;;@유형      B
;;;@버전      0.3.17
;;;@기준버전  0.3.16
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.17 대화창 [취소] 단추를 [종료] 로, 도면 목록 창은 [닫기] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.3.16 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.15 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 → 이 파일의 1곳을 ed:c1:cmd-s 로 부름 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.14 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) · 같은 방식으로 SH 도곽 설정 덧붙은 키 읽기(sh-extra) / 0.3.13 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.12 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) · @상태 CAD 실행 검증 (관리자 화면 확인 2026-12-04) / 0.3.11 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.10 저장 폴더 [찾기...]: 저장 창 파일 이름 칸에 '이 폴더 선택' 을 미리 넣어 폴더로 들어가 [저장] 만 누르면 됨 (전에는 아무 글자나 써야 했음, 관리자 2026-11-30 — ESP 0.3.0 과 같이) / 0.3.9 머리말만 - @상태 CAD 실행 검증 (관리자 화면 확인 2026-11-26 직전 저장본 ED_SHEET_prev.txt 생김, 동작 같음) / 0.3.8 (SR 과 같은 블록) SH 0.2.2 (도곽 공통, 관리자 2026-11-26 '도곽 등록이 계속 사라짐 - 판이 바뀌어도 언제나 기존 설정을 읽도록'): ED_SHEET 저장할 때 바로 앞 내용을 ED_SHEET_prev.txt 로 남기고 ED_SHEET.txt 가 없으면 되살림, 이 판이 모르는 키·칸 조각·| 뒷자리·읽지 못한 등록 줄도 지우지 않고 그대로 다시 씀 (저장 자리·줄 모양 그대로) / 0.3.7 설명만 바꿈 - '등록한 도곽을 기준으로 도곽과 그 안의 객체를 DWG 파일로 분리 저장합니다.' (동작 같음, 관리자 2026-11-24) / 0.3.6 주석만 바꿈 - 다른 기능 이름 GSP·GSN → ESP·EDN (동작 같음, 관리자 2026-11-18) / 0.3.5 머리말만 바꿈 - @상태 CAD 실행 검증 (관리자 화면 확인, 확인표 1 도곽·출력 2026-11-13, 동작 같음) / 0.3.4 주석만 바꿈 - 관리자 PC 경로를 '관리자 기록·도구'로 (동작 같음, 관리자 2026-11-09) / 0.3.3 도곽 공통 SH (검증 GSP-3): 배치 이름의 . # [ ] @ 를 글자 그대로 비교, (검증 SDW-4) 저장한 적 없는 새 도면은 저장 폴더를 정하지 않으면 막음, 화면 문구 '고르다' → '선택' 꼴·주석의 개인 리습 이름 → 일반 표현 (검증 1단계 Q2·Q3) / 0.3.2 여러 도면 PB (검증 GSP-1): 열리지 않는 목록 도면(손상 등)을 스크립트에 넣지 않음, 스크립트가 다른 도면에서 이어지면 처리하지 않음 (ED_GSP 0.1.16 과 공통 블록) / 0.3.1 같은 번호 도곽은 위치순 (J3), '어느 도곽에도 속하지 않는 객체'·'같은 이름' 알림만 있는 도면은 결과 파일을 만드는 까닭이 아님 (J2 - PB *bquiet*) (관리자 결정 2026-11-06)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 등록한 도곽을 기준으로 도곽과 그 안의 객체를 DWG 파일로 분리 저장합니다.
;;; 사용법 : ED_SDW → 대화창(대상 도면·도곽·저장 폴더·파일 이름 형식·미리보기) → [저장]
;;; 나누기 : 객체 외곽 상자의 중심이 든 도곽 하나에만 넣음 (공유 테두리 위면 번호가 앞선 도곽). 도곽 블록은 자기 파일에만
;;;          어느 도곽에도 속하지 않는 객체는 넣지 않고 개수 알림, 테두리를 넘는 객체는 개수 알림 — 둘 다 끝난 뒤 이전 선택(P)
;;;          자르기(XCLIP)한 블록은 보이는 부분(자르기 경계)으로 판단
;;; 이름   : {번호} {도면명} {축척}(1/60 → 1-60) {순번} {원본} + 도곽 등록의 기타 항목({사업명} 등) + 고정 글자
;;;          빈 항목은 앞의 구분자와 함께 뺌, 못 쓰는 글자는 _ 로, 같은 이름은 덮어쓰지 않고 이름(2).dwg
;;;          이름 안의 공백 : 그대로 / _ 로 바꿈 / 없앰 (예: 1층 평면도 → 1층_평면도 / 1층평면도)
;;; 순서   : 번호순, 같은 번호는 도곽 위치순 (0.3.1 — {순번}·파일 순서·같은 이름 (2) 도 이 순서)
;;; 화면   : 만든 파일을 열면 그 장의 범위(ZOOM 범위)로 보임 — 저장할 때 원본을 장마다 확대하고, 끝나면 원래 화면
;;; 멈춤   : 장 사이에서 ESC 를 받음 — 이미 만든 파일은 그대로 (도면 목록은 도면 사이에서 받음 — 다음 ED_SDW 실행 때 알림)
;;; 여러 도면 : [대상 도면] 도면 목록 — 현재 도면(목록에 있으면) 먼저, 목록의 다른 도면은 스크립트로 차례로 열어 모형 도곽마다 저장
;;;          (다른 탭에 열린 도면은 저장된 파일의 사본으로 — 저장 안 한 변경은 빠짐). 끝나면 알림 창·결과 파일(실패·알림이 있을 때 —
;;;          '도곽 밖 객체'·'같은 이름' 알림만이면 만들지 않음, 0.3.1)
;;; 저장 폴더 : 빈 칸 = 원본 도면 폴더. 원본 이름 하위 폴더(기본 켬) = <저장 폴더>\<원본 이름>\ (없으면 만듦)
;;; 분할 결과 : 만든 DWG 경로를 ED_DOCS.txt 에 기억 — ED_ESP 도면 목록 창 [마지막 분할 결과] 로 한꺼번에 출력
;;; 기억   : 대상·저장 폴더·하위 폴더·이름 형식·공백 처리 (ED_SDW.txt), 도곽 등록은 ED_SHEET.txt, 도면 목록은 ED_DOCS.txt
;;; 외부참조 도곽 : 칸 값은 외부참조 안의 문자로 읽음 (외부참조 안 블록에 든 문자는 읽지 않음)
;;;          상대 경로 외부참조는 만든 파일 위치 기준 상대 경로로 다시 씀 (드라이브가 다르면 절대 경로 + 안내)
;;; 도곽 등록 : [도곽 등록...] 버튼과 등록이 없을 때는 ED_SR 을 부름 (ED_SR 도 로드해 두세요)
;;; 되돌리기: 원본 도면은 바꾸지 않음 (만든 DWG 파일은 U 로 지워지지 않고 그대로 남음)
;;;
;;; [도곽 공통 SH]는 ED_SR·EDN·SL·ESP·SX·SDW 가 같은 코드입니다. 고칠 때는 함께 고칩니다.
;;; [도면 목록 MD]·[여러 도면 PB]는 ED_ESP 와 같은 코드입니다 (접두사만 ed:SDW:). 고칠 때는 함께 고칩니다.
;;; [도곽 등록 창 SHR]은 ED_SR 에만 있습니다. 다른 기능의 [도곽 등록...] 버튼은 ED_SR 을 부릅니다
;;;   (ED_SR 이 로드돼 있지 않으면 "ED_SR 을 먼저 불러오세요" 안내).
;;; 도곽 등록은 ED_SHEET.txt 한 곳에 저장되고 모든 도곽 기능이 함께 씁니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:SDW: 로 시작합니다. (다른 파일과 충돌 방지)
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
;;; [기능 구역] ED_SDW — 이 아래만 수정합니다
;;; ==========================================================================

;;; ---------- [도곽 공통 SH] ED_SR·EDN·SL·ESP·SX·SDW·M2F 같은 코드 (고칠 때 함께) ----------
;;; 근거: 관리자 기록 ED_그룹7_도곽출력_진행현황.md 1장·9장 (결정 G7-D1)
;;;  · 도곽 등록은 공유 설정 ED_SHEET.txt 한 곳. 등록 창(SHR)은 ED_SR 에만 있고, 다른 기능의 [도곽 등록] 버튼은
;;;    ed:SDW:sr-open 으로 ED_SR 을 부름 (결정 G7-D2, 2026-11-04)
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
(setq ed:SDW:*shdef*'(("n" . "0") ("reg1" . "") ("reg2" . "") ("reg3" . "") ("reg4" . "") ("reg5" . "") ("reg6" . "")
                     ("reg7" . "") ("reg8" . "") ("cur" . "1") ("rtol" . "") ("basis" . "bl") ("order" . "tb") ("hit" . "c")))
(setq ed:SDW:*shmax* 8)
;;; 직전 저장본 (settings 안 이름) · 읽지 못해 둔 등록 줄 (sh-load 가 채우고 sh-save 가 다시 씀)
(setq ed:SDW:*shprev* "ED_SHEET_prev")
(setq ed:SDW:*shkeep* nil)
(setq ed:SDW:*shkeys* '("no" "nm" "e1" "e2" "e3" "e4" "s1" "s2"))
(setq ed:SDW:*shnames* '(("no" . "번호") ("nm" . "도면명") ("e1" . "기타1") ("e2" . "기타2") ("e3" . "기타3") ("e4" . "기타4")
                       ("s1" . "축척1") ("s2" . "축척2")))
;;; 새로 쓰는 문자: TXT 레이어(없으면 7번색), 칸에 참고할 문자가 없을 때 높이 = 용지 2.5mm × 도곽 축척
(setq ed:SDW:*txtlay* "TXT")
(setq ed:SDW:*newh* 2.5)
;;; 외부참조 도곽 칸을 쓰지 않을 때 까닭 (EDN·SX 미리보기)
(setq ed:SDW:*xrefwhy* "외부참조 도곽 (원본 파일에서 고치세요)")
;;; 용지 (긴 변 짧은 변, mm) — 기준 축척 추정에 씀
(setq ed:SDW:*papers* '(("A0" 1189.0 841.0) ("A1" 841.0 594.0) ("A2" 594.0 420.0) ("A3" 420.0 297.0) ("A4" 297.0 210.0)))

;;; ---------- 작은 도구 ----------
(defun ed:SDW:g (al k) (cdr (assoc k al)))
(defun ed:SDW:split (s d / out p)
  (if (null s) (setq s ""))
  (while (setq p (vl-string-search d s))
    (setq out (cons (substr s 1 p) out) s (substr s (+ p 1 (strlen d)))))
  (reverse (cons s out))
)
(defun ed:SDW:join (lst d / out)
  (if lst
    (progn (setq out (car lst)) (foreach x (cdr lst) (setq out (strcat out d x))) out)
    "")
)
(defun ed:SDW:num (s) (if (= (type s) 'STR) (distof (vl-string-trim " " s) 2)))
;;; 숫자 → 문자열 (끝 0 제거, DIMZIN 영향 없이 앞 0 붙임)
(defun ed:SDW:nstr (x / s)
  (setq s (rtos x 2 4))
  (if (vl-string-search "." s) (setq s (vl-string-right-trim "." (vl-string-right-trim "0" s))))
  (cond ((= s "") "0") ((= s "-0") "0") ((= (substr s 1 1) ".") (strcat "0" s))
        ((= (substr s 1 2) "-.") (strcat "-0" (substr s 2))) (T s))
)
;;; 목록의 i 번째 (빈 목록이면 nil) — LT 2027 은 (nth i nil) 이 'consp nil' 오류 (지침 6장 6항). 빌 수 있는 목록은 nth 대신 이것을 씀
(defun ed:SDW:at (lst i) (if lst (nth i lst)))
(defun ed:SDW:setnth (lst i v / n) (setq n -1) (mapcar '(lambda (x) (if (= (setq n (1+ n)) i) v x)) lst))
(defun ed:SDW:head (lst n / out) (repeat (min n (length lst)) (setq out (cons (car lst) out) lst (cdr lst))) (reverse out))
(defun ed:SDW:tailn (lst n) (repeat (min n (length lst)) (setq lst (cdr lst))) lst)
;;; 정렬 (vl-sort 는 같은 값을 지울 수 있으므로 번호로 정렬)
(defun ed:SDW:sort (lst fn) (mapcar '(lambda (i) (nth i lst)) (vl-sort-i lst fn)))
(defun ed:SDW:kname (k) (cond ((cdr (assoc k ed:SDW:*shnames*))) (T k)))
;;; 이름에 쓸 수 없는 글자 (등록 한 줄의 구분 문자)
(defun ed:SDW:badname-p (s) (vl-some '(lambda (c) (vl-string-search c s)) '("|" ";" "~" "=")))

;;; ---------- 사각형 (x1 y1 x2 y2, 작은 값 먼저) ----------
(defun ed:SDW:norm (p q / r)
  (setq r (list (min (car p) (car q)) (min (cadr p) (cadr q)) (max (car p) (car q)) (max (cadr p) (cadr q))))
  (if (and (> (- (caddr r) (car r)) 1e-9) (> (- (cadddr r) (cadr r)) 1e-9)) r)
)
(defun ed:SDW:rect (s / v)
  (setq v (mapcar 'ed:SDW:num (ed:SDW:split s ",")))
  (if (and (= (length v) 4) (not (member nil v)))
    (ed:SDW:norm (list (car v) (cadr v)) (list (caddr v) (cadddr v))))
)
(defun ed:SDW:rstr (r) (ed:SDW:join (mapcar '(lambda (x) (ed:SDW:nstr x)) r) ","))

;;; ---------- 등록 한 줄 ↔ 등록 ----------
;;; 등록 = (종류 이름 기준축척 용지영역 켬 칸들 설정들 모르는칸 뒷자리), 칸 = (키 방식 자료), 설정 = (키 . 값)
;;;  모르는칸 = 이 판이 모르는 칸 조각 (글자 그대로), 뒷자리 = 칸들 뒤 | 로 이어진 자리 (글자 그대로) — 앞으로 생길 것, 저장 때 그대로 다시 씀 (0.2.2)
(defun ed:SDW:reg-parse (s / f pa its ops it kv raw)
  (setq f (ed:SDW:split s "|"))
  (if (and (>= (length f) 6) (member (nth 0 f) '("B" "T")) (/= (nth 1 f) "")
           (ed:SDW:num (nth 2 f)) (> (ed:SDW:num (nth 2 f)) 0) (setq pa (ed:SDW:rect (nth 3 f))))
    (progn
      (foreach x (ed:SDW:split (nth 5 f) ";")
        (cond
          ((= x ""))
          ((setq kv (vl-string-search "=" x))
            (setq ops (cons (cons (substr x 1 kv) (substr x (+ kv 2))) ops)))
          ((and (= (length (setq it (ed:SDW:split x "~"))) 3)
                (member (car it) ed:SDW:*shkeys*) (member (cadr it) '("R" "A" "K")))
            (if (not (assoc (car it) its)) (setq its (cons it its))))
          (T (setq raw (cons x raw)))))
      (list (nth 0 f) (nth 1 f) (ed:SDW:num (nth 2 f)) pa (= (nth 4 f) "1") (reverse its) (reverse ops)
            (reverse raw) (ed:SDW:tailn f 6))))
)
(defun ed:SDW:reg-str (g)
  (strcat (nth 0 g) "|" (nth 1 g) "|" (ed:SDW:nstr (nth 2 g)) "|" (ed:SDW:rstr (nth 3 g)) "|" (if (nth 4 g) "1" "0") "|"
          (ed:SDW:join (append (mapcar '(lambda (it) (ed:SDW:join it "~")) (nth 5 g))
                             (mapcar '(lambda (o) (strcat (car o) "=" (cdr o))) (nth 6 g))
                             (nth 7 g))
                     ";")
          (apply 'strcat (mapcar '(lambda (x) (strcat "|" x)) (nth 8 g))))
)
(defun ed:SDW:reg-op (g k) (cdr (assoc k (nth 6 g))))
(defun ed:SDW:reg-item (g k) (assoc k (nth 5 g)))
;;; 설정 하나 바꾸기 (빈 값 = 지움)
(defun ed:SDW:reg-opset (g k v / ops)
  (setq ops (vl-remove-if '(lambda (o) (= (car o) k)) (nth 6 g)))
  (if (and v (/= v "")) (setq ops (append ops (list (cons k v)))))
  (ed:SDW:setnth g 6 ops)
)
;;; 칸 하나 바꾸기 (it = nil 이면 지움), 키 순서 유지
(defun ed:SDW:reg-itset (g k it / its)
  (setq its (vl-remove-if '(lambda (x) (= (car x) k)) (nth 5 g)))
  (if it (setq its (cons it its)))
  (ed:SDW:setnth g 5 (vl-remove-if 'null (mapcar '(lambda (kk) (assoc kk its)) ed:SDW:*shkeys*)))
)
;;; 축척 칸 배수 (없으면 1)
(defun ed:SDW:smul (g k / v) (setq v (ed:SDW:num (ed:SDW:reg-op g (strcat k "m")))) (if (and v (> v 0)) v 1.0))
;;; 축척 칸 글 → 축척 숫자 / nil ("40" "1/40" "1:40" "S=1/40" → 40, "NONE" → nil)
(defun ed:SDW:cellnum (s / p v)
  (if (and s (/= s ""))
    (progn
      (foreach d '("/" ":") (while (setq p (vl-string-search d s)) (setq s (substr s (+ p 2)))))
      (setq v (ed:SDW:num s))
      (if (and v (> v 0)) v)))
)
;;; 기타 칸 이름
(defun ed:SDW:ename-of (g k / v) (setq v (ed:SDW:reg-op g (strcat k "n"))) (if (and v (/= v "")) v (ed:SDW:kname k)))

;;; ---------- ED_SHEET.txt 읽기·쓰기 ----------
(defun ed:SDW:sh-fix (cfg / v)
  (foreach r '(("basis" "bl" "tl" "br" "tr" "ins") ("order" "tb" "bt" "lr" "rl") ("hit" "c" "o"))
    (if (not (member (ed:c1:cfg-get cfg (car r)) (cdr r))) (setq cfg (ed:c1:cfg-set cfg (car r) (cadr r)))))
  (setq v (ed:SDW:num (ed:c1:cfg-get cfg "rtol")))
  (if (not (and v (> v 0))) (setq cfg (ed:c1:cfg-set cfg "rtol" "")))
  cfg
)
;;; 같은 도곽인가 (종류·이름이 같으면 같은 도곽 — 한 이름은 한 번만 등록)
(defun ed:SDW:samereg (a b) (and (= (nth 0 a) (nth 0 b)) (= (strcase (nth 1 a)) (strcase (nth 1 b)))))
;;; 이 판의 기본값에 없는 키(앞으로 생길 설정·reg9 이후 등)를 글자 그대로 붙여 둠 → sh-save 가 그대로 다시 씀 (0.2.2)
(defun ed:SDW:sh-extra (cfg f / h ln pos key ls)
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
(defun ed:SDW:sh-hasreg (/ c i ok)
  (setq c (ed:c1:cfg-load "ED_SHEET" ed:SDW:*shdef*) i 1)
  (while (and (not ok) (<= i ed:SDW:*shmax*))
    (if (/= (vl-string-trim " " (cond ((ed:c1:cfg-get c (strcat "reg" (itoa i)))) (""))) "") (setq ok T))
    (setq i (1+ i)))
  ok
)
;;; → (cfg 등록들). 같은 도곽이 여러 번 저장돼 있으면 마지막(가장 최근) 것만 씀 (0.1.2 이전 판은 겹쳐 등록할 수 있었음)
;;;  0.2.2: ED_SHEET.txt 가 없고 직전 저장본이 있으면 되살림 · 모르는 키는 cfg 에 그대로 · 읽지 못한 등록 줄은 *shkeep* 에 둠
(defun ed:SDW:sh-load (/ f p cfg i s g regs keep)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SDW:*shprev*))
  (if (and (not (findfile f)) (findfile p) (vl-file-copy p f))
    (ed:c1:say "[ED 도곽] ED_SHEET.txt 가 없어 직전 저장본(ED_SHEET_prev.txt)으로 도곽 등록을 되살렸습니다."))
  (setq cfg (ed:SDW:sh-extra (ed:c1:cfg-load "ED_SHEET" ed:SDW:*shdef*) f) i 1)
  (while (<= i ed:SDW:*shmax*)
    (setq s (ed:c1:cfg-get cfg (strcat "reg" (itoa i))))
    (cond
      ((setq g (ed:SDW:reg-parse s))
        (setq regs (cons g (vl-remove-if '(lambda (x) (ed:SDW:samereg x g)) regs))))
      ((and s (/= (vl-string-trim " " s) "")) (setq keep (cons s keep))))
    (setq i (1+ i)))
  (setq ed:SDW:*shkeep* (reverse keep))
  (list (ed:SDW:sh-fix cfg) (reverse regs))
)
;;;  0.2.2: 쓰기 전 지금 파일(등록이 있을 때)을 직전 저장본으로 남김. 읽지 못해 둔 줄은 등록 뒤 칸에 그대로 (모자라면 reg9 이후 — 지우지 않음)
(defun ed:SDW:sh-save (cfg regs / f p lst i)
  (setq f (ed:c1:cfg-file "ED_SHEET") p (ed:c1:cfg-file ed:SDW:*shprev*))
  (if (and (findfile f) (ed:SDW:sh-hasreg))
    (progn (if (findfile p) (vl-file-delete p)) (vl-file-copy f p)))
  (setq lst (append (mapcar 'ed:SDW:reg-str regs) ed:SDW:*shkeep*)
        i 1 cfg (ed:c1:cfg-set cfg "n" (itoa (length regs))))
  (while (or (<= i ed:SDW:*shmax*) (<= i (length lst)))
    (setq cfg (ed:c1:cfg-set cfg (strcat "reg" (itoa i)) (cond ((ed:SDW:at lst (1- i))) ("")))
          i (1+ i)))
  (ed:c1:cfg-save "ED_SHEET" cfg)
)

;;; ---------- 문자 내용 (서식 제거 — 결함 B5) ----------
(defun ed:SDW:hex (h / v i c)
  (setq v 0 i 1)
  (while (<= i (strlen h))
    (setq c (strcase (substr h i 1)) i (1+ i)
          v (+ (* v 16) (cond ((wcmatch c "#") (atoi c)) ((vl-string-search c "ABCDEF") (+ 10 (vl-string-search c "ABCDEF"))) (T 0)))))
  v
)
;;; %% 기호 (%%u %%o %%k 지움, %%d ° %%p ± %%c Ø %%% %)
(defun ed:SDW:pct (s / i out c3)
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
(defun ed:SDW:mclean (s / out i n c d k)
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
            (setq out (strcat out (chr (ed:SDW:hex (substr s (1+ i) 4)))) i (+ i 5)))
          (T (setq out (strcat out d)))))
      ((member c '("{" "}")) (setq i (1+ i)))
      (T (setq out (strcat out c) i (1+ i)))))
  out
)
;;; 객체 → 원래 문자열 (서식 그대로)
(defun ed:SDW:raw (e / ed)
  (setq ed (entget e))
  (if (= (cdr (assoc 0 ed)) "MTEXT")
    (vla-get-TextString (vlax-ename->vla-object e))
    (cdr (assoc 1 ed)))
)
;;; 원래 문자열 → 읽는 값 (mt = MTEXT 이면 서식 코드도 지움)
(defun ed:SDW:clean (s mt) (vl-string-trim " " (ed:SDW:pct (if mt (ed:SDW:mclean s) s))))
(defun ed:SDW:mtext-p (e) (= (cdr (assoc 0 (entget e))) "MTEXT"))

;;; ---------- 좌표 변환 ----------
;;; 도곽 = (등록 객체 공간 삽입점 X축척 Y축척 회전 기준점 도곽축척 상자 칸들)
;;;  상자 = 용지 영역의 도면 좌표 (x1 y1 x2 y2), 칸들 = ((키 값 문자객체들) …)
(defun ed:SDW:l2w (fr p / x y c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr)
        x (* (- (car p) (car b)) (nth 4 fr)) y (* (- (cadr p) (cadr b)) (nth 5 fr))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car ins) (- (* x c) (* y s))) (+ (cadr ins) (* x s) (* y c)))
)
(defun ed:SDW:w2l (fr p / dx dy c s ins b)
  (setq b (nth 7 fr) ins (nth 3 fr) dx (- (car p) (car ins)) dy (- (cadr p) (cadr ins))
        c (cos (nth 6 fr)) s (sin (nth 6 fr)))
  (list (+ (car b) (/ (+ (* dx c) (* dy s)) (nth 4 fr))) (+ (cadr b) (/ (- (* dy c) (* dx s)) (nth 5 fr))))
)
;;; 지역 사각형 → 도면 좌표 상자 (회전이 90° 배수라 축에 나란함)
(defun ed:SDW:wbox (fr r / pts)
  (setq pts (mapcar '(lambda (p) (ed:SDW:l2w fr p))
                    (list (list (car r) (cadr r)) (list (caddr r) (cadr r)) (list (caddr r) (cadddr r)) (list (car r) (cadddr r)))))
  (list (apply 'min (mapcar 'car pts)) (apply 'min (mapcar 'cadr pts))
        (apply 'max (mapcar 'car pts)) (apply 'max (mapcar 'cadr pts)))
)
(defun ed:SDW:rot-ok (r / q)
  (setq q (rem r (/ pi 2.0)))
  (or (< (abs q) 1e-6) (< (abs (- q (/ pi 2.0))) 1e-6))
)

;;; ---------- 도곽 찾기 ----------
(defun ed:SDW:bname (e / n)
  (setq n (vl-catch-all-apply 'vla-get-EffectiveName (list (vlax-ename->vla-object e))))
  (if (or (vl-catch-all-error-p n) (null n)) (cdr (assoc 2 (entget e))) n)
)
(defun ed:SDW:wesc (s / out i c)
  (setq out "" i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) i (1+ i) out (strcat out (if (vl-string-search c "#@.*?~[]-,`") "`" "") c)))
  out
)
;;; 문자 객체의 기준점 (TEXT: 맞춤이 왼쪽이 아니면 맞춤점)
(defun ed:SDW:tanchor (ed)
  (if (and (= (cdr (assoc 0 ed)) "TEXT")
           (or (/= 0 (cond ((cdr (assoc 72 ed))) (0))) (/= 0 (cond ((cdr (assoc 73 ed))) (0)))))
    (cdr (assoc 11 ed))
    (cdr (assoc 10 ed)))
)
;;; 등록 g 와 객체 e → 도곽 / 'rot (90° 배수가 아닌 회전) / nil (맞지 않음)
(defun ed:SDW:mkframe (g e sp / ed ins sx sy rot base h h0 sc fr)
  (setq ed (entget e))
  (cond
    ((= (cdr (assoc 0 ed)) "INSERT")
      (if (and (= (nth 0 g) "B") (= (strcase (ed:SDW:bname e)) (strcase (nth 1 g))))
        (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
              rot (cond ((cdr (assoc 50 ed))) (0.0))
              base (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed)))))
              sc (* (abs sx) (nth 2 g)))))
    ((and (= (nth 0 g) "T") (member (cdr (assoc 0 ed)) '("TEXT" "MTEXT")))
      (setq h0 (ed:SDW:num (ed:SDW:reg-op g "h0")) h (cdr (assoc 40 ed)))
      (if (and h0 (> h0 0) h (> h 0) (= (ed:SDW:clean (ed:SDW:raw e) (ed:SDW:mtext-p e)) (nth 1 g)))
        (setq ins (ed:SDW:tanchor ed) sx (/ h h0) sy sx rot (cond ((cdr (assoc 50 ed))) (0.0)) base '(0.0 0.0 0.0)
              sc (* sx (nth 2 g))))))
  (cond
    ((null ins) nil)
    ((not (ed:SDW:rot-ok rot)) 'rot)
    (T (setq fr (list g e sp ins sx sy rot (if base base '(0.0 0.0 0.0)) sc nil))
       (ed:SDW:setnth fr 9 (ed:SDW:wbox fr (nth 3 g)))))
)
;;; 공간 sp 의 등록 g 도곽들 (txs = 그 공간 문자 기록 — 특정 문자 도곽용) → 도곽 목록 ('rot 포함)
(defun ed:SDW:frames-of (g sp txs / ss i out x)
  (if (= (nth 0 g) "T")
    (foreach tx txs
      (if (and (= (nth 7 tx) (nth 1 g)) (setq x (ed:SDW:mkframe g (car tx) sp))) (setq out (cons x out))))
    (progn
      (setq ss (ssget "_X" (list '(0 . "INSERT") (cons 2 (strcat (ed:SDW:wesc (nth 1 g)) ",`*U*")) (cons 410 (ed:SDW:wesc sp)))) i 0)
      (while (and ss (< i (sslength ss)))
        (if (setq x (ed:SDW:mkframe g (ssname ss i) sp)) (setq out (cons x out)))
        (setq i (1+ i)))))
  (reverse out)
)
;;; 대상 공간 이름들: md "c" = 지금 공간, 그 밖 = 모형 + 모든 배치 (탭 순서)
(defun ed:SDW:spaces (md / lst)
  (if (= md "c")
    (list (if (= (getvar "TILEMODE") 1) "Model" (getvar "CTAB")))
    (progn
      (vlax-for l (vla-get-Layouts (vla-get-ActiveDocument (vlax-get-acad-object)))
        (setq lst (cons (cons (vla-get-TabOrder l) (vla-get-Name l)) lst)))
      (mapcar 'cdr (ed:SDW:sort lst '(lambda (a b) (< (car a) (car b)))))))
)
;;; 공간 sp 의 문자 기록들 (한 번만 계산 — 기존 출력 리습 방식)
;;;  기록 = (객체 중심x 중심y 상자x1 y1 x2 y2 읽는값)
(defun ed:SDW:txcache (sp / ss i e o mn mx r out)
  (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (ed:SDW:wesc sp)))) i 0)
  (while (and ss (< i (sslength ss)))
    (setq e (ssname ss i) i (1+ i) o (vlax-ename->vla-object e)
          r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
    (if (not (vl-catch-all-error-p r))
      (progn
        (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx))
        (setq out (cons (list e (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                              (car mn) (cadr mn) (car mx) (cadr mx) (ed:SDW:clean (ed:SDW:raw e) (ed:SDW:mtext-p e)))
                        out)))))
  out
)

;;; ---------- 외부참조 도곽 (결함 A) ----------
;;; 도곽 객체가 외부참조(블록 정의 70 의 4 비트 — 오버레이 포함)면 그 블록 이름 / nil
(defun ed:SDW:xref-name (fr / e ed b)
  (setq e (nth 1 fr))
  (if (and (= (type e) 'ENAME) (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT")
           (setq b (tblsearch "BLOCK" (cdr (assoc 2 ed)))) (= 4 (logand 4 (cond ((cdr (assoc 70 b))) (0)))))
    (cdr (assoc 2 ed)))
)
(defun ed:SDW:xref-p (fr) (if (ed:SDW:xref-name fr) T))
;;; 외부참조 정의 안 문자 기록 (정의 좌표 — txcache 와 같은 모양). 외부참조 안 블록에 든 문자는 읽지 않음 (알려진 한계)
(defun ed:SDW:xtxloc (nm / blk r mn mx out o)
  (setq blk (vl-catch-all-apply 'vla-Item (list (vla-get-Blocks (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
  (if (not (vl-catch-all-error-p blk))
    (vlax-for o blk
      (if (member (vla-get-ObjectName o) '("AcDbText" "AcDbMText"))
        (progn
          (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list o 'mn 'mx)))
          (if (not (vl-catch-all-error-p r))
            (progn
              (setq mn (vlax-safearray->list mn) mx (vlax-safearray->list mx)
                    r (vl-catch-all-apply '(lambda (e) (ed:SDW:clean (ed:SDW:raw e) (ed:SDW:mtext-p e))) (list (vlax-vla-object->ename o))))
              (if (not (vl-catch-all-error-p r))
                (setq out (cons (list (vlax-vla-object->ename o) (/ (+ (car mn) (car mx)) 2.0) (/ (+ (cadr mn) (cadr mx)) 2.0)
                                      (car mn) (cadr mn) (car mx) (cadr mx) r)
                                out)))))))))
  (reverse out)
)
;;; 정의 좌표 기록 → 이 도곽의 도면 좌표 기록 (정의 기준점·축척·회전·삽입점 — l2w, 회전은 90° 배수라 상자 그대로)
(defun ed:SDW:xtxw (fr locs)
  (mapcar '(lambda (tx / c b)
             (setq c (ed:SDW:l2w fr (list (nth 1 tx) (nth 2 tx)))
                   b (ed:SDW:wbox fr (list (nth 3 tx) (nth 4 tx) (nth 5 tx) (nth 6 tx))))
             (list (car tx) (car c) (cadr c) (car b) (cadr b) (caddr b) (cadddr b) (nth 7 tx)))
          locs)
)

;;; ---------- 칸 읽기 ----------
;;; 문자 기록이 상자 b 안인가 (md "o" = 닿으면, 그 밖 = 중심이 안)
(defun ed:SDW:inbox (tx b md)
  (if (= md "o")
    (and (<= (nth 3 tx) (caddr b)) (>= (nth 5 tx) (car b)) (<= (nth 4 tx) (cadddr b)) (>= (nth 6 tx) (cadr b)))
    (and (>= (nth 1 tx) (car b)) (<= (nth 1 tx) (caddr b)) (>= (nth 2 tx) (cadr b)) (<= (nth 2 tx) (cadddr b))))
)
;;; 칸 안 문자들을 읽는 순서로 (도곽 기준 위→아래 줄, 줄 안 왼→오른)
(defun ed:SDW:rsort (fr lst / tol tmp rows row y0 out)
  (if (cdr lst)
    (progn
      (setq tol (/ (* 0.5 (apply 'min (mapcar '(lambda (tx) (min (- (nth 5 tx) (nth 3 tx)) (- (nth 6 tx) (nth 4 tx)))) lst)))
                   (abs (nth 5 fr)))
            tmp (mapcar '(lambda (tx) (cons (ed:SDW:w2l fr (list (nth 1 tx) (nth 2 tx))) tx)) lst)
            tmp (ed:SDW:sort tmp '(lambda (a b) (> (cadr (car a)) (cadr (car b))))))
      (foreach x tmp
        (if (and row (<= (- y0 (cadr (car x))) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) y0 (cadr (car x))))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'cdr (ed:SDW:sort rw '(lambda (a b) (< (car (car a)) (car (car b)))))))))
      out)
    lst)
)
(defun ed:SDW:intexts (fr r txs md / b out)
  (setq b (ed:SDW:wbox fr r))
  (foreach tx txs (if (ed:SDW:inbox tx b md) (setq out (cons tx out))))
  (ed:SDW:rsort fr (reverse out))
)
;;; 블록 e 의 속성 tag → (값 (속성객체)) / nil
(defun ed:SDW:attval (e tag / ed v)
  (if (= (cdr (assoc 0 (entget e))) "INSERT")
    (progn
      (setq e (entnext e))
      (while (and e (null v) (= (cdr (assoc 0 (setq ed (entget e)))) "ATTRIB"))
        (if (= (strcase (cdr (assoc 2 ed))) (strcase tag)) (setq v (list (ed:SDW:clean (ed:SDW:raw e) nil) (list e))))
        (setq e (entnext e)))))
  v
)
;;; 영역 안 속성 블록의 태그 (자료 = 블록이름,태그,x1,y1,x2,y2) → (값 (속성객체)) / nil
(defun ed:SDW:kval (fr data / d r b ss i e p v)
  (setq d (ed:SDW:split data ","))
  (if (and (= (length d) 6) (setq r (ed:SDW:rect (ed:SDW:join (cddr d) ","))))
    (progn
      (setq b (ed:SDW:wbox fr r) ss (ssget "_X" (list '(0 . "INSERT") '(66 . 1) (cons 410 (ed:SDW:wesc (nth 2 fr))))) i 0)
      (while (and ss (< i (sslength ss)) (null v))
        (setq e (ssname ss i) i (1+ i) p (cdr (assoc 10 (entget e))))
        (if (and (= (strcase (ed:SDW:bname e)) (strcase (car d)))
                 (>= (car p) (car b)) (<= (car p) (caddr b)) (>= (cadr p) (cadr b)) (<= (cadr p) (cadddr b)))
          (setq v (ed:SDW:attval e (cadr d)))))))
  v
)
;;; 칸 하나 읽기 → (값 문자객체들)
(defun ed:SDW:fread (fr it txs md / r out j)
  (setq j (cond ((ed:SDW:reg-op (car fr) "j")) ("")))
  (cond
    ((= (cadr it) "R")
      (if (setq r (ed:SDW:rect (caddr it)))
        (progn (setq out (ed:SDW:intexts fr r txs md))
               (list (ed:SDW:join (mapcar '(lambda (tx) (nth 7 tx)) out) j) (mapcar 'car out)))
        (list "" nil)))
    ((= (cadr it) "A") (cond ((ed:SDW:attval (nth 1 fr) (caddr it))) ((list "" nil))))
    ((= (cadr it) "K") (cond ((ed:SDW:kval fr (caddr it))) ((list "" nil))))
    (T (list "" nil)))
)
(defun ed:SDW:fval (fr k / f) (if (setq f (assoc k (nth 10 fr))) (cadr f) ""))
(defun ed:SDW:fents (fr k) (caddr (assoc k (nth 10 fr))))

;;; ---------- 정렬 ----------
(defun ed:SDW:kpt (fr bs / b)
  (setq b (nth 9 fr))
  (cond ((= bs "tl") (list (car b) (cadddr b))) ((= bs "br") (list (caddr b) (cadr b)))
        ((= bs "tr") (list (caddr b) (cadddr b))) ((= bs "ins") (nth 3 fr)) (T (list (car b) (cadr b))))
)
;;; 위치순: tb 위→아래(줄 안 왼→오른) / bt 아래→위 / lr 왼→오른(열 안 위→아래) / rl 오른→왼
;;;  줄 오차 rtol (빈 값 = 가장 작은 도곽 높이(열이면 폭) × 0.25)
(defun ed:SDW:order (fl cfg / ord bs tol rowp tmp rows row r0 out)
  (if (cdr fl)
    (progn
      (setq ord (ed:c1:cfg-get cfg "order") bs (ed:c1:cfg-get cfg "basis")
            rowp (member ord '("tb" "bt")) tol (ed:SDW:num (ed:c1:cfg-get cfg "rtol")))
      (if (not (and tol (> tol 0)))
        (setq tol (* 0.25 (apply 'min (mapcar '(lambda (fr / b) (setq b (nth 9 fr))
                                                  (if rowp (- (cadddr b) (cadr b)) (- (caddr b) (car b)))) fl)))))
      (setq tmp (mapcar '(lambda (fr / p) (setq p (ed:SDW:kpt fr bs))
                           (if rowp (list (cadr p) (car p) fr) (list (car p) (cadr p) fr))) fl))
      (setq tmp (ed:SDW:sort tmp (if (member ord '("tb" "rl")) '(lambda (a b) (> (car a) (car b))) '(lambda (a b) (< (car a) (car b))))))
      (foreach x tmp
        (if (and row (<= (abs (- (car x) r0)) tol))
          (setq row (cons x row))
          (progn (if row (setq rows (cons row rows))) (setq row (list x) r0 (car x)))))
      (if row (setq rows (cons row rows)))
      (foreach rw (reverse rows)
        (setq out (append out (mapcar 'caddr (ed:SDW:sort rw (if rowp '(lambda (a b) (< (cadr a) (cadr b)))
                                                                  '(lambda (a b) (> (cadr a) (cadr b)))))))))
      out)
    fl)
)
;;; 자연 순서 비교 (A-9 < A-10), 빈 값은 맨 뒤
(defun ed:SDW:digits (s i / j)
  (setq j i)
  (while (and (<= j (strlen s)) (wcmatch (substr s j 1) "#")) (setq j (1+ j)))
  (substr s i (- j i))
)
(defun ed:SDW:nat< (a b / i j ca cb na nb r)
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
            (setq na (ed:SDW:digits a i) nb (ed:SDW:digits b j))
            (if (/= (atof na) (atof nb)) (setq r (if (< (atof na) (atof nb)) 'lt 'gt))
              (setq i (+ i (strlen na)) j (+ j (strlen nb)))))
          (if (/= ca cb) (setq r (if (< ca cb) 'lt 'gt)) (setq i (1+ i) j (1+ j)))))
      (cond ((= r 'lt) T) (r nil) (T (< (- (strlen a) i) (- (strlen b) j))))))
)
(defun ed:SDW:nsort (fl) (ed:SDW:sort fl '(lambda (a b) (ed:SDW:nat< (ed:SDW:fval a "no") (ed:SDW:fval b "no")))))

;;; ---------- 찾기 + 읽기 + 정렬 ----------
;;; → (도곽 목록 건너뛴-회전-도곽-수). spm = 공간 (\"c\" 지금 공간 / 그 밖 모형+모든 배치)
;;;  한 도곽 객체는 한 번만 (먼저 맞은 등록으로). 외부참조 도곽은 외부참조 안 문자로 칸을 읽음
(defun ed:SDW:scan (regs cfg spm / txs out fl bad md seen xn xc ftx)
  (setq bad 0 md (ed:c1:cfg-get cfg "hit"))
  (foreach sp (ed:SDW:spaces spm)
    (setq txs (ed:SDW:txcache sp) fl nil)
    (foreach g regs
      (if (nth 4 g)
        (foreach fr (ed:SDW:frames-of g sp txs)
          (cond
            ((= fr 'rot) (setq bad (1+ bad)))
            ((member (nth 1 fr) seen) nil)
            (T (setq seen (cons (nth 1 fr) seen) ftx txs)
               ;; 외부참조 도곽: 칸은 외부참조 정의 안 문자로 읽음 (정의마다 한 번만 모음)
               (if (setq xn (ed:SDW:xref-name fr))
                 (progn
                   (if (not (assoc xn xc)) (setq xc (cons (cons xn (ed:SDW:xtxloc xn)) xc)))
                   (setq ftx (ed:SDW:xtxw fr (cdr (assoc xn xc))))))
               (setq fl (cons (append fr (list (mapcar '(lambda (it) (cons (car it) (ed:SDW:fread fr it ftx md))) (nth 5 g)))) fl)))))))
    (setq out (append out (ed:SDW:order (reverse fl) cfg))))
  (list out bad)
)
;;; 도곽 한 줄 설명 (목록·미리보기)
(defun ed:SDW:fdesc (fr)
  (strcat (if (= (ed:SDW:fval fr "no") "") "(번호 없음)" (ed:SDW:fval fr "no")) " " (ed:SDW:fval fr "nm")
          "  [" (nth 2 fr) " 1:" (ed:SDW:nstr (nth 8 fr)) "]")
)

;;; ---------- 칸 쓰기 ----------
;;; 문자열의 마지막 숫자 덩어리 → (시작 길이) / nil
(defun ed:SDW:lastrun (s / i j)
  (setq i (strlen s))
  (while (and (> i 0) (not (wcmatch (substr s i 1) "#"))) (setq i (1- i)))
  (if (> i 0)
    (progn
      (setq j i)
      (while (and (> j 1) (wcmatch (substr s (1- j) 1) "#")) (setq j (1- j)))
      (list j (1+ (- i j)))))
)
;;; 숫자만 바꿈 (DNO 방식): 조각들 중 숫자가 든 마지막 조각의 마지막 숫자 덩어리를 num 으로 → 새 조각들 / nil(숫자 없음)
(defun ed:SDW:renum (strs num / k r)
  (setq k (1- (length strs)))
  (while (and (>= k 0) (null (setq r (ed:SDW:lastrun (nth k strs))))) (setq k (1- k)))
  (if r
    (ed:SDW:setnth strs k (strcat (substr (nth k strs) 1 (1- (car r))) num (substr (nth k strs) (+ (car r) (cadr r))))))
)
;;; 글자 종류 (0.1.4): D 숫자 0~9 / P 기호 (영문자·숫자가 아닌 ASCII 글자 — 공백 포함) / L 그 밖 (영문자·한글 등)
;;;  t2 = 두 가지만 (D 숫자 / N 숫자 아님)
(defun ed:SDW:ctype (c t2 / a)
  (setq a (ascii c))
  (cond ((and (>= a 48) (<= a 57)) "D")
        (t2 "N")
        ((and (< a 128) (not (and (>= a 65) (<= a 90))) (not (and (>= a 97) (<= a 122)))) "P")
        (T "L"))
)
;;; 문자열 → 덩어리들 ((종류 . 글) …) — 같은 종류 글자가 이어진 것.  "S-001" → (("L" . "S") ("P" . "-") ("D" . "001"))
(defun ed:SDW:runs (s t2 / i c ty out)
  (setq i 1)
  (while (<= i (strlen s))
    (setq c (substr s i 1) ty (ed:SDW:ctype c t2) i (1+ i))
    (if (and out (= (car (car out)) ty))
      (setq out (cons (cons ty (strcat (cdr (car out)) c)) (cdr out)))
      (setq out (cons (cons ty c) out))))
  (reverse out)
)
;;; 조각들의 덩어리 모양대로 v 를 자름 → 새 조각들 / nil
;;;  조각 경계가 덩어리 경계일 때만 (빈 조각 없음, 이웃 조각의 맞닿은 글자 종류가 다름)
;;;  v 의 덩어리 종류 순서가 조각들을 이은 것과 같으면 조각마다 지금과 같은 수의 덩어리를 줌
(defun ed:SDW:shapecut (strs v t2 / rs prev ok seq vr out cur)
  (setq ok T)
  (foreach s strs
    (setq rs (ed:SDW:runs s t2))
    (if (or (null rs) (and prev (= (car (last prev)) (car (car rs))))) (setq ok nil))
    (setq seq (cons (mapcar 'car rs) seq) prev rs))
  (setq seq (reverse seq))
  (if ok
    (progn
      (setq vr (ed:SDW:runs v t2))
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
(defun ed:SDW:resplit (strs v j / k pre post p)
  (cond
    ((null strs) nil)
    ((null (cdr strs)) (list v))
    (T
      (setq k (1- (length strs)))
      (while (and (> k 0) (null (ed:SDW:lastrun (nth k strs)))) (setq k (1- k)))
      (setq pre (ed:SDW:join (ed:SDW:head strs k) j) post (ed:SDW:join (ed:SDW:tailn strs (1+ k)) j))
      (if (> k 0) (setq pre (strcat pre j)))
      (if (< k (1- (length strs))) (setq post (strcat j post)))
      (cond
        ((and (>= (strlen v) (+ (strlen pre) (strlen post)))
              (= (substr v 1 (strlen pre)) pre)
              (= (substr v (1+ (- (strlen v) (strlen post)))) post))
          (ed:SDW:setnth strs k (substr v (1+ (strlen pre)) (- (strlen v) (strlen pre) (strlen post)))))
        ((and (/= j "") (= (length (setq p (ed:SDW:split v j))) (length strs)) (not (member "" p))) p)
        ((ed:SDW:shapecut strs v nil))
        ((ed:SDW:shapecut strs v T)))))
)
;;; 문자 객체 내용 바꾸기 → T / nil
(defun ed:SDW:settext (e s / ed)
  (setq ed (entget e))
  (if (member (cdr (assoc 0 ed)) '("TEXT" "ATTRIB"))
    (if (entmod (subst (cons 1 s) (assoc 1 ed) ed)) (progn (entupd e) T))
    (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-TextString (list (vlax-ename->vla-object e) s)))))
)
(defun ed:SDW:mklay (nm col / ly)
  (if (not (tblsearch "LAYER" nm))
    (progn
      (setq ly (vl-catch-all-apply 'vla-Add (list (vla-get-Layers (vla-get-ActiveDocument (vlax-get-acad-object))) nm)))
      (if (not (vl-catch-all-error-p ly)) (vl-catch-all-apply 'vla-put-Color (list ly col)))))
  nm
)
;;; TEXT 맞춤(72 73) → AcAlignment 번호 (맞춤·채움은 가운데로)
(defun ed:SDW:align (ed / h v)
  (setq h (cond ((cdr (assoc 72 ed))) (0)) v (cond ((cdr (assoc 73 ed))) (0)))
  (cond ((= v 0) (cond ((= h 0) 0) ((= h 2) 2) ((= h 4) 4) (T 1)))
        (T (+ (cdr (assoc v '((3 . 6) (2 . 9) (1 . 12)))) (min h 2))))
)
;;; 새 문자를 놓을 자리 → (도면점 높이 스타일 맞춤)
;;;  짝 칸(축척1↔축척2)에 TEXT 가 있으면 그 문자의 가로 위치·맞춤·높이·스타일을 따르고 세로는 내 칸만큼 옮김
;;;  없으면 칸 가운데, 높이·스타일은 이 도곽 다른 칸의 문자, 그것도 없으면 용지 2.5mm × 도곽 축척
(defun ed:SDW:newpos (fr k / g r pk pit pr pe ed lp ref)
  (setq g (car fr) r (ed:SDW:rect (caddr (ed:SDW:reg-item g k)))
        pk (cdr (assoc k '(("s1" . "s2") ("s2" . "s1")))))
  (if (and pk (setq pit (ed:SDW:reg-item g pk)) (= (cadr pit) "R") (setq pr (ed:SDW:rect (caddr pit)))
           (setq pe (car (ed:SDW:fents fr pk))) (= (cdr (assoc 0 (setq ed (entget pe)))) "TEXT"))
    (progn
      (setq lp (ed:SDW:w2l fr (ed:SDW:tanchor ed)))
      (list (ed:SDW:l2w fr (list (car lp) (+ (cadr lp) (- (/ (+ (cadr r) (cadddr r)) 2.0) (/ (+ (cadr pr) (cadddr pr)) 2.0)))))
            (cdr (assoc 40 ed)) (cdr (assoc 7 ed)) (ed:SDW:align ed)))
    (progn
      (foreach kk ed:SDW:*shkeys* (if (and (null ref) (ed:SDW:fents fr kk)) (setq ref (entget (car (ed:SDW:fents fr kk))))))
      (list (ed:SDW:l2w fr (list (/ (+ (car r) (caddr r)) 2.0) (/ (+ (cadr r) (cadddr r)) 2.0)))
            (if ref (cdr (assoc 40 ref)) (* ed:SDW:*newh* (nth 8 fr)))
            (if ref (cdr (assoc 7 ref)) (getvar "TEXTSTYLE"))
            10)))
)
;;; 새 문자 (도곽 fr 의 칸 k 에 값 s) → 객체 / nil.  TXT 레이어, 색 ByLayer, 도곽 회전
(defun ed:SDW:newtext (fr k s / doc sp blk np o r)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)) sp (nth 2 fr) np (ed:SDW:newpos fr k))
  (setq blk (if (= (strcase sp) "MODEL") (vla-get-ModelSpace doc) (vla-get-Block (vla-Item (vla-get-Layouts doc) sp))))
  (ed:SDW:mklay ed:SDW:*txtlay* 7)
  (setq r (vl-catch-all-apply 'vla-AddText (list blk s (vlax-3d-point (car np)) (cadr np))))
  (if (not (vl-catch-all-error-p r))
    (progn
      (setq o r)
      (vl-catch-all-apply 'vla-put-Layer (list o ed:SDW:*txtlay*))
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
(defun ed:SDW:apply (plan / undo made fail n ents i e)
  (setq n 0)
  (foreach p plan
    (if (and (null fail) (not (ed:SDW:xref-p (car p))))
      (progn
        (setq ents (ed:SDW:fents (car p) (cadr p)))
        (if ents
          (progn
            (setq i 0)
            (foreach s (caddr p)
              (setq e (nth i ents) i (1+ i))
              (if (and (null fail) e (/= s (ed:SDW:raw e)))
                (progn
                  (setq undo (cons (cons e (ed:SDW:raw e)) undo))
                  (if (not (ed:SDW:settext e s)) (setq fail (strcat (ed:SDW:fdesc (car p)) " " (ed:SDW:kname (cadr p)) " 문자를 바꾸지 못함")))))))
          (if (and (setq e (vl-catch-all-apply 'ed:SDW:newtext (list (car p) (cadr p) (car (caddr p)))))
                   (not (vl-catch-all-error-p e)))
            (setq made (cons e made))
            (setq fail (strcat (ed:SDW:fdesc (car p)) " " (ed:SDW:kname (cadr p)) " 문자를 만들지 못함"))))
        (if (null fail) (setq n (1+ n))))))
  (if fail
    (progn
      (foreach u undo (vl-catch-all-apply 'ed:SDW:settext (list (car u) (cdr u))))
      (foreach e made (vl-catch-all-apply 'entdel (list e)))
      (list 0 fail))
    (list n nil))
)

;;; ---------- 기준 축척 추정 (용지 크기 비교) ----------
(defun ed:SDW:guess-bs (w h / r)
  (foreach m '(1.0 10.0 100.0)
    (foreach p ed:SDW:*papers*
      (if (and (null r) (< (abs (- (/ (max w h) (* m (cadr p))) 1.0)) 0.01) (< (abs (- (/ (min w h) (* m (caddr p))) 1.0)) 0.01))
        (setq r m))))
  r
)
;;; ---------- 대화창 공통 ----------
;;; 목록 상자 채우기 — 항목이 있을 때만 선택 번호를 넣음 (지침 6장 6항)
(defun ed:SDW:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)
;;; 도곽 등록 창 열기 — 등록 창은 ED_SR 에만 있음 (결정 G7-D2). 창이 모두 닫힌 뒤에 부름
;;;  ED_SR 이 로드돼 있으면 부르고 T, 없으면 안내하고 nil
(defun ed:SDW:sr-open ()
  (if c:ED_SR
    (progn (ed:c1:say "[ED] 도곽 등록 창(ED_SR)을 엽니다.") (c:ED_SR) T)
    (progn (ed:c1:say "[ED] 도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).") nil))
)
;;; ---------- [도곽 공통 SH 엔진 끝] ----------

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
;;;  · 오류·ESC: 부르는 명령의 *error* 가 ed:SDW:md-abort 를 부름 — vla- 만 씀 (지침 4.6, *error* 안 command 금지)
;;;  · ★ 활성 아닌 도면은 ActiveX 로 출력하지 않음 — 활성 도면의 설정과 그림이 나옴 (7-4b 결과 4장). 다른 도면 출력은
;;;    스크립트로 그 도면을 실제로 열어 함 (ED_ESP [여러 도면 출력 PB]). 이 블록의 출력 사슬(md "p")은 지금 쓰는 곳이 없음 — 읽기·쓰기만 씀
;;;  · 다른 도면을 고쳐도 Saved 속성이 바뀌지 않음 (MD-4) — 쓰기 기능은 고친 도면을 결과 기록으로 알림
;;;  ED_DOCS.txt (UTF-8 로 씀, 읽기는 인코딩 인자 없이 — 사용자가 메모장으로 고쳐도 됨, 지침 7장)
;;;    [LIST] 마지막 도면 목록 / [SPLIT] 마지막 분할 결과 (ED_SDW 가 씀) / [OPT] sub=1 폴더 추가 때 하위 폴더도
;;;    ; 로 시작하는 줄은 설명. 경로 앞뒤 공백·따옴표는 지움, / 는 \ 로. 구역 표시가 없는 줄은 [LIST]
;;;  결과 기록 한 줄 = (경로 종류 장수 파일들 알림 실패까닭)  종류 "cur"·"tab"·"ga"·nil(열지 못함)
(setq ed:SDW:*mdfile* "ED_DOCS")
(setq ed:SDW:*mdblank* "ED_blank.dwg")
;;; 폴더 추가 한 번에 넣는 파일 수·하위 폴더 깊이 한도
(setq ed:SDW:*mdmax* 2000)
(setq ed:SDW:*mddepth* 10)
;;; 도면 사이에 짧은 CAD 명령(DELAY 1ms)으로 ESC 를 받음 (ESP 0.1.6 방식). 자동 시험은 nil 로 둠
(setq ed:SDW:*mdwait* T)
;;; *error* 가 알아야 하는 것 (지침 4.6):
;;;  *mdo* ED 가 연 도면 (아직 열림) / *mdp* 다음 도면이 열린 뒤에 닫을 도면 (출력했거나, 출력 뒤 닫기를 미룬 도면)
;;;  *mdpl* 출력한 뒤 아직 새 도면이 열리지 않음 (T 인 동안 어떤 도면도 닫지 않음 — 끝 정리는 정리용 도면부터 엶)
;;;  *mdrows* 결과 기록 (거꾸로) / *mdtmp* 목록 창 임시 파일
(setq ed:SDW:*mdo* nil ed:SDW:*mdp* nil ed:SDW:*mdpl* nil ed:SDW:*mdrows* nil ed:SDW:*mdtmp* nil)

;;; ---------- 작은 도구 ----------
(defun ed:SDW:md-docs () (vla-get-Documents (vlax-get-acad-object)))
(defun ed:SDW:md-act () (vla-get-ActiveDocument (vlax-get-acad-object)))
;;; 경로 정리: 앞뒤 공백·탭·따옴표 지움, / → \
(defun ed:SDW:md-norm (p) (vl-string-translate "/" "\\" (vl-string-trim " \t\"" p)))
(defun ed:SDW:md-key (p) (strcase (ed:SDW:md-norm p)))
(defun ed:SDW:md-same (a b) (and (= (type a) 'STR) (= (type b) 'STR) (/= a "") (= (ed:SDW:md-key a) (ed:SDW:md-key b))))
(defun ed:SDW:md-dwg-p (p) (wcmatch (strcase p) "*.DWG"))
(defun ed:SDW:md-fname (p) (strcat (vl-filename-base p) (cond ((vl-filename-extension p)) (""))))
;;; 도면 객체 → 전체 경로 ("" = 저장한 적 없는 새 도면·닫힌 도면)
(defun ed:SDW:md-full (d / r) (setq r (vl-catch-all-apply 'vla-get-FullName (list d))) (if (= (type r) 'STR) r ""))
(defun ed:SDW:md-ro-p (d) (equal (vl-catch-all-apply 'vla-get-ReadOnly (list d)) :vlax-true))
;;; 열린 도면 중 경로 p 인 것 / nil
(defun ed:SDW:md-find (p / out)
  (vlax-for d (ed:SDW:md-docs) (if (and (null out) (ed:SDW:md-same (ed:SDW:md-full d) p)) (setq out d)))
  out
)
;;; 도면 목록 g 중 경로 p 인 것 / nil (ED 가 연 도면 찾기 — 객체 비교 대신 경로로)
(defun ed:SDW:md-in (p g / out)
  (foreach d g (if (and (null out) (ed:SDW:md-same (ed:SDW:md-full d) p)) (setq out d)))
  out
)
;;; 목록 한 줄의 상태: "현재" / "열림" / "열림(읽기 전용)" / "닫힘" / "없음"
(defun ed:SDW:md-state (p / d)
  (cond
    ((ed:SDW:md-same p (ed:SDW:md-full (ed:SDW:md-act))) "현재")
    ((setq d (ed:SDW:md-find p)) (if (ed:SDW:md-ro-p d) "열림(읽기 전용)" "열림"))
    ((findfile p) "닫힘")
    (T "없음"))
)
(defun ed:SDW:md-pad (n d / s) (setq s (itoa n)) (while (< (strlen s) d) (setq s (strcat "0" s))) s)
;;; 지금 시각 → ("20261105" "1430" "2026-11-05 14:30")  CDATE = YYYYMMDD.HHMMSS밀리초
(defun ed:SDW:md-now (/ c d s ds hm)
  (setq c (getvar "CDATE") d (fix c) s (fix (+ (* (- c d) 1000000.0) 0.0001))
        ds (itoa d) hm (ed:SDW:md-pad (/ s 100) 4))
  (list ds hm (strcat (substr ds 1 4) "-" (substr ds 5 2) "-" (substr ds 7 2) " " (substr hm 1 2) ":" (substr hm 3 2)))
)

;;; ---------- 목록 계산 (도면·파일을 바꾸지 않음 — 대화창 안에서도 부름) ----------
;;; 목록 lst 에 paths 를 넣음 (폴더가 있는 DWG 경로만, 같은 경로는 한 번 — 대소문자·/ 무시) → (새목록 넣은수 겹친수 뺀수)
(defun ed:SDW:md-add (lst paths / n dup bad p keys)
  (setq n 0 dup 0 bad 0 keys (mapcar 'ed:SDW:md-key lst))
  (foreach x paths
    (setq p (ed:SDW:md-norm x))
    (cond
      ((or (not (ed:SDW:md-dwg-p p)) (= (vl-filename-directory p) "")) (setq bad (1+ bad)))
      ((member (strcase p) keys) (setq dup (1+ dup)))
      (T (setq lst (append lst (list p)) keys (cons (strcase p) keys) n (1+ n)))))
  (list lst n dup bad)
)
;;; 목록 상자의 선택한 값 "0 3 5" → (0 3 5) (길이 n 안의 번호만, 작은 것부터)
(defun ed:SDW:md-sel (s n / out)
  (if (= (type s) 'STR)
    (foreach x (ed:SDW:split s " ")
      (if (and (wcmatch x "#*") (< (atoi x) n) (not (member (atoi x) out))) (setq out (cons (atoi x) out)))))
  (vl-sort out '<)
)
(defun ed:SDW:md-selstr (idx / s) (setq s "") (foreach i idx (setq s (strcat s (if (= s "") "" " ") (itoa i)))) s)
(defun ed:SDW:md-swap (lst i j / a b) (setq a (nth i lst) b (nth j lst)) (ed:SDW:setnth (ed:SDW:setnth lst i b) j a))
;;; 선택한 줄들을 한 칸 위(dir -1)·아래(dir 1)로 → (새목록 새번호들). 끝에 닿은 줄은 그대로 (선택한 줄끼리 순서 유지)
(defun ed:SDW:md-move (lst idx dir / v n j out)
  (setq v lst n (length lst))
  (foreach i (if (< dir 0) idx (reverse idx))
    (setq j (+ i dir))
    (if (and (>= j 0) (< j n) (not (member j out)))
      (setq v (ed:SDW:md-swap v i j) out (cons j out))
      (setq out (cons i out))))
  (list v (vl-sort out '<))
)
(defun ed:SDW:md-del (lst idx / i out)
  (setq i -1)
  (foreach x lst (if (not (member (setq i (1+ i)) idx)) (setq out (cons x out))))
  (reverse out)
)
;;; 이름순 (전체 경로 자연 순서 — A-9 < A-10, 대소문자 무시)
(defun ed:SDW:md-sortp (lst) (ed:SDW:sort lst '(lambda (a b) (ed:SDW:nat< (strcase a) (strcase b)))))
;;; 폴더 dir 의 DWG (sub = 하위 폴더도) → 경로 목록. 폴더마다 이름 자연순, 하위 폴더는 그 뒤. 최대 *mdmax* 개
(defun ed:SDW:md-folder (dir sub)
  (reverse (ed:SDW:md-folder1 (vl-string-right-trim "\\" (ed:SDW:md-norm dir)) sub 0 nil))
)
(defun ed:SDW:md-folder1 (dir sub dep acc / fs ds)
  (setq fs (ed:SDW:md-sortp (vl-remove-if-not 'ed:SDW:md-dwg-p (vl-directory-files (strcat dir "\\") "*.dwg" 1))))
  (foreach f fs (if (< (length acc) ed:SDW:*mdmax*) (setq acc (cons (strcat dir "\\" f) acc))))
  (if (and sub (< dep ed:SDW:*mddepth*))
    (progn
      (setq ds (ed:SDW:md-sortp (vl-remove-if '(lambda (x) (member x '("." ".."))) (vl-directory-files (strcat dir "\\") nil -1))))
      (foreach d ds (setq acc (ed:SDW:md-folder1 (strcat dir "\\" d) sub (1+ dep) acc)))))
  acc
)
;;; 지금 열린 도면들의 경로 (현재 도면 먼저, 저장한 적 없는 새 도면은 뺌)
(defun ed:SDW:md-opened (/ a out)
  (setq a (ed:SDW:md-full (ed:SDW:md-act)))
  (vlax-for d (ed:SDW:md-docs)
    (if (and (/= (ed:SDW:md-full d) "") (not (ed:SDW:md-same (ed:SDW:md-full d) a))) (setq out (cons (ed:SDW:md-full d) out))))
  (append (if (/= a "") (list a)) (reverse out))
)

;;; ---------- 목록 파일 (ED_DOCS.txt·사용자 TXT) ----------
(defun ed:SDW:md-cfgpath () (ed:c1:cfg-file ed:SDW:*mdfile*))
;;; 줄 하나 → 내용 / nil (빈 줄·설명 줄). 첫 줄 맨 앞 BOM 글자(65279)는 뗌
(defun ed:SDW:md-line (ln)
  (if (and ln (> (strlen ln) 0) (= (ascii (substr ln 1 1)) 65279)) (setq ln (substr ln 2)))
  (if ln (setq ln (vl-string-trim " \t\"" ln)))
  (if (and ln (/= ln "") (not (member (substr ln 1 1) '(";" "#")))) ln)
)
;;; 목록 파일 읽기 (인코딩 인자 없이 — UTF-8·ANSI 모두) → (목록 분할결과 설정들)  설정 = ((키 . 값) …)
(defun ed:SDW:md-read (f / h ln sec l s o kv x)
  (setq sec "LIST")
  (if (and f (findfile f) (setq h (open f "r")))
    (progn
      (while (setq ln (read-line h))
        (if (setq x (ed:SDW:md-line ln))
          (cond
            ((wcmatch x "`[*`]") (setq sec (strcase (vl-string-trim "[] " x))))
            ((= sec "OPT") (if (setq kv (vl-string-search "=" x)) (setq o (cons (cons (substr x 1 kv) (substr x (+ kv 2))) o))))
            ((= sec "SPLIT") (setq s (cons (ed:SDW:md-norm x) s)))
            ((= sec "LIST") (setq l (cons (ed:SDW:md-norm x) l))))))
      (close h)))
  (list (reverse l) (reverse s) (reverse o))
)
;;; 목록 파일 쓰기 (UTF-8) → T / nil.  s·o 가 nil 이면 그 구역을 쓰지 않음
(defun ed:SDW:md-write (f l s o / h)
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
(defun ed:SDW:md-load () (ed:SDW:md-read (ed:SDW:md-cfgpath)))
(defun ed:SDW:md-sub-p (r) (= (cdr (assoc "sub" (caddr r))) "1"))
;;; 마지막 목록 기억 (분할 결과는 그대로 둠)
(defun ed:SDW:md-save-list (l sub / r)
  (setq r (ed:SDW:md-load))
  (ed:SDW:md-write (ed:SDW:md-cfgpath) l (cadr r) (list (cons "sub" (if sub "1" "0"))))
)
;;; 마지막 분할 결과 기억 (ED_SDW 여러 장 분할 뒤 — 목록은 그대로 둠)
(defun ed:SDW:md-save-split (s / r)
  (setq r (ed:SDW:md-load))
  (ed:SDW:md-write (ed:SDW:md-cfgpath) (car r) s (caddr r))
)

;;; ---------- 도면 목록 창 (B형, 지침 4.2 — 버튼은 값만 바꾸고, 파일 선택 창은 창을 닫은 뒤) ----------
(setq ed:SDW:*mddcl*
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
(defun ed:SDW:md-rows (lst sts / i out)
  (setq i 0)
  (foreach p lst
    (setq i (1+ i)
          out (cons (strcat (itoa i) "\t" (nth (1- i) sts) "\t" (ed:SDW:md-fname p) "\t" (vl-filename-directory p)) out)))
  (reverse out)
)
;;; 상태별 개수 글: "도면 7개 - 현재 1 · 열림 2 · 닫힘 3 · 없음 1"
(defun ed:SDW:md-sumtxt (sts / s n)
  (setq s (strcat "도면 " (itoa (length sts)) "개"))
  (foreach k '("현재" "열림" "열림(읽기 전용)" "닫힘" "없음")
    (setq n (length (vl-remove-if-not '(lambda (x) (= x k)) sts)))
    (if (> n 0) (setq s (strcat s (if (vl-string-search " - " s) " · " " - ") k " " (itoa n)))))
  s
)
(defun ed:SDW:md-put (S lst idx) (ed:c1:cfg-set (ed:c1:cfg-set S "lst" lst) "sel" (ed:SDW:md-selstr idx)))
;;; paths 를 목록에 넣고 안내 글을 붙임 (what = 무엇을 넣었는지)
(defun ed:SDW:md-addmsg (S paths what / r)
  (setq r (ed:SDW:md-add (ed:SDW:g S "lst") paths))
  (ed:c1:cfg-set (ed:SDW:md-put S (car r) nil) "msg"
    (strcat what " - " (itoa (cadr r)) "개 넣음"
            (if (> (caddr r) 0) (strcat " / 이미 있는 " (itoa (caddr r)) "개 뺌") "")
            (if (> (cadddr r) 0) (strcat " / DWG 전체 경로가 아닌 " (itoa (cadddr r)) "개 뺌") "")))
)
;;; 창 그리기 → S (선택한 번호를 목록 길이 안으로 맞춤)
(defun ed:SDW:md-render (S / lst sts idx)
  (setq lst (ed:SDW:g S "lst") sts (mapcar 'ed:SDW:md-state lst) idx (ed:SDW:md-sel (ed:SDW:g S "sel") (length lst)))
  (ed:SDW:set-list "lst" (ed:SDW:md-rows lst sts) (if idx (ed:SDW:md-selstr idx)))
  (set_tile "sum" (ed:SDW:md-sumtxt sts))
  (set_tile "sub" (if (= (ed:SDW:g S "sub") "1") "1" "0"))
  (set_tile "msg" (cond ((ed:SDW:g S "msg")) ("")))
  (foreach k '("up" "down" "del") (mode_tile k (if idx 0 1)))
  (foreach k '("miss" "clr" "sort" "save") (mode_tile k (if lst 0 1)))
  (ed:c1:cfg-set S "sel" (ed:SDW:md-selstr idx))
)
;;; 목록 상자를 누름 — 선택한 번호만 기억 (목록을 다시 채우지 않음: 스크롤이 처음으로 가지 않게)
(defun ed:SDW:md-pick (S v / idx)
  (setq idx (ed:SDW:md-sel v (length (ed:SDW:g S "lst"))))
  (foreach k '("up" "down" "del") (mode_tile k (if idx 0 1)))
  (ed:c1:cfg-set S "sel" (ed:SDW:md-selstr idx))
)
;;; 버튼 처리 (값만 바꿈 — 지침 4.2). key "init" = 첫 그리기 (칸 값을 읽지 않음)
(defun ed:SDW:md-on1 (key S / lst idx r p)
  (if (/= key "init")
    (setq S (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "sel" (get_tile "lst")) "sub" (get_tile "sub")) "msg" "")))
  (setq lst (ed:SDW:g S "lst") idx (ed:SDW:md-sel (ed:SDW:g S "sel") (length lst)))
  (cond
    ((= key "up") (setq r (ed:SDW:md-move lst idx -1) S (ed:SDW:md-put S (car r) (cadr r))))
    ((= key "down") (setq r (ed:SDW:md-move lst idx 1) S (ed:SDW:md-put S (car r) (cadr r))))
    ((= key "del")
      (setq S (ed:c1:cfg-set (ed:SDW:md-put S (ed:SDW:md-del lst idx) nil) "msg" (strcat (itoa (length idx)) "줄 뺌"))))
    ((= key "clr") (setq S (ed:c1:cfg-set (ed:SDW:md-put S nil nil) "msg" "목록을 모두 뺌")))
    ((= key "sort") (setq S (ed:SDW:md-put S (ed:SDW:md-sortp lst) nil)))
    ((= key "miss")
      (setq r (vl-remove-if-not 'findfile lst)
            S (ed:c1:cfg-set (ed:SDW:md-put S r nil) "msg" (strcat "없는 파일 " (itoa (- (length lst) (length r))) "개 뺌"))))
    ((= key "cur")
      (if (= (setq p (ed:SDW:md-full (ed:SDW:md-act))) "")
        (setq S (ed:c1:cfg-set S "msg" "현재 도면은 저장한 적이 없는 새 도면입니다 - 먼저 저장하세요."))
        (setq S (ed:SDW:md-addmsg S (list p) "현재 도면"))))
    ((= key "docs") (setq S (ed:SDW:md-addmsg S (ed:SDW:md-opened) "열린 도면")))
    ((= key "split")
      (if (setq r (cadr (ed:SDW:md-load)))
        (setq S (ed:SDW:md-addmsg S r "마지막 분할 결과"))
        (setq S (ed:c1:cfg-set S "msg" "마지막 분할 결과가 없습니다 - ED_SDW 로 여러 장을 나눈 뒤 쓸 수 있습니다.")))))
  (ed:SDW:md-render S)
)
;;; 처리 함수를 감싸 오류가 나도 창이 닫히지 않게 함 (지침 4.2)
(defun ed:SDW:md-on (key S / r)
  (setq r (vl-catch-all-apply 'ed:SDW:md-on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요.")) S)
    r)
)
;;; 창 한 번 → (상태 S)  1 확인, 0 취소, 2 파일 추가, 3 폴더 추가, 4 목록 열기, 5 목록 저장
(defun ed:SDW:md-dialog (S / id st)
  (setq st 0 ed:SDW:*mdtmp* (ed:c1:dcl-write ed:SDW:*mddcl*))
  (if ed:SDW:*mdtmp*
    (progn
      (setq id (load_dialog ed:SDW:*mdtmp*))
      (if (and (>= id 0) (new_dialog "ed_md" id))
        (progn
          (setq S (ed:SDW:md-on "init" S))
          (foreach k '("up" "down" "del" "miss" "clr" "sort" "cur" "docs" "split")
            (action_tile k (strcat "(setq S (ed:SDW:md-on \"" k "\" S))")))
          (action_tile "lst" "(setq S (ed:SDW:md-pick S $value))")
          (action_tile "sub" "(setq S (ed:c1:cfg-set S \"sub\" $value))")
          (action_tile "addf" "(setq S (ed:SDW:md-on \"addf\" S)) (done_dialog 2)")
          (action_tile "addd" "(setq S (ed:SDW:md-on \"addd\" S)) (done_dialog 3)")
          (action_tile "load" "(setq S (ed:SDW:md-on \"load\" S)) (done_dialog 4)")
          (action_tile "save" "(setq S (ed:SDW:md-on \"save\" S)) (done_dialog 5)")
          (action_tile "ok" "(setq S (ed:SDW:md-on \"ok\" S)) (done_dialog 1)")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED] 도면 목록 창을 열 수 없습니다.")))))
  (setq ed:SDW:*mdtmp* (ed:c1:dcl-delete ed:SDW:*mdtmp*))
  (list st S)
)
;;; 파일 선택 창의 처음 폴더 (끝에 \)
(defun ed:SDW:md-startdir (lst) (if lst (strcat (vl-filename-directory (car lst)) "\\") (getvar "DWGPREFIX")))
;;; 도면 목록 창 (부르는 기능의 [도면 목록...] 버튼 — 그 기능의 창이 닫힌 뒤에 부름)
;;;  lst = 지금 목록 → (T . 새목록) 확인 / nil 취소.  확인하면 ED_DOCS.txt 에 기억
(defun ed:SDW:md-edit (lst / S r st go out dir fs)
  (setq r (ed:SDW:md-load) go T
        S (list (cons "lst" lst) (cons "sel" "") (cons "sub" (if (ed:SDW:md-sub-p r) "1" "0")) (cons "msg" "")))
  (while go
    (setq r (ed:SDW:md-dialog S) st (car r) S (cadr r) dir (ed:SDW:md-startdir (ed:SDW:g S "lst")))
    (cond
      ((= st 0) (setq go nil out nil))
      ((= st 1)
        (setq go nil out (cons T (ed:SDW:g S "lst")))
        (ed:SDW:md-save-list (cdr out) (= (ed:SDW:g S "sub") "1")))
      ((= st 2)
        (if (setq r (getfiled "도면 추가 - DWG 하나를 선택하세요 (여러 개는 [파일 추가...]를 다시 누름)" dir "dwg" 0))
          (setq S (ed:SDW:md-addmsg S (list r) (ed:SDW:md-fname r)))))
      ((= st 3)
        (if (setq r (getfiled "폴더 추가 - 그 폴더의 DWG 하나를 선택하면 폴더 안 DWG 를 모두 넣습니다" dir "dwg" 0))
          (progn
            (setq fs (ed:SDW:md-folder (vl-filename-directory r) (= (ed:SDW:g S "sub") "1"))
                  S (ed:SDW:md-addmsg S fs (strcat "폴더 " (vl-filename-directory r) (if (= (ed:SDW:g S "sub") "1") " (하위 폴더 포함)" ""))))
            (if (>= (length fs) ed:SDW:*mdmax*)
              (setq S (ed:c1:cfg-set S "msg" (strcat (ed:SDW:g S "msg") " - 한 번에 " (itoa ed:SDW:*mdmax*) "개까지만 넣었습니다")))))))
      ((= st 4)
        (if (setq r (getfiled "목록 열기 - 한 줄에 DWG 경로 하나인 TXT" dir "txt" 0))
          (setq S (ed:SDW:md-addmsg S (car (ed:SDW:md-read r)) (strcat "목록 파일 " (ed:SDW:md-fname r))))))
      ((= st 5)
        (if (setq r (getfiled "목록 저장" (strcat dir "도면목록.txt") "txt" 1))
          (setq S (ed:c1:cfg-set S "msg" (if (ed:SDW:md-write r (ed:SDW:g S "lst") nil nil)
                                            (strcat "목록을 저장했습니다: " r) (strcat "저장하지 못했습니다: " r))))))))
  out
)

;;; ---------- 정리용 빈 도면 ----------
(defun ed:SDW:md-objarr (objs / a)
  (setq a (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objs)))))
  (vlax-safearray-fill a objs)
  a
)
;;; 현재 도면에 점 하나(0 레이어) → Wblock → 점 지움 (T1). 0 레이어가 잠겨 있으면 잠깐 풀었다 되잠금
(defun ed:SDW:md-mkblank (p / doc ly lk pt sets ss)
  (setq doc (ed:SDW:md-act) ly (vla-Item (vla-get-Layers doc) "0") lk (vla-get-Lock ly))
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
          (vl-catch-all-apply 'vla-AddItems (list ss (ed:SDW:md-objarr (list pt))))
          (vl-catch-all-apply 'vla-Wblock (list doc p ss))
          (vl-catch-all-apply 'vla-Delete (list ss))))
      (vl-catch-all-apply 'vla-Delete (list pt))))
  (if (equal lk :vlax-true) (vl-catch-all-apply 'vla-put-Lock (list ly :vlax-true)))
  p
)
(defun ed:SDW:md-fok (p) (and p (findfile p) (> (cond ((vl-file-size p)) (0)) 0)))
;;; 정리용 빈 도면 경로 / nil (없으면 만듦)
(defun ed:SDW:md-blank (/ p)
  (setq p (strcat (vl-filename-directory (ed:SDW:md-cfgpath)) "\\" ed:SDW:*mdblank*))
  (if (not (ed:SDW:md-fok p)) (vl-catch-all-apply 'ed:SDW:md-mkblank (list p)))
  (if (ed:SDW:md-fok p) p)
)

;;; ---------- 열기·닫기 사슬 ----------
(defun ed:SDW:md-open-ro (p / r)
  (setq r (vl-catch-all-apply 'vla-open (list (ed:SDW:md-docs) p :vlax-true)))
  (if (not (vl-catch-all-error-p r)) r)
)
;;; ED 가 연 도면 닫기 (저장하지 않음) → T / nil
(defun ed:SDW:md-close (d / r)
  (setq ed:SDW:*mdo* (vl-remove d ed:SDW:*mdo*) ed:SDW:*mdp* (vl-remove d ed:SDW:*mdp*)
        r (vl-catch-all-apply 'vla-close (list d :vlax-false)))
  (not (vl-catch-all-error-p r))
)
;;; 출력 뒤 닫기를 기다리던 도면을 닫음 — 다른 도면이 하나 새로 열린 직후에만 부름 (사슬 규칙)
(defun ed:SDW:md-flush () (foreach d ed:SDW:*mdp* (ed:SDW:md-close d)))
;;; 목록의 도면 p 를 얻음 → (도면 종류 안내).  wr = 쓰기 기능
;;;  종류 "cur" 현재 도면 / "tab" 다른 탭에 열린 도면 / "ga" ED 가 연 도면 / nil 열지 못함 (안내 = 까닭)
;;;  쓰기인데 읽기 전용으로 열려 있으면 도면과 안내를 함께 돌려줌 (부르는 쪽은 쓰지 않고 실패로 적음)
(defun ed:SDW:md-get (p wr / d r)
  (setq p (ed:SDW:md-norm p))
  (cond
    ((ed:SDW:md-same p (ed:SDW:md-full (ed:SDW:md-act)))
      (list (ed:SDW:md-act) "cur" (if (and wr (ed:SDW:md-ro-p (ed:SDW:md-act))) "읽기 전용으로 열려 있음 (현재 도면)")))
    ((setq d (ed:SDW:md-in p ed:SDW:*mdo*)) (list d "ga" nil))
    ((setq d (ed:SDW:md-find p)) (list d "tab" (if (and wr (ed:SDW:md-ro-p d)) "읽기 전용으로 열려 있음 (다른 탭)")))
    ((not (findfile p)) (list nil nil "파일 없음"))
    (T
      (setq r (vl-catch-all-apply 'vla-open (list (ed:SDW:md-docs) p (if wr :vlax-false :vlax-true))))
      (if (vl-catch-all-error-p r)
        (list nil nil (strcat "열기 실패 - " (vl-catch-all-error-message r)))
        (progn
          ;; 새 도면이 열렸으므로 출력 뒤 기다리던 도면은 이제 닫아도 됨
          (setq ed:SDW:*mdpl* nil)
          (ed:SDW:md-flush)
          (setq ed:SDW:*mdo* (cons r ed:SDW:*mdo*))
          (if (and wr (ed:SDW:md-ro-p r))
            (progn (ed:SDW:md-close r) (list nil nil "다른 사람이 쓰는 중 (읽기 전용으로만 열림)"))
            (list r "ga" nil))))))
)
;;; 도면 하나를 끝냄: 출력했을 수 있는 ED 도면(*mdp*)은 사슬로 닫으므로 그대로, 그 밖의 ED 도면은 바로 닫음.
;;;  출력 뒤 아직 새 도면이 열리지 않았으면(*mdpl*) 바로 닫지 않고 *mdp* 에 넣어 미룸
(defun ed:SDW:md-done (d kind)
  (if (and (= kind "ga") (not (member d ed:SDW:*mdp*)))
    (if ed:SDW:*mdpl* (setq ed:SDW:*mdp* (cons d ed:SDW:*mdp*)) (ed:SDW:md-close d)))
)
(defun ed:SDW:md-rec (row) (setq ed:SDW:*mdrows* (cons row ed:SDW:*mdrows*)))
;;; 여러 도면 작업 시작 — 지난 작업이 정리되지 않았으면 먼저 정리, 결과 기록을 비움
(defun ed:SDW:md-begin ()
  (if (or ed:SDW:*mdo* ed:SDW:*mdp* ed:SDW:*mdpl*) (ed:SDW:md-abort))
  (setq ed:SDW:*mdrows* nil)
  T
)
;;; 목록 도면마다 fn 을 부름 → 결과 기록들 (목록 순)
;;;  md "r" 읽기: 열리지 않은 도면은 읽기 전용으로 열고 끝나면 바로 닫음 (미리 읽기·분할 Wblock)
;;;     "w" 쓰기: 쓰기로 엶. 저장은 fn 이 함 (ED 가 닫을 때 저장하지 않음). 읽기 전용으로만 열리면 건너뜀
;;;     "p" 출력: 읽기 전용으로 열고 닫기는 사슬 규칙 — 끝나면 부르는 쪽이 ed:SDW:md-finish 를 꼭 부름
;;;  fn = (lambda (도면 종류 경로) …) → (장수 파일들 알림 실패까닭)
;;;  fn 의 오류는 그 도면의 실패로 적고 다음 도면으로. ESC(취소)면 멈추고 남은 도면은 '하지 않음' 으로 적음
(defun ed:SDW:md-each (lst md fn / k g d r stop)
  (setq k 0)
  (foreach p lst
    (setq k (1+ k))
    (if stop
      (ed:SDW:md-rec (list p nil 0 nil nil "멈춤 - 하지 않음"))
      (progn
        ;; 도면 사이 ESC 받기 (ESP 0.1.6 방식). command 는 vl-catch-all-apply 로 부를 수 없음 (지침 6장 5항)
        (if (and ed:SDW:*mdwait* (> k 1)) (command "_.DELAY" 1))
        (setq g (ed:SDW:md-get p (= md "w")) d (car g))
        (if (or (null d) (caddr g))
          (ed:SDW:md-rec (list p (cadr g) 0 nil nil (caddr g)))
          (progn
            (if (and (= md "p") (= (cadr g) "ga") (not (member d ed:SDW:*mdp*))) (setq ed:SDW:*mdp* (cons d ed:SDW:*mdp*)))
            (setq r (vl-catch-all-apply fn (list d (cadr g) p)))
            ;; 출력 기능: fn 이 출력했다고 봄 (오류로 끝났어도 — 출력 뒤 오류일 수 있음). 현재·다른 탭 도면도 같음
            (if (= md "p") (setq ed:SDW:*mdpl* T))
            (if (vl-catch-all-error-p r)
              (progn
                (setq r (vl-catch-all-error-message r))
                (if (ed:c1:cancel-p r) (setq stop T))
                (setq r (list 0 nil nil (if stop "취소함" (strcat "오류 - " r))))))
            (if (not (listp r)) (setq r nil))
            (ed:SDW:md-rec (list p (cadr g) (if (numberp (car r)) (car r) 0) (cadr r) (caddr r) (cadddr r)))
            (ed:SDW:md-done d (cadr g)))))))
  (reverse ed:SDW:*mdrows*)
)
;;; 정리용으로 열 다른 도면 → 도면 / nil.  정리용 빈 도면, 안 되면 이번 목록에서 지금 닫혀 있는 파일
(defun ed:SDW:md-other (/ b out)
  (if (setq b (ed:SDW:md-blank)) (setq out (ed:SDW:md-open-ro b)))
  (foreach row ed:SDW:*mdrows*
    (if (and (null out) (car row) (findfile (car row)) (null (ed:SDW:md-find (car row))))
      (setq out (ed:SDW:md-open-ro (car row)))))
  out
)
;;; 끝 정리 (사슬 끝) → 닫지 못하고 남긴 도면 경로들 (nil = 모두 정리)
;;;  출력 뒤 아직 새 도면이 열리지 않았으면(*mdpl* — 현재·다른 탭 도면 출력 포함) 또는 닫기를 미룬 도면(*mdp*)이 있으면
;;;    다른 도면 하나를 읽기 전용으로 먼저 열고 → ED 가 연 도면 모두 닫기 → 그 도면 닫기 (7-4a MDB 1회차)
;;;  그 밖에는 ED 가 연 도면을 바로 닫음
;;;  열 도면이 없으면: 출력 뒤 새 도면이 열리지 않은 상태면 ED 가 연 도면을 하나도 닫지 않고 남김,
;;;    새 도면이 열린 뒤면(*mdpl* nil) 모두 닫아도 됨 (다음 ED 실행의 시작에서 남은 것을 다시 정리)
(defun ed:SDW:md-finish (/ e left)
  (if (or ed:SDW:*mdpl* ed:SDW:*mdp*)
    (if (setq e (ed:SDW:md-other))
      (progn
        (setq ed:SDW:*mdpl* nil)
        (foreach d ed:SDW:*mdo* (ed:SDW:md-close d))
        (vl-catch-all-apply 'vla-close (list e :vlax-false)))
      (if ed:SDW:*mdpl*
        (setq left (mapcar 'ed:SDW:md-full ed:SDW:*mdo*))
        (foreach d ed:SDW:*mdo* (ed:SDW:md-close d))))
    (foreach d ed:SDW:*mdo* (ed:SDW:md-close d)))
  (if (null left) (setq ed:SDW:*mdo* nil ed:SDW:*mdp* nil ed:SDW:*mdpl* nil))
  left
)
;;; 오류·ESC 정리 — 부르는 명령의 *error* 가 부름 (vla- 만 씀, 지침 4.6) → 남긴 도면 경로들
(defun ed:SDW:md-abort ()
  (setq ed:SDW:*mdtmp* (ed:c1:dcl-delete ed:SDW:*mdtmp*))
  (ed:SDW:md-finish)
)
;;; 남긴 도면 안내 (끝 정리를 못 했을 때)
(defun ed:SDW:md-leftmsg (title left)
  (if left
    (progn
      (ed:c1:say (strcat "[" title "] 도면 " (itoa (length left)) "개를 닫지 않고 열어 두었습니다 (출력 뒤 정리용 도면을 열지 못함)."))
      (ed:c1:say "  LT 가 꺼지지 않게 하려면 다른 도면을 하나 연 다음에 이 도면들을 닫으세요:")
      (foreach p left (ed:c1:say (strcat "    " p)))))
)

;;; ---------- 결과 보고 (명령창 요약 + 결과 파일, 결정 Q6) ----------
;;; → (도면수 장수 실패도면수 알림도면수 첫실패기록)
(defun ed:SDW:md-tally (rows / n f a ff)
  (setq n 0 f 0 a 0)
  (foreach r rows
    (if (numberp (nth 2 r)) (setq n (+ n (nth 2 r))))
    (if (nth 5 r) (progn (setq f (1+ f)) (if (null ff) (setq ff r))))
    (if (nth 4 r) (setq a (1+ a))))
  (list (length rows) n f a ff)
)
;;; 명령창 요약 한 줄 — [ED_ESP] 12개 도면 / 47장 출력 / 실패 1 (A-301.dwg: 파일 없음) / 알림 2개 도면
(defun ed:SDW:md-sumline (title unit rows / tl ff)
  (setq tl (ed:SDW:md-tally rows) ff (nth 4 tl))
  (strcat "[" title "] " (itoa (car tl)) "개 도면 / " (itoa (cadr tl)) "장 " unit
          (if ff (strcat " / 실패 " (itoa (nth 2 tl)) " (" (ed:SDW:md-fname (car ff)) ": " (nth 5 ff) (if (> (nth 2 tl) 1) " 외" "") ")") "")
          (if (> (nth 3 tl) 0) (strcat " / 알림 " (itoa (nth 3 tl)) "개 도면") ""))
)
(defun ed:SDW:md-kindtxt (k) (cond ((= k "cur") "  (현재 도면)") ((= k "tab") "  (열린 탭)") (T "")))
;;; 결과 파일 (폴더 dir 에 ED_<nm>_YYYYMMDD_HHMM.txt, UTF-8) → 경로 / nil
;;;  head = 첫 줄 (예 "[ED_ESP] 여러 도면 출력 결과"), nm = 이름 가운데 (예 "출력결과"), unit = "출력"·"저장"
(defun ed:SDW:md-report (dir nm head unit rows / now p h i tl k)
  (setq dir (if (member (substr dir (strlen dir)) '("\\" "/")) dir (strcat dir "\\"))
        now (ed:SDW:md-now) p (strcat dir "ED_" nm "_" (car now) "_" (cadr now) ".txt") k 1)
  (while (findfile p) (setq k (1+ k) p (strcat dir "ED_" nm "_" (car now) "_" (cadr now) "_" (itoa k) ".txt")))
  (setq tl (ed:SDW:md-tally rows))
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
                            "  " (car r) (ed:SDW:md-kindtxt (nth 1 r))) h)
        (foreach f (nth 3 r) (write-line (strcat "     " f) h))
        (if (nth 4 r) (write-line (strcat "     알림: " (nth 4 r)) h))
        (if (nth 5 r) (write-line (strcat "     까닭: " (nth 5 r)) h)))
      (close h)
      p))
)
;;; ---------- [도면 목록 MD 끝] ----------

;;; ---------- [여러 도면 PB] 모듈 공통 — ED_ESP 여러 도면 출력·ED_SDW 여러 도면 분할이 같은 코드 (고칠 때 함께) ----------
;;; (0.1.13, 7-4c) 모듈마다 다른 것은 모듈 조각이 정함 — PB 는 '모듈 정의' 값과 '고리 함수'만 씀
;;;  · 모듈 정의 (모듈 조각 맨 위에서 setq 한 뒤 (ed:SDW:bnames) 를 부름 — PB 가 모듈 조각보다 앞에 있으므로 불러도 됨)
;;;      *bmod*  모듈 이름 "ED_ESP" — 안내 머리 [ED_ESP]·파일 이름 ED_ESP_batch.txt 등·scr 이 불러올 ED_ESP.lsp
;;;      *bverb* 동작 "출력" (ED_SDW 는 "분할") — '…출력합니다'·'장 출력'·'출력결과' 같은 글과 사본 머리 _ED출력사본_
;;;      *btabnote* 다른 탭 도면 안내 (결과 기록의 알림 — 이 안내만 있는 도면은 결과 파일을 만드는 까닭이 되지 않음)
;;;      *bquiet*  결과 파일을 만드는 까닭이 아닌 알림의 머리글 목록 (7-4c J2 — ED_ESP nil, ED_SDW 도곽 밖 객체·같은 이름)
;;;  · 고리 함수 (모듈 조각이 정의 — 조각 안 이름 ed:SDW: 는 그 모듈 이름으로 바뀌므로 모듈마다 제 것을 부름)
;;;      (ed:SDW:bcur S cur)  현재 도면 처리 — cur 는 그 경로, 현재 도면이 목록에 없으면 nil (그래도 늘 부름 — 기록 파일 준비)
;;;                          → (장수 파일들 알림 실패까닭) / nil
;;;      (ed:SDW:bstep J k e orig)  스크립트가 연 k 번째 도면 처리 (e = bent, orig = 원본 경로) → (장수 파일들 알림 실패까닭)
;;;                          오류는 batch 가 받아 그 도면 실패로 적음. 다른 탭 사본 알림은 PB(bdo)가 더함
;;;      (ed:SDW:bjkeys S)  설정 파일에 더할 모듈 키 → (앞 키들 . 뒤 키들), 키들 = ((키 . 값) …) — 앞 키들 다음에 PB 의 alert,
;;;                          그다음 뒤 키들 (ED_ESP 0.1.12 와 파일 줄 순서가 같게). 스크립트가 연 도면의 bstep 이 읽음
;;;      (ed:SDW:mresdir S) 결과 파일 폴더 (ED_ESP: 출력 폴더, 빈 칸이면 목록 첫 도면 폴더) — blaunch 가 부름
;;;      (ed:SDW:breset)    한 도면이 끝날 때 정리 (오류여도 부름 — ED_ESP: 플롯 설정·공간 되돌림, 여러 도면 값 비움)
;;;  · 아래 이력은 ED_ESP 0.1.8 스크립트 방식 (7-4b, 2026-11-05 결정 Q10 = A) — 출력 기준으로 적음
;;; 근거: 관리자 기록 ED_7-4b_결과_2026-11-05.md 4장(활성 아닌 도면 출력 불가)·8장(스크립트 방식 사전 시험·설계),
;;;       관리자 기록 ED_인수인계_7-4b_스크립트_2026-11-05.md 2장. 결정 Q11 = A, Q12 = A (2026-11-05 15:31)
;;;  · [플롯] (도면 목록): 현재 도면이 목록에 있으면 먼저 지금 엔진으로 출력 → 설정 파일·결과 기록 → 임시 .scr (ANSI)
;;;    → ED_ESP 명령이 끝난 뒤 SCRIPT. scr 은 목록 도면마다  OPEN → (ED_ESP 가 없으면 load) → (ed:SDW:batch k) → CLOSE
;;;    ed:SDW:batch 는 그 도면이 '현재 도면'이 된 상태에서 지금(CAD 실행 검증된) 엔진으로 모형 + 모든 배치 도곽을 출력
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
(defun ed:SDW:bnames ()
  (setq ed:SDW:*btag* (strcat "[" ed:SDW:*bmod* "] ")
        ed:SDW:*bjob* (strcat ed:SDW:*bmod* "_batch") ed:SDW:*brows* (strcat ed:SDW:*bmod* "_rows")
        ed:SDW:*bused* (strcat ed:SDW:*bmod* "_used") ed:SDW:*bscr* (strcat ed:SDW:*bmod* "_batch")
        ed:SDW:*bcopy* (strcat "_ED" ed:SDW:*bverb* "사본_") ed:SDW:*bsrcfile* (strcat ed:SDW:*bmod* ".lsp"))
)
;;; 시험용 (평소 값 그대로 둠): *bsrc* scr 이 불러올 모듈 파일 (ED_ESP) / *balert* nil 이면 끝 알림 창 없이 명령창만 / *bquit* T 이면 마지막 줄 QUIT
(setq ed:SDW:*bsrc* nil ed:SDW:*balert* T ed:SDW:*bquit* nil)

;;; ---------- 설정 파일·기록 파일 ----------
(defun ed:SDW:bpath (nm ext) (strcat (vl-filename-directory (ed:c1:cfg-file nm)) "\\" nm ext))
;;; 키=값 파일 쓰기 (UTF-8) → T / nil
(defun ed:SDW:bjwrite (al / h)
  (if (setq h (ed:c1:open (ed:SDW:bpath ed:SDW:*bjob* ".txt") "w" "utf8"))
    (progn (foreach x al (write-line (strcat (car x) "=" (cdr x)) h)) (close h) T))
)
;;; 키=값 파일 읽기 → ((키 . 값) …) 파일 순서 / nil
(defun ed:SDW:bjread (/ f h ln p out)
  (setq f (ed:SDW:bpath ed:SDW:*bjob* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (if (setq p (vl-string-search "=" ln)) (setq out (cons (cons (substr ln 1 p) (substr ln (+ p 2))) out))))
      (close h)))
  (reverse out)
)
(defun ed:SDW:bjget (J k) (cdr (assoc k J)))
(defun ed:SDW:bjset (k v / J) (setq J (ed:SDW:bjread)) (ed:SDW:bjwrite (ed:c1:cfg-set J k v)))
;;; 결과 기록 한 줄 더함 — 줄 = (목록번호 경로 종류 장수 파일들 알림 실패까닭) 을 LISP 글로
(defun ed:SDW:browadd (i row / h)
  (if (setq h (ed:c1:open (ed:SDW:bpath ed:SDW:*brows* ".txt") "a" "utf8"))
    (progn (write-line (vl-prin1-to-string (cons i row)) h) (close h)))
)
;;; 결과 기록 읽기 → ((목록번호 . 기록) …) 번호순 (같은 번호는 나중 것)
(defun ed:SDW:browsread (/ f h ln x out)
  (setq f (ed:SDW:bpath ed:SDW:*brows* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn
      (while (setq ln (read-line h))
        (setq x (vl-catch-all-apply 'read (list ln)))
        (if (and (not (vl-catch-all-error-p x)) (listp x) (numberp (car x)))
          (setq out (cons x (vl-remove-if '(lambda (y) (= (car y) (car x))) out)))))
      (close h)))
  (vl-sort out '(lambda (a b) (< (car a) (car b))))
)
(defun ed:SDW:busedread (/ f h ln out)
  (setq f (ed:SDW:bpath ed:SDW:*bused* ".txt"))
  (if (and (findfile f) (setq h (ed:c1:open f "r" "utf8")))
    (progn (while (setq ln (read-line h)) (if (/= ln "") (setq out (cons ln out)))) (close h)))
  out
)
(defun ed:SDW:busedwrite (lst / h)
  (if (setq h (ed:c1:open (ed:SDW:bpath ed:SDW:*bused* ".txt") "w" "utf8"))
    (progn (foreach p lst (write-line p h)) (close h)))
)
;;; 지난 작업 파일 지우기 (설정 파일은 새로 씀)
(defun ed:SDW:bclear ()
  (foreach nm (list ed:SDW:*brows* ed:SDW:*bused*)
    (if (findfile (ed:SDW:bpath nm ".txt")) (vl-file-delete (ed:SDW:bpath nm ".txt"))))
)
;;; 설정 파일의 '사본' 들을 지움 (지금 열린 도면은 그대로 두고 남은 것을 돌려줌)
(defun ed:SDW:bdelcopies (J / left)
  (foreach x J
    (if (and (wcmatch (car x) "c#*") (findfile (cdr x)))
      (if (or (ed:SDW:md-find (cdr x)) (not (vl-file-delete (cdr x)))) (setq left (cons (cdr x) left)))))
  (reverse left)
)
;;; 설정 파일에서 사본 줄을 남은 것만으로 바꿔 씀
(defun ed:SDW:bputcopies (J left / i)
  (setq J (vl-remove-if '(lambda (x) (wcmatch (car x) "c#*")) J) i 0)
  (foreach p left (setq i (1+ i) J (append J (list (cons (strcat "c" (itoa i)) p)))))
  (ed:SDW:bjwrite J)
)

;;; ---------- 다른 탭 도면의 사본 (Q11 A) ----------
;;; 저장된 파일 p 를 같은 폴더에 _ED출력사본_이름.dwg 로 복사 (안 되면 임시 폴더) → (사본경로 임시폴더인가) / nil
(defun ed:SDW:bcopy (p / dst tmp)
  (setq dst (strcat (vl-filename-directory p) "\\" ed:SDW:*bcopy* (vl-filename-base p) ".dwg"))
  (if (and (findfile dst) (not (ed:SDW:md-find dst))) (vl-file-delete dst))
  (if (and (not (findfile dst)) (vl-file-copy p dst) (findfile dst))
    (list dst nil)
    (progn
      (setq tmp (strcat (getvar "TEMPPREFIX") ed:SDW:*bmod*))
      (vl-mkdir tmp)
      (setq dst (strcat tmp "\\" ed:SDW:*bcopy* (vl-filename-base p) ".dwg"))
      (if (and (findfile dst) (not (ed:SDW:md-find dst))) (vl-file-delete dst))
      (if (and (not (findfile dst)) (vl-file-copy p dst) (findfile dst)) (list dst T))))
)

;;; 알림 둘 잇기
(defun ed:SDW:bnote (a b) (cond ((and a b) (strcat a " / " b)) (a) (b)))

;;; (검증 GSP-1) 닫힌 파일 p 를 읽기 전용으로 열어 보고 바로 닫음 → nil (열림) / 까닭 문자열 (열리지 않음)
;;;  출력·분할을 하기 전에만 부름 (지침 9.2-9: 읽기만 한 도면은 바로 닫아도 됨)
(defun ed:SDW:bopenerr (p / r)
  (setq r (vl-catch-all-apply 'vla-open (list (ed:SDW:md-docs) (ed:SDW:md-norm p) :vlax-true)))
  (if (vl-catch-all-error-p r)
    (strcat "열기 실패 - " (vl-catch-all-error-message r) " (스크립트에서 뺌)")
    (progn (vl-catch-all-apply 'vla-close (list r :vlax-false)) nil))
)

;;; 스크립트가 연 도면에서 불러올 모듈 파일 경로 (0.1.10, ED_ESP 는 ED_ESP.lsp — *bsrcfile*)
;;;  스크립트로 연 도면에는 ED 가 명령 이름만 미리 걸어 두고 파일은 명령을 칠 때 불러오는 경우가 있어 ed:SDW:batch 가 없음 →
;;;  scr 이 이 경로의 파일을 불러옴. ★ 0.1.8·0.1.9 결함 (관리자 화면 시험 2026-11-05 16:48): cond 줄을 ((and 있음 경로)) 로 써서
;;;  경로 대신 T 가 나와 scr 이 (load "T") → 오류로 스크립트가 두 번째 도면에서 멈춤. 자동 시험은 시험용 경로(*bsrc*)를 써서 못 잡음
(defun ed:SDW:bsrcpath (/ h p)
  (cond
    (ed:SDW:*bsrc*)
    ((and (setq h (getenv "ED_TOOLS_HOME")) (setq p (findfile (strcat (vl-string-right-trim "\\/" h) "/Modules/Official/" ed:SDW:*bsrcfile*)))) p)
    ((findfile ed:SDW:*bsrcfile*))
    (T ed:SDW:*bsrcfile*))
)

;;; ---------- 시작 — 현재 도면에서 (ED_ESP 는 [플롯], 명령 함수의 UNDO 묶음 안) ----------
;;; S 모듈 대화창 상태 — 도면 목록은 S 의 "mlst" (모듈 공통 약속), 결과 파일 폴더는 고리 (ed:SDW:mresdir S)
;;;   (고리 bcur·bjkeys 에도 S 를 넘김. 인자는 0.1.12 와 같이 S 하나 — 시험 GSPB 가 이렇게 부름)
;;; → scr 경로 (명령이 끝난 뒤 SCRIPT 로 시작) / nil (스크립트로 열 도면 없음 — 여기서 끝냄)
(defun ed:SDW:blaunch (S / lst dir cur cname i ents rows curi rr c J k h scr src n kind cp cl kv oe)
  (setq lst (ed:SDW:g S "mlst") cur (ed:SDW:md-full (ed:SDW:md-act))
        cname (vl-filename-base (getvar "DWGNAME")) dir (ed:SDW:mresdir S) i 0)
  ;; 1. 나누기: 현재 도면 / 다른 탭 / 닫힌 파일 / 없음
  ;;    (검증 GSP-1) 닫힌 파일은 먼저 읽기 전용으로 열어 봄 — 열리지 않는 파일(손상 등)은 스크립트에서 뺌.
  ;;    빼지 않으면 scr 의 _.OPEN 에서 멈추고, 이어지는 줄이 시작 도면에서 돌 수 있음. 출력 전에 확인 (지침 9.2-9 순서)
  (foreach p lst
    (setq i (1+ i))
    (cond
      ((ed:SDW:md-same p cur) (setq curi i))
      ((ed:SDW:md-find p) (setq ents (cons (list i p "tab") ents)))
      ((findfile p)
        (if (setq oe (ed:SDW:bopenerr p))
          (setq rows (cons (list i p nil 0 nil nil oe) rows))
          (setq ents (cons (list i p "ga") ents))))
      (T (setq rows (cons (list i p nil 0 nil nil "파일 없음") rows)))))
  (setq ents (reverse ents))
  (ed:SDW:bclear)
  ;; 2. 현재 도면 먼저 — 모듈 고리 bcur (ED_ESP: 지금 엔진 그대로, 찾을 곳 설정대로, 장 사이 ESC 받음). 목록에 없어도 부름
  (setq rr (ed:SDW:bcur S (if curi cur)))
  (if curi (setq rows (cons (append (list curi cur "cur") rr) rows)))
  ;; 3. 다른 탭 도면은 저장된 파일의 사본 (Q11 A)
  (setq k 0)
  (foreach e ents
    (if (= (caddr e) "tab")
      (if (setq cp (ed:SDW:bcopy (cadr e)))
        (setq k (1+ k) c (cons (cons (strcat "c" (itoa k)) (car cp)) c)
              ents (subst (list (car e) (cadr e) "tab" (car cp) (cadr cp)) e ents))
        (setq rows (cons (list (car e) (cadr e) "tab" 0 nil nil "다른 탭에 열린 도면 - 저장된 파일의 사본을 만들지 못함") rows)
              ents (vl-remove e ents)))))
  (foreach r rows (ed:SDW:browadd (car r) (cdr r)))
  ;; 4. 설정 파일 (스크립트가 연 도면들이 읽음)
  (setq n (length ents) k 0
        src (ed:SDW:bsrcpath)
        J (list (cons "state" (if (> n 0) "run" "done")) (cons "n" (itoa n)) (cons "done" "0") (cons "total" (itoa (length lst)))
                (cons "time" (caddr (ed:SDW:md-now))) (cons "cur" cname) (cons "resdir" dir))
        ;; 모듈 키 (고리 bjkeys — ED_ESP: dev·med·ctb·file·ncopy) 다음 alert, 그다음 모듈 키 나머지 (ED_ESP: cfg.*)
        ;;  — 0.1.12 와 파일 안 줄 순서까지 같게: bjkeys 는 (앞 키들 . 뒤 키들) 을 돌려줌
        J (append J (car (setq kv (ed:SDW:bjkeys S))) (list (cons "alert" (if ed:SDW:*balert* "1" "0"))) (cdr kv)))
  (setq i 0)
  (foreach p lst (setq i (1+ i) J (append J (list (cons (strcat "p" (itoa i)) p)))))
  (foreach e ents
    (setq k (1+ k) J (append J (list (cons (strcat "s" (itoa k))
                                           (strcat (itoa (car e)) "|" (cond ((nth 3 e)) ((cadr e))) "|" (caddr e) "|" (if (nth 4 e) "1" "0")))))))
  (setq J (append J (reverse c)))
  (ed:SDW:bjwrite J)
  (if (= n 0)
    (progn (ed:SDW:bfinish nil) nil)
    (progn
      ;; 5. scr (ANSI — 한글 경로). 불러올 모듈(ED_ESP) 경로는 / 로 (LISP 글 안 \ 를 피함)
      (setq scr (ed:SDW:bpath ed:SDW:*bscr* ".scr") src (vl-string-translate "\\" "/" src) k 0)
      (if (setq h (open scr "w"))
        (progn
          ;; (0.1.11) 마지막 도면이 다른 탭의 사본이면 출력이 끝나도 그 사본이 열려 있어 지우지 못함 (관리자 시험 2026-11-05 17:02 —
          ;;  Fixture 에 _ED출력사본_1105.dwg 가 남음) → 정리용 빈 도면을 하나 더 열어 사본을 지우고 닫음
          ;; ★ (and …) 는 T/nil 만 돌려줌 — 경로가 필요하므로 if (0.1.11 첫 판 결함: cl = T → scr 이 _.OPEN 에서 끊김, 실제 흐름 시험 GR 17:14)
          (setq cl (if (and (= (caddr (last ents)) "tab") (nth 3 (last ents))) (ed:SDW:md-blank)))
          (foreach e ents
            (setq k (1+ k))
            (write-line "_.OPEN" h)
            (write-line (strcat "\"" (cond ((nth 3 e)) ((cadr e))) "\"") h)
            ;; load 둘째 인자 nil = 불러오지 못해도 오류 대신 nil (오류면 스크립트가 멈춤 — 0.1.10)
            (write-line (strcat "(if (not ed:SDW:batch) (load \"" src "\" nil))") h)
            (write-line (strcat "(if ed:SDW:batch (ed:SDW:batch " (itoa k) ") (princ \"\\n" ed:SDW:*btag* ed:SDW:*bmod*
                                " 를 불러오지 못해 이 도면은 " ed:SDW:*bverb* "하지 않았습니다\"))") h)
            (write-line (if (and (= k n) ed:SDW:*bquit* (not cl)) "_.QUIT" "_.CLOSE") h))
          (if cl
            (progn
              (write-line "_.OPEN" h)
              (write-line (strcat "\"" cl "\"") h)
              (write-line (strcat "(if (not ed:SDW:bclean) (load \"" src "\" nil))") h)
              (write-line "(if ed:SDW:bclean (ed:SDW:bclean))" h)
              (write-line (if ed:SDW:*bquit* "_.QUIT" "_.CLOSE") h)))
          (close h)
          (ed:c1:say (strcat ed:SDW:*btag* "목록 도면 " (itoa n) "개를 차례로 열어 " ed:SDW:*bverb* "합니다 (스크립트 - 도면이 열렸다 닫힘, 멈추려면 ESC)"))
          scr)
        (progn
          (ed:SDW:bjset "state" "done")
          (ed:c1:say (strcat ed:SDW:*btag* "스크립트 파일을 쓰지 못했습니다: " scr))
          nil))))
)

;;; ---------- 스크립트가 연 도면마다 (대화창 없음) ----------
;;; 설정 J 의 k 번째 스크립트 도면 → (목록번호 연경로 종류 임시폴더사본인가) / nil
(defun ed:SDW:bent (J k / v f)
  (if (setq v (ed:SDW:bjget J (strcat "s" (itoa k))))
    (progn (setq f (ed:SDW:split v "|")) (list (atoi (car f)) (cadr f) (caddr f) (= (cadddr f) "1"))))
)
;;; 스크립트가 연 k 번째 도면 하나: 모듈 고리 bstep → 다른 탭 사본이면 알림을 더함 → 기록 (경로 종류 장수 파일들 알림 실패까닭)
(defun ed:SDW:bdo (J k / e orig r)
  (setq e (ed:SDW:bent J k) orig (ed:SDW:bjget J (strcat "p" (itoa (car e)))))
  (setq r (ed:SDW:bstep J k e orig))
  (if (= (caddr e) "tab")
    (setq r (ed:SDW:setnth r 2 (ed:SDW:bnote ed:SDW:*btabnote*
                                         (ed:SDW:bnote (if (cadddr e) "사본을 임시 폴더에 만듦 - 상대 경로 외부참조는 빠질 수 있음") (nth 2 r))))))
  (append (list orig (caddr e)) r)
)
;;; scr 이 부름: k 번째 도면 처리(ED_ESP 출력) → 기록 → (마지막이면) 끝 보고·알림 창
(defun ed:SDW:batch (k / J e push r here)
  (setq J (ed:SDW:bjread) e (ed:SDW:bent J k))
  ;; (검증 GSP-1) 지금 열린 도면이 k 번째 도면인가 — 아니면(그 도면 OPEN 이 실패해 다른 도면에서 이어짐) 처리하지 않음
  (setq here (and e (ed:SDW:md-same (cadr e) (ed:SDW:md-full (ed:SDW:md-act)))))
  (setq push (and acad-push-dbmod acad-pop-dbmod))
  (if push (acad-push-dbmod))
  (setq r (cond ((null e) "설정 파일에 이 도면이 없음")
                ((not here) "이 도면이 열리지 않아 처리하지 않음 (지금 열린 도면이 다른 도면)")
                (T (vl-catch-all-apply 'ed:SDW:bdo (list J k)))))
  ;; 모듈 고리 breset (ED_ESP: 플롯 설정·공간 되돌림, 여러 도면 값 비움)
  (ed:SDW:breset)
  (if push (acad-pop-dbmod))
  (if e
    (ed:SDW:browadd (car e)
      (cond ((vl-catch-all-error-p r)
              (list (ed:SDW:bjget J (strcat "p" (itoa (car e)))) (caddr e) 0 nil nil (strcat "오류 - " (vl-catch-all-error-message r))))
            ((= (type r) 'STR) (list (ed:SDW:bjget J (strcat "p" (itoa (car e)))) (caddr e) 0 nil nil r))
            (T r))))
  (ed:SDW:bjset "done" (itoa k))
  (if (>= k (atoi (cond ((ed:SDW:bjget J "n")) ("0"))))
    (if (vl-catch-all-error-p (setq r (vl-catch-all-apply 'ed:SDW:bfinish (list T))))
      (ed:c1:say (strcat ed:SDW:*btag* "결과를 정리하지 못했습니다: " (vl-catch-all-error-message r)))))
  (princ)
)

;;; ---------- 끝 보고 ----------
;;; 결과 기록 → 목록 순 기록들 (기록 없는 도면은 why 로)
(defun ed:SDW:brows (J why / rs i p out x)
  (setq rs (ed:SDW:browsread) i 0)
  (while (setq p (ed:SDW:bjget J (strcat "p" (itoa (setq i (1+ i))))))
    (setq out (cons (if (setq x (assoc i rs)) (cdr x) (list p nil 0 nil nil why)) out)))
  (reverse out)
)
;;; 결과 파일을 만들 까닭이 있는가 — 실패한 도면 또는 조용한 알림 말고 다른 알림이 있는 도면 (0.1.11)
;;;  (7-4c J2, 2026-11-06) 알림은 " / " 로 이어 붙인 한 줄 → 조각마다 봄 (bloud). 조용한 알림 = *btabnote* 와 같은 조각,
;;;  또는 모듈 정의 *bquiet* 의 머리글로 시작하는 조각. 알림 창·명령창에는 조용한 알림도 그대로 보임
(defun ed:SDW:bloud (s)
  (vl-some '(lambda (x) (not (or (= x ed:SDW:*btabnote*) (vl-some '(lambda (q) (= (substr x 1 (strlen q)) q)) ed:SDW:*bquiet*))))
           (ed:SDW:split s " / "))
)
(defun ed:SDW:bneed (rows)
  (vl-some '(lambda (r) (or (nth 5 r) (and (nth 4 r) (ed:SDW:bloud (nth 4 r))))) rows)
)
;;; 알림 창에 넣을 알림 줄 (앞에서 m 개, 결과 파일이 없을 때도 무엇이었는지 보이게 — 0.1.11)
(defun ed:SDW:bnotes (rows m / out k)
  (setq out "" k 0)
  (foreach r rows
    (if (and (nth 4 r) (< k m))
      (setq k (1+ k) out (strcat out "\n· " (ed:SDW:md-fname (car r)) ": " (nth 4 r)))))
  (if (= out "") "" (strcat "\n" out))
)
;;; 정리용 빈 도면에서 부름: 남은 다른 탭 사본을 지움 (0.1.11 — 마지막 도면이 사본일 때)
(defun ed:SDW:bclean (/ J)
  (setq J (ed:SDW:bjread))
  (ed:SDW:bputcopies J (ed:SDW:bdelcopies J))
  (princ)
)
;;; 끝: 결과 파일 + 명령창 요약 (+ win = T 이면 알림 창 — 설정 alert=1 일 때) + 사본 지우기 → 결과 파일 경로 / nil
(defun ed:SDW:bfinish (win / J rows dir rp tl i msg need)
  (setq J (ed:SDW:bjread) rows (ed:SDW:brows J (strcat ed:SDW:*bverb* " 기록 없음 (그 도면에서 " ed:SDW:*bmod* " 가 실행되지 않음)"))
        dir (ed:SDW:bjget J "resdir"))
  (ed:c1:say (ed:SDW:md-sumline ed:SDW:*bmod* ed:SDW:*bverb* rows))
  (setq i 0)
  (foreach r rows
    (setq i (1+ i))
    (if (nth 4 r) (ed:c1:say (strcat "  " (itoa i) ". " (ed:SDW:md-fname (car r)) " 알림: " (nth 4 r))))
    (if (nth 5 r) (ed:c1:say (strcat "  " (itoa i) ". " (ed:SDW:md-fname (car r)) " 실패: " (nth 5 r)))))
  ;; (0.1.11, 관리자 결정 2026-11-05 17:04) 결과 파일은 실패·알림이 있을 때만 (다른 탭 안내·*bquiet* 알림만 있으면 만들지 않음 — 7-4c J2). 멈춘 작업(bcheck)은 늘 만듦
  (setq need (ed:SDW:bneed rows)
        rp (if need (ed:SDW:md-report dir (strcat ed:SDW:*bverb* "결과") (strcat ed:SDW:*btag* "여러 도면 " ed:SDW:*bverb* " 결과") ed:SDW:*bverb* rows)))
  (ed:c1:say (cond (rp (strcat "  결과 파일: " rp)) (need (strcat "  결과 파일을 쓰지 못했습니다: " dir))
                   (T "  실패·알림이 없어 결과 파일은 만들지 않았습니다")))
  (ed:SDW:bputcopies (ed:c1:cfg-set (ed:c1:cfg-set J "state" "done") "result" (if rp rp "")) (ed:SDW:bdelcopies J))
  (setq tl (ed:SDW:md-tally rows)
        msg (strcat ed:SDW:*bmod* " 여러 도면 " ed:SDW:*bverb* "이 끝났습니다.\n\n"
                    "도면 " (itoa (car tl)) "개 / " (itoa (cadr tl)) "장 " ed:SDW:*bverb*
                    (if (> (nth 2 tl) 0) (strcat " / 실패 " (itoa (nth 2 tl)) "개 도면") "")
                    (if (> (nth 3 tl) 0) (strcat " / 알림 " (itoa (nth 3 tl)) "개 도면") "")
                    (if (nth 4 tl) (strcat "\n첫 실패: " (ed:SDW:md-fname (car (nth 4 tl))) " - " (nth 5 (nth 4 tl))) "")
                    (ed:SDW:bnotes rows 3)
                    (cond (rp (strcat "\n\n결과 파일:\n" rp)) (need "\n\n결과 파일을 쓰지 못했습니다") (T ""))
                    (if win "\n\n[확인]을 누르면 이 도면을 닫고 처음 도면으로 돌아갑니다." "")))
  (setq ed:SDW:*blast* msg)
  (if (and win (= (ed:SDW:bjget J "alert") "1")) (alert msg))
  rp
)
(setq ed:SDW:*blast* nil)
;;; 모듈 명령(ED_ESP)을 시작할 때: 지난 여러 도면 작업(출력)이 멈춘 채 남았으면 알림 + 그때까지의 결과 파일, 남은 사본 지우기
(defun ed:SDW:bcheck (/ J k n rows rp e nm)
  (setq J (ed:SDW:bjread))
  (cond
    ((null J) nil)
    ((= (ed:SDW:bjget J "state") "run")
      (setq k (atoi (cond ((ed:SDW:bjget J "done")) ("0"))) n (atoi (cond ((ed:SDW:bjget J "n")) ("0")))
            e (ed:SDW:bent J (1+ k)) nm (if e (ed:SDW:md-fname (ed:SDW:bjget J (strcat "p" (itoa (car e))))) "?")
            rows (ed:SDW:brows J "멈춤 - 하지 않음")
            rp (ed:SDW:md-report (ed:SDW:bjget J "resdir") (strcat ed:SDW:*bverb* "결과") (strcat ed:SDW:*btag* "여러 도면 " ed:SDW:*bverb* " 결과 (멈춤)") ed:SDW:*bverb* rows))
      (ed:SDW:bputcopies (ed:c1:cfg-set (ed:c1:cfg-set J "state" "done") "result" (if rp rp "")) (ed:SDW:bdelcopies J))
      (ed:c1:say (strcat ed:SDW:*btag* "지난 여러 도면 " ed:SDW:*bverb* "(" (ed:SDW:bjget J "time") ")이 " (itoa (1+ k)) "번째 스크립트 도면(" nm ")에서 멈췄습니다."))
      (ed:c1:say (ed:SDW:md-sumline ed:SDW:*bmod* ed:SDW:*bverb* rows))
      (if rp (ed:c1:say (strcat "  결과 파일: " rp)))
      (setq ed:SDW:*blast* (strcat "지난 여러 도면 " ed:SDW:*bverb* "(" (ed:SDW:bjget J "time") ")이 끝나지 않았습니다.\n\n"
                                 (itoa k) "/" (itoa n) "개 도면을 " ed:SDW:*bverb* "한 뒤 " nm " 에서 멈췄습니다 (ESC 등).\n"
                                 "이미 만든 장은 그대로입니다.\n\n"
                                 "그 도면이 아직 열려 있으면 저장하지 말고 닫으세요.\n\n"
                                 "결과 파일:\n" (if rp rp "(쓰지 못함)")))
      (if ed:SDW:*balert* (alert ed:SDW:*blast*)))
    (T (if (vl-some '(lambda (x) (wcmatch (car x) "c#*")) J) (ed:SDW:bputcopies J (ed:SDW:bdelcopies J)))))
  (princ)
)
;;; ---------- [여러 도면 PB 끝] ----------

;;; ---------- ED_SDW 도곽별 DWG 저장 (B형 대화창) ----------
;;; 근거: 관리자 기록 ED_인수인계_SDW_2026-11-05.md 1장 (관리자 결정 2026-11-04 22:08, 2026-11-05 07:57·07:59·08:08),
;;;       사전 시험 관리자 기록 ED_SDW_사전시험결과_2026-11-05.md
;;;  · 등록한 도곽(ED_SHEET, 공통 SH 엔진)마다 그 안의 객체를 별도 DWG 로 저장. 좌표는 원래대로, 배치 공간 도곽은 넣지 않음
;;;  · 객체 나누기 = 중심 기준: 객체 외곽 상자의 중심점이 든 도곽 하나에만 넣음
;;;    - 도곽 영역 = 등록한 용지 영역 (ESP 가 플롯하는 창과 같음)
;;;    - 도곽 객체(블록·기준 문자) 자체는 자기 파일에만 (이웃 도곽 블록이 딸려 가지 않음)
;;;    - 중심이 공유 테두리 위면 번호가 앞선 도곽 (도곽을 번호순으로 놓고 먼저 맞는 것)
;;;    - 어느 도곽에도 속하지 않는 객체는 넣지 않고 개수만 알림
;;;    - 테두리를 넘는 객체는 개수 알림 + 끝난 뒤 '이전 선택(P)' 으로 잡아 둠
;;;    - 창 선택(ssget W/C)은 화면 밖에서 맞지 않음 (사전 시험 S1) → 모형 객체 전부(ssget X) + 외곽 상자 계산
;;;    - (0.2.1, 관리자 1105.dwg 보고 2026-11-05 10:11) 자르기(XCLIP)한 블록은 보이는 부분(자르기 경계)으로 판단.
;;;      외곽 상자(GetBoundingBox)는 잘리기 전 전체 범위를 돌려줘, Revit 에서 내보낸 평면도 블록(1F_2)의 중심이 도곽 사이
;;;      빈칸에 떨어져 25-A-201 파일에서 통째로 빠졌음. 어느 도곽에도 속하지 않는 객체도 '이전 선택(P)' 에 넣어 위치를 확인하게 함
;;;  · 저장: ActiveX Wblock (원본을 건드리지 않음 — 사전 시험 W1·W2). -WBLOCK 명령은 원본에서 객체를 지우므로 쓰지 않음 (W3)
;;;  · 장과 장 사이 (command "_.DELAY" 1) — 저장(ActiveX) 중에 눌린 ESC 를 CAD 가 받게 함 (ESP 0.1.6 방식)
;;;  · 파일 이름 형식: {번호} {도면명} {축척}(1/60 → 1-60) {순번}(01…, 번호순) {원본}(원본 파일 이름)
;;;    + 도곽 등록의 기타 항목({사업명} {날짜} 등 SR 에서 붙인 이름, {기타1}~{기타4}도 됨) + 고정 글자
;;;    - 빈 항목은 앞의 구분자(공백 _ - .)까지 함께 뺌 (맨 앞 항목이면 뒤의 구분자)
;;;    - 파일 이름에 못 쓰는 글자 \ / : * ? " < > | → _ ,  번호·도면명이 모두 비면 도곽_07
;;;    - 경로가 길면(약 260자) 미리보기에 알리고 도면명 뒤쪽을 줄임
;;;    - 같은 이름: 덮어쓰지 않고 이름(2).dwg, (3)… (폴더에 이미 있을 때와 한 번 실행 안에서 겹칠 때 모두)
;;;    - (0.2.0, 관리자 2026-11-05 09:42) 이름 안의 공백: 그대로 / _ 로 바꿈 / 없앰  (예: 1층 평면도 → 1층_평면도 / 1층평면도)
;;;  · (0.2.0, 관리자 2026-11-05 09:42) 만든 파일을 열면 ZOOM 범위(E) 화면: Wblock 파일은 원본의 '지금 화면'을 그대로
;;;    가져가므로 (사전 시험 SDW1 M0), 장마다 원본 모형을 그 장 객체의 외곽 범위로 확대(ZOOM 창)한 뒤 저장 (M3 — 파일을
;;;    다시 열지 않음). 모형 탭으로 바꿔 하고, 끝나면(오류·ESC 여도) 원본 화면·탭을 원래대로
;;;  · 원본 도면은 바꾸지 않음 → UNDO 묶음은 형식만 (ED_SR 처럼 빈 묶음, 지침 4.3)
;;;  설정 ED_SDW.txt (기억함 — 대화창에서 매번 봄): dir 저장 폴더(빈 칸 = 도면 폴더), fmt 이름 형식, tgt a 모든 도곽 / s 고른 도곽만,
;;;       spc 이름 안 공백 k 그대로 / u _ 로 바꿈 / x 없앰
;;;  · (0.2.2, 결함 A·B 2026-11-05 11:16 결정) 외부참조
;;;    - 외부참조로 붙인 도곽은 외부참조 안의 문자로 칸을 읽어 파일 이름에 씀 (공통 SH). 0.2.1 은 도곽_01 로 나왔음
;;;    - 그림·도곽 외부참조는 Wblock 이 경로를 그대로 가져감. 절대 경로는 그대로 풀리지만, 상대 경로는 저장 폴더가 원본 도면
;;;      폴더와 다르면 깨짐 → 상대 경로 외부참조가 든 장만 만든 파일을 쓰기로 열어(vla-open, 사전 시험 S4a) 그 경로를
;;;      '만든 파일 위치 기준 상대 경로' 로 다시 쓰고 제자리 저장. 드라이브(또는 공유 폴더)가 달라 상대 경로가 안 되면 절대 경로
;;;      + 끝에 안내. 원본에서도 파일을 못 찾는 외부참조는 그대로 두고 안내. 저장 폴더 = 원본 도면 폴더면 하지 않음
;;;      다시 저장할 때 CAD 가 만든 .bak 은 지움. 장당 약 2초 더 걸림 (2026-11-05 시험, 작은 파일)
;;;    - 외부참조 안에 든 외부참조(이름에 | 가 있는 것)는 부모 외부참조 파일이 경로를 가지므로 건드리지 않음
;;;  · (0.3.0, 7-4c — 관리자 결정 2026-11-05 23:4x Q13 A·Q14·Q15) 여러 도면 분할
;;;    근거: 관리자 기록 ED_인수인계_7-4c_1차_2026-11-06.md 1·2장, 관리자 기록 ED_인수인계_7-4c_2차_2026-11-06.md 2장(PB 공통화),
;;;          관리자 기록 ED_7-4c_S-Z1_결과_2026-11-06.md 4장 (스크립트가 연 도면의 화면 맞춤)
;;;    - [대상 도면: 현재 도면 / 도면 목록] + [도면 목록...] (도면 목록 창 = [도면 목록 MD] 블록, 목록은 ED_DOCS.txt 에 기억)
;;;    - 도면 목록 분할 = [여러 도면 PB] 블록 (ED_ESP 여러 도면 출력과 같은 코드 — 스크립트 방식, Q13 A).
;;;      현재 도면이 목록에 있으면 먼저 지금 엔진으로 나누고, 목록의 다른 도면은 스크립트로 차례로 열어 (ed:SDW:batch k) → 닫기.
;;;      다른 탭에 열린 도면은 저장된 파일의 사본(_ED분할사본_이름.dwg)을 열어 나눔 (저장 안 한 변경은 빠짐 — 결과에 알림)
;;;    - 목록 도면은 모형 공간의 등록 도곽 모두 (고른 도곽만은 현재 도면 대상일 때만)
;;;    - '원본 이름 하위 폴더' 칸 (기본 켬, 현재 도면에도 — Q14): <저장 폴더>\<원본 이름>\ 에 저장 (없으면 만듦).
;;;      까닭: 빈 칸(= 도면 폴더)이면 나눈 파일이 원본 옆에 섞이고, 그 폴더를 ED_ESP [폴더 추가] 로 넣으면 원본도 함께 들어감
;;;    - {원본} = 원본 도면 이름 (다른 탭 도면의 사본 이름이 아님). 저장 폴더 빈 칸 = 원본 도면 폴더
;;;    - 스크립트가 연 도면은 PB 가 vl-catch-all-apply 로 감싸 부름 → command 를 쓰지 않음: 화면 맞춤 vla-ZoomWindow·
;;;      되돌리기 vla-ZoomCenter (사전 시험 S-Z1 통과 — 만든 파일 화면이 command ZOOM W 와 자릿수까지 같음),
;;;      장 사이 DELAY(ESC 받기)와 이전 선택(SELECT) 은 뺌. ESC 는 도면 사이(스크립트 줄)에서 받음 — 멈추면 다음 ED_SDW 실행 때 알림
;;;    - 현재 도면 분할은 0.2.2 코드 그대로 (command ZOOM W·DELAY·SELECT — CAD 실행 검증된 경로)
;;;    - 끝나면 만든 DWG 경로들을 ED_DOCS.txt '마지막 분할 결과'([SPLIT])에 기억 → ED_ESP 도면 목록 창 [마지막 분할 결과]
;;;    - 결과: 마지막 도면의 알림 창 + 명령창 요약 + 실패·알림이 있으면 결과 파일 ED_분할결과_날짜_시각.txt (PB)
(setq ed:SDW:*defaults* '(("dir" . "") ("fmt" . "{번호}_{도면명}") ("tgt" . "a") ("spc" . "k") ("sub" . "1")))
;;; 이름 형식 목록 (첫 번째 = 기본값). 대화창에서는 끝에 '직접 입력' 이 붙음
(setq ed:SDW:*presets* '("{번호}_{도면명}" "{번호}_{도면명}_{날짜}" "{사업명}_{번호}_{도면명}" "{순번}_{번호}_{도면명}"))
;;; 늘 쓸 수 있는 항목 (도곽 등록의 기타 항목 이름은 등록에서 읽어 뒤에 붙임)
(setq ed:SDW:*basetoks* '("번호" "도면명" "축척" "순번" "원본"))
;;; 파일 이름에 못 쓰는 글자 (윈도우) → _
(setq ed:SDW:*badch* '("\\" "/" ":" "*" "?" "\"" "<" ">" "|"))
;;; 구분자 (빈 항목을 뺄 때 함께 뺌)
(setq ed:SDW:*seps* " _-.")
;;; 전체 경로 길이 한도 (윈도우 260자에서 (n) 붙일 자리 등을 남김)
(setq ed:SDW:*maxpath* 250)
;;; 테두리를 넘는지 볼 때 허용 (도면 단위)
(setq ed:SDW:*bbtol* 0.001)
;;; ActiveX 선택 세트 이름 (한 장 쓸 때만 잠시 만듦)
(setq ed:SDW:*ssname* "ED_SDW")
;;; *error* 가 알아야 하는 것: 대화창 임시 파일, 저장 중 상태 (만든 수 전체 수), 되돌릴 원본 화면 (중심 높이)
(setq ed:SDW:*tmp* nil ed:SDW:*run* nil ed:SDW:*view* nil)
;;; (0.3.10) 저장 폴더 [찾기...] 저장 창의 파일 이름 칸에 미리 넣는 이름 (폴더만 쓰고 파일은 만들지 않음)
(setq ed:SDW:*dirpick* "이 폴더 선택")
;;; [여러 도면 PB] 모듈 정의 (0.3.0 — PB 는 ED_ESP 와 같은 코드) → 파일 이름 ED_SDW_batch.txt·_rows·_used·ED_SDW_batch.scr,
;;;  사본 머리 _ED분할사본_ (ED_ESP 의 _ED출력사본_ 과 다른 파일 — 서로 지우지 않음), 안내 머리 [ED_SDW], scr 이 불러올 ED_SDW.lsp
(setq ed:SDW:*bmod* "ED_SDW" ed:SDW:*bverb* "분할")
;;; 다른 탭 도면 안내 (이 안내만 있는 도면은 결과 파일을 만드는 까닭이 되지 않음 — PB bneed)
(setq ed:SDW:*btabnote* "다른 탭에 열린 도면 - 저장된 파일로 분할함 (저장 안 한 변경은 빠짐)")
;;; 결과 파일을 만드는 까닭이 아닌 알림의 머리글 (0.3.1, 관리자 결정 J2 2026-11-06 — split1 이 쓰는 글의 머리, PB bneed)
;;;  다른 알림(회전 도곽·배치 공간 도곽 뺌·테두리를 넘는 객체·외곽 상자·외부참조·도곽 없음·임시 폴더 사본)은 지금처럼 결과 파일 까닭
(setq ed:SDW:*bquiet* '("어느 도곽에도 속하지 않는 객체 " "같은 이름 "))
(ed:SDW:bnames)
;;; 여러 도면 (0.3.0): *fsrc* 원본 이름({원본}·하위 폴더 이름), *fdir* 원본 폴더(저장 폴더 빈 칸·외부참조 경로의 기준)
;;;  — 스크립트가 연 도면에서만 값이 있음 (nil = 현재 도면의 DWGNAME·DWGPREFIX)
;;;  *bat* T = 스크립트가 연 도면 (PB 의 vl-catch-all-apply 안) — command 대신 vla-ZoomWindow·vla-ZoomCenter, DELAY 뺌
(setq ed:SDW:*fsrc* nil ed:SDW:*fdir* nil ed:SDW:*bat* nil)

(defun ed:SDW:fix (cfg)
  (if (not (member (ed:c1:cfg-get cfg "tgt") '("a" "s"))) (setq cfg (ed:c1:cfg-set cfg "tgt" "a")))
  (if (not (member (ed:c1:cfg-get cfg "spc") '("k" "u" "x"))) (setq cfg (ed:c1:cfg-set cfg "spc" "k")))
  (if (not (ed:c1:cfg-get cfg "dir")) (setq cfg (ed:c1:cfg-set cfg "dir" "")))
  (if (not (member (ed:c1:cfg-get cfg "sub") '("0" "1"))) (setq cfg (ed:c1:cfg-set cfg "sub" "1")))
  (if (= (vl-string-trim " " (cond ((ed:c1:cfg-get cfg "fmt")) (""))) "") (setq cfg (ed:c1:cfg-set cfg "fmt" (car ed:SDW:*presets*))))
  cfg
)

;;; ---------- 작은 도구 ----------
(defun ed:SDW:doc () (vla-get-ActiveDocument (vlax-get-acad-object)))
(defun ed:SDW:pad0 (n d / s) (setq s (itoa n)) (while (< (strlen s) d) (setq s (strcat "0" s))) s)
;;; 문자열 안의 old 를 모두 new 로 (바꾼 자리 뒤부터 다시 찾음)
(defun ed:SDW:repl (s old new / p i)
  (setq i 0)
  (while (setq p (vl-string-search old s i))
    (setq s (strcat (substr s 1 p) new (substr s (+ p 1 (strlen old)))) i (+ p (strlen new))))
  s
)
;;; 저장 폴더 칸의 폴더 (빈 칸 = 원본 도면 폴더 fdir — nil 이면 DWGPREFIX), 끝에 \ 를 붙여 돌려줌 (0.2.2 의 outdir)
(defun ed:SDW:basedir (cfg fdir / d)
  (setq d (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")))
  (if (= d "") (setq d (cond (fdir) ((getvar "DWGPREFIX")))))
  (if (member (substr d (strlen d)) '("\\" "/")) d (strcat d "\\"))
)
;;; 원본 nm(이름)·fdir(폴더) 의 저장 폴더: 저장 폴더 칸 + (하위 폴더 칸이 켜져 있으면) 원본 이름\ (0.3.0, Q14)
(defun ed:SDW:dirfor (cfg nm fdir / d)
  (setq d (ed:SDW:basedir cfg fdir))
  (if (= (ed:c1:cfg-get cfg "sub") "1") (strcat d nm "\\") d)
)
;;; 원본 이름 (스크립트가 연 사본이어도 원래 이름 — 0.3.0) / 원본 폴더
(defun ed:SDW:srcname () (cond (ed:SDW:*fsrc*) ((vl-filename-base (getvar "DWGNAME")))))
(defun ed:SDW:srcdir () (cond (ed:SDW:*fdir*) ((getvar "DWGPREFIX"))))
;;; 이 도면의 저장 폴더 (끝에 \)
(defun ed:SDW:outdir (cfg) (ed:SDW:dirfor cfg (ed:SDW:srcname) (ed:SDW:srcdir)))
;;; 폴더 d 와 없는 위 폴더들을 만듦 → T 있음 / nil 만들지 못함 (ED_ESP 0.1.9 와 같은 방법)
(defun ed:SDW:mkdirs (d)
  (setq d (vl-string-right-trim "\\/" d))
  (cond
    ((vl-file-directory-p d) T)
    ((<= (strlen d) 3) nil)
    (T (ed:SDW:mkdirs (vl-filename-directory d)) (vl-mkdir d) (vl-file-directory-p d)))
)
(defun ed:SDW:dir-ok (d)
  (if (> (strlen d) 3) (setq d (vl-string-right-trim "\\/" d)))
  (vl-file-directory-p d)
)
;;; 파일 크기 → "186KB" / "53.7MB"
(defun ed:SDW:sizestr (b)
  (cond ((null b) "?")
        ((>= b 1048576) (strcat (ed:SDW:nstr (/ (fix (+ (/ b 104857.6) 0.5)) 10.0)) "MB"))
        (T (strcat (itoa (max 1 (fix (+ (/ b 1024.0) 0.5)))) "KB")))
)

;;; ---------- 파일 이름 ----------
;;; 형식 → 조각들 (("L" . 고정 글자) ("T" . 항목 이름) …). 짝이 없는 { 는 글자로 둠
(defun ed:SDW:fparse (s / out p q)
  (while (and (setq p (vl-string-search "{" s)) (setq q (vl-string-search "}" s p)))
    (if (> p 0) (setq out (cons (cons "L" (substr s 1 p)) out)))
    (setq out (cons (cons "T" (substr s (+ p 2) (- q p 1))) out)
          s (substr s (+ q 2))))
  (if (/= s "") (setq out (cons (cons "L" s) out)))
  (reverse out)
)
;;; 등록 g 의 기타 칸 이름 → 키 (("사업명" . "e1") ("기타1" . "e1") …) — SR 에서 붙인 이름과 기타1~4 둘 다
(defun ed:SDW:enames (g / out)
  (foreach k '("e1" "e2" "e3" "e4")
    (setq out (cons (cons (ed:SDW:kname k) k) (cons (cons (ed:SDW:ename-of g k) k) out))))
  out
)
;;; 켜진 등록들에 실제로 있는 기타 칸의 이름들 ([항목 넣기] 목록)
(defun ed:SDW:etoks (regs / out nm)
  (foreach g regs
    (if (nth 4 g)
      (foreach k '("e1" "e2" "e3" "e4")
        (if (and (ed:SDW:reg-item g k) (not (member (setq nm (ed:SDW:ename-of g k)) out))) (setq out (cons nm out))))))
  (reverse out)
)
;;; {축척}: 축척 칸 숫자 (1/60 → 1-60). 축척 칸이 모두 비면 도곽 축척, 숫자가 아닌 글(NONE 등)뿐이면 빈 값
(defun ed:SDW:scstr (fr / v n)
  (setq v (ed:SDW:fval fr "s1"))
  (if (= v "") (setq v (ed:SDW:fval fr "s2")))
  (cond ((setq n (ed:SDW:cellnum v)) (strcat "1-" (ed:SDW:nstr n)))
        ((/= v "") "")
        (T (strcat "1-" (ed:SDW:nstr (nth 8 fr)))))
)
;;; 항목 이름 → 값 ("" = 빈 값) / nil (모르는 항목).  i 순번, nd 순번 자리수, cut 도면명 뒤에서 줄일 글자 수
(defun ed:SDW:tokval (nm fr i nd cut / k v)
  (cond
    ((= nm "번호") (ed:SDW:fval fr "no"))
    ((= nm "도면명")
      (setq v (ed:SDW:fval fr "nm"))
      (if (> cut 0) (substr v 1 (max 0 (- (strlen v) cut))) v))
    ((= nm "축척") (ed:SDW:scstr fr))
    ((= nm "순번") (ed:SDW:pad0 i nd))
    ((= nm "원본") (ed:SDW:srcname))
    ((setq k (cdr (assoc nm (ed:SDW:enames (car fr))))) (ed:SDW:fval fr k))
    (T nil))
)
;;; 이름 안 공백 (0.2.0): m "u" = 이어진 공백을 _ 하나로, "x" = 모두 없앰, 그 밖 = 그대로
(defun ed:SDW:spfix (s m)
  (cond
    ((= m "x") (ed:SDW:repl s " " ""))
    ((= m "u") (while (vl-string-search "  " s) (setq s (ed:SDW:repl s "  " " "))) (ed:SDW:repl s " " "_"))
    (T s))
)
;;; 파일 이름 (확장자 없음) → (이름 빈항목수 모르는항목들).  spc = 이름 안 공백 (k u x)
(defun ed:SDW:mkname (pcs fr i nd cut spc / out v ne unk drop)
  (setq out "" ne 0)
  (foreach pc pcs
    (if (= (car pc) "L")
      (setq out (strcat out (if drop (vl-string-left-trim ed:SDW:*seps* (cdr pc)) (cdr pc))) drop nil)
      (progn
        (setq v (ed:SDW:tokval (cdr pc) fr i nd cut))
        (if (null v) (setq unk (cons (cdr pc) unk) v ""))
        (setq v (vl-string-trim " " (vl-string-translate "\t\n\r" "   " v)))
        (if (= v "")
          (progn
            (setq ne (1+ ne))
            ;; 빈 항목: 앞의 구분자를 뺌. 앞에 글자가 없으면(맨 앞 항목) 뒤의 구분자를 뺌
            (if (= (vl-string-right-trim ed:SDW:*seps* out) "")
              (setq out "" drop T)
              (setq out (vl-string-right-trim ed:SDW:*seps* out))))
          (setq out (strcat out v) drop nil)))))
  (foreach c ed:SDW:*badch* (setq out (ed:SDW:repl out c "_")))
  (setq out (vl-string-trim " ." (ed:SDW:spfix (vl-string-trim " ." (vl-string-translate "\t\n\r" "   " out)) spc)))
  (if (or (= out "")
          (and (= (vl-string-trim " " (ed:SDW:fval fr "no")) "") (= (vl-string-trim " " (ed:SDW:fval fr "nm")) "")))
    (setq out (strcat "도곽_" (ed:SDW:pad0 i nd))))
  (list out ne (reverse unk))
)
;;; 형식 끝에 항목 붙이기 (형식이 비어 있지 않고 구분자로 끝나지 않으면 _ 를 넣음)
(defun ed:SDW:addtok (fmt tok / s)
  (setq s (vl-string-right-trim " " fmt))
  (strcat s (if (or (= s "") (vl-string-search (substr s (strlen s)) ed:SDW:*seps*)) "" "_") "{" tok "}")
)

;;; ---------- 저장 계획 (도면·파일을 바꾸지 않음 — 대화창 안에서도 부름) ----------
;;;  fl = 순서대로의 대상 도곽, fmt 이름 형식, dir 저장 폴더(끝에 \), spc 이름 안 공백 (k u x)
;;;  → (작업들 통계).  작업 = (도곽 경로 파일이름),  통계 = (같은이름수 빈항목수 줄인수 모르는항목들 너무긴수)
(defun ed:SDW:plan (fl fmt dir spc / pcs nd i used jobs ndup nemp ncut nlong unk r r2 nm path k over)
  (setq pcs (ed:SDW:fparse fmt) nd (max 2 (strlen (itoa (length fl)))) i 0 ndup 0 nemp 0 ncut 0 nlong 0)
  (foreach fr fl
    (setq i (1+ i) r (ed:SDW:mkname pcs fr i nd 0 spc))
    ;; 경로가 길면 도면명 뒤쪽을 줄임 (뒤에 (n).dwg 를 붙일 자리를 남김)
    (setq over (- (+ (strlen dir) (strlen (car r)) 8) ed:SDW:*maxpath*))
    (if (> over 0)
      (progn
        (setq r2 (ed:SDW:mkname pcs fr i nd over spc))
        (if (/= (car r2) (car r)) (setq ncut (1+ ncut) r r2))
        (if (> (+ (strlen dir) (strlen (car r)) 8) ed:SDW:*maxpath*) (setq nlong (1+ nlong)))))
    (if (> (cadr r) 0) (setq nemp (1+ nemp)))
    (foreach u (caddr r) (if (not (member u unk)) (setq unk (cons u unk))))
    ;; 같은 이름: 이번 실행 안에서 겹치거나 폴더에 이미 있으면 (2) (3)… (덮어쓰지 않음)
    (setq nm (car r) path (strcat dir nm ".dwg") k 1)
    (while (or (member (strcase path) used) (findfile path))
      (setq k (1+ k) path (strcat dir nm "(" (itoa k) ").dwg")))
    (if (> k 1) (setq ndup (1+ ndup)))
    (setq used (cons (strcase path) used)
          jobs (cons (list fr path (vl-filename-base path)) jobs)))
  (list (reverse jobs) (list ndup nemp ncut (reverse unk) nlong))
)

;;; ---------- 객체 나누기 (도면을 바꾸지 않음) ----------
;;; 객체 외곽 상자 → ((x1 y1 z1) (x2 y2 z2)) / nil (상자를 구할 수 없는 객체)
(defun ed:SDW:bb (e / a b r)
  (setq r (vl-catch-all-apply 'vla-GetBoundingBox (list (vlax-ename->vla-object e) 'a 'b)))
  (if (and (not (vl-catch-all-error-p r)) a b) (list (vlax-safearray->list a) (vlax-safearray->list b)))
)
;;; 자르기(XCLIP)한 블록의 보이는 범위 → ((x1 y1 0) (x2 y2 0)) / nil (블록이 아님·자르기 없음·자르기 꺼짐)
;;;  SPATIAL_FILTER (확장 사전 ACAD_FILTER): 10 = 경계 점들, 71 = 켬, 40 처음 12개 = 자를 때 삽입 변환의 역행렬(3행 4열)
;;;  → 경계 점을 블록 좌표로 바꾼 뒤 지금 삽입 변환(기준점·축척·회전·삽입점)으로 도면 좌표 (1105.dwg 1F_2·RF_2 로 확인)
(defun ed:SDW:clipbox (e / ed xd fd sd m pts ins sx sy r b q x y xs ys)
  (setq ed (entget e))
  (if (and (= (cdr (assoc 0 ed)) "INSERT") (setq xd (cdr (assoc 360 ed)))
           (setq fd (dictsearch xd "ACAD_FILTER")) (setq sd (dictsearch (cdr (assoc -1 fd)) "SPATIAL"))
           (= (cdr (assoc 71 sd)) 1))
    (progn
      (setq m (mapcar 'cdr (vl-remove-if-not '(lambda (g) (= (car g) 40)) sd))
            pts (mapcar 'cdr (vl-remove-if-not '(lambda (g) (= (car g) 10)) sd)))
      (if (and (>= (length m) 12) (>= (length pts) 2))
        (progn
          (setq ins (cdr (assoc 10 ed)) sx (cond ((cdr (assoc 41 ed))) (1.0)) sy (cond ((cdr (assoc 42 ed))) (1.0))
                r (cond ((cdr (assoc 50 ed))) (0.0)) b (cdr (assoc 10 (tblsearch "BLOCK" (cdr (assoc 2 ed))))))
          (foreach p pts
            (setq q (list (+ (* (nth 0 m) (car p)) (* (nth 1 m) (cadr p)) (* (nth 2 m) (cond ((caddr p)) (0.0))) (nth 3 m))
                          (+ (* (nth 4 m) (car p)) (* (nth 5 m) (cadr p)) (* (nth 6 m) (cond ((caddr p)) (0.0))) (nth 7 m)))
                  x (* sx (- (car q) (car b))) y (* sy (- (cadr q) (cadr b)))
                  xs (cons (+ (car ins) (- (* x (cos r)) (* y (sin r)))) xs)
                  ys (cons (+ (cadr ins) (* x (sin r)) (* y (cos r))) ys)))
          (list (list (apply 'min xs) (apply 'min ys) 0.0) (list (apply 'max xs) (apply 'max ys) 0.0))))))
)
;;; 보이는 외곽 상자: 자르기한 블록은 자르기 경계와 전체 외곽이 겹치는 부분 (겹치지 않으면 자르기 경계), 그 밖은 외곽 상자
(defun ed:SDW:vbb (e / bb cb lo hi)
  (setq bb (ed:SDW:bb e))
  (if (and bb (setq cb (ed:SDW:clipbox e)))
    (progn
      (setq lo (list (max (car (car bb)) (car (car cb))) (max (cadr (car bb)) (cadr (car cb))) 0.0)
            hi (list (min (car (cadr bb)) (car (cadr cb))) (min (cadr (cadr bb)) (cadr (cadr cb))) 0.0))
      (if (and (< (car lo) (car hi)) (< (cadr lo) (cadr hi))) (list lo hi) cb))
    bb)
)
;;; 점 p 가 든 첫 도곽 영역의 번호 / nil (영역 = x1 y1 x2 y2, 테두리 위 포함)
(defun ed:SDW:findrect (p rects / i k)
  (setq i 0)
  (foreach r rects
    (if (and (null k) (<= (car r) (car p) (caddr r)) (<= (cadr r) (cadr p) (cadddr r))) (setq k i))
    (setq i (1+ i)))
  k
)
;;; 상자 bb 가 영역 r 안에 다 드는가 (허용 *bbtol*)
(defun ed:SDW:inside (bb r)
  (and (>= (car (car bb)) (- (car r) ed:SDW:*bbtol*)) (>= (cadr (car bb)) (- (cadr r) ed:SDW:*bbtol*))
       (<= (car (cadr bb)) (+ (caddr r) ed:SDW:*bbtol*)) (<= (cadr (cadr bb)) (+ (cadddr r) ed:SDW:*bbtol*)))
)
;;; 중심 기준 나누기. fl = 모형 공간 도곽 전부(번호순 — 공유 테두리는 앞선 도곽)
;;;  → (몫들 도곽밖수 테두리넘은객체들 상자없는수 모형객체수 범위들 도곽밖객체들)
;;;  몫들 = ((도곽객체 . 그 도곽에 넣을 객체들) …), 범위들 = ((도곽객체 x1 y1 x2 y2) …) — 그 몫 객체들의 외곽 합 (0.2.0, 화면 맞춤용)
;;;  외곽은 보이는 외곽 (0.2.1 — 자르기한 블록은 자르기 경계)
(defun ed:SDW:assign (fl / fe rects ss i e bb k pr outn crs nob n outs)
  (setq fe (mapcar 'cadr fl) rects (mapcar '(lambda (fr) (nth 9 fr)) fl)
        ss (ssget "_X" '((410 . "Model"))) i 0 outn 0 nob 0 n (if ss (sslength ss) 0))
  (while (< i n)
    (setq e (ssname ss i) i (1+ i) bb (ed:SDW:vbb e))
    (cond
      ((setq k (vl-position e fe)) (setq pr (cons (list k e bb) pr)))
      ((null bb) (setq nob (1+ nob)))
      ((setq k (ed:SDW:findrect (list (/ (+ (car (car bb)) (car (cadr bb))) 2.0) (/ (+ (cadr (car bb)) (cadr (cadr bb))) 2.0)) rects))
        (setq pr (cons (list k e bb) pr))
        (if (not (ed:SDW:inside bb (nth k rects))) (setq crs (cons e crs))))
      (T (setq outn (1+ outn) outs (cons e outs)))))
  (setq k -1)
  (setq pr (mapcar '(lambda (fr / out ext) (setq k (1+ k) ext (nth 9 fr))
                      (foreach p pr
                        (if (= (car p) k)
                          (progn (setq out (cons (cadr p) out)) (if (caddr p) (setq ext (ed:SDW:extadd ext (caddr p)))))))
                      (list (nth 1 fr) out ext))
                   fl))
  (list (mapcar '(lambda (p) (cons (car p) (cadr p))) pr) outn (reverse crs) nob n
        (mapcar '(lambda (p) (cons (car p) (caddr p))) pr) (reverse outs))
)
;;; 범위 r (x1 y1 x2 y2) 에 외곽 상자 bb 를 더함
(defun ed:SDW:extadd (r bb)
  (list (min (car r) (car (car bb))) (min (cadr r) (cadr (car bb))) (max (caddr r) (car (cadr bb))) (max (cadddr r) (cadr (cadr bb))))
)

;;; ---------- 저장 ----------
(defun ed:SDW:ssdel (doc)
  (vl-catch-all-apply '(lambda () (vla-Delete (vla-Item (vla-get-SelectionSets doc) ed:SDW:*ssname*))))
)
;;; 한 장 쓰기 (ActiveX Wblock — 원본을 건드리지 않고 좌표 그대로, 쓰인 블록 정의만) → nil 성공 / 실패 안내
(defun ed:SDW:wb (doc path ents / vss arr r)
  (ed:SDW:ssdel doc)
  (setq vss (vla-Add (vla-get-SelectionSets doc) ed:SDW:*ssname*)
        arr (vlax-make-safearray vlax-vbObject (cons 0 (1- (length ents)))))
  (vlax-safearray-fill arr (mapcar 'vlax-ename->vla-object ents))
  (setq r (vl-catch-all-apply '(lambda () (vla-AddItems vss arr) (vla-Wblock doc path vss) T)))
  (ed:SDW:ssdel doc)
  (cond ((vl-catch-all-error-p r) (vl-catch-all-error-message r))
        ((not (findfile path)) "파일이 만들어지지 않음")
        (T nil))
)
;;; 원본 모형을 범위 x (x1 y1 x2 y2, 도면 좌표) 로 확대 — Wblock 파일은 원본의 지금 화면을 가져감 (사전 시험 SDW1)
;;;  (0.3.0) 스크립트가 연 도면(*bat*)은 vla-ZoomWindow (WCS 점 — S-Z1: vl-catch-all-apply 안에서 만든 파일 화면이 command 와 같음)
(defun ed:SDW:zoomto (x)
  (if ed:SDW:*bat*
    (vla-ZoomWindow (vlax-get-acad-object) (vlax-3d-point (list (car x) (cadr x) 0.0)) (vlax-3d-point (list (caddr x) (cadddr x) 0.0)))
    (command "_.ZOOM" "_W" (trans (list (car x) (cadr x) 0.0) 0 1) (trans (list (caddr x) (cadddr x) 0.0) 0 1)))
)
;;; 저장해 둔 화면 v (VIEWCTR VIEWSIZE) 로 ActiveX 되돌리기 (VIEWCTR 은 UCS 값 → WCS 로) — 스크립트가 연 도면 (0.3.0, S-Z1 R)
(defun ed:SDW:vback (v)
  (vl-catch-all-apply 'vla-ZoomCenter (list (vlax-get-acad-object) (vlax-3d-point (trans (car v) 1 0)) (cadr v)))
)
;;; 원본 화면 되돌리기 (정상 끝). 오류·ESC 때는 *error* 가 command-s 로 되돌림 (지침 4.6). 스크립트가 연 도면은 ActiveX
(defun ed:SDW:viewback (/ v)
  (if (setq v ed:SDW:*view*)
    (progn (setq ed:SDW:*view* nil) (if ed:SDW:*bat* (ed:SDW:vback v) (command "_.ZOOM" "_C" (car v) (cadr v)))))
)
;;; ---------- 외부참조 경로 (0.2.2 결함 B) ----------
;;; 절대 경로인가 (드라이브 X: 또는 공유 폴더 \\)
(defun ed:SDW:absp (p) (and p (or (and (> (strlen p) 1) (= (substr p 2 1) ":")) (= (substr p 1 2) "\\\\"))))
;;; 경로 → 조각들 (. 지움, .. 은 앞 조각 지움, / 도 \ 로). 공유 폴더면 첫 조각 앞에 \\ 를 붙여 둠
(defun ed:SDW:pparts (p / unc out)
  (setq p (vl-string-translate "/" "\\" p) unc (= (substr p 1 2) "\\\\"))
  (foreach c (ed:SDW:split p "\\")
    (cond ((member c '("" ".")) nil)
          ((= c "..") (if (cdr out) (setq out (cdr out))))
          (T (setq out (cons c out)))))
  (setq out (reverse out))
  (if (and unc out) (cons (strcat "\\\\" (car out)) (cdr out)) out)
)
;;; 폴더 d 기준으로 경로 p 를 푼 절대 경로 (p 가 절대 경로면 그대로 정리만)
(defun ed:SDW:pabs (d p) (ed:SDW:join (ed:SDW:pparts (if (ed:SDW:absp p) p (strcat d "\\" p))) "\\"))
;;; 폴더 d 에서 파일 f(절대 경로) 로 가는 상대 경로 (.\ 또는 ..\ 로 시작) / nil (드라이브·공유 폴더가 다름)
(defun ed:SDW:prel (d f / a b up)
  (setq a (ed:SDW:pparts d) b (ed:SDW:pparts f))
  (if (and a b (= (strcase (car a)) (strcase (car b))))
    (progn
      (while (and a (cdr b) (= (strcase (car a)) (strcase (car b)))) (setq a (cdr a) b (cdr b)))
      (setq up "")
      (repeat (length a) (setq up (strcat up "..\\")))
      (strcat (if (= up "") ".\\" up) (ed:SDW:join b "\\"))))
)
;;; 같은 폴더인가
(defun ed:SDW:samedir (a b) (= (strcase (ed:SDW:join (ed:SDW:pparts a) "\\")) (strcase (ed:SDW:join (ed:SDW:pparts b) "\\"))))
;;; 원본 도면의 상대 경로 외부참조 이름들 (대문자, 외부참조 안 외부참조 | 는 뺌)
(defun ed:SDW:relx (doc / out p b)
  (vlax-for b (vla-get-Blocks doc)
    (if (and (= (vla-get-IsXRef b) :vlax-true) (not (vl-string-search "|" (vla-get-Name b))))
      (progn
        (setq p (vl-catch-all-apply 'vla-get-Path (list b)))
        (if (and (= (type p) 'STR) (/= p "") (not (ed:SDW:absp p))) (setq out (cons (strcase (vla-get-Name b)) out))))))
  out
)
;;; 객체들 안에 상대 경로 외부참조 삽입이 있는가
(defun ed:SDW:hasrel (ents relx / ed)
  (vl-some '(lambda (e) (and (setq ed (entget e)) (= (cdr (assoc 0 ed)) "INSERT") (member (strcase (cdr (assoc 2 ed))) relx))) ents)
)
;;; 만든 파일 path 를 쓰기로 열어 상대 경로 외부참조를 새 위치 기준으로 고치고 제자리 저장
;;;  src = 원본 도면 폴더 → (고친수 안내들)  안내 = 절대 경로로 넣음 / 원본에서도 못 찾음 / 열기·저장 실패
(defun ed:SDW:xfix (path src / d r n nd p ab np notes nm b bak had)
  (setq n 0 nd (vl-filename-directory path)
        bak (strcat nd "\\" (vl-filename-base path) ".bak") had (findfile bak)
        r (vl-catch-all-apply 'vla-open (list (vla-get-Documents (vlax-get-acad-object)) path :vlax-false)))
  (if (vl-catch-all-error-p r)
    (list 0 (list (strcat "외부참조 경로를 고치려고 열지 못함 - " (vl-catch-all-error-message r))))
    (progn
      (setq d r)
      (vlax-for b (vla-get-Blocks d)
        (if (and (= (vla-get-IsXRef b) :vlax-true) (not (vl-string-search "|" (setq nm (vla-get-Name b)))))
          (progn
            (setq p (vl-catch-all-apply 'vla-get-Path (list b)))
            (if (and (= (type p) 'STR) (/= p "") (not (ed:SDW:absp p)))
              (progn
                (setq ab (ed:SDW:pabs src p))
                (if (findfile ab)
                  (progn
                    (if (null (setq np (ed:SDW:prel nd ab)))
                      (setq np ab notes (cons (strcat "외부참조 " nm " : 드라이브가 달라 절대 경로로 넣음 (" ab ")") notes)))
                    (if (/= (strcase np) (strcase p))
                      (if (vl-catch-all-error-p (vl-catch-all-apply 'vla-put-Path (list b np)))
                        (setq notes (cons (strcat "외부참조 " nm " : 경로를 바꾸지 못함") notes))
                        (setq n (1+ n)))))
                  (setq notes (cons (strcat "외부참조 " nm " : 원본에서도 파일을 못 찾아 그대로 둠 (" p ")") notes))))))))
      (setq r (vl-catch-all-apply 'vla-Save (list d)))
      (if (vl-catch-all-error-p r) (setq n 0 notes (cons (strcat "외부참조 경로를 고친 뒤 저장하지 못함 - " (vl-catch-all-error-message r)) notes)))
      (vl-catch-all-apply 'vla-Close (list d :vlax-false))
      ;; 제자리 저장이 만든 .bak 은 지움 (저장 폴더에 쓸데없는 파일을 남기지 않음 — 원래 있던 .bak 은 그대로)
      (if (and (not had) (findfile bak)) (vl-file-delete bak))
      (list n (reverse notes))))
)

;;; 작업들 실행 → (만든수 실패목록 외부참조).  parts·exts = ed:SDW:assign 의 몫들·범위들
;;;  외부참조 = (경로 고친 장 수  고친 외부참조 수  안내들  걸린 ms) — 0.2.2 결함 B
;;;  하나가 실패해도 다음 장을 계속. 장 사이 DELAY 1ms 동안 눌린 ESC 는 CAD 가 받아 명령이 취소되고
;;;  ED_SDW 의 *error* 가 묶음을 닫음 (ESP 0.1.6 방식, 지침 4.3·4.6). 이미 만든 파일은 그대로 둠
;;;  (0.2.0) 모형 탭으로 바꾸고(TILEMODE 는 명령 함수 begin 목록 — 끝나면 원래대로) 원본 화면을 기억해 두었다가,
;;;  장마다 그 장 범위로 확대한 뒤 저장 → 만든 파일을 열면 ZOOM 범위(E) 화면. 끝나면 원본 화면을 되돌림
(defun ed:SDW:run (jobs parts exts / doc ok bad k r stop ents n x relx src xf xs xn xnotes xms t0 s)
  (setq doc (ed:SDW:doc) ok 0 k 0 n (length jobs) ed:SDW:*run* (list 0 n) xs 0 xn 0 xms 0
        src (ed:SDW:srcdir) relx (ed:SDW:relx doc))
  ;; 상대 경로 외부참조는 저장 폴더가 원본 폴더와 다를 때만 고침
  (if (and relx jobs (ed:SDW:samedir src (vl-filename-directory (cadr (car jobs))))) (setq relx nil))
  (if (/= (getvar "TILEMODE") 1) (setvar "TILEMODE" 1))
  (setq ed:SDW:*view* (list (getvar "VIEWCTR") (getvar "VIEWSIZE")))
  (foreach j jobs
    (if (not stop)
      (progn
        (setq k (1+ k) ents (cdr (assoc (nth 1 (car j)) parts)) x (cdr (assoc (nth 1 (car j)) exts)))
        (prompt (strcat "\n[ED_SDW] " (itoa k) "/" (itoa n) " " (caddr j) ".dwg … "))
        (if (and ents x) (ed:SDW:zoomto x))
        (setq r (if ents (vl-catch-all-apply 'ed:SDW:wb (list doc (cadr j) ents)) "넣을 객체가 없음"))
        (if (vl-catch-all-error-p r)
          (progn (setq r (vl-catch-all-error-message r)) (if (ed:c1:cancel-p r) (setq stop T r "취소함"))))
        (if r
          (progn (setq bad (cons (strcat (caddr j) ".dwg : " r) bad)) (prompt (strcat "실패: " r)))
          (progn
            (setq ok (1+ ok) ed:SDW:*run* (list ok n))
            (prompt (ed:SDW:sizestr (vl-file-size (cadr j))))
            (if (and relx (ed:SDW:hasrel ents relx))
              (progn
                (setq t0 (getvar "MILLISECS") xf (ed:SDW:xfix (cadr j) src) xms (+ xms (- (getvar "MILLISECS") t0)))
                (if (> (car xf) 0) (setq xs (1+ xs) xn (+ xn (car xf))))
                (foreach s (cadr xf) (setq xnotes (cons (strcat (caddr j) ".dwg : " s) xnotes)))
                (prompt (strcat " · 외부참조 경로 고침 " (itoa (car xf)) "개"))))))
        ;; 장 사이 ESC 받기 (마지막 장 뒤는 하지 않음). command 는 vl-catch-all-apply 로 부를 수 없음 (지침 6장 5항)
        ;;  (0.3.0) 스크립트가 연 도면(*bat*)은 PB 가 vl-catch-all-apply 로 부르므로 하지 않음 — ESC 는 도면 사이에서 받음
        (if (and (not stop) (< k n) (not ed:SDW:*bat*)) (command "_.DELAY" 1)))))
  (ed:SDW:viewback)
  (setq ed:SDW:*run* nil)
  (list ok (reverse bad) (list xs xn (reverse xnotes) xms))
)
;;; 객체들을 '이전 선택(P)' 으로 잡아 둠 → 개수
(defun ed:SDW:prevsel (ents / ss)
  (setq ss (ssadd))
  (foreach e ents (if (entget e) (ssadd e ss)))
  (if (> (sslength ss) 0) (command "_.SELECT" ss ""))
  (sslength ss)
)

;;; ---------- 대화창 ----------
(setq ed:SDW:*dcl*
  '("ed_sdw : dialog {"
    "  label = \"도곽별 DWG 저장 (ED_SDW)\";"
    "  : boxed_row {"
    "    label = \"대상 도면\";"
    "    : radio_row {"
    "      key = \"dtg\";"
    "      : radio_button { key = \"dc\"; label = \"현재 도면\"; }"
    "      : radio_button { key = \"dl\"; label = \"도면 목록\"; }"
    "    }"
    "    : button { key = \"mdl\"; label = \"도면 목록...\"; width = 14; fixed_width = true; }"
    "    : text { key = \"mdn\"; width = 48; }"
    "  }"
    "  : boxed_column {"
    "    label = \"도곽 - 모형 공간의 등록 도곽 (배치 공간 도곽은 넣지 않음, 도면 목록은 모든 도곽)\";"
    "    : row {"
    "      : radio_row {"
    "        key = \"tgt\";"
    "        : radio_button { key = \"ta\"; label = \"모든 도곽\"; }"
    "        : radio_button { key = \"ts\"; label = \"선택한 도곽만\"; }"
    "      }"
    "      : button { key = \"pick\"; label = \"도곽 선택...\"; width = 14; fixed_width = true; }"
    "    }"
    "  }"
    "  : boxed_column {"
    "    label = \"저장 폴더\";"
    "    : row {"
    "      : edit_box { key = \"dir\"; label = \"폴더 (빈 칸 = 도면 폴더)\"; edit_width = 52; }"
    "      : button { key = \"dirb\"; label = \"찾기...\"; width = 10; fixed_width = true; }"
    "    }"
    "    : toggle { key = \"sub\"; label = \"원본 이름 하위 폴더에 저장 (폴더\\\\원본 이름\\\\ - 없으면 만듦)\"; }"
    "  }"
    "  : boxed_column {"
    "    label = \"파일 이름\";"
    "    : row {"
    "      : popup_list { key = \"fmtp\"; label = \"이름 형식\"; width = 46; }"
    "      : button { key = \"defb\"; label = \"기본값\"; width = 10; fixed_width = true; }"
    "    }"
    "    : row {"
    "      : edit_box { key = \"fmt\"; label = \"형식\"; edit_width = 40; }"
    "      : popup_list { key = \"ins\"; label = \"항목 넣기\"; width = 30; }"
    "    }"
    "    : boxed_radio_row {"
    "      key = \"spc\"; label = \"이름 안의 공백 (예: 1층 평면도)\";"
    "      : radio_button { key = \"sck\"; label = \"그대로\"; }"
    "      : radio_button { key = \"scu\"; label = \"_ 로 바꿈 (1층_평면도)\"; }"
    "      : radio_button { key = \"scx\"; label = \"없앰 (1층평면도)\"; }"
    "    }"
    "    : text { label = \"{번호} {도면명} {축척} {순번} {원본} + 도곽 등록의 기타 항목. 빈 항목은 앞 구분자와 함께 뺌\"; }"
    "    : text { label = \"못 쓰는 글자 \\\\ / : * ? \\\" < > | 는 _ 로, 같은 이름은 덮어쓰지 않고 이름(2).dwg\"; }"
    "  }"
    "  : boxed_column {"
    "    label = \"미리보기 (처음 3개)\";"
    "    : text { key = \"pv1\"; width = 96; }"
    "    : text { key = \"pv2\"; width = 96; }"
    "    : text { key = \"pv3\"; width = 96; }"
    "    : text { key = \"sum\"; width = 96; }"
    "  }"
    "  : text { key = \"msg\"; width = 96; }"
    "  : row {"
    "    : button { key = \"reg\"; label = \"도곽 등록...\"; }"
    "    : button { key = \"ok\"; label = \"저장\"; }"
    "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; }"
    "  }"
    "}"))
;;; 대상이 도면 목록인가 (0.3.0)
(defun ed:SDW:mlist-p (S) (= (ed:SDW:g S "dtg") "l"))
;;; [저장] 을 받을 수 있는가 (창의 ok 단추 — 현재 도면은 저장할 장이 있을 때, 도면 목록은 목록이 있을 때)
(defun ed:SDW:okp (S) (and (= (ed:SDW:g S "err") "") (if (ed:SDW:mlist-p S) (ed:SDW:g S "mlst") (ed:SDW:g S "jobs"))))
;;; 대상 도곽 (고른 도곽만이면 고른 것만) — 번호순
(defun ed:SDW:targets (S / fl sel)
  (setq fl (ed:SDW:g S "fl") sel (ed:SDW:g S "sel"))
  (if (= (ed:c1:cfg-get (ed:SDW:g S "cfg") "tgt") "s") (vl-remove-if-not '(lambda (fr) (member (nth 1 fr) sel)) fl) fl)
)
(defun ed:SDW:alltoks (S) (append ed:SDW:*basetoks* (ed:SDW:g S "toks")))
(defun ed:SDW:fmtidx (fmt / i) (cond ((setq i (vl-position fmt ed:SDW:*presets*)) i) (T (length ed:SDW:*presets*))))
;;; 입력 검사 → 안내 문자열 / nil.  (0.3.0) 저장 폴더는 칸의 폴더가 있는지 봄 — 원본 이름 하위 폴더는 저장할 때 만듦
(defun ed:SDW:check (S fl / cfg lm)
  (setq cfg (ed:SDW:g S "cfg") lm (ed:SDW:mlist-p S))
  (cond
    ((and lm (null (ed:SDW:g S "mlst"))) "도면 목록이 비었습니다 - [도면 목록...] 으로 도면을 넣으세요.")
    ((and (not lm) (null (ed:SDW:g S "fl"))) "모형 공간에 등록 도곽이 없습니다 - [도곽 등록...] 으로 도곽을 등록하세요.")
    ((and (not lm) (null fl)) "선택한 도곽이 없습니다 - [도곽 선택...] 로 모형 공간 도곽을 선택하세요.")
    ((= (vl-string-trim " " (ed:c1:cfg-get cfg "fmt")) "") "이름 형식이 비었습니다 - [기본값] 을 누르세요.")
    ;; (0.3.3 검증 SDW-4) 저장한 적 없는 새 도면 + 저장 폴더 빈 칸 → 도면 폴더(문서\Drawing1 등)에 몰래 저장하지 않게 막음
    ((and (not lm) (= (getvar "DWGTITLED") 0) (= (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")) ""))
      "저장한 적 없는 새 도면입니다 - 도면을 먼저 저장하거나 저장 폴더를 정하세요.")
    ((not (ed:SDW:dir-ok (ed:SDW:basedir cfg nil))) (strcat "저장 폴더가 없습니다: " (ed:SDW:basedir cfg nil)))
    (T nil))
)
(defun ed:SDW:dlg-read (S / cfg v)
  (setq cfg (ed:SDW:g S "cfg") v (get_tile "tgt"))
  (if (member v '("ta" "ts")) (setq cfg (ed:c1:cfg-set cfg "tgt" (substr v 2))))
  (setq v (get_tile "spc"))
  (if (member v '("sck" "scu" "scx")) (setq cfg (ed:c1:cfg-set cfg "spc" (substr v 3))))
  (setq cfg (ed:c1:cfg-set cfg "dir" (vl-string-trim " " (get_tile "dir")))
        cfg (ed:c1:cfg-set cfg "fmt" (get_tile "fmt")))
  (if (member (setq v (get_tile "sub")) '("0" "1")) (setq cfg (ed:c1:cfg-set cfg "sub" v)))
  (if (member (setq v (get_tile "dtg")) '("dc" "dl")) (setq S (ed:c1:cfg-set S "dtg" (substr v 2))))
  (ed:c1:cfg-set S "cfg" cfg)
)
;;; 도면 목록 미리보기 (0.3.0 — 도면을 열지 않음): 처음 3개 도면의 상태와 저장 폴더 → (줄 줄 줄 요약)
(defun ed:SDW:mview (S / cfg lst i out)
  (setq cfg (ed:SDW:g S "cfg") lst (ed:SDW:g S "mlst") i 0)
  (foreach p lst
    (setq i (1+ i))
    (if (<= i 3)
      (setq out (cons (strcat (itoa i) ". " (ed:SDW:md-fname p) "  [" (ed:SDW:md-state p) "]   →  "
                              (ed:SDW:dirfor cfg (vl-filename-base p) (strcat (vl-filename-directory p) "\\")))
                      out))))
  (while (< (length out) 3) (setq out (cons "" out)))
  (append (reverse out)
          (list (strcat "도면 " (itoa (length lst)) "개 - 차례로 열어 모형 공간 도곽마다 저장 (장 수는 나눌 때 셈) / 폴더 "
                        (if (= (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")) "") "각 도면 폴더" (ed:SDW:basedir cfg nil))
                        (if (= (ed:c1:cfg-get cfg "sub") "1") " + 원본 이름 하위 폴더" ""))))
)
;;; 창 그리기 (값 넣기 + 미리보기 계산) → S (jobs·stat·err 를 넣어 돌려줌)
(defun ed:SDW:render (S / cfg fmt fl er pl jobs st i j dir lm mv)
  (setq cfg (ed:SDW:g S "cfg") fmt (ed:c1:cfg-get cfg "fmt") fl (ed:SDW:targets S) dir (ed:SDW:outdir cfg) lm (ed:SDW:mlist-p S))
  (set_tile "dtg" (if lm "dl" "dc"))
  (set_tile "mdn" (strcat "목록 " (itoa (length (ed:SDW:g S "mlst"))) "개 도면 · 차례로 열어 분할 (스크립트)"))
  (set_tile "sub" (ed:c1:cfg-get cfg "sub"))
  (mode_tile "tgt" (if lm 1 0))
  (set_tile "tgt" (strcat "t" (ed:c1:cfg-get cfg "tgt")))
  (set_tile "spc" (strcat "sc" (ed:c1:cfg-get cfg "spc")))
  (set_tile "dir" (ed:c1:cfg-get cfg "dir"))
  (set_tile "fmt" fmt)
  (ed:SDW:set-list "fmtp" (append ed:SDW:*presets* '("직접 입력")) (itoa (ed:SDW:fmtidx fmt)))
  (ed:SDW:set-list "ins" (cons "(선택하면 형식 끝에 붙임)" (mapcar '(lambda (x) (strcat "{" x "}")) (ed:SDW:alltoks S))) "0")
  (mode_tile "pick" (if (and (not lm) (= (ed:c1:cfg-get cfg "tgt") "s")) 0 1))
  (setq er (ed:SDW:check S fl))
  (setq pl (if (or er lm) (list nil nil) (ed:SDW:plan fl fmt dir (ed:c1:cfg-get cfg "spc"))) jobs (car pl) st (cadr pl) i 0)
  (if lm (setq mv (ed:SDW:mview S)))
  (foreach k '("pv1" "pv2" "pv3")
    (set_tile k (cond (lm (if er "" (nth i mv)))
                      ((setq j (ed:SDW:at jobs i)) (strcat (itoa (1+ i)) ". " (ed:SDW:fdesc (car j)) "   →  " (caddr j) ".dwg"))
                      ("")))
    (setq i (1+ i)))
  (set_tile "sum"
    (cond (er "")
      (lm (nth 3 mv))
      (T
      (strcat "모형 도곽 " (itoa (length fl)) "장"
              (if (= (ed:c1:cfg-get cfg "tgt") "s") (strcat " (모두 " (itoa (length (ed:SDW:g S "fl"))) ")") "")
              (if (> (nth 0 st) 0) (strcat " / 같은 이름 " (itoa (nth 0 st)) "개 → (2)·(3) 붙임") "")
              (if (> (nth 1 st) 0) (strcat " / 빈 항목이 있는 이름 " (itoa (nth 1 st)) "개") "")
              (if (> (nth 2 st) 0) (strcat " / 경로가 길어 도면명 줄임 " (itoa (nth 2 st)) "개") "")
              (if (> (ed:SDW:g S "npap") 0) (strcat " / 배치 공간 도곽 " (itoa (ed:SDW:g S "npap")) "개 뺌") "")
              (if (> (ed:SDW:g S "rot") 0) (strcat " / 회전 도곽(0·90·180·270° 아님) " (itoa (ed:SDW:g S "rot")) "개 뺌") "")
              " / 폴더 " dir))))
  (set_tile "msg"
    (cond (er)
          ((and st (nth 3 st))
            (strcat "모르는 항목 {" (ed:SDW:join (nth 3 st) "} {") "} - 빈 값으로 처리합니다 ([항목 넣기]에서 선택하세요)"))
          ((and st (> (nth 4 st) 0)) (strcat "경로가 너무 긴 이름 " (itoa (nth 4 st)) "개 - 더 짧은 폴더를 선택하세요"))
          ((ed:SDW:g S "msg"))
          ("")))
  (mode_tile "ok" (if (and (null er) (if lm (ed:SDW:g S "mlst") jobs)) 0 1))
  (ed:c1:cfg-set (ed:c1:cfg-set (ed:c1:cfg-set S "jobs" jobs) "stat" st) "err" (if er er ""))
)
;;; 버튼·칸 처리 (값만 읽고 바꿈 — 지침 4.2)
(defun ed:SDW:on1 (key S / cfg v i)
  (setq S (ed:c1:cfg-set (ed:SDW:dlg-read S) "msg" "") cfg (ed:SDW:g S "cfg"))
  (cond
    ((= key "fmtp")
      (setq i (atoi (get_tile "fmtp")))
      (if (< i (length ed:SDW:*presets*)) (setq cfg (ed:c1:cfg-set cfg "fmt" (nth i ed:SDW:*presets*)))))
    ((= key "ins")
      (setq i (atoi (get_tile "ins")))
      (if (and (> i 0) (setq v (ed:SDW:at (ed:SDW:alltoks S) (1- i))))
        (setq cfg (ed:c1:cfg-set cfg "fmt" (ed:SDW:addtok (ed:c1:cfg-get cfg "fmt") v)))))
    ((= key "defb") (setq cfg (ed:c1:cfg-set cfg "fmt" (car ed:SDW:*presets*)))))
  (ed:SDW:render (ed:c1:cfg-set S "cfg" cfg))
)
;;; 처리 함수를 감싸 오류가 나도 창이 닫히지 않게 함 (지침 4.2)
(defun ed:SDW:on (key S / r)
  (setq r (vl-catch-all-apply (if (= key "init") 'ed:SDW:render 'ed:SDW:on1) (if (= key "init") (list S) (list key S))))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key "): " (vl-catch-all-error-message r) " - 이 문구를 관리자에게 알려 주세요."))
      (mode_tile "ok" 1)
      (ed:c1:cfg-set S "err" "x"))
    r)
)
;;; 대화창 한 번 → (상태 S)  1 저장, 0 취소, 2 도곽 고르기, 3 도곽 등록, 4 폴더 찾기, 8 도면 목록 창 (0.3.0)
(defun ed:SDW:dialog (S / id st)
  (setq st 0 ed:SDW:*tmp* (ed:c1:dcl-write ed:SDW:*dcl*))
  (if ed:SDW:*tmp*
    (progn
      (setq id (load_dialog ed:SDW:*tmp*))
      (if (and (>= id 0) (new_dialog "ed_sdw" id))
        (progn
          ;; 첫 그리기도 버튼 처리와 같은 보호 (지침 4.2 v1.7)
          (setq S (ed:SDW:on "init" S))
          (foreach k '("tgt" "dir" "fmt" "fmtp" "ins" "defb" "spc" "dtg" "sub")
            (action_tile k (strcat "(setq S (ed:SDW:on \"" k "\" S))")))
          (action_tile "pick" "(setq S (ed:SDW:on \"pick\" S)) (done_dialog 2)")
          (action_tile "reg" "(setq S (ed:SDW:on \"reg\" S)) (done_dialog 3)")
          (action_tile "dirb" "(setq S (ed:SDW:on \"dirb\" S)) (done_dialog 4)")
          (action_tile "mdl" "(setq S (ed:SDW:on \"mdl\" S)) (done_dialog 8)")
          (action_tile "ok" "(setq S (ed:SDW:on \"ok\" S)) (if (ed:SDW:okp S) (done_dialog 1))")
          (action_tile "cancel" "(done_dialog 0)")
          (setq st (start_dialog))
          (unload_dialog id))
        (progn (if (>= id 0) (unload_dialog id)) (ed:c1:say "[ED_SDW] 대화창을 열 수 없습니다.")))))
  (setq ed:SDW:*tmp* (ed:c1:dcl-delete ed:SDW:*tmp*))
  (list st S)
)

;;; ---------- 여러 도면 (0.3.0, 7-4c) — 한 도면 나누기 + [여러 도면 PB] 고리 함수 ----------
;;; 한 도면 나누기 (현재 도면 [도면 목록] 의 첫 도면 / 스크립트가 연 도면 — 둘 다 활성 도면). 대화창 없음
;;;  fl 대상 도곽(모형, 번호순), rot 회전으로 뺀 수, npap 뺀 배치 도곽 수, cfg ED_SDW 설정
;;;  → (장수 파일들 알림 실패까닭)  — PB 결과 기록 모양. 만든 파일 경로는 ED_DOCS.txt '마지막 분할 결과' 에 더함
(defun ed:SDW:split1 (fl rot npap cfg / dir pl jobs a res paths note bad)
  (setq dir (ed:SDW:outdir cfg))
  (cond
    ((null fl)
      (list 0 nil (ed:SDW:bnote (if (> npap 0) (strcat "배치 공간 도곽 " (itoa npap) "개 뺌")) "도곽 없음 (모형 공간에서 등록한 도곽을 찾지 못함)") nil))
    ((not (ed:SDW:mkdirs dir)) (list 0 nil nil (strcat "저장 폴더를 만들 수 없음: " dir)))
    (T
      (setq pl (ed:SDW:plan fl (ed:c1:cfg-get cfg "fmt") dir (ed:c1:cfg-get cfg "spc")) jobs (car pl)
            a (ed:SDW:assign fl)
            res (ed:SDW:run jobs (car a) (nth 5 a)))
      (foreach j jobs (if (findfile (cadr j)) (setq paths (cons (cadr j) paths))))
      (setq paths (reverse paths))
      (ed:SDW:md-save-split (append (cadr (ed:SDW:md-load)) paths))
      (foreach x (list (if (> rot 0) (strcat "회전 도곽(0·90·180·270° 아님) " (itoa rot) "개 뺌"))
                       (if (> npap 0) (strcat "배치 공간 도곽 " (itoa npap) "개 뺌"))
                       (if (> (nth 1 a) 0) (strcat "어느 도곽에도 속하지 않는 객체 " (itoa (nth 1 a)) "개는 넣지 않음"))
                       (if (caddr a) (strcat "테두리를 넘는 객체 " (itoa (length (caddr a))) "개 - 중심이 든 도곽에 넣음"))
                       (if (> (nth 3 a) 0) (strcat "외곽 상자를 구할 수 없는 객체 " (itoa (nth 3 a)) "개는 넣지 않음"))
                       (if (> (car (nth 1 pl)) 0) (strcat "같은 이름 " (itoa (car (nth 1 pl))) "개는 (2)·(3) 붙임"))
                       (if (> (car (caddr res)) 0) (strcat "상대 경로 외부참조 " (itoa (cadr (caddr res))) "개를 만든 파일 위치 기준으로 고침"))
                       (if (caddr (caddr res)) (strcat "외부참조 안내 " (itoa (length (caddr (caddr res)))) "개 - " (car (caddr (caddr res))))))
        (if x (setq note (ed:SDW:bnote note x))))
      (setq bad (cadr res))
      (list (car res) (mapcar 'ed:SDW:md-fname paths) note
            (if bad (strcat (itoa (length bad)) "장 실패 - " (car bad) (if (cdr bad) " 외" ""))))))
)
;;; 결과 파일 폴더: 저장 폴더 칸을 적었으면 그 폴더, 아니면 목록 첫 도면의 폴더 (없으면 현재 도면 폴더)
(defun ed:SDW:mresdir (S / cfg d)
  (setq cfg (ed:SDW:g S "cfg") d (car (ed:SDW:g S "mlst")))
  (cond
    ((/= (vl-string-trim " \"" (ed:c1:cfg-get cfg "dir")) "") (ed:SDW:basedir cfg nil))
    ((and d (ed:SDW:dir-ok (strcat (vl-filename-directory d) "\\"))) (strcat (vl-filename-directory d) "\\"))
    (T (getvar "DWGPREFIX")))
)
;;; 고리 bcur — [저장] (도면 목록) 때 현재 도면: 0.2.2 엔진 그대로 (command ZOOM W·장 사이 DELAY — 명령 함수의 UNDO 묶음 안)
;;;  cur = 현재 도면 경로 (목록에 없으면 nil — 나누지 않음). 늘 부름 → 이번 '마지막 분할 결과' 를 새로 시작
;;;  → (장수 파일들 알림 실패까닭) / nil
(defun ed:SDW:bcur (S cur / fl)
  (ed:SDW:md-save-split nil)
  (if cur
    (progn
      (setq fl (ed:SDW:g S "fl"))
      (ed:c1:say (strcat "[ED_SDW] " (ed:SDW:md-fname cur) " (현재 도면) - " (itoa (length fl)) "장"))
      (ed:SDW:split1 fl (ed:SDW:g S "rot") (ed:SDW:g S "npap") (ed:SDW:g S "cfg"))))
)
;;; 고리 bjkeys — 설정 파일에 더할 ED_SDW 키 (스크립트가 연 도면의 bstep 이 읽음) → (앞 키들 . 뒤 키들) = (nil . cfg.키들)
(defun ed:SDW:bjkeys (S / out)
  (foreach x (ed:SDW:g S "cfg") (setq out (append out (list (cons (strcat "cfg." (car x)) (cdr x))))))
  (cons nil out)
)
;;; 설정 J 의 ED_SDW 설정 (cfg.키)
(defun ed:SDW:bcfg (J / cfg)
  (setq cfg ed:SDW:*defaults*)
  (foreach x J (if (= (substr (car x) 1 4) "cfg.") (setq cfg (ed:c1:cfg-set cfg (substr (car x) 5) (cdr x)))))
  (ed:SDW:fix cfg)
)
;;; 고리 bstep — 스크립트가 연 k 번째 도면 나누기 (모형 공간 등록 도곽 모두). e = PB bent 값, orig = 원본 경로
;;;  PB 가 vl-catch-all-apply 로 부름 → command 를 쓰지 않음 (*bat* — vla-ZoomWindow, DELAY 뺌, 이전 선택 없음)
;;;  {원본}·하위 폴더 = 원본 이름, 저장 폴더 빈 칸·외부참조 기준 = 원본 폴더 (다른 탭 도면은 사본을 열었으므로)
(defun ed:SDW:bstep (J k e orig / cfg r sc all fl)
  (setq cfg (ed:SDW:bcfg J) ed:SDW:*bat* T
        ed:SDW:*fsrc* (vl-filename-base orig) ed:SDW:*fdir* (strcat (vl-filename-directory orig) "\\"))
  (setq r (ed:SDW:sh-load) sc (ed:SDW:scan (cadr r) (car r) "a")
        all (car sc) fl (ed:SDW:psort (vl-remove-if-not '(lambda (fr) (= (strcase (nth 2 fr)) "MODEL")) all)))
  (ed:c1:say (strcat "[ED_SDW] " (itoa k) "/" (ed:SDW:bjget J "n") " " (ed:SDW:md-fname orig)
                     (if (= (caddr e) "tab") " (열린 탭 - 저장된 파일의 사본)" "") " - " (itoa (length fl)) "장"))
  (ed:SDW:split1 fl (cadr sc) (- (length all) (length fl)) cfg)
)
;;; 고리 breset — 스크립트 도면 하나가 끝날 때 (오류여도): 선택 세트 지움, 화면 되돌림 (ActiveX), 여러 도면 값 비움
(defun ed:SDW:breset (/ v)
  (ed:SDW:ssdel (ed:SDW:doc))
  (if (setq v ed:SDW:*view*) (ed:SDW:vback v))
  (setq ed:SDW:*view* nil ed:SDW:*run* nil ed:SDW:*bat* nil ed:SDW:*fsrc* nil ed:SDW:*fdir* nil)
)

;;; ---------- 실행 ----------
;;; 번호순, 같은 번호는 위치순 (0.3.1, 관리자 결정 J3 2026-11-06) — fl 은 scan 이 위치순(등록의 순서 기준)으로 준 목록.
;;;  공통 SH 의 nsort 는 vl-sort-i 라 같은 번호끼리 순서가 정해지지 않음 → 위치 번호를 붙여 같은 번호면 그 번호로 비교
;;;  (SH nsort 는 그대로 — ED_SDW 만 고침: ESP 번호순·SL 표·EDN·SX 순서는 바뀌지 않음)
(defun ed:SDW:psort (fl / i)
  (setq i -1)
  (mapcar 'cdr
    (ed:SDW:sort (mapcar '(lambda (f) (cons (setq i (1+ i)) f)) fl)
                 '(lambda (a b / na nb)
                    (setq na (ed:SDW:fval (cdr a) "no") nb (ed:SDW:fval (cdr b) "no"))
                    (cond ((ed:SDW:nat< na nb) T) ((ed:SDW:nat< nb na) nil) (T (< (car a) (car b)))))))
)
;;; 도곽 찾기 → S 에 fl(모형 도곽, 번호순 - 같은 번호는 위치순)·npap(뺀 배치 도곽 수)·rot·toks 를 넣음 (켜진 등록이 없으면 nil)
(defun ed:SDW:load-frames (S / r sc fl)
  (setq r (ed:SDW:sh-load))
  (if (vl-remove-if-not '(lambda (g) (nth 4 g)) (cadr r))
    (progn
      (setq sc (ed:SDW:scan (cadr r) (car r) "a")
            fl (vl-remove-if-not '(lambda (fr) (= (strcase (nth 2 fr)) "MODEL")) (car sc)))
      (setq S (ed:c1:cfg-set S "fl" (ed:SDW:psort fl))
            S (ed:c1:cfg-set S "npap" (- (length (car sc)) (length fl)))
            S (ed:c1:cfg-set S "rot" (cadr sc)))
      (ed:c1:cfg-set S "toks" (ed:SDW:etoks (cadr r)))))
)
;;; 결과 알림 (0.2.1: 테두리 넘는 객체와 도곽 밖 객체를 모두 '이전 선택(P)' 에 넣어 둠)
(defun ed:SDW:report (res a S dir)
  (ed:c1:say (strcat "[ED_SDW] 완료 " (itoa (car res)) "장 / 실패 " (itoa (length (cadr res))) " - 폴더: " dir))
  (foreach x (cadr res) (ed:c1:say (strcat "  실패: " x)))
  (if (and (caddr res) (> (car (caddr res)) 0))
    (ed:c1:say (strcat "  상대 경로 외부참조: " (itoa (car (caddr res))) "장에서 " (itoa (cadr (caddr res)))
                       "개를 만든 파일 위치 기준 경로로 고쳤습니다.")))
  (if (caddr res) (foreach x (caddr (caddr res)) (ed:c1:say (strcat "  안내: " x))))
  (if (> (nth 0 (ed:SDW:g S "stat")) 0)
    (ed:c1:say (strcat "  같은 이름 " (itoa (nth 0 (ed:SDW:g S "stat"))) "개는 덮어쓰지 않고 (2)·(3)… 을 붙였습니다.")))
  (if (> (nth 1 a) 0)
    (ed:c1:say (strcat "  어느 도곽에도 속하지 않는 객체 " (itoa (nth 1 a)) "개는 넣지 않았습니다 - '이전 선택(P)' 에 넣어 두었습니다 (예: SELECT → P).")))
  (if (> (nth 3 a) 0)
    (ed:c1:say (strcat "  외곽 상자를 구할 수 없는 객체 " (itoa (nth 3 a)) "개는 넣지 않았습니다.")))
  (if (caddr a)
    (ed:c1:say (strcat "  테두리를 넘는 객체 " (itoa (length (caddr a))) "개 - 중심이 든 도곽에 넣었습니다. '이전 선택(P)' 에 넣어 두었습니다.")))
  (if (> (ed:SDW:g S "npap") 0)
    (ed:c1:say (strcat "  배치 공간 도곽 " (itoa (ed:SDW:g S "npap")) "개는 넣지 않았습니다.")))
  (ed:c1:say "  원본 도면은 바꾸지 않았습니다.")
)
;;; UNDO 묶음 상태 ust 는 명령 함수가 듦 (지침 4.3) — 원본 도면을 바꾸지 않으므로 형식상 묶음.
;;;  *error* 는 선택 세트를 지우고, 원본 화면을 되돌리고(command-s — 지침 4.6), 저장 도중이면 만든 장 수를 알린 뒤 묶음을 닫음
(defun c:ED_SDW (/ *error* ust S go r st ss i cfg a res jobs v scr p)
  (defun *error* (msg)
    (setq ed:SDW:*tmp* (ed:c1:dcl-delete ed:SDW:*tmp*))
    (ed:SDW:ssdel (ed:SDW:doc))
    (if (setq v ed:SDW:*view*) (vl-catch-all-apply 'ed:c1:cmd-s (list (list "_.ZOOM" "_C" (car v) (cadr v)))))
    (setq ed:SDW:*view* nil)
    (if ed:SDW:*run*
      (ed:c1:say (strcat "[ED_SDW] 멈췄습니다 - 이미 만든 " (itoa (car ed:SDW:*run*)) "/" (itoa (cadr ed:SDW:*run*))
                         "장은 그대로 둡니다 (원본 도면은 바뀌지 않음)")))
    (setq ed:SDW:*run* nil ed:SDW:*bat* nil ed:SDW:*fsrc* nil ed:SDW:*fdir* nil)
    (setq ust (ed:c1:end ust))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_SDW] 오류: " msg)))
    (princ))
  ;; (0.3.0) 지난 여러 도면 분할이 멈춘 채 남았는지 (스크립트 ESC 등) — 알림 + 결과 파일, 남은 사본 지우기
  (ed:SDW:bcheck)
  (setq S (list (cons "cfg" (ed:SDW:fix (ed:c1:cfg-load "ED_SDW" ed:SDW:*defaults*))) (cons "sel" nil) (cons "msg" "") (cons "err" "")
                (cons "fl" nil) (cons "npap" 0) (cons "rot" 0) (cons "toks" nil) (cons "jobs" nil) (cons "stat" nil)
                (cons "dtg" "c") (cons "mlst" (car (ed:SDW:md-load)))))
  (setq go T)
  (if (null (setq r (ed:SDW:load-frames S)))
    (progn
      (ed:c1:say "[ED_SDW] 등록된 도곽이 없습니다.")
      (if (and (ed:SDW:sr-open) (setq r (ed:SDW:load-frames S))) (setq S r) (setq go nil)))
    (setq S r))
  (while go
    (setq r (ed:SDW:dialog S) st (car r) S (cadr r) cfg (ed:SDW:g S "cfg"))
    (cond
      ((= st 0) (setq go nil) (ed:c1:say "[ED_SDW] 종료 - 저장하지 않았습니다."))
      ;; (0.3.0) 도면 목록: 현재 도면(목록에 있으면) 먼저 → 설정·scr → 명령이 끝난 뒤 SCRIPT
      ((and (= st 1) (ed:SDW:mlist-p S))
        (setq go nil)
        (ed:c1:cfg-save "ED_SDW" cfg)
        (ed:c1:say (strcat "[ED_SDW] 여러 도면 분할 - 목록 " (itoa (length (ed:SDW:g S "mlst"))) "개 도면 (ESC = 멈춤)"))
        (setq ust (ed:c1:begin '("CMDECHO" "TILEMODE")))
        (setvar "CMDECHO" 0)
        (setq scr (ed:SDW:blaunch S))
        (setq ust (ed:c1:end ust)))
      ;; (0.3.0) 원본 이름 하위 폴더를 만들지 못하면 창으로 돌아감
      ((and (= st 1) (not (ed:SDW:mkdirs (ed:SDW:outdir cfg))))
        (setq S (ed:c1:cfg-set S "msg" (strcat "저장 폴더를 만들 수 없습니다: " (ed:SDW:outdir cfg)))))
      ((= st 1)
        (setq go nil jobs (ed:SDW:g S "jobs"))
        (ed:c1:cfg-save "ED_SDW" cfg)
        (ed:c1:say (strcat "[ED_SDW] " (itoa (length jobs)) "장 저장 - 모형 객체를 도곽별로 나눕니다 (ESC = 멈춤)"))
        (setq a (ed:SDW:assign (ed:SDW:g S "fl")))
        (setq ust (ed:c1:begin '("CMDECHO" "TILEMODE")))
        (setvar "CMDECHO" 0)
        (setq res (ed:SDW:run jobs (car a) (nth 5 a)))
        (ed:SDW:prevsel (append (caddr a) (nth 6 a)))
        (setq ust (ed:c1:end ust))
        ;; (0.3.0) 만든 파일 경로 → ED_DOCS.txt '마지막 분할 결과' (ED_ESP 도면 목록 창 [마지막 분할 결과])
        (setq p nil)
        (foreach j jobs (if (findfile (cadr j)) (setq p (cons (cadr j) p))))
        (ed:SDW:md-save-split (reverse p))
        (ed:SDW:report res a S (ed:SDW:outdir cfg)))
      ((= st 2)
        (ed:c1:say "저장할 도곽(블록·기준 문자)을 선택하세요.")
        (setq ss (ssget '((0 . "INSERT,TEXT,MTEXT"))) i 0 r nil)
        (while (and ss (< i (sslength ss))) (setq r (cons (ssname ss i) r) i (1+ i)))
        (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "sel" r) "msg"
                               (strcat "선택한 객체 " (itoa (length r)) "개 - 그중 모형 공간 등록 도곽 "
                                       (itoa (length (vl-remove-if-not '(lambda (fr) (member (nth 1 fr) r)) (ed:SDW:g S "fl")))) "장"))))
      ((= st 3)
        (if (not (ed:SDW:sr-open))
          (setq S (ed:c1:cfg-set S "msg" "도곽 등록 창은 ED_SR 에 있습니다 - ED_SR 을 먼저 불러오세요 (APPLOAD).")))
        (if (setq r (ed:SDW:load-frames S)) (setq S r) (setq S (ed:c1:cfg-set S "fl" nil))))
      ((= st 4)
        ;; LT 에는 폴더만 고르는 창이 없어 저장 창을 빌려 씀 (ESP 0.1.6 과 같음. Shell.Application 도 LT 2027 에서 nil — 사전 시험 PDFM0 11-30).
        ;; LT 2027 은 형식 "" 일 때 파일 이름 칸에 기본 이름을 넣지 않고 * 를 둬 [저장]을 받지 않음 → 0.3.9 까지 '아무 글자나 쓰고 [저장]'.
        ;; (0.3.10, 관리자 2026-11-30 '아무 문자나 입력해야 지정되는 것' — ESP 0.3.0 과 같이) 형식을 "dwg" 로 주고 기본 이름 *dirpick* 을
        ;; 넣어 둠 → 폴더로 들어가 [저장] 만 누름. 33 = 1 새 파일 + 32 덮어쓰기 경고 없음. 이름은 쓰지 않음 (폴더만 씀)
        (if (setq r (getfiled "저장 폴더 - 폴더로 들어가 [저장] 을 누르세요 (파일은 만들지 않음)"
                              (strcat (ed:SDW:basedir cfg nil) ed:SDW:*dirpick* ".dwg") "dwg" 33))
          (setq S (ed:c1:cfg-set S "cfg" (ed:c1:cfg-set cfg "dir" (vl-filename-directory r))))))
      ((= st 8)
        ;; (0.3.0) 도면 목록 창 (MD 블록) — [확인] 이면 목록을 바꾸고 대상을 도면 목록으로
        (if (setq r (ed:SDW:md-edit (ed:SDW:g S "mlst")))
          (setq S (ed:c1:cfg-set (ed:c1:cfg-set S "mlst" (cdr r)) "dtg" "l"))))))
  (setq ust (ed:c1:end ust))
  ;; (0.3.0) 여러 도면: 목록 도면을 차례로 여는 스크립트 시작 (명령이 끝난 뒤 실행됨 — ED_ESP 와 같음)
  (if scr (command "_.SCRIPT" scr))
  (princ)
)

(prompt "\n[ED] 도곽별 DWG 저장 로드 완료 - 명령: ED_SDW")
(princ)
