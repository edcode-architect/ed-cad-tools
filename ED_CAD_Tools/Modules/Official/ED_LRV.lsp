;;;@ID        ED_LRV
;;;@이름      검토용 표준 레이어로 변경
;;;@분류      Layer
;;;@명령      ED_LRV
;;;@유형      B
;;;@버전      0.3.12
;;;@기준버전  0.3.11
;;;@상태      CAD 실행 검증 (LT 2027 한글판, 관리자 화면 확인 2026-12-25)
;;;@시험CAD   AutoCAD LT 2027 한글판 (자동 시험 없음 — 로드 시험 LOAD 만)
;;;@수정자    ED CAD Tools 관리자
;;;@AI        Claude
;;;@변경      0.3.12 대화창 [취소] 단추를 [종료] 로 바꿈 (동작 같음, 관리자 요청 2026-12-25) / 0.3.11 공통 구역 설정 저장(ed:c1:cfg-save) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 '창'처럼 CP949 바이트가 우연히 올바른 UTF-8 이 되는 글자가 다음에 다른 글자로 읽혔음 ('창1' → 'â1', 깨진 글자 표시가 없어 12-10 의 다시 읽기도 걸리지 않음) → BricsCAD 일 때만 ADODB.Stream 으로 UTF-8(BOM 없음)로 씀, 공통 구역에 ed:c1:u8-save 를 더함 (AutoCAD·LT·ZWCAD·GstarCAD 동작 같음, 관리자 승인 · 대안 CAD 2026-12-22) / 0.3.10 파일 열기 - GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춰 ED 를 불러오지 못했음 → 공통 구역에 ed:c1:open 을 더해 GstarCAD 일 때만 인코딩 없이 엶 · 대화창 파일도 GstarCAD 는 인코딩 없이 · 공통 구역에 ed:c1:cmd-s 를 더함 - GstarCAD 는 (vl-catch-all-apply 'command-s …) 꼴을 '잘못된 기능' 으로 거부해 CAD 명령을 쓰는 기능이 멈췄음 · 선종류 파일 - GstarCAD 의 선종류 파일(gcadiso.lin)을 찾지 못해 선종류를 불러오지 못했음 → GstarCAD 일 때만 이 파일도 찾음 (AutoCAD·LT·ZWCAD·BricsCAD 동작 같음, 관리자 요청 · 대안 CAD 2026-12-10) / 0.3.9 공통 구역 설정 읽기(ed:c1:cfg-load) - BricsCAD 는 설정 파일을 "utf8" 을 주어도 CP949 로 써서 LT·ZWCAD 에서 한글이 깨진 글자(U+FFFD)로 읽히고 그대로 다시 저장되었음 → 깨진 글자가 보이면 인코딩 없이 다시 읽음 (UTF-8 파일은 동작 같음, 관리자 승인 · 대안 CAD 2026-12-10) / 0.3.8 공통 구역 대화창 파일 쓰기(ed:c1:dcl-write) - ZWCAD 는 대화창 파일을 한글 ANSI(CP949)로만 읽어 UTF-8 로 쓴 대화창이 깨지거나 열리지 않았음 → ZWCAD 일 때만 인코딩 없이 씀 (AutoCAD·LT·BricsCAD 동작 같음, 관리자 승인 · 대안 CAD 시험 2026-12-09) / 0.3.7 표준 선종류(HID·CEN·PHANTOM 등)가 도면에 없으면 선종류 파일(acadltiso.lin 등, BricsCAD iso.lin·default.lin)에서 불러옴, 그래도 없으면 HID → HIDDEN · CEN → CENTER 로 대신 쓰고 명령창에 알림 (2026-12-09)
;;;           0.3.6 주석·변경 기록의 사무소 호칭을 '관리자'로 바꿈 (동작 같음, 공개 준비 2026-12-04) / 0.3.5 라이선스 표시만 바꿈 - ED CAD TOOLS License 1.0 (동작 같음, 운영 정책 v1.0 2026-12-04) / 0.3.4 @상태만 CAD 실행 검증으로 (동작 같음, 관리자 2026-11-18 '지금 모두 올림') / 0.3.3 문구만 바꿈 - 화면 문구 '고르다' → '선택' 꼴 (동작 같음, 검증 1단계 Q2·Q3, 관리자 2026-11-06) / 0.3.2 그룹이 0개인 분야에서 오류 수정 — 빈 목록 상자에 선택 번호를 넣지 않음 (오류 안내에 단계 이름 추가)
;;;           0.3.1 빈 분야(추가) 선택·추가 그룹 삭제 시 창이 닫히는 오류 수정 (acad_strlsort 대신 자체 정렬, 버튼 처리 오류는 창 안에 표시)
;;;@인코딩    UTF-8
;;;@라이선스  ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 다른 사무소 도면의 레이어를 제출용 표준 레이어(전자설계도서 작성지침 레이어 목록: 공통·건축·구조)로 바꿉니다.
;;; 비슷한 여러 레이어를 표준 레이어 하나에 넣어 한꺼번에 병합합니다.
;;; 사용법 : ED_LRV → 대화창
;;;   1. 왼쪽 도면 레이어에서 여러 개 선택 (검색·도면에서 선택 가능)
;;;   2. 오른쪽 표준 레이어 하나 선택 → [넣기 >]   (잘못 넣으면 아래 목록에서 골라 [< 빼기])
;;;   3. 옮긴 객체의 특성 (기본: 모두 새 레이어 따르기 ByLayer) → [확인]
;;;   넣은 레이어의 객체(모델·배치·블록 정의·블록 속성)를 표준 레이어로 옮기고 원래 레이어를 삭제합니다.
;;;   넣지 않은 레이어는 그대로 둡니다. 도면에 있는 표준 레이어는 표준 색·선종류로 맞춥니다.
;;;   [그룹 추가] TXT2 처럼 번호를 붙이면 TXT의 색·선종류를 이어받습니다. [색 바꾸기]로 그룹 색 변경.
;;; 기억   : 표준 목록(ED_LRV_std.txt)과 배정(ED_LRV_map.txt)은 설정 폴더에 저장되어,
;;;          다음 도면에서 같은 이름의 레이어는 자동으로 미리 넣어 둡니다.
;;; 되돌리기: U 한 번으로 한 번의 변경(레이어 삭제 포함)이 되돌아갑니다.
;;; 외부참조 레이어, 0, Defpoints 는 바꿀 수 없어 목록에 없습니다.
;;;
;;; ─── AI로 이 파일을 고치는 분께 ───────────────────────────────────────────
;;;  1. [공통 구역 ed:c1]은 고치지 마세요. [기능 구역]만 고칩니다.
;;;  2. 새 함수 이름은 반드시 ed:LRV: 로 시작합니다. (다른 파일과 충돌 방지)
;;;  3. 모든 변수는 함수의 / 뒤에 지역 변수로 적습니다.
;;;  4. 머리말의 @버전을 올리고, @기준버전·@수정자·@변경을 적습니다.
;;;  5. 고정값(거리, 높이 등)은 기능 구역 맨 위 기본 설정에 모읍니다.
;;;  6. 파일은 UTF-8(BOM 없음)로 저장합니다.
;;;  7. AI에게는 이 파일과 AI_개발지침.md를 함께 주고
;;;     "AI_개발지침.md에 따라 고쳐줘"라고 요청하세요.
;;;  8. 대화창 철칙: 버튼(action_tile)에서는 값만 읽고, 도면 수정은 창이 닫힌 뒤에 합니다.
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
;;; [기능 구역] ED_LRV — 이 아래만 수정합니다
;;; ==========================================================================

;;; 기본 설정 (키 . 문자열 값)
;;;   props : none(객체 특성 그대로) / keep(보이던 모양 고정) /
;;;           bylayer(모두 새 레이어 따르기) / byblock(모두 블록 따르기)
(setq ed:LRV:*defaults* '(("props" . "bylayer") ("sort" . "std")))

;;; 표준 목록 정렬: std(지침 순서) / name(이름순) / color(색 번호순)
(setq ed:LRV:*sorts* '("std" "name" "color"))
(setq ed:LRV:*props* '("none" "keep" "bylayer" "byblock"))

;;; 표준 선종류가 도면에 없을 때 불러올 선종류 파일 (Autodesk 파일 → BricsCAD 파일 순)
(setq ed:LRV:*lin-files* (append '("acadltiso.lin" "acadlt.lin" "acadiso.lin" "acad.lin" "iso.lin" "default.lin") (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") '("gcadiso.lin" "gcad.lin"))))   ; GstarCAD 선종류 파일 (12-10, GstarCAD 만)
;;; 도면에도 선종류 파일에도 없을 때 대신 쓸 선종류 (BricsCAD 선종류 파일에는 HID·CEN 이 없음)
(setq ed:LRV:*lt-alt* '(("HID" "HIDDEN") ("CEN" "CENTER")))

;;; 기본 표준 레이어 — 전자설계도서 작성지침 2.3.4 레이어 목록 (11쪽 공통, 12쪽 건축·구조)
;;;   (이름 색번호 선종류 설명 분야)   0 레이어는 병합 대상이 아니므로 뺌
;;;   COL은 공통·구조에 모두 있어 하나로 둠. (n) 레이어는 번호 없이 하나로 통합 (번호 그룹은 [그룹 추가])
;;;   목록은 설정 폴더의 ED_LRV_std.txt 에 저장되며, 대화창의 [그룹 추가]·[그룹 삭제]·[색 바꾸기]로 고칩니다.
;;;   기본 목록을 고치면 *std-ver* 를 올립니다 → 저장된 목록에 새 레이어가 덧붙음 (사용자 추가·색 변경은 유지)
(setq ed:LRV:*std-ver* 2)
(setq ed:LRV:*std-default*
  '(("CEN" 1 "CEN"        "중심선, 축선(GRID)"                  "공통")
    ("COL" 2 "Continuous" "기둥, 콘크리트 벽체 등 구조체"       "공통,구조")
    ("WAL" 2 "Continuous" "벽돌, 블록 등 비내력벽"              "공통")
    ("FIN" 4 "Continuous" "마감선"                              "공통")
    ("HAT" 5 "Continuous" "패턴 등 각종 해치"                   "공통")
    ("HID" 4 "HID"        "숨은선 (HIDDEN LINE)"                "공통")
    ("SYM" 6 "Continuous" "심볼 (SYMBOL LINE)"                  "공통")
    ("ELE" 4 "Continuous" "입면선"                              "공통")
    ("TXT" 7 "Continuous" "문자"                                "공통")
    ("DIM" 4 "Continuous" "치수선"                              "공통")
    ("FOM" 7 "Continuous" "도면 폼"                             "공통")
    ("DWA" 2 "Continuous" "경량벽체, 경량칸막이 등"             "건축")
    ("DOR" 3 "Continuous" "문 (DOOR)"                           "건축")
    ("WIN" 3 "Continuous" "창 (WINDOW)"                         "건축")
    ("STR" 6 "Continuous" "계단, 램프, 엘리베이터, 에스컬레이터" "건축")
    ("FUR" 8 "Continuous" "가구, 화장실, 주방 (각종 내부시설물)" "건축")
    ("PAK" 7 "Continuous" "주차장 주차블럭"                     "건축")
    ("SIT" 7 "PHANTOM"    "대지 경계선"                         "건축")
    ("MAX" 7 "Continuous" "수평투영 면적 외곽선"                "건축")
    ("BEM" 2 "Continuous" "보, 거더"                            "구조")
    ("SLB" 2 "Continuous" "슬래브"                              "구조")
    ("FOT" 2 "Continuous" "기초"                                "구조")
    ("STL" 3 "Continuous" "철근 (주근, 대근, 보조대근)"         "구조")
    ("DEK" 7 "Continuous" "데크플레이트"                        "구조")))

;;; 분야 고르기 (대화창 맨 위 목록). "추가" = 사용자가 추가한 그룹
(setq ed:LRV:*fields* '("전체" "공통" "건축" "구조" "추가"))

;;; 병합할 수 없는 레이어
(setq ed:LRV:*fixed* '("0" "DEFPOINTS"))

(setq ed:LRV:*color-names*
  '((1 . "빨강") (2 . "노랑") (3 . "녹색") (4 . "하늘") (5 . "파랑")
    (6 . "보라") (7 . "검정") (8 . "회색") (9 . "밝은 회색")))

;;; 대화창 정의 — 실행할 때 임시 DCL 파일로 만들어 엽니다 (별도 .dcl 파일 없음)
(setq ed:LRV:*dcl*
  '("ed_lrv : dialog {"
    "  label = \"검토용 표준 레이어로 변경 (ED_LRV)\";"
    "  : row {"
    "    : boxed_column {"
    "      label = \"1. 도면 레이어 (여러 개: Ctrl·Shift + 클릭)\";"
    "      : row {"
    "        : edit_box { key = \"find\"; label = \"검색\"; edit_width = 14; }"
    "        : button { key = \"dofind\"; label = \"찾기\"; width = 8; }"
    "      }"
    "      : list_box { key = \"src\"; multiple_select = true; height = 24; width = 34; }"
    "      : row {"
    "        : button { key = \"pick\"; label = \"도면에서 선택\"; }"
    "        : button { key = \"none\"; label = \"선택 해제\"; }"
    "      }"
    "      : text { key = \"srccnt\"; width = 34; }"
    "    }"
    "    : column {"
    "      : spacer { height = 6; }"
    "      : button { key = \"put\"; label = \"넣기 >\"; width = 10; fixed_width = true; }"
    "      : button { key = \"back\"; label = \"< 빼기\"; width = 10; fixed_width = true; }"
    "      : spacer { height = 6; }"
    "    }"
    "    : boxed_column {"
    "      label = \"2. 표준 레이어 (하나 선택)\";"
    "      : row {"
    "        : popup_list { key = \"field\"; label = \"분야\"; width = 22; }"
    "        : popup_list { key = \"sort\"; label = \"정렬\"; width = 22; }"
    "      }"
    "      : list_box { key = \"grp\"; height = 12; width = 72; tabs = \"6 19 31 39\"; }"
    "      : row {"
    "        : edit_box { key = \"newgrp\"; label = \"새 그룹\"; edit_width = 8; }"
    "        : button { key = \"addgrp\"; label = \"그룹 추가\"; }"
    "        : button { key = \"delgrp\"; label = \"그룹 삭제\"; }"
    "        : button { key = \"color\"; label = \"색 바꾸기\"; }"
    "      }"
    "      : row {"
    "        : popup_list { key = \"ltype\"; label = \"선택한 그룹의 선종류\"; width = 40; }"
    "        : text { label = \"(목록에 없으면 LINETYPE으로 불러온 뒤 실행)\"; }"
    "      }"
    "      : text { key = \"memlabel\"; width = 72; }"
    "      : list_box { key = \"mem\"; multiple_select = true; height = 9; width = 72; }"
    "    }"
    "  }"
    "  : row {"
    "    : popup_list { key = \"props\"; label = \"3. 옮긴 객체의 특성\"; width = 52; }"
    "    : button { key = \"clear\"; label = \"배정 모두 비우기\"; }"
    "  }"
    "  : text { key = \"msg\"; width = 96; }"
    "  : text { label = \"[확인]: 넣은 레이어의 객체를 표준 레이어로 옮기고 원래 레이어를 삭제합니다. 넣지 않은 레이어는 그대로 둡니다.\"; }"
    "  : text { label = \"도면에 있는 표준 레이어는 표준 색·선종류로 맞춥니다.\"; }"
    "  : row { fixed_width = true; alignment = centered;" "    : button { key = \"accept\"; label = \"확인\"; is_default = true; width = 10; }" "    : button { key = \"cancel\"; label = \"종료\"; is_cancel = true; width = 10; }" "  }"
    "}"))

;;; ---------- 일반 보조 ----------

(defun ed:LRV:try (f args) (not (vl-catch-all-error-p (vl-catch-all-apply f args))))

(defun ed:LRV:join (lst / s)
  (setq s "")
  (foreach x lst (setq s (if (= s "") x (strcat s ", " x))))
  s
)

(defun ed:LRV:has (name lst) (member (strcase name) (mapcar 'strcase lst)))

;;; 글자열을 구분 글자로 나누기
(defun ed:LRV:split (s sep / pos out)
  (while (setq pos (vl-string-search sep s))
    (setq out (cons (substr s 1 pos) out) s (substr s (+ pos (strlen sep) 1))))
  (reverse (cons s out))
)

;;; 이름 목록 가나다순 (빈 목록이면 nil)
;;; acad_strlsort 대신 사용 — 0.3.0 시험에서 빈 분야 처리 중 acad_strlsort 사용법 오류로 창이 닫혔음
(defun ed:LRV:sort-names (lst)
  (if (and lst (listp lst))
    (vl-sort (vl-remove-if-not '(lambda (x) (= (type x) 'STR)) lst)
             '(lambda (a b) (< (strcase a) (strcase b))))))

;;; 상태 묶음 S 읽기·쓰기 (대화창 동안 값을 한 묶음으로 들고 다님)
(defun ed:LRV:g (S k) (cdr (assoc k S)))
(defun ed:LRV:p (S k v)
  (if (assoc k S) (subst (cons k v) (assoc k S) S) (append S (list (cons k v))))
)

(defun ed:LRV:color-name (c / p)
  (if (setq p (assoc c ed:LRV:*color-names*)) (cdr p) (strcat "색 " (itoa c)))
)

;;; ---------- 설정 파일: 표준 목록과 배정 기억 ----------
;;; 파일은 utf8 로 쓰고, 읽을 때는 인코딩 인자 없이 엽니다.
;;; (사용자가 메모장에서 ANSI로 저장해도 CAD가 꺼지지 않는 방식 — 지침 6장 4항)

(defun ed:LRV:read-lines (f / h ln out)
  (if (and (findfile f) (setq h (open f "r")))
    (progn
      (while (setq ln (read-line h)) (setq out (cons ln out)))
      (close h)))
  (reverse out)
)

(defun ed:LRV:write-lines (f lines / h)
  (if (setq h (ed:c1:open f "w" "utf8"))
    (progn (foreach ln lines (write-line ln h)) (close h) T))
)

;;; 표준 목록: 첫 줄 #ver=판번호, 이후 한 줄 = 이름|색번호|선종류|설명|분야
(defun ed:LRV:std-load (/ out parts c ver lines merged)
  (setq lines (ed:LRV:read-lines (ed:c1:cfg-file "ED_LRV_std")) ver 1)
  (if (and lines (wcmatch (car lines) "#ver=*"))
    (setq ver (atoi (substr (car lines) 6)) lines (cdr lines)))
  (foreach ln lines
    (setq parts (ed:LRV:split ln "|"))
    (if (and (>= (length parts) 3)
             (snvalid (vl-string-trim " " (car parts)))
             (setq c (atoi (cadr parts)))
             (> c 0) (< c 256))
      (setq out (cons (list (vl-string-trim " " (car parts)) c
                            (vl-string-trim " " (caddr parts))
                            (if (cadddr parts) (cadddr parts) "")
                            (if (nth 4 parts) (nth 4 parts) "추가"))
                      out))))
  (setq out (reverse out))
  (cond
    ((null out) ed:LRV:*std-default*)
    ((< ver ed:LRV:*std-ver*)
      ;; 기본 목록이 새로워짐: 기본 목록 순서로 다시 만들되, 저장된 색은 살리고, 사용자 추가 그룹은 뒤에 붙임
      (foreach d ed:LRV:*std-default*
        (setq c (assoc (car d) out))
        (setq merged (cons (if c (list (car d) (cadr c) (caddr d) (cadddr d) (nth 4 d)) d) merged)))
      (foreach g out
        (if (not (assoc (car g) ed:LRV:*std-default*))
          (setq merged (cons (list (car g) (cadr g) (caddr g) (cadddr g) "추가") merged))))
      (reverse merged))
    (T out))
)

(defun ed:LRV:std-save (grps)
  (ed:LRV:write-lines (ed:c1:cfg-file "ED_LRV_std")
    (cons (strcat "#ver=" (itoa ed:LRV:*std-ver*))
          (mapcar '(lambda (g) (strcat (car g) "|" (itoa (cadr g)) "|" (caddr g) "|" (cadddr g) "|" (nth 4 g))) grps)))
)

;;; 고른 분야에 보이는 그룹
(defun ed:LRV:vgrps (S / f lst so)
  (setq f (ed:LRV:g S "field") so (ed:LRV:g S "sort"))
  (setq lst (if (or (null f) (= f "전체"))
              (ed:LRV:g S "grps")
              (vl-remove-if-not '(lambda (g) (and (nth 4 g) (vl-string-search f (nth 4 g)))) (ed:LRV:g S "grps"))))
  (cond
    ((= so "name") (vl-sort lst '(lambda (a b) (< (strcase (car a)) (strcase (car b))))))
    ((= so "color") (vl-sort lst '(lambda (a b) (if (= (cadr a) (cadr b))
                                                   (< (strcase (car a)) (strcase (car b)))
                                                   (< (cadr a) (cadr b))))))
    (T lst))
)

;;; 도면에 불러온 선종류 이름 (ByLayer·ByBlock 제외, 가나다순)
(defun ed:LRV:ltypes (/ rec first nm out)
  (setq first T)
  (while (setq rec (tblnext "LTYPE" first))
    (setq first nil nm (cdr (assoc 2 rec)))
    (if (and (not (member (strcase nm) '("BYLAYER" "BYBLOCK"))) (not (wcmatch nm "*|*")))
      (setq out (cons nm out))))
  (ed:LRV:sort-names out)
)

;;; 선종류 고르기 목록: 도면 선종류 + (그룹 선종류가 도면에 없으면) "이름 (도면에 없음)"
(defun ed:LRV:lt-items (S g / lts)
  (setq lts (ed:LRV:g S "lts"))
  (if (and g (not (ed:LRV:has (caddr g) lts)))
    (append lts (list (strcat (caddr g) " (도면에 없음)")))
    lts)
)

;;; 배정 기억: 한 줄 = 도면레이어|표준레이어  → ((도면레이어대문자 . 표준) ...)
(defun ed:LRV:map-load (/ out parts)
  (foreach ln (ed:LRV:read-lines (ed:c1:cfg-file "ED_LRV_map"))
    (setq parts (ed:LRV:split ln "|"))
    (if (= (length parts) 2)
      (setq out (cons (cons (strcase (car parts)) (cadr parts)) out))))
  out
)

;;; 이번 배정을 기억에 더해서 저장 (같은 도면레이어는 새 배정으로 바꿈)
(defun ed:LRV:map-save (asg / mp)
  (setq mp (ed:LRV:map-load))
  (foreach a asg
    (setq mp (cons (cons (strcase (car a)) (cdr a))
                   (vl-remove-if '(lambda (x) (= (car x) (strcase (car a)))) mp))))
  (ed:LRV:write-lines (ed:c1:cfg-file "ED_LRV_map")
    (mapcar '(lambda (x) (strcat (car x) "|" (cdr x))) (reverse mp)))
)

;;; ---------- 도면 레이어 ----------

;;; 도면 레이어 (외부참조·0·Defpoints 제외, 가나다순)
(defun ed:LRV:layers (/ rec first nm out)
  (setq first T)
  (while (setq rec (tblnext "LAYER" first))
    (setq first nil nm (cdr (assoc 2 rec)))
    (if (and (not (wcmatch nm "*|*")) (not (member (strcase nm) ed:LRV:*fixed*)))
      (setq out (cons nm out))))
  (ed:LRV:sort-names out)
)

;;; 배정할 수 있는 레이어 = 도면 레이어 중 아직 배정 안 했고 표준 이름도 아닌 것
(defun ed:LRV:avail (S / gn asg)
  (setq gn (mapcar 'car (ed:LRV:g S "grps")) asg (mapcar 'car (ed:LRV:g S "asg")))
  (vl-remove-if '(lambda (x) (or (ed:LRV:has x gn) (ed:LRV:has x asg))) (ed:LRV:g S "all"))
)

;;; 검색: 쉼표로 나눈 글자 중 하나라도 이름에 들어 있으면 보임
(defun ed:LRV:filter (lst txt / terms out)
  (setq terms (vl-remove "" (mapcar '(lambda (x) (vl-string-trim " " x))
                                    (ed:LRV:split (strcase txt) ","))))
  (if (null terms)
    lst
    (progn
      (foreach nm lst
        (if (vl-some '(lambda (t1) (vl-string-search t1 (strcase nm))) terms)
          (setq out (cons nm out))))
      (reverse out)))
)

(defun ed:LRV:shown (S) (ed:LRV:filter (ed:LRV:avail S) (ed:LRV:g S "find")))

;;; 지금 고른 표준 그룹 이름
(defun ed:LRV:cur-grp (S / g)
  (if (and (ed:LRV:vgrps S) (eq (type (ed:LRV:g S "gi")) 'INT) (>= (ed:LRV:g S "gi") 0)
           (setq g (nth (ed:LRV:g S "gi") (ed:LRV:vgrps S))))
    (car g))
)

;;; 그룹에 넣은 레이어 (가나다순)
(defun ed:LRV:members (S gname / out)
  (foreach a (ed:LRV:g S "asg")
    (if (and gname (= (strcase (cdr a)) (strcase gname))) (setq out (cons (car a) out))))
  (ed:LRV:sort-names out)
)

;;; ---------- 대화창 표시 (action_tile 안에서 불러도 되는 것: 타일 값만 바꿈) ----------

(defun ed:LRV:idx (tile / v)
  (setq v (get_tile tile))
  (if (and v (/= v "")) (read (strcat "(" v ")")))
)

(setq ed:LRV:*step* "")   ; 화면 그리기 단계 이름 — 오류 안내에 함께 보여 줌

;;; 빈 목록 상자에는 set_tile 하지 않음
;;;   (LT 2027: 항목이 0개인 list_box에 set_tile 하면 "consp nil/0" 오류로 추정 — 0.2.0~0.3.1의 창 닫힘 원인)
(defun ed:LRV:set-list (key items val)
  (start_list key) (mapcar 'add_list items) (end_list)
  (if (and items val) (set_tile key val))
)

(defun ed:LRV:render (S / shown sel i idxs gname mem vis g gi lti)
  ;; 1. 도면 레이어 목록
  (setq ed:LRV:*step* "src")
  (setq shown (ed:LRV:shown S) sel (ed:LRV:g S "sel"))
  (setq i 0 idxs "")
  (foreach nm shown
    (if (ed:LRV:has nm sel) (setq idxs (strcat idxs (if (= idxs "") "" " ") (itoa i))))
    (setq i (1+ i)))
  (ed:LRV:set-list "src" shown idxs)
  (set_tile "srccnt" (strcat "배정 안 된 레이어 " (itoa (length (ed:LRV:avail S)))
                             "개 / 선택 " (itoa (length sel)) "개"))
  ;; 2. 표준 그룹 목록: 이름 · 색 · 넣은 개수 · 설명
  (setq ed:LRV:*step* "field")
  (set_tile "field" (itoa (cond ((vl-position (ed:LRV:g S "field") ed:LRV:*fields*)) (T 0))))
  (set_tile "sort" (itoa (cond ((vl-position (ed:LRV:g S "sort") ed:LRV:*sorts*)) (T 0))))
  (setq ed:LRV:*step* "grp")
  (setq vis (ed:LRV:vgrps S) gi (ed:LRV:g S "gi"))
  (if (not (and (eq (type gi) 'INT) (>= gi 0) (< gi (length vis)))) (setq gi 0))
  (ed:LRV:set-list "grp"
    (mapcar '(lambda (x) (strcat (car x) "\t" (itoa (cadr x)) " " (ed:LRV:color-name (cadr x))
                                 "\t" (caddr x)
                                 "\t← " (itoa (length (ed:LRV:members S (car x)))) "개\t" (cadddr x)))
            vis)
    (itoa gi))
  ;; 선종류 고르기: 고른 그룹의 선종류를 표시 (그룹이 없으면 표시만 하고 고르지 않음)
  (setq ed:LRV:*step* "ltype")
  (setq g (if vis (nth gi vis)) lti (ed:LRV:lt-items S g))
  (ed:LRV:set-list "ltype" lti
    (if g (itoa (cond ((vl-position (strcase (caddr g)) (mapcar 'strcase (ed:LRV:g S "lts"))))
                      (T (1- (length lti)))))))
  ;; 3. 고른 그룹에 넣은 레이어
  (setq ed:LRV:*step* "mem")
  (setq gname (ed:LRV:cur-grp S) mem (ed:LRV:members S gname))
  (set_tile "memlabel" (if gname (strcat "[" gname "]에 넣은 레이어 " (itoa (length mem)) "개")
                                 "선택한 그룹 없음"))
  (ed:LRV:set-list "mem" mem nil)
  (setq ed:LRV:*step* "")
  S
)

;;; 도면 레이어 목록 선택 → S의 sel (보이는 항목만 바꾸고 숨은 항목 선택은 유지)
(defun ed:LRV:read-sel (S / shown idx sel i)
  (setq shown (ed:LRV:shown S) idx (ed:LRV:idx "src") sel (ed:LRV:g S "sel") i 0)
  (foreach nm shown
    (if (member i idx)
      (if (not (ed:LRV:has nm sel)) (setq sel (append sel (list nm))))
      (setq sel (vl-remove-if '(lambda (x) (= (strcase x) (strcase nm))) sel)))
    (setq i (1+ i)))
  (ed:LRV:p S "sel" sel)
)

;;; 레이어들을 그룹에 넣기 (이미 다른 그룹에 있으면 옮김)
(defun ed:LRV:assign (S names gname / asg)
  (setq asg (ed:LRV:g S "asg"))
  (foreach nm names
    (setq asg (append (vl-remove-if '(lambda (a) (= (strcase (car a)) (strcase nm))) asg)
                      (list (cons nm gname)))))
  (ed:LRV:p S "asg" asg)
)

;;; 새 그룹: 이름이 기존 그룹 + 숫자(TXT2 등)면 그 그룹의 색·선종류를 이어받음
(defun ed:LRV:new-group (S name / grps base g)
  (setq grps (ed:LRV:g S "grps") base name)
  (while (and (> (strlen base) 1) (wcmatch (substr base (strlen base)) "#"))
    (setq base (substr base 1 (1- (strlen base)))))
  (setq g (assoc (strcase base) (mapcar '(lambda (x) (cons (strcase (car x)) x)) grps)))
  (if (and g (/= (strcase base) (strcase name)))
    (list name (cadr (cdr g)) (caddr (cdr g)) (strcat (cadddr (cdr g)) " (" name ")") (nth 4 (cdr g)))
    (list name 7 "Continuous" "(추가한 그룹)" "추가"))
)

;;; 버튼 하나의 처리 → 새 S (도면은 고치지 않음 — 대화창 철칙)
;;; 버튼 처리 감싸기: 처리 중 오류가 나도 창이 닫히지 않고 안내 칸에 오류를 보여 줌
(defun ed:LRV:on (key S / r)
  (setq ed:LRV:*step* "")
  (setq r (vl-catch-all-apply 'ed:LRV:on1 (list key S)))
  (if (vl-catch-all-error-p r)
    (progn
      (set_tile "msg" (strcat "내부 오류 (" key (if (/= ed:LRV:*step* "") (strcat "/" ed:LRV:*step*) "") "): " (vl-catch-all-error-message r)
                              " — 이 문구를 관리자에게 알려 주세요."))
      S)
    r)
)

(defun ed:LRV:on1 (key S / grps vis gname mem idx name c gi g)
  ;; 목록의 현재 선택을 먼저 읽어 둠 (다른 버튼을 눌러도 고른 레이어가 풀리지 않게)
  (if (not (member key '("none" "clear"))) (setq S (ed:LRV:read-sel S)))
  (setq grps (ed:LRV:g S "grps") vis (ed:LRV:vgrps S) S (ed:LRV:p S "msg" ""))
  (cond
    ((= key "src") (setq S (ed:LRV:read-sel S)))
    ((= key "find")
      (setq S (ed:LRV:read-sel S) S (ed:LRV:p S "find" (get_tile "find"))))
    ((= key "none") (setq S (ed:LRV:p S "sel" nil)))
    ((= key "grp") (setq S (ed:LRV:p S "gi" (atoi (get_tile "grp")))))
    ((= key "field")
      (setq S (ed:LRV:p S "field" (nth (atoi (get_tile "field")) ed:LRV:*fields*))
            S (ed:LRV:p S "gi" 0))
      (if (null (ed:LRV:vgrps S))
        (setq S (ed:LRV:p S "msg" (strcat "[" (ed:LRV:g S "field") "] 분야에는 그룹이 없습니다. [그룹 추가]로 만들 수 있습니다.")))))
    ((= key "sort")
      (setq gname (ed:LRV:cur-grp S)
            S (ed:LRV:p S "sort" (nth (atoi (get_tile "sort")) ed:LRV:*sorts*)))
      ;; 정렬이 바뀌어도 고른 그룹은 그대로
      (setq S (ed:LRV:p S "gi" (cond ((vl-position gname (mapcar 'car (ed:LRV:vgrps S)))) (T 0)))))
    ((= key "ltype")
      (setq gi (ed:LRV:g S "gi") g (nth gi vis) idx (atoi (get_tile "ltype")))
      (if (and g (< idx (length (ed:LRV:g S "lts"))))
        (setq S (ed:LRV:p S "grps" (subst (list (car g) (cadr g) (nth idx (ed:LRV:g S "lts")) (cadddr g) (nth 4 g)) g grps))
              S (ed:LRV:p S "msg" (strcat "[" (car g) "] 선종류: " (nth idx (ed:LRV:g S "lts")))))))
    ((= key "put")
      (setq S (ed:LRV:read-sel S) gname (ed:LRV:cur-grp S))
      (cond
        ((null (ed:LRV:g S "sel")) (setq S (ed:LRV:p S "msg" "왼쪽 목록에서 넣을 레이어를 선택하세요.")))
        ((null gname) (setq S (ed:LRV:p S "msg" "오른쪽에서 표준 레이어를 하나 선택하세요.")))
        (T (setq S (ed:LRV:assign S (ed:LRV:g S "sel") gname)
                 S (ed:LRV:p S "sel" nil)))))
    ((= key "back")
      (setq gname (ed:LRV:cur-grp S) mem (ed:LRV:members S gname) idx (ed:LRV:idx "mem"))
      (if (null idx)
        (setq S (ed:LRV:p S "msg" "아래 목록에서 뺄 레이어를 선택하세요."))
        (setq S (ed:LRV:p S "asg"
                  (vl-remove-if '(lambda (a) (ed:LRV:has (car a) (mapcar '(lambda (i) (nth i mem)) idx)))
                                (ed:LRV:g S "asg"))))))
    ((= key "addgrp")
      (setq name (vl-string-trim " " (strcase (get_tile "newgrp"))))
      (cond
        ((= name "") (setq S (ed:LRV:p S "msg" "새 그룹 칸에 이름을 적으세요. 예: TXT2")))
        ((not (snvalid name)) (setq S (ed:LRV:p S "msg" "레이어 이름으로 쓸 수 없는 글자가 들어 있습니다.")))
        ((ed:LRV:has name (mapcar 'car grps)) (setq S (ed:LRV:p S "msg" (strcat "[" name "] 그룹은 이미 있습니다."))))
        (T
          (setq g (ed:LRV:new-group S name)
                S (ed:LRV:p S "grps" (append grps (list g)))
                S (ed:LRV:p S "field" "전체")
                S (ed:LRV:p S "gi" (cond ((vl-position name (mapcar 'car (ed:LRV:vgrps S)))) (T 0)))
                S (ed:LRV:p S "msg" (strcat "[" name "] 그룹을 추가했습니다 (색 " (itoa (cadr g)) ", 선종류 " (caddr g) ")")))
          (set_tile "newgrp" ""))))
    ((= key "delgrp")
      (setq gname (ed:LRV:cur-grp S) gi (ed:LRV:g S "gi"))
      (cond
        ((<= (length grps) 1) (setq S (ed:LRV:p S "msg" "그룹은 하나 이상 있어야 합니다.")))
        ((null gname) (setq S (ed:LRV:p S "msg" "뺄 그룹을 선택하세요.")))
        (T
          (setq S (ed:LRV:p S "asg" (vl-remove-if '(lambda (a) (= (strcase (cdr a)) (strcase gname))) (ed:LRV:g S "asg")))
                S (ed:LRV:p S "grps" (vl-remove (nth gi vis) grps))
                S (ed:LRV:p S "gi" (max 0 (1- gi)))
                S (ed:LRV:p S "msg" (strcat "[" gname "] 그룹을 목록에서 뺐습니다 (도면의 레이어는 그대로)."))))))
    ((= key "color")
      (setq gi (ed:LRV:g S "gi") g (nth gi vis))
      (if (and g (setq c (acad_colordlg (cadr g) nil)))
        (setq S (ed:LRV:p S "grps" (subst (list (car g) c (caddr g) (cadddr g) (nth 4 g)) g grps)))))
    ((= key "clear") (setq S (ed:LRV:p S "asg" nil) S (ed:LRV:p S "sel" nil)))
    ((= key "props")
      (setq S (ed:LRV:p S "props" (nth (atoi (get_tile "props")) ed:LRV:*props*)))))
  (ed:LRV:render S)
  (set_tile "msg" (ed:LRV:g S "msg"))
  S
)

;;; [확인] 전 검사 — 문제가 있으면 안내 문구, 없으면 nil
;;; 넣은 레이어가 없어도 [확인] 가능 — 그룹·색·선종류 변경을 저장하고 도면의 표준 레이어 속성만 맞춤
(defun ed:LRV:check (S) nil)

;;; 도면에서 선택: 고른 객체들의 레이어 (배정 가능한 것만)
(defun ed:LRV:pick-layers (S / ss i nm av out)
  (setq av (ed:LRV:avail S))
  (ed:c1:say (strcat "[ED_LRV] [" (ed:LRV:cur-grp S) "]에 넣을 레이어의 객체를 선택하세요 (Enter = 창으로 돌아가기)"))
  (if (setq ss (ssget))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq nm (cdr (assoc 8 (entget (ssname ss i)))) i (1+ i))
        (if (and (ed:LRV:has nm av) (not (ed:LRV:has nm out)))
          (setq out (append out (list nm)))))))
  out
)

;;; ---------- 대화창 ----------
;;; 돌려주는 값: (list 상태 S)  상태 1=확인, 0=취소
(defun ed:LRV:dialog (S / id st again added err)
  (setq again T st 0)
  (setq ed:LRV:*tmp* (ed:c1:dcl-write ed:LRV:*dcl*))
  (if (null ed:LRV:*tmp*)
    (progn (ed:c1:say "[ED_LRV] 대화창 파일을 만들 수 없습니다.") (setq again nil)))
  (while again
    (setq id (load_dialog ed:LRV:*tmp*))
    (if (or (< id 0) (not (new_dialog "ed_lrv" id)))
      (progn
        (if (>= id 0) (unload_dialog id))
        (ed:c1:say "[ED_LRV] 대화창을 열 수 없습니다.")
        (setq again nil st 0))
      (progn
        (set_tile "find" (ed:LRV:g S "find"))
        (start_list "field") (mapcar 'add_list ed:LRV:*fields*) (end_list)
        (start_list "sort") (mapcar 'add_list '("지침 순서" "이름순" "색 번호순")) (end_list)
        (start_list "props")
        (mapcar 'add_list '("객체 특성 그대로 (레이어만 바꿈)" "보이던 모양 고정"
                            "모두 새 레이어 따르기 (ByLayer)" "모두 블록 따르기 (ByBlock)"))
        (end_list)
        (set_tile "props" (itoa (cond ((vl-position (ed:LRV:g S "props") ed:LRV:*props*)) (T 2))))
        (ed:LRV:render S)
        (set_tile "msg" (ed:LRV:g S "msg"))
        ;; 버튼에서는 값만 읽고 바꾼다 (도면 수정 금지 — 대화창 철칙)
        (foreach k '("src" "find" "none" "grp" "field" "sort" "ltype" "put" "back" "addgrp" "delgrp" "color" "clear" "props")
          (action_tile k (strcat "(setq S (ed:LRV:on \"" k "\" S))")))
        (action_tile "dofind" "(setq S (ed:LRV:on \"find\" S))")
        (action_tile "pick" "(setq S (ed:LRV:read-sel S)) (if (ed:LRV:cur-grp S) (done_dialog 2) (set_tile \"msg\" \"오른쪽에서 넣을 표준 레이어를 먼저 선택하세요.\"))")
        (action_tile "accept"
          "(setq S (ed:LRV:read-sel S) err (ed:LRV:check S)) (if err (set_tile \"msg\" err) (done_dialog 1))")
        (action_tile "cancel" "(done_dialog 0)")
        (setq st (start_dialog))
        (unload_dialog id)
        (if (= st 2)
          ;; 창이 닫힌 뒤 도면에서 선택 → 고른 그룹에 넣고 같은 값으로 창 다시 열기
          (progn
            (setq added (ed:LRV:pick-layers S))
            (if added
              (setq S (ed:LRV:assign S added (ed:LRV:cur-grp S))
                    S (ed:LRV:p S "msg" (strcat "[" (ed:LRV:cur-grp S) "]에 넣음: " (ed:LRV:join added))))
              (setq S (ed:LRV:p S "msg" "넣을 수 있는 레이어를 선택하지 않았습니다."))))
          (setq again nil)))))
  (setq ed:LRV:*tmp* (ed:c1:dcl-delete ed:LRV:*tmp*))
  (list st S)
)

;;; ---------- 적용 (창이 닫힌 뒤 실행) ----------

;;; [호환 구역] 레이어 잠금 — entmod 방식 (LT 2027 진단 T1)
(defun ed:LRV:locked-p (name / e)
  (and (setq e (tblobjname "LAYER" name)) (= 4 (logand 4 (cdr (assoc 70 (entget e))))))
)
(defun ed:LRV:lock-set (name on / e ed fl)
  (if (setq e (tblobjname "LAYER" name))
    (progn
      (setq ed (entget e) fl (cdr (assoc 70 ed))
            fl (if on (logior fl 4) (logand fl (~ 4))))
      (if (entmod (subst (cons 70 fl) (assoc 70 ed) ed)) T)))
)

;;; 레이어의 색·트루컬러·선종류·선가중치 (보이던 모양 고정용)
(defun ed:LRV:layer-props (name / ed)
  (setq ed (entget (tblobjname "LAYER" name)))
  (list (abs (cdr (assoc 62 ed))) (cdr (assoc 420 ed)) (cdr (assoc 6 ed)) (cdr (assoc 370 ed)))
)

;;; [호환 구역] 객체·레이어 색 (색 번호: 0=ByBlock, 256=ByLayer)
(defun ed:LRV:set-color-idx (o idx / c)
  (ed:LRV:try '(lambda () (setq c (vla-get-TrueColor o)) (vla-put-ColorIndex c idx) (vla-put-TrueColor o c)) nil)
)
(defun ed:LRV:set-color-rgb (o tc / c)
  (ed:LRV:try '(lambda ()
                 (setq c (vla-get-TrueColor o))
                 (vla-SetRGB c (lsh tc -16) (logand (lsh tc -8) 255) (logand tc 255))
                 (vla-put-TrueColor o c))
              nil)
)

;;; 객체 하나를 target 으로 옮기고 특성 처리 (ED_LMG 방식 + ByBlock). 성공하면 T
(defun ed:LRV:move-obj (o target mode lp / ok)
  (setq ok (ed:LRV:try 'vla-put-Layer (list o target)))
  (if ok
    (cond
      ((= mode "keep")
        (if (= (vla-get-ColorMethod (vla-get-TrueColor o)) 192)
          (if (cadr lp) (ed:LRV:set-color-rgb o (cadr lp)) (ed:LRV:set-color-idx o (car lp))))
        (if (= (strcase (vla-get-Linetype o)) "BYLAYER")
          (ed:LRV:try 'vla-put-Linetype (list o (caddr lp))))
        (if (= (vla-get-Lineweight o) -1)
          (ed:LRV:try 'vla-put-Lineweight (list o (nth 3 lp)))))
      ((= mode "bylayer")
        (ed:LRV:set-color-idx o 256)
        (ed:LRV:try 'vla-put-Linetype (list o "ByLayer"))
        (ed:LRV:try 'vla-put-Lineweight (list o -1))
        (ed:LRV:try 'vla-put-EntityTransparency (list o "ByLayer")))
      ((= mode "byblock")
        (ed:LRV:set-color-idx o 0)
        (ed:LRV:try 'vla-put-Linetype (list o "ByBlock"))
        (ed:LRV:try 'vla-put-Lineweight (list o -2))
        (ed:LRV:try 'vla-put-EntityTransparency (list o "ByBlock")))))
  ok
)

;;; 선종류 nm 을 도면에 있게 함: nm 을 도면 → 선종류 파일에서 찾고, 없으면 대신 쓸 이름(*lt-alt*)으로 같은 순서
;;;   돌려주는 값: 쓸 선종류 이름 / nil (모두 못 찾음)
(defun ed:LRV:ltype (nm / lts r)
  (setq lts (vla-get-Linetypes (vla-get-ActiveDocument (vlax-get-acad-object))))
  (foreach n (if (and (= (type nm) 'STR) (/= nm "")) (cons nm (cdr (assoc (strcase nm) ed:LRV:*lt-alt*))))
    (if (null r)
      (progn
        (foreach f ed:LRV:*lin-files*
          (if (and (not (tblsearch "LTYPE" n)) (findfile f))
            (vl-catch-all-apply 'vla-Load (list lts n f))))
        (if (tblsearch "LTYPE" n) (setq r n)))))
  r
)

;;; 표준 레이어 만들기(없을 때)와 표준 색·선종류 맞추기
;;;   돌려주는 값: nil (그대로 맞춤) / 선종류 이름 (못 찾아 못 맞춤) / ("HID" . "HIDDEN") (대신 쓴 선종류)
(defun ed:LRV:prepare-std (layers g create / lay lt r)
  (if (and create (not (tblsearch "LAYER" (car g))))
    (ed:LRV:try 'vla-Add (list layers (car g))))
  (if (tblsearch "LAYER" (car g))
    (progn
      (setq lay (vla-item layers (car g)))
      (ed:LRV:set-color-idx lay (cadr g))
      (if (setq lt (ed:LRV:ltype (caddr g)))
        (progn
          (ed:LRV:try 'vla-put-Linetype (list lay lt))
          (if (/= (strcase lt) (strcase (caddr g))) (setq r (cons (strcase (caddr g)) lt))))
        (setq r (caddr g)))))
  r
)

;;; 적용: 넣은 레이어의 객체를 표준 레이어로 옮기고 원래 레이어 삭제
(defun ed:LRV:apply (S / doc layers mode asg grps tmap usel lps wasl tlocks moved fail
                         nm o cnt lt-miss lt-sub deleted delfail cur tgt r used aligned)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object))
        layers (vla-get-Layers doc)
        mode (ed:LRV:g S "props")
        asg (ed:LRV:g S "asg")
        grps (ed:LRV:g S "grps")
        moved 0 fail 0 aligned 0)
  ;; 1. 표준 레이어 준비: 넣은 레이어가 있는 그룹은 만들고, 도면에 있는 표준 레이어는 모두 표준값으로 맞춤
  (setq used (mapcar 'strcase (mapcar 'cdr asg)))
  (foreach g grps
    (if (or (member (strcase (car g)) used) (tblsearch "LAYER" (car g)))
      (progn
        (setq aligned (1+ aligned))
        (if (setq r (ed:LRV:prepare-std layers g (member (strcase (car g)) used)))
          (if (= (type r) 'STR)
            (if (not (member r lt-miss)) (setq lt-miss (cons r lt-miss)))
            (if (not (member (setq r (strcat (car r) " → " (cdr r))) lt-sub)) (setq lt-sub (cons r lt-sub))))))))
  ;; 2. 옮길 표: 원래 레이어(대문자) → 표준 레이어 실제 이름
  (foreach a asg
    (if (tblsearch "LAYER" (car a))
      (setq tmap (cons (cons (strcase (car a)) (cdr (assoc 2 (tblsearch "LAYER" (cdr a))))) tmap)
            lps (cons (cons (strcase (car a)) (ed:LRV:layer-props (car a))) lps))))
  (setq usel (mapcar 'car tmap))
  ;; 3. 잠긴 레이어는 잠깐 풂 (원래 레이어·표준 레이어)
  (foreach a asg
    (if (ed:LRV:locked-p (car a)) (progn (setq wasl (cons (strcase (car a)) wasl)) (ed:LRV:lock-set (car a) nil)))
    (if (and (ed:LRV:locked-p (cdr a)) (not (member (strcase (cdr a)) tlocks)))
      (progn (setq tlocks (cons (strcase (cdr a)) tlocks)) (ed:LRV:lock-set (cdr a) nil))))
  ;; 4. 모든 블록(모델·배치·블록 정의, 외부참조 제외)과 블록 속성의 객체 옮기기
  (vlax-for b (vla-get-Blocks doc)
    (if (eq (vla-get-IsXRef b) :vlax-false)
      (vlax-for o b
        (setq nm (strcase (vla-get-Layer o)))
        (if (setq tgt (cdr (assoc nm tmap)))
          (if (ed:LRV:move-obj o tgt mode (cdr (assoc nm lps))) (setq moved (1+ moved)) (setq fail (1+ fail))))
        (if (and (= (vla-get-ObjectName o) "AcDbBlockReference")
                 (eq (vla-get-HasAttributes o) :vlax-true))
          (foreach a (vlax-invoke o 'GetAttributes)
            (setq nm (strcase (vla-get-Layer a)))
            (if (setq tgt (cdr (assoc nm tmap)))
              (if (ed:LRV:move-obj a tgt mode (cdr (assoc nm lps))) (setq moved (1+ moved)) (setq fail (1+ fail)))))))))
  ;; 5. 현재 레이어가 옮긴 레이어면 그 표준 레이어로 (setvar 대신 vla — ed:c1:end 가 되돌리지 않도록)
  (setq cur (strcase (getvar "CLAYER")))
  (if (setq tgt (cdr (assoc cur tmap)))
    (if (ed:LRV:try 'vla-put-ActiveLayer (list doc (vla-item layers tgt)))
      (ed:c1:say (strcat "[ED_LRV] 현재 레이어를 [" tgt "]로 바꿨습니다"))))
  ;; 6. 원래 레이어 삭제 (못 지우면 잠겨 있던 레이어는 다시 잠금)
  (foreach a asg
    (setq r (vl-catch-all-apply 'vla-item (list layers (car a))))
    (if (and (not (vl-catch-all-error-p r)) (ed:LRV:try 'vla-Delete (list r)))
      (setq deleted (cons (car a) deleted))
      (progn
        (setq delfail (cons (car a) delfail))
        (if (member (strcase (car a)) wasl) (ed:LRV:lock-set (car a) T)))))
  (foreach t1 tlocks (ed:LRV:lock-set t1 T))
  ;; 7. 다시 그리기와 결과
  (vl-catch-all-apply 'vla-Regen (list doc acActiveViewport))
  (foreach g grps
    (setq cnt (vl-remove-if-not '(lambda (a) (= (strcase (cdr a)) (strcase (car g)))) asg))
    (if cnt
      (ed:c1:say (strcat "[ED_LRV] " (car g) " ← " (ed:LRV:join (ed:LRV:sort-names (mapcar 'car cnt)))))))
  (if asg
    (ed:c1:say (strcat "[ED_LRV] 옮긴 객체 " (itoa moved) " / 옮기지 못한 객체 " (itoa fail)
                       " / 삭제한 레이어 " (itoa (length deleted))))
    (ed:c1:say "[ED_LRV] 넣은 레이어가 없어 병합은 하지 않았습니다. 표준 목록(그룹·색·선종류)을 저장했습니다."))
  (ed:c1:say (strcat "[ED_LRV] 도면의 표준 레이어 " (itoa aligned) "개를 표준 색·선종류로 맞췄습니다"))
  (if delfail
    (ed:c1:say (strcat "[ED_LRV] 삭제하지 못한 레이어: " (ed:LRV:join delfail) " (다른 곳에서 쓰이는 중 — 객체는 옮겨졌습니다)")))
  (if lt-sub
    (ed:c1:say (strcat "[ED_LRV] 도면과 선종류 파일에 없어 대신 쓴 선종류: " (ed:LRV:join (reverse lt-sub)))))
  (if lt-miss
    (ed:c1:say (strcat "[ED_LRV] 도면과 선종류 파일에 없는 선종류: " (ed:LRV:join lt-miss)
                       " → 해당 표준 레이어의 선종류는 바꾸지 못했습니다. 선종류를 불러온 뒤 다시 실행하세요.")))
  (princ)
)

;;; 처음 상태: 표준 목록 + 기억된 배정 자동 적용
(defun ed:LRV:init-state (cfg / S mp auto gnames)
  (setq S (list (cons "grps" (ed:LRV:std-load)) (cons "asg" nil) (cons "sel" nil)
                (cons "find" "") (cons "gi" 0) (cons "msg" "") (cons "field" "전체")
                (cons "sort" (ed:c1:cfg-get cfg "sort")) (cons "lts" (ed:LRV:ltypes))
                (cons "all" (ed:LRV:layers)) (cons "props" (ed:c1:cfg-get cfg "props"))))
  (setq mp (ed:LRV:map-load) gnames (mapcar 'car (ed:LRV:g S "grps")))
  (foreach nm (ed:LRV:avail S)
    (if (and (assoc (strcase nm) mp) (ed:LRV:has (cdr (assoc (strcase nm) mp)) gnames))
      (setq auto (cons (cons nm (cdr (assoc (strcase nm) mp))) auto))))
  (if auto
    (setq S (ed:LRV:p S "asg" (reverse auto))
          S (ed:LRV:p S "msg" (strcat "기억된 배정 " (itoa (length auto)) "개를 미리 넣었습니다. 확인 후 필요 없는 것은 [< 빼기].")))
    )
  S
)

;;; 명령
(defun c:ED_LRV (/ *error* st cfg res S)
  (defun *error* (msg)
    (setq ed:LRV:*tmp* (ed:c1:dcl-delete ed:LRV:*tmp*))
    (setq st (ed:c1:end st))
    (if (not (ed:c1:cancel-p msg)) (ed:c1:say (strcat "[ED_LRV] 오류: " msg)))
    (princ))
  (setq cfg (ed:c1:cfg-load "ED_LRV" ed:LRV:*defaults*)
        S (ed:LRV:init-state cfg)
        res (ed:LRV:dialog S)
        S (cadr res))
  (if (= (car res) 1)
    (progn
      (setq cfg (ed:c1:cfg-set cfg "props" (ed:LRV:g S "props"))
            cfg (ed:c1:cfg-set cfg "sort" (ed:LRV:g S "sort")))
      (ed:c1:cfg-save "ED_LRV" cfg)
      (ed:LRV:std-save (ed:LRV:g S "grps"))
      (ed:LRV:map-save (ed:LRV:g S "asg"))
      (setq st (ed:c1:begin '("CMDECHO")))
      (setvar "CMDECHO" 0)
      (ed:LRV:apply S)
      (setq st (ed:c1:end st))))
  (princ)
)

(prompt "\n[ED] 검토용 표준 레이어로 변경 로드 완료 — 명령: ED_LRV")
(princ)
