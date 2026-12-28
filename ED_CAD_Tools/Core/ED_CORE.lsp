;;; ==========================================================================
;;; ED CAD Tools Core v0.1.10 (0.1.10: 판 올림 — 0.1.9 뒤 새 명령 LOA·KAT·HJN·SAR·BOV (기능 155 → 160개), 보완한 명령 9개 (DCN·LSE·CUL·TRT·RCP·BT·TRN·TN·KCH), 대화창 단추 이름 정리(종료·닫기), 새 판 알림 (2026-12-25) / 0.1.9: 판 올림 — 0.1.8 뒤 고친 명령 12개 (WDR·BW·WFL·RCP·KCH·TAB·EDN 등), 그림을 넣은 사용설명서(PDF) (2026-12-24) / 0.1.8: 판 올림 — 0.1.7 뒤 새 명령 LWK·GRD·WFL·TRN·DPS (기능 150 → 155개), BricsCAD 설정 한글 저장 고침 (2026-12-22) / 0.1.7: 판 올림 — 0.1.6 뒤 새 명령 PTD·PKS·WDR·ELD·PLD·SID (기능 144 → 150개), BricsCAD 메뉴 맞추기 (2026-12-11) / 0.1.6: 판 올림 — 설치·제거·갱신 파일 AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD 공용, 대안 CAD 에서는 HK 를 등록하지 않음 (2026-12-10) / 0.1.5: 판 올림 — 설치·갱신 파일 AutoCAD·AutoCAD LT 공용, AutoCAD 시험판 확인 (2026-12-05) / 0.1.4: 판 올림 — ED CAD TOOLS License 1.0·설치 사용 조건 확인·ESP·SDW CAD 실행 검증·주석 호칭 정리 (2026-12-04) / 0.1.3: 판 올림 — 11-24 뒤 ESP PDF 병합·M2F 거리 맞춤·도곽 공통 SH 0.2.2·CUL·MJN 반영 (2026-12-01) / 0.1.2: 판 올림 — 11-19 뒤 기능 132개 → 137개 설치본, 메뉴 순서 정리 (2026-11-24) / 0.1.1: 판 올림 — 11-14 뒤 기능 118개 → 132개 설치본 (2026-11-19) / 0.1.0: 판 확정 — 0.1.1-BETA 를 정식 0.1.0 으로 (2026-11-14) / 0.1.1: GA CAD Tools 에서 ED CAD Tools 로 이름 바꿈, 사무실 내부용 — 2026-11-11 / 0.1.0: 배포판 0.1.0 으로 판 번호 새로 시작, 옛 0.4.3 — 2026-11-09) — 머리말 자동 등록 로더 (ANSI 파일 사전 검사: 파일 크기 방식)
;;; 파일 형식 : UTF-8 (BOM 없음), CRLF
;;; 라이선스  : ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 하는 일
;;;  1. Modules/Official, Modules/Community 폴더의 .lsp 파일 머리말(;;;@키 값)을
;;;     읽어 기능을 자동 등록한다. 등록부 파일을 편집할 필요가 없다.
;;;  2. 같은 명령이 두 곳에 있으면 버전이 높은 쪽을 쓴다 (같으면 공식판).
;;;  3. 기존 v0.3 등록부(Registry/*.psv)도 호환용으로 읽는다.
;;;  4. 명령창 직접 실행용 자동 로드(autoload)를 등록한다.
;;;  5. 기능 선택창(대화창 내장), 진단(ED_DIAG)을 제공한다.
;;;  6. 머리말에 ;;;@시작 예 가 있는 Official 모듈은 시작할 때 바로 로드한다 (2026-11-07).
;;;     Community 모듈은 @시작 을 적어도 시작할 때 로드하지 않는다 (명령을 칠 때만).
;;;  7. 새 판 알림(Core/ED_VERSION.lsp)을 읽는다 — 사용자가 동의한 경우에만 하루 한 번 확인 (2026-12-24).
;;; 이 파일은 관리자만 수정한다.
;;; ==========================================================================

(vl-load-com)

(setq ed:*version* "0.1.10")
(setq ed:*categories* '("Architecture" "Modify" "Text" "Dimension" "Layer" "Block" "Sheet" "Quantity" "Data" "Utility"))
(setq ed:*category-labels*
  '(("All" . "전체") ("Architecture" . "건축도면") ("Modify" . "그리기·수정")
    ("Text" . "문자·속성") ("Dimension" . "치수·주석") ("Layer" . "레이어·화면")
    ("Block" . "블록·참조") ("Sheet" . "도곽·출력") ("Quantity" . "조회·산출")
    ("Data" . "데이터·표") ("Utility" . "정리·유틸")))
;;; 플랫폼 명령의 표시용 별칭 (실제 별칭은 PGP 파일에서 관리자가 배정)
(setq ed:*command-aliases*
  '(("ED_TOOLS" . "EDT") ("ED_MANAGER" . "EDM") ("ED_LIST" . "EDL")
    ("ED_ARCH" . "EDA") ("ED_MODIFY" . "GMO") ("ED_TEXT" . "EDX") ("ED_DIM" . "EDD")
    ("ED_LAYER" . "EDY") ("ED_BLOCK" . "EDB") ("ED_SHEET" . "EDS") ("ED_QTY" . "EDQ")
    ("ED_DATA" . "EDE") ("ED_UTIL" . "EDU") ("ED_RELOAD" . "EDR") ("ED_DIAG" . "EDG")
    ("ED_SETUP_STATUS" . "EDV") ("ED_MENU_HELP" . "EDH")))

;;; 등록부 행 형식 (10칸)
;;;  0 ID  1 이름  2 분류  3 상대경로  4 명령  5 배포(official/community)
;;;  6 버전  7 설명  8 상태  9 유형(A/B)
(setq ed:*registry* nil)
(setq ed:*skipped* nil)    ; (파일 이유)
(setq ed:*shadowed* nil)   ; (명령 버전 경로 이유)
(setq ed:*startup* nil)    ; @시작 예 인 Official 모듈의 명령 (시작할 때 로드)
;;; AutoCAD·AutoCAD LT 에서만 쓰는 기능 (0.1.6, 관리자 결정 2026-12-09·10)
;;;  BricsCAD·ZWCAD·GstarCAD 는 한글 자판으로 친 명령을 '알 수 없는 명령' 으로 끝내 ED_HK 가 받지 못함 → 그 CAD 에서는 등록하지 않음
(setq ed:*autodesk-only* '("ED_HK"))
(setq ed:*cad-excluded* nil) ; (파일 이유) — 이 CAD 에서 쓰지 않아 등록하지 않은 기능 (ED_DIAG 에 표시, '제외' 개수에는 넣지 않음)
(defun ed:autodesk-p () (wcmatch (strcase (getvar "PRODUCT")) "AUTOCAD*"))

;;; ---------- 문자열·표시 보조 ----------
(defun ed:split (s delimiter / i n token result c)
  (setq i 1 n (strlen s) token "" result nil)
  (while (<= i n)
    (setq c (substr s i 1))
    (if (= c delimiter)
      (setq result (cons token result) token "")
      (setq token (strcat token c)))
    (setq i (1+ i)))
  (reverse (cons token result))
)

(defun ed:trim (s) (vl-string-trim " \t" s))

(defun ed:category-label (value / pair)
  (setq pair (assoc value ed:*category-labels*))
  (if pair (cdr pair) value)
)

(defun ed:distribution-label (value)
  (cond ((= value "official") "공식") ((= value "community") "사용자") (T value))
)

(defun ed:command-alias (value / pair)
  (setq pair (assoc value ed:*command-aliases*))
  (if pair (cdr pair) "")
)

(defun ed:module-label (row / alias)
  (setq alias (ed:command-alias (nth 4 row)))
  (strcat (nth 1 row) "   " (if (= alias "") (nth 4 row) (strcat (nth 4 row) " (" alias ")")))
)

(defun ed:ascii-command-p (value / i n c ok)
  (setq i 1 n (strlen value) ok (and (> n 3) (= "ED_" (substr value 1 3))))
  (while (and ok (<= i n))
    (setq c (ascii (substr value i 1)))
    (if (not (or (and (>= c 65) (<= c 90)) (and (>= c 48) (<= c 57)) (= c 95)))
      (setq ok nil))
    (setq i (1+ i)))
  ok
)

;;; 버전 비교: a가 b보다 높으면 T  ("1.10.0" > "1.9.2")
(defun ed:ver-list (v) (mapcar 'atoi (ed:split (if (and v (/= v "")) v "0") ".")))
(defun ed:ver> (a b / la lb x y r)
  (setq la (ed:ver-list a) lb (ed:ver-list b) r nil)
  (while (and (null r) (or la lb))
    (setq x (if la (car la) 0) y (if lb (car lb) 0))
    (cond ((> x y) (setq r 'GT)) ((< x y) (setq r 'LT)))
    (setq la (cdr la) lb (cdr lb)))
  (= r 'GT)
)

;;; ---------- 설치 직후 자동 시작 확인 (v0.4.3) ----------
;;; ED_INSTALL이 ED_AUTOSTART_PENDING에 설치 경로를 적어 둔다.
;;; 설치 도우미 밖에서(= CAD 시작 시 시작하기 세트로) 처음 로드되면 확인 문구를 내고 지운다.
;;; 시작 파일(ED_BOOTSTRAP)이 이전 버전이어도 이 코어를 부르므로 함께 동작한다.
(defun ed:autostart-check (/ pend)
  (setq pend (getenv "ED_AUTOSTART_PENDING"))
  (if (and (not ed:*installing*) pend (/= pend "") ed:*root*
           (= (strcase (ed:normalize-path pend)) (strcase (ed:normalize-path ed:*root*))))
    (progn
      (setenv "ED_AUTOSTART_PENDING" "")
      (setenv "ED_AUTOSTART_OK" ed:*root*)
      (prompt "\n[ED Tools] 자동 시작 확인 완료 — 설치가 끝났습니다. 기능 선택: ED_TOOLS")))
  nil
)

;;; ---------- 인코딩 사전 검사 ----------
;;; ANSI(CP949)로 저장된 파일을 "utf8"로 읽은 뒤 문자열 함수를 쓰면 CAD가 강제 종료된다.
;;; (LT 2027 한글판, 2026-10-27 확인) 그래서 먼저 기본 방식으로 읽어 판별한다.
;;; 기본 방식은 UTF-8 파일도 올바르게 읽으므로(실측) 글자 종류로는 구분할 수 없다.
;;; → 파일 크기로 판별: 영문 1바이트, 그 밖의 글자는 ANSI에서 2바이트(UTF-8은 한글 3바이트).
;;;   읽은 글자로 계산한 "ANSI일 때의 크기"가 실제 파일 크기와 정확히 같으면 ANSI.
;;;   (줄바꿈 CRLF/LF, 마지막 줄바꿈 유무 모두 허용. 시험 파일 64개 전부 정확)
(defun ed:ansi-file-p (path / h ln nl na an sz hit)
  (setq nl 0 na 0 an 0 hit nil sz (vl-file-size path))
  (if (and sz (setq h (open path "r")))
    (progn
      (while (setq ln (read-line h))
        (setq nl (1+ nl))
        (foreach c (vl-string->list ln)
          (if (< c 128)
            (setq an (1+ an))
            (setq an (+ an 2) na (1+ na)))))
      (close h)))
  (if (> na 0)
    (foreach e (list nl (* 2 nl) (1- nl) (- (* 2 nl) 2))
      (if (= sz (+ an e)) (setq hit T))))
  hit
)

;;; GstarCAD 는 open 에 인코딩 인자를 주면 '인수가 너무 많음' 으로 멈춤 → GstarCAD 일 때만 인코딩 없이 엶 (기능 파일 ed:c1:open 과 같음, 관리자 승인 2026-12-10). 그 밖 CAD 는 그대로
(defun ed:open-enc (path mode enc)
  (if (wcmatch (strcase (getvar "PRODUCT")) "GSTARCAD*") (open path mode) (open path mode enc))
)

;;; ---------- 머리말 읽기 ----------
;;; 파일 앞 60줄에서 ;;;@키 값 을 읽어 ((키 . 값) ...) 로 돌려준다
(defun ed:read-header (path / h ln n out pos key)
  (setq n 0 out nil)
  (if (setq h (ed:open-enc path "r" "utf8"))
    (progn
      (while (and (< n 60) (setq ln (read-line h)))
        (setq n (1+ n))
        (if (and (> (strlen ln) 4) (= (substr ln 1 4) ";;;@"))
          (progn
            (setq ln (vl-string-translate "\t" " " (substr ln 5)))
            (setq pos (vl-string-search " " ln))
            (if pos
              (setq key (substr ln 1 pos) ln (ed:trim (substr ln (1+ pos))))
              (setq key (ed:trim ln) ln ""))
            (if (not (assoc key out)) (setq out (cons (cons key ln) out))))))
      (close h)))
  out
)

(defun ed:hget (hdr key / p) (if (setq p (assoc key hdr)) (cdr p) ""))

;;; 머리말 → 등록부 행. 문제가 있으면 (nil . 이유)
(defun ed:header-row (hdr rel dist / id cmd cat typ)
  (setq id (ed:hget hdr "ID") cmd (strcase (ed:hget hdr "명령"))
        cat (ed:hget hdr "분류") typ (strcase (ed:hget hdr "유형")))
  (cond
    ((null hdr) (cons nil "머리말(;;;@) 없음"))
    ((= id "") (cons nil "@ID 없음"))
    ((not (ed:ascii-command-p cmd)) (cons nil (strcat "@명령 형식 오류: " cmd " (ED_ + 영문 대문자·숫자·_)")))
    ((not (member cat ed:*categories*)) (cons nil (strcat "@분류 값 오류: " cat)))
    (T (list id
             (if (= (ed:hget hdr "이름") "") id (ed:hget hdr "이름"))
             cat rel cmd dist
             (if (= (ed:hget hdr "버전") "") "0" (ed:hget hdr "버전"))
             (ed:hget hdr "변경")
             (ed:hget hdr "상태")
             (if (member typ '("A" "B")) typ "-"))))
)

;;; ---------- 등록 ----------
(defun ed:find-cmd (cmd / found)
  (foreach r ed:*registry* (if (= (nth 4 r) cmd) (setq found r)))
  found
)

;;; 새 행을 등록부에 넣는다. 같은 명령이 있으면 버전 높은 쪽 (같으면 먼저 등록된 공식판)
(defun ed:add-row (row / old)
  (setq old (ed:find-cmd (nth 4 row)))
  (cond
    ((null old) (setq ed:*registry* (cons row ed:*registry*)))
    ((ed:ver> (nth 6 row) (nth 6 old))
      (setq ed:*shadowed* (cons (list (nth 4 old) (nth 6 old) (nth 3 old) "더 높은 버전으로 대체됨") ed:*shadowed*))
      (setq ed:*registry* (subst row old ed:*registry*)))
    (T
      (setq ed:*shadowed* (cons (list (nth 4 row) (nth 6 row) (nth 3 row) "같거나 낮은 버전이라 사용 안 함") ed:*shadowed*))))
)

(defun ed:scan-folder (rel dist / dir files f path hdr res)
  (setq dir (ed:join-path ed:*root* rel))
  (setq files (vl-directory-files dir "*.lsp" 1))
  (foreach f (if files (acad_strlsort files) nil)
    (setq path (ed:join-path dir f))
    (if (ed:ansi-file-p path)
      (setq hdr nil res (cons nil "UTF-8 아님 (ANSI로 저장됨) → 메모장 '다른 이름으로 저장'에서 UTF-8로 저장"))
      (setq hdr (ed:read-header path)
            res (ed:header-row hdr (strcat rel "/" f) dist)))
    (cond
      ((and (car res) (member (strcase (car res)) ed:*autodesk-only*) (not (ed:autodesk-p)))
        (setq ed:*cad-excluded* (cons (list (strcat rel "/" f) "AutoCAD·AutoCAD LT 전용 — 이 CAD 에서는 쓰지 않음") ed:*cad-excluded*)))
      ((car res)
        (ed:add-row res)
        (if (and (= dist "official") (= (ed:hget hdr "시작") "예"))
          (setq ed:*startup* (cons (nth 4 res) ed:*startup*))))
      (T (setq ed:*skipped* (cons (list (strcat rel "/" f) (cdr res)) ed:*skipped*)))))
)

;;; v0.3 등록부(PSV) 호환: 머리말 등록에 없는 명령만 추가
(defun ed:read-legacy-psv (rel / path h line row)
  (setq path (ed:join-path ed:*root* rel))
  (if (and (findfile path) (setq h (ed:open-enc path "r" "utf8")))
    (progn
      (while (setq line (read-line h))
        (if (and (> (strlen line) 1) (/= (substr line 1 1) "#"))
          (progn
            (setq row (ed:split line "|"))
            (if (and (= (length row) 8)
                     (member (nth 2 row) ed:*categories*)
                     (ed:ascii-command-p (nth 4 row))
                     (= (substr (nth 3 row) 1 8) "Modules/")
                     (not (vl-string-search ".." (nth 3 row)))
                     (not (ed:find-cmd (nth 4 row))))
              (setq ed:*registry* (cons (append row (list "(v0.3 등록부)" "-")) ed:*registry*))))))
      (close h)))
)

(defun ed:register-command-loaders (/ row path ok)
  (foreach row ed:*registry*
    (setq path (ed:join-path ed:*root* (nth 3 row)))
    (if (findfile path)
      (if (vl-catch-all-error-p (vl-catch-all-apply 'autoload (list path (list (nth 4 row)))))
        (setq ed:*skipped* (cons (list (nth 3 row) "자동 로드 등록 실패") ed:*skipped*)))
      (setq ed:*skipped* (cons (list (nth 3 row) "파일 없음") ed:*skipped*))))
)

(defun ed:reload-registry ()
  (setq ed:*registry* nil ed:*skipped* nil ed:*shadowed* nil ed:*startup* nil ed:*cad-excluded* nil)
  (ed:scan-folder "Modules/Official" "official")
  (ed:scan-folder "Modules/Community" "community")
  (ed:read-legacy-psv "Registry/ED_User_Modules.psv")
  (setq ed:*registry* (vl-sort ed:*registry* '(lambda (a b) (< (nth 1 a) (nth 1 b)))))
  (ed:register-command-loaders)
  (length ed:*registry*)
)

(defun ed:count-dist (dist / n)
  (setq n 0)
  (foreach r ed:*registry* (if (= (nth 5 r) dist) (setq n (1+ n))))
  n
)

(defun ed:summary ()
  (strcat "기능 " (itoa (length ed:*registry*)) "개 (공식 " (itoa (ed:count-dist "official"))
          " / 사용자 " (itoa (ed:count-dist "community")) ")"
          (if ed:*skipped* (strcat ", 제외 " (itoa (length ed:*skipped*)) "개 → ED_DIAG") ""))
)

;;; ---------- 기능 선택창 (대화창 내장) ----------
(setq ed:*launcher-dcl*
  '("ed_launcher : dialog {"
    "  label = \"ED CAD Tools | 기능 선택\";"
    "  : column {"
    "    : text { label = \"분류를 고르거나 한글 이름·명령어로 검색하세요.\"; }"
    "    : row {"
    "      : popup_list { key = \"category\"; label = \"분류\"; width = 30; }"
    "      : edit_box { key = \"search\"; label = \"검색\"; width = 35; edit_width = 22; }"
    "    }"
    "    : list_box { key = \"modules\"; label = \"사용 가능한 기능\"; width = 76; height = 16; allow_accept = true; }"
    "    : text { key = \"detail\"; label = \"\"; width = 76; }"
    "  }"
    "  ok_cancel;"
    "}"))

(defun ed:dcl-temp (lines / path h)
  (setq path (vl-filename-mktemp "ed_core_" nil ".dcl"))
  ;; ZWCAD 는 DCL 을 한글 ANSI(CP949)로만 읽음 → ZWCAD 일 때만 인코딩 없이 씀 (기능 파일 ed:c1:dcl-write 와 같음, 관리자 승인 2026-12-09). 그 밖 CAD 는 그대로
  ;; GstarCAD 도 인코딩 없이 (인코딩 인자를 받지 않음, 관리자 승인 2026-12-10)
  (if (setq h (if (wcmatch (strcase (getvar "PRODUCT")) "ZWCAD*,GSTARCAD*") (open path "w") (open path "w" "utf8-bom")))
    (progn (foreach ln lines (write-line ln h)) (close h) path))
)

(defun ed:module-matches (row category query / s)
  (setq s (strcase (strcat (nth 1 row) " " (ed:category-label (nth 2 row)) " "
                           (ed:command-alias (nth 4 row)) " " (nth 4 row) " " (nth 7 row))))
  (and (or (= category "All") (= (nth 2 row) category))
       (or (= query "") (vl-string-search (strcase query) s)))
)

(defun ed:ui-fill (/ row n)
  (setq ed:*ui-visible* nil n 0)
  (start_list "modules")
  (foreach row ed:*registry*
    (if (ed:module-matches row ed:*ui-category* ed:*ui-search*)
      (progn
        (setq ed:*ui-visible* (cons row ed:*ui-visible*))
        (add_list (ed:module-label row))
        (setq n (1+ n)))))
  (end_list)
  (setq ed:*ui-visible* (reverse ed:*ui-visible*))
  (if (> n 0)
    (progn (set_tile "modules" "0") (ed:ui-show-detail "0"))
    (set_tile "detail" "검색 결과가 없습니다."))
)

(defun ed:ui-show-detail (index / row)
  (setq row (nth (atoi index) ed:*ui-visible*))
  (set_tile "detail"
    (if row
      (strcat (ed:category-label (nth 2 row)) " | " (ed:distribution-label (nth 5 row))
              " | v" (nth 6 row) " | " (nth 9 row) "형 | " (nth 8 row))
      ""))
)

(defun ed:ui-category-change (index)
  (setq ed:*ui-category* (nth (atoi index) (cons "All" ed:*categories*)))
  (ed:ui-fill)
)

(defun ed:ui-search-change (value)
  (setq ed:*ui-search* value)
  (ed:ui-fill)
)

(defun ed:ui-accept ()
  (setq ed:*ui-picked* (nth (atoi (get_tile "modules")) ed:*ui-visible*))
  (if ed:*ui-picked* (done_dialog 1) (set_tile "detail" "먼저 기능을 고르세요."))
)

(defun ed:browser (category / path id retval idx)
  (setq ed:*ui-picked* nil ed:*ui-search* "")
  (setq ed:*ui-category* (if (member category ed:*categories*) category "All"))
  (setq path (ed:dcl-temp ed:*launcher-dcl*))
  (setq id (if path (load_dialog path) -1))
  (if (and (>= id 0) (new_dialog "ed_launcher" id))
    (progn
      (start_list "category")
      (foreach c (cons "All" ed:*categories*) (add_list (ed:category-label c)))
      (end_list)
      (setq idx (vl-position ed:*ui-category* (cons "All" ed:*categories*)))
      (set_tile "category" (itoa (if idx idx 0)))
      (ed:ui-fill)
      (action_tile "category" "(ed:ui-category-change $value)")
      (action_tile "search" "(ed:ui-search-change $value)")
      (action_tile "modules" "(if (= $reason 4) (ed:ui-accept) (ed:ui-show-detail $value))")
      (action_tile "accept" "(ed:ui-accept)")
      (action_tile "cancel" "(done_dialog 0)")
      (setq retval (start_dialog))
      (unload_dialog id))
    (progn
      (if (>= id 0) (unload_dialog id))
      (prompt "\n[ED Tools] 기능 선택창을 열 수 없습니다. ED_LIST를 입력하세요.")))
  (if (and path (findfile path)) (vl-file-delete path))
  ;; 창이 완전히 닫힌 뒤 실행한다 (대화창 철칙)
  (if (= retval 1) (ed:launch ed:*ui-picked*))
  (princ)
)

;;; 기능 실행: 기능 자신의 *error* 처리가 작동하도록 catch로 감싸지 않고 직접 호출한다
(defun ed:launch (row / path sym r)
  (cond
    ((null row) (prompt "\n[ED Tools] 선택한 기능이 없습니다."))
    ((not (findfile (setq path (ed:join-path ed:*root* (nth 3 row)))))
      (prompt (strcat "\n[ED Tools] 기능 파일이 없습니다: " path)))
    (T
      (setq r (vl-catch-all-apply 'load (list path)))
      (if (vl-catch-all-error-p r)
        (prompt (strcat "\n[ED Tools] 파일 로드 실패: " (vl-catch-all-error-message r)))
        (progn
          (setq sym (read (strcat "c:" (nth 4 row))))
          (if (and (boundp sym) (eval sym))
            (apply sym nil)
            (prompt (strcat "\n[ED Tools] 파일에 명령 " (nth 4 row) " 이 정의되어 있지 않습니다.")))))))
  (princ)
)

;;; ---------- 시작할 때 로드 (@시작 예, Official 만) ----------
;;; 같은 명령을 Community 가 더 높은 버전으로 덮었으면 시작 로드를 하지 않는다 (명령을 칠 때 그 파일이 로드됨)
(defun ed:startup-load (/ cmd row r)
  (foreach cmd (reverse ed:*startup*)
    (setq row (ed:find-cmd cmd))
    (if (and row (= (nth 5 row) "official"))
      (progn
        (setq r (vl-catch-all-apply 'load (list (ed:join-path ed:*root* (nth 3 row)))))
        (if (vl-catch-all-error-p r)
          (prompt (strcat "\n[ED Tools] 시작 기능 로드 실패 (" cmd "): " (vl-catch-all-error-message r)))))))
  nil
)

;;; ---------- 새 판 알림 (2026-12-24) ----------
;;; 파일이 없거나 오류가 나도 ED 시작을 막지 않는다
(defun ed:version-load (/ f r)
  (setq f (ed:join-path ed:*root* "Core/ED_VERSION.lsp"))
  (if (findfile f)
    (progn
      (setq r (vl-catch-all-apply 'load (list f)))
      (if (not (vl-catch-all-error-p r)) (setq r (vl-catch-all-apply 'ed:ver:startup nil)))
      (if (vl-catch-all-error-p r)
        (prompt (strcat "\n[ED Tools] 새 판 알림을 쓸 수 없습니다: " (vl-catch-all-error-message r))))))
  nil
)

(defun ed:core-init ()
  (ed:reload-registry)
  (ed:startup-load)
  (prompt (strcat "\n[ED CAD Tools " ed:*version* "] " (ed:summary) "  기능 선택: ED_TOOLS"))
  (ed:autostart-check)
  (ed:version-load)
  (princ)
)

;;; ---------- 명령 ----------
(defun ed:getvar-safe (name / r)
  (setq r (vl-catch-all-apply 'getvar (list name)))
  (cond ((vl-catch-all-error-p r) "(없음)") ((null r) "(nil)") (T (vl-princ-to-string r)))
)

(defun c:ED_DIAG (/ r ls)
  (prompt "\n==================== ED 진단 ====================")
  (prompt (strcat "\n버전: " ed:*version*))
  (prompt (strcat "\nCAD: " (ed:getvar-safe "PROGRAM") " / " (ed:getvar-safe "ACADVER")))
  (setq ls (ed:getvar-safe "LISPSYS"))
  (prompt (strcat "\nLISPSYS: " ls (if (= ls "1") "  (정상)" "  ※ 1이 아니면 한글 리습이 깨질 수 있습니다")))
  (prompt (strcat "\n설치 경로: " ed:*root*))
  (prompt (strcat "\n등록: " (ed:summary)))
  (if c:ED_VERSION (prompt (strcat "\n새 판 알림: " (if (ed:ver:on-p) "켜짐" "꺼짐") " (바꾸기: ED_VERSION)")))
  (prompt "\n--- 등록된 기능 (명령 | 버전 | 배포 | 유형 | 상태 | 파일) ---")
  (foreach r ed:*registry*
    (prompt (strcat "\n" (nth 4 r) " | v" (nth 6 r) " | " (ed:distribution-label (nth 5 r))
                    " | " (nth 9 r) " | " (nth 8 r) " | " (nth 3 r))))
  (if ed:*shadowed*
    (progn
      (prompt "\n--- 같은 명령이 여러 개 (사용 안 하는 쪽) ---")
      (foreach r ed:*shadowed*
        (prompt (strcat "\n" (car r) " v" (cadr r) " | " (caddr r) " | " (cadddr r))))))
  (if ed:*skipped*
    (progn
      (prompt "\n--- 등록에서 제외된 파일 (이유) ---")
      (foreach r ed:*skipped* (prompt (strcat "\n" (car r) " → " (cadr r))))))
  (if ed:*cad-excluded*
    (progn
      (prompt "\n--- 이 CAD 에서 쓰지 않는 기능 (이유) ---")
      (foreach r ed:*cad-excluded* (prompt (strcat "\n" (car r) " → " (cadr r))))))
  (prompt "\n==================================================")
  (princ)
)

(defun c:ED_MANAGER (/ dir r)
  (setq dir (ed:join-path ed:*root* "Modules/Community"))
  (prompt "\n[ED 기능 관리] v0.4부터 등록부 편집이 필요 없습니다.")
  (prompt "\n  기능 추가: 새 .lsp 파일을 아래 폴더에 넣고 ED_RELOAD")
  (prompt "\n  기능 제거: 폴더에서 파일을 빼고 ED_RELOAD")
  (prompt (strcat "\n  사용자 기능 폴더: " dir))
  (setq r (vl-catch-all-apply 'startapp (list "explorer" (strcat "\"" (vl-string-translate "/" "\\" dir) "\""))))
  (if (vl-catch-all-error-p r) (prompt "\n  (폴더를 자동으로 열지 못했습니다. 위 경로를 직접 여세요.)"))
  (princ)
)

(defun c:ED_TOOLS () (ed:browser "All"))
(defun c:ED_LIST (/ r)
  (foreach r ed:*registry*
    (prompt (strcat "\n" (ed:category-label (nth 2 r)) " / " (ed:module-label r))))
  (prompt (strcat "\n" (ed:summary)))
  (princ)
)
(defun c:ED_RELOAD ()
  (ed:reload-registry)
  (ed:startup-load)
  (prompt (strcat "\n[ED Tools] 다시 읽음: " (ed:summary)))
  (princ)
)
(defun c:ED_ARCH () (ed:browser "Architecture"))
(defun c:ED_MODIFY () (ed:browser "Modify"))
(defun c:ED_TEXT () (ed:browser "Text"))
(defun c:ED_DIM () (ed:browser "Dimension"))
(defun c:ED_LAYER () (ed:browser "Layer"))
(defun c:ED_BLOCK () (ed:browser "Block"))
(defun c:ED_SHEET () (ed:browser "Sheet"))
(defun c:ED_QTY () (ed:browser "Quantity"))
(defun c:ED_DATA () (ed:browser "Data"))
(defun c:ED_UTIL () (ed:browser "Utility"))
(princ)
