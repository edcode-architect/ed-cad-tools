;;; ==========================================================================
;;; ED CAD Tools v0.1.10 - 설치 도우미 (0.1.10: 판 올림 — 0.1.9 뒤 새 명령 LOA·KAT·HJN·SAR·BOV (기능 155 → 160개), 보완한 명령 9개 (DCN·LSE·CUL·TRT·RCP·BT·TRN·TN·KCH), 대화창 단추 이름 정리(종료·닫기), 새 판 알림 (2026-12-25) / 0.1.9: 판 올림 — 0.1.8 뒤 고친 명령 12개 (WDR·BW·WFL·RCP·KCH·TAB·EDN 등), 그림을 넣은 사용설명서(PDF) (2026-12-24) / 0.1.8: 판 올림 — 0.1.7 뒤 새 명령 LWK·GRD·WFL·TRN·DPS (기능 150 → 155개), BricsCAD 설정 한글 저장 고침 (2026-12-22) / 0.1.7: 판 올림 — 0.1.6 뒤 새 명령 PTD·PKS·WDR·ELD·PLD·SID (기능 144 → 150개), BricsCAD 메뉴 맞추기 (2026-12-11) / 0.1.6: 판 올림 — 설치·제거·갱신 파일 AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD 공용, 대안 CAD 에서는 HK 를 등록하지 않음 (2026-12-10) / 0.1.5: 판 올림 — 설치·갱신 파일 AutoCAD·AutoCAD LT 공용, AutoCAD 시험판 확인 (2026-12-05) / 0.1.4: 판 올림 — ED CAD TOOLS License 1.0·설치 사용 조건 확인·ESP·SDW CAD 실행 검증·주석 호칭 정리 (2026-12-04) / 0.1.3: 판 올림 — 11-24 뒤 ESP PDF 병합·M2F 거리 맞춤·도곽 공통 SH 0.2.2·CUL·MJN 반영 (2026-12-01) / 0.1.2: 판 올림 — 11-19 뒤 기능 132개 → 137개 설치본, 메뉴 순서 정리 (2026-11-24) / 0.1.1: 판 올림 — 11-14 뒤 기능 118개 → 132개 설치본 (2026-11-19) / 0.1.0: 판 확정 — 0.1.1-BETA 를 정식 0.1.0 으로 (2026-11-14) / 0.1.1: 이름 바꿈 GA→ED, 2026-11-11 / 0.1.0: 판 번호 새로 시작, 2026-11-09 / 옛 0.4.4: ⑤ 메뉴 단계 / 0.4.3 수정 1: APPLOAD 호출 오류) (UTF-8, ED CAD TOOLS License 1.0)
;;; 사용법 : 이 파일을 CAD 도면 위로 끌어다 놓으면 바로 설치가 시작됩니다.
;;;          (또는 APPLOAD로 로드. 다시 실행하려면 명령 ED_INSTALL)
;;; 하는 일 : 1) 설치 폴더 찾기 → 2) 설치 경로 기억(ED_TOOLS_HOME) → 3) 시작 파일 로드
;;;          4) 이전 버전의 사용자 기능(Modules\Community) 복사 (물어본 뒤)
;;;          5) 신뢰할 수 있는 위치 점검 → 6) 시작하기 세트 등록 안내
;;;          7) ED 메뉴 넣기 (물어본 뒤에만 — 옛 ED 메뉴 EDCADTOOLS 는 내리고 Menu\ED_CAD_Tools.cuix 를 CUILOAD, v0.4.4)
;;;          8) 시작하기 세트 등록 화면 열기 → 다음 CAD 시작 때 자동 시작이 됐는지 확인
;;; 하지 않는 일 : PGP, CAD 주 사용자화 파일(acadlt.cuix) 수정, Windows 레지스트리 직접 수정,
;;;          시작하기 세트 자동 등록, 신뢰할 수 있는 위치 자동 변경
;;; ==========================================================================
(vl-load-com)

(setq ed:inst:*version* "0.1.10")

(defun ed:inst:say (s) (prompt (strcat "\n" s)))

;;; 경로를 / 로 통일하고 끝의 / 를 없앤다
(defun ed:inst:norm (value / i out c)
  (setq i 1 out "")
  (if (= (type value) 'STR)
    (while (<= i (strlen value))
      (setq c (substr value i 1))
      (setq out (strcat out (if (= c "\\") "/" c)))
      (setq i (1+ i))))
  (while (and (> (strlen out) 3) (= (substr out (strlen out) 1) "/"))
    (setq out (substr out 1 (1- (strlen out)))))
  out
)

(defun ed:inst:win (path) (vl-string-translate "/" "\\" path))

(defun ed:inst:valid-root (folder / f)
  (setq f (ed:inst:norm folder))
  (and (> (strlen f) 3)
       (or (= (substr f 2 2) ":/") (= (substr f 1 2) "//"))
       (findfile (strcat f "/ED_BOOTSTRAP.lsp"))
       (findfile (strcat f "/Core/ED_CORE.lsp"))
       (findfile (strcat f "/Core/ED_MENU_HELP.lsp"))
       (vl-file-directory-p (strcat f "/Modules")))
)

;;; Core/ED_CORE.lsp 에서 (setq ed:*version* "...") 값을 읽는다
;;; 인코딩 인자 없이 연다 (ANSI 파일이어도 CAD가 꺼지지 않는 방식)
(defun ed:inst:version (root / h ln pos ver key)
  (setq ver "?" key "(setq ed:*version* \"")
  (if (setq h (open (strcat root "/Core/ED_CORE.lsp") "r"))
    (progn
      (while (and (= ver "?") (setq ln (read-line h)))
        (if (setq pos (vl-string-search key ln))
          (progn
            (setq ln (substr ln (+ pos (strlen key) 1)))
            (if (setq pos (vl-string-search "\"" ln))
              (setq ver (substr ln 1 pos))))))
      (close h)))
  ver
)

;;; 설치 폴더 후보 찾기: 저장된 경로, C:\ED_CAD_Tools, 바탕 화면·다운로드·문서·C:\ 아래
;;; ED_CAD_Tools 로 시작하는 폴더와 그 바로 아래 폴더(압축 풀기 이중 폴더)
(defun ed:inst:candidates (/ home bases out add b d sub)
  (setq out nil home (getenv "USERPROFILE"))
  (defun add (p / n)
    (setq n (ed:inst:norm p))
    (if (and (ed:inst:valid-root n)
             (not (member (strcase n) (mapcar 'strcase out))))
      (setq out (append out (list n)))))
  (if (getenv "ED_TOOLS_HOME") (add (getenv "ED_TOOLS_HOME")))
  (add "C:/ED_CAD_Tools")
  (setq bases (list "C:"))
  (if home
    (setq bases (append bases
                  (mapcar '(lambda (s) (strcat (ed:inst:norm home) "/" s))
                          '("Desktop" "Downloads" "Documents" "OneDrive/Desktop" "OneDrive/바탕 화면" "OneDrive/Documents")))))
  (foreach b bases
    (if (vl-file-directory-p (strcat b "/"))
      (foreach d (vl-directory-files (strcat b "/") "ED_CAD_Tools*" -1)
        (add (strcat b "/" d))
        (foreach sub (vl-remove-if '(lambda (x) (member x '("." "..")))
                       (vl-directory-files (strcat b "/" d) "*" -1))
          (add (strcat b "/" d "/" sub))))))
  out
)

;;; 신뢰할 수 있는 위치 점검: 'ALL(하위 폴더 포함) / 'TOP(최상위만) / nil
(defun ed:inst:trusted (root / tp r pos item res)
  (setq r (vl-catch-all-apply 'getvar '("TRUSTEDPATHS")) res nil)
  (if (and (= (type r) 'STR) (/= r ""))
    (progn
      (setq tp (strcat r ";"))
      (while (setq pos (vl-string-search ";" tp))
        (setq item (strcase (ed:inst:norm (substr tp 1 pos))) tp (substr tp (+ pos 2)))
        (cond
          ((and (> (strlen item) 4) (= (substr item (- (strlen item) 3)) "/..."))
            (setq item (substr item 1 (- (strlen item) 4)))
            (if (= (substr (strcase root) 1 (strlen item)) item) (setq res 'ALL)))
          ((and (= item (strcase root)) (null res)) (setq res 'TOP))))))
  res
)

;;; 이전 버전 Modules/Community 의 .lsp 중 새 폴더에 없는 것 복사
(defun ed:inst:copy-community (old new / src dst files todo n f)
  (setq src (strcat old "/Modules/Community") dst (strcat new "/Modules/Community") n 0)
  (setq files (if (vl-file-directory-p src) (vl-directory-files src "*.lsp" 1)))
  (setq todo (vl-remove-if '(lambda (f) (findfile (strcat dst "/" f))) files))
  (if todo
    (progn
      (ed:inst:say (strcat "[ED 설치] 이전 버전의 사용자 기능 " (itoa (length todo)) "개가 새 폴더에 없습니다:"))
      (foreach f todo (ed:inst:say (strcat "           " f)))
      (initget "Y N")
      (if (/= (getkword "\n[ED 설치] 새 폴더로 복사할까요? [예(Y)/아니오(N)] <예>: ") "N")
        (progn
          (vl-mkdir dst)
          (foreach f todo
            (if (vl-file-copy (strcat src "/" f) (strcat dst "/" f)) (setq n (1+ n))))
          (ed:inst:say (strcat "[ED 설치] " (itoa n) "개 복사했습니다. (원본은 그대로 둡니다)"))))))
  n
)

;;; 설치 폴더 고르기
(defun ed:inst:choose (/ cands keys i kw pick root sel)
  (setq cands (ed:inst:candidates) root nil)
  (cond
    ((null cands)
      (ed:inst:say "[ED 설치] 설치 폴더를 자동으로 찾지 못했습니다. 압축을 푼 폴더의 ED_BOOTSTRAP.lsp를 선택하세요."))
    ((= (length cands) 1)
      (ed:inst:say (strcat "[ED 설치] 찾은 폴더: " (ed:inst:win (car cands))
                           "  (버전 " (ed:inst:version (car cands)) ")"))
      (initget "Y O X")
      (setq kw (getkword "\n[ED 설치] 이 폴더로 설치할까요? [예(Y)/다른 폴더(O)/취소(X)] <예>: "))
      (cond ((or (null kw) (= kw "Y")) (setq root (car cands)))
            ((= kw "X") (setq root 'CANCEL))))
    (T
      (ed:inst:say "[ED 설치] 설치 폴더를 여러 개 찾았습니다:")
      (setq i 0 keys "")
      (foreach c cands
        (if (< i 8)
          (progn
            (ed:inst:say (strcat "   " (chr (+ 65 i)) ") " (ed:inst:win c) "  (버전 " (ed:inst:version c) ")"))
            (setq keys (strcat keys (chr (+ 65 i)) " ") i (1+ i)))))
      (initget (strcat keys "O X"))
      (setq kw (getkword (strcat "\n[ED 설치] 설치할 폴더 글자를 입력하세요 [A~" (chr (+ 64 i))
                                 "/다른 폴더(O)/취소(X)]: ")))
      (cond ((null kw) (setq root 'CANCEL))
            ((= kw "X") (setq root 'CANCEL))
            ((= kw "O") nil)
            (T (setq root (nth (- (ascii kw) 65) cands))))))
  (if (null root)
    (progn
      (setq sel (getfiled "ED Tools 설치 폴더의 ED_BOOTSTRAP.lsp 선택" "ED_BOOTSTRAP.lsp" "lsp" 0))
      (cond
        ((null sel) (setq root 'CANCEL))
        ((/= (strcase (vl-filename-base sel)) "ED_BOOTSTRAP")
          (ed:inst:say "[ED 설치] ED_BOOTSTRAP.lsp 파일을 선택해야 합니다.") (setq root 'CANCEL))
        (T (setq root (ed:inst:norm (vl-filename-directory sel)))))))
  (if (eq root 'CANCEL) nil root)
)

;;; ---------- 메뉴 (v0.4.4, 관리자 결정 2026-11-06) ----------
;;; 지침 2장 9항(CAD 설정을 바꾸지 않음)의 예외 — 사용자에게 물어본 뒤에만 부분 메뉴를 불러옴
;;; 새 메뉴 그룹 ED (Menu/ED_CAD_Tools.cuix), 옛 ED 메뉴 그룹 EDCADTOOLS (ed_tools_menu.cuix) 는 내림
(setq ed:inst:*menu-new* "ED" ed:inst:*menu-old* "EDCADTOOLS")

;;; 불러온 부분 메뉴 그룹들 → ((이름 . 파일) ...)  (ActiveX MenuGroups — 읽기만)
(defun ed:inst:groups (/ out)
  (vl-catch-all-apply
    '(lambda ()
       (vlax-for g (vla-get-MenuGroups (vlax-get-acad-object))
         (setq out (cons (cons (strcase (vla-get-Name g)) (vl-catch-all-apply 'vla-get-MenuFileName (list g))) out)))))
  out
)
(defun ed:inst:group (name) (assoc (strcase name) (ed:inst:groups)))

;;; ⑤ 메뉴: 묻고 → 옛 메뉴 내림 → 새 메뉴 불러옴 → 확인. 실패하면 손으로 하는 방법 안내
;;;  ed:inst:*menu-answer* 가 "Y"/"N" 이면 묻지 않고 그 답을 씀 (자동 시험용)
(defun ed:inst:menu (root / path g kw fd)
  (setq path (strcat root "/Menu/ED_CAD_Tools.cuix"))
  (cond
    ((not (findfile path))
      (ed:inst:say (strcat "[ED 설치] ⑤ 메뉴: 메뉴 파일이 없어 건너뜁니다 (" (ed:inst:win path) ")")))
    ((and (setq g (ed:inst:group ed:inst:*menu-new*)) (= (type (cdr g)) 'STR)
          (= (strcase (ed:inst:norm (vl-filename-directory (cdr g)))) (strcase (ed:inst:norm (strcat root "/Menu")))))
      (ed:inst:say "[ED 설치] ⑤ 메뉴: 이미 들어 있습니다 (리본 'ED Tools 01·02' 탭·풀다운 'ED_Tools')"))
    (T
      (if ed:inst:*menu-answer*
        (setq kw ed:inst:*menu-answer*)
        (progn
          (initget "Y N")
          (setq kw (getkword "\n[ED 설치] ⑤ ED 메뉴(리본 'ED Tools 01·02' 탭·풀다운 'ED_Tools')를 넣을까요? [예(Y)/아니오(N)] <예>: "))))
      (if (= kw "N")
        (ed:inst:say "[ED 설치] ⑤ 메뉴: 넣지 않았습니다. 나중에 넣으려면 ED_INSTALL 을 다시 실행하거나 ED_MENU_HELP 를 보세요.")
        (progn
          (setq fd (getvar "FILEDIA"))
          (setvar "FILEDIA" 0)
          ;; 옛 ED 메뉴, 그리고 다른 폴더(이전 판)에서 불러온 새 메뉴는 먼저 내림
          (if (ed:inst:group ed:inst:*menu-old*) (command "_.CUIUNLOAD" ed:inst:*menu-old*))
          (if (ed:inst:group ed:inst:*menu-new*) (command "_.CUIUNLOAD" ed:inst:*menu-new*))
          (command "_.CUILOAD" (ed:inst:win path))
          (setvar "FILEDIA" fd)
          (if (ed:inst:group ed:inst:*menu-new*)
            (progn
              (ed:inst:say "[ED 설치] ⑤ 메뉴: 넣었습니다 — 리본 'ED Tools 01·02' 탭, 풀다운 'ED_Tools'")
              (if (ed:inst:group ed:inst:*menu-old*)
                (ed:inst:say "[ED 설치]    옛 ED 메뉴(EDCADTOOLS)가 아직 남아 있습니다 — CUIUNLOAD 로 내려 주세요."))
              (if (= (getvar "MENUBAR") 0)
                (ed:inst:say "[ED 설치]    풀다운 메뉴 막대가 꺼져 있습니다 — 보려면 ED_SHOW_MENUBAR")))
            (progn
              (ed:inst:say "[ED 설치] ⑤ 메뉴: 자동으로 넣지 못했습니다. 손으로 넣는 방법:")
              (ed:inst:say "              명령 CUILOAD → [찾아보기] → 아래 파일 → [로드] → [닫기]")
              (ed:inst:say (strcat "              " (ed:inst:win path)))))))))
)

;;; 설치 본 절차
(defun ed:inst:run (/ root old result tr kw boot)
  (ed:inst:say "==================================================")
  (ed:inst:say (strcat " ED CAD Tools 설치 도우미 v" ed:inst:*version*))
  (ed:inst:say "==================================================")
  (setq root (ed:inst:choose))
  (cond
    ((null root)
      (ed:inst:say "[ED 설치] 취소했습니다. 아무것도 바꾸지 않았습니다."))
    ((not (ed:inst:valid-root root))
      (ed:inst:say (strcat "[ED 설치] 올바른 설치 폴더가 아닙니다 (필수 파일 누락): " (ed:inst:win root)))
      (ed:inst:say "[ED 설치] 아무것도 바꾸지 않았습니다."))
    (T
      ;; 1) 경로 기억 + 시작 파일 로드
      (setq old (ed:inst:norm (getenv "ED_TOOLS_HOME")))
      (setenv "ED_TOOLS_HOME" root)
      (setq boot (strcat root "/ED_BOOTSTRAP.lsp"))
      (setq ed:*installing* T)
      (setq result (vl-catch-all-apply 'load (list boot)))
      (setq ed:*installing* nil)
      (if (vl-catch-all-error-p result)
        (progn
          (setenv "ED_TOOLS_HOME" (if (ed:inst:valid-root old) old ""))
          (ed:inst:say (strcat "[ED 설치] 시작 파일 로드 실패: " (vl-catch-all-error-message result)))
          (ed:inst:say "[ED 설치] 이전 설치 경로로 되돌렸습니다. CAD를 다시 시작한 뒤 다시 시도하세요."))
        (progn
          (ed:inst:say (strcat "[ED 설치] ① 설치 완료: " (ed:inst:win root) "  (버전 " (ed:inst:version root) ")"))
          ;; 2) 이전 버전 사용자 기능
          (if (and (ed:inst:valid-root old) (/= (strcase old) (strcase root)))
            (progn
              (ed:inst:say (strcat "[ED 설치] ② 이전 설치 폴더: " (ed:inst:win old) " (지우지 않았습니다. 되돌릴 때 사용)"))
              (if (= (ed:inst:copy-community old root) 0)
                (ed:inst:say "[ED 설치]    복사할 사용자 기능 없음")))
            (ed:inst:say "[ED 설치] ② 이전 버전 없음 (또는 같은 폴더 재설치)"))
          ;; 3) 신뢰할 수 있는 위치
          (setq tr (ed:inst:trusted root))
          (cond
            ((eq tr 'ALL) (ed:inst:say "[ED 설치] ③ 신뢰할 수 있는 위치: 등록됨 (하위 폴더 포함)"))
            (T
              (ed:inst:say (strcat "[ED 설치] ③ 신뢰할 수 있는 위치: "
                                   (if (eq tr 'TOP) "최상위 폴더만 등록됨 (하위 폴더 미포함)" "등록 안 됨")))
              (ed:inst:say "[ED 설치]    등록하지 않으면 기능을 처음 쓸 때마다 '보안 - 실행 파일 로드' 경고가 나올 수 있습니다.")
              (ed:inst:say "[ED 설치]    OPTIONS → 파일 → 신뢰할 수 있는 위치 → 추가 → 아래 경로를 그대로 입력:")
              (ed:inst:say (strcat "              " (ed:inst:win root) "\\..."))
              (ed:inst:say "[ED 설치]    (끝의 \\... 는 하위 폴더까지 포함한다는 뜻입니다)")))
          ;; 4) 시작하기 세트
          (ed:inst:say "[ED 설치] ④ 자동 시작 등록 (CAD를 켤 때마다 ED Tools가 자동으로 로드되게 함)")
          (ed:inst:say "              APPLOAD 창 → 시작하기 세트의 [내용] → [추가] → 아래 파일 선택 → [닫기]")
          (ed:inst:say (strcat "              " (ed:inst:win boot)))
          (ed:inst:say "              이전 버전의 ED_BOOTSTRAP.lsp 항목이 있으면 [제거]하세요.")
          (setenv "ED_AUTOSTART_PENDING" root)
          ;; 5) 메뉴 (v0.4.4)
          (ed:inst:menu root)
          (ed:inst:say "--------------------------------------------------")
          (ed:inst:say "[ED 설치] 마지막 확인: 시작하기 세트 등록 후 CAD를 완전히 껐다 켜세요.")
          (ed:inst:say "          명령창에 '[ED Tools] 자동 시작 확인 완료'가 나오면 설치가 끝난 것입니다.")
          (ed:inst:say "          나오지 않으면 시작하기 세트 등록을 다시 확인하세요. (상태 확인: ED_SETUP_STATUS)")
          (ed:inst:say "          사용 시작: ED_TOOLS (기능 선택창)")
          (initget "Y N")
          (setq kw (getkword "\n[ED 설치] 지금 APPLOAD 창을 열까요? [예(Y)/아니오(N)] <예>: "))
          ;; command 는 apply·vl-catch-all-apply 로 부를 수 없다 (LT 2027: "잘못된 함수: COMMAND")
          (if (/= kw "N") (command "_.APPLOAD"))))))
  (princ)
)

(defun c:ED_INSTALL () (ed:inst:run))

;;; 끌어다 놓거나 APPLOAD로 로드하면 바로 실행
(ed:inst:run)
(princ)
