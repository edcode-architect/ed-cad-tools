;;; ED CAD Tools v0.1.10 - 시작 파일 (APPLOAD 시작하기 세트에 등록)
;;; 0.1.10: 판 올림 — 0.1.9 뒤 새 명령 LOA·KAT·HJN·SAR·BOV (기능 155 → 160개), 보완한 명령 9개 (DCN·LSE·CUL·TRT·RCP·BT·TRN·TN·KCH), 대화창 단추 이름 정리(종료·닫기), 새 판 알림 (2026-12-25)
;;; 0.1.9: 판 올림 — 0.1.8 뒤 고친 명령 12개 (WDR·BW·WFL·RCP·KCH·TAB·EDN 등), 그림을 넣은 사용설명서(PDF) (2026-12-24)
;;; 0.1.8: 판 올림 — 0.1.7 뒤 새 명령 LWK·GRD·WFL·TRN·DPS (기능 150 → 155개), BricsCAD 설정 한글 저장 고침 (2026-12-22)
;;; 0.1.7: 판 올림 — 0.1.6 뒤 새 명령 PTD·PKS·WDR·ELD·PLD·SID (기능 144 → 150개) (2026-12-11). BricsCAD 메뉴 맞추기 — BricsCAD 는 cuix 를 불러올 때 만든 .cui·.resz 를 계속 써서 메뉴가 바뀌어도
;;;   옛 메뉴가 남음 → ED 메뉴의 .cui 가 cuix 보다 오래되었으면 켤 때 내리고 지운 뒤 cuix 를 다시 불러옴 (BricsCAD 만)
;;; 0.1.6: 판 올림 — 설치·제거·갱신 파일 AutoCAD·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD 공용, 대안 CAD 에서는 HK 를 등록하지 않음 (2026-12-10)
;;; 0.1.5: 판 올림 — 설치·갱신 파일 AutoCAD·AutoCAD LT 공용, AutoCAD 시험판 확인 (2026-12-05)
;;; 0.1.4: 판 올림 — ED CAD TOOLS License 1.0·설치 사용 조건 확인·ESP·SDW CAD 실행 검증·주석 호칭 정리 (2026-12-04)
;;; 0.1.3: 판 올림 — 11-24 뒤 ESP PDF 병합·M2F 거리 맞춤·도곽 공통 SH 0.2.2·CUL·MJN 반영 (2026-12-01)
;;; 0.1.2: 판 올림 — 11-19 뒤 기능 132개 → 137개 설치본, 메뉴 순서 정리 (2026-11-24)
;;; 0.1.1: 판 올림 — 11-14 뒤 기능 118개 → 132개 설치본 (2026-11-19)
;;; 0.1.0: 판 확정 — 0.1.1-BETA 를 정식 0.1.0 으로 (2026-11-14)
;;; 0.1.1 (2026-11-11): 이름을 GA CAD Tools 에서 ED CAD Tools 로 바꿈 (사무실 내부용).
;;; 0.1.0 (2026-11-09): 판 번호를 배포판 0.1.0 으로 새로 시작 (옛 0.4.3).
;;;   설치 파일(설치.bat)이 메뉴를 넣기로 하면 ED_MENU_PENDING 에 설치 경로를 적어 둔다 →
;;;   이 파일이 처음 불릴 때 ED 메뉴를 한 번 넣고 지운다 (옛 ED 메뉴 EDCADTOOLS 는 내림).
;;; 파일 형식: UTF-8 (BOM 없음) / 라이선스: ED CAD TOOLS License 1.0 (LICENSE.txt)
;;; v0.1.3에서 검증된 설치 경로 확인 방식을 그대로 유지한다.
;;; Normalize Windows backslash paths to AutoLISP-safe forward slashes.

(defun ed:normalize-path (value / i out ch)
  (setq i 1 out "")
  (if (= (type value) 'STR)
    (while (<= i (strlen value))
      (setq ch (substr value i 1))
      (setq out (strcat out (if (= ch "\\") "/" ch)))
      (setq i (1+ i))))
  out
)

(defun ed:absolute-path-p (path)
  (and (> (strlen path) 2)
       (or (and (= (substr path 2 2) ":/")
                (wcmatch (strcase (substr path 1 1)) "[A-Z]"))
           (= (substr path 1 2) "//")))
)

(defun ed:join-path (root relative / directory filename)
  (setq directory (ed:normalize-path root))
  (setq filename (ed:normalize-path relative))
  (while (and (> (strlen directory) 1)
              (= (substr directory (strlen directory) 1) "/"))
    (setq directory (substr directory 1 (1- (strlen directory)))))
  (while (and (> (strlen filename) 0) (= (substr filename 1 1) "/"))
    (setq filename (substr filename 2)))
  (strcat directory "/" filename)
)

(defun ed:bootstrap-root (/ remembered chosen chosen-root)
  (setq remembered (ed:normalize-path (getenv "ED_TOOLS_HOME")))
  (cond
    ((and (ed:absolute-path-p remembered)
          (findfile (ed:join-path remembered "Core/ED_CORE.lsp")))
      (setenv "ED_TOOLS_HOME" remembered)
      remembered)
    (T
      (prompt "\nED Tools 설치: 설치 폴더의 ED_BOOTSTRAP.lsp를 선택하세요.")
      (setq chosen (getfiled "설치 폴더의 ED_BOOTSTRAP.lsp 선택" "ED_BOOTSTRAP.lsp" "lsp" 0))
      (if chosen
        (progn
          (setq chosen (ed:normalize-path chosen))
          (setq chosen-root (ed:normalize-path (vl-filename-directory chosen)))))
      (if (and chosen
               (ed:absolute-path-p chosen-root)
               (= (strcase (vl-filename-base chosen)) "ED_BOOTSTRAP")
               (findfile (ed:join-path chosen-root "Core/ED_CORE.lsp")))
        (progn
          (setenv "ED_TOOLS_HOME" chosen-root)
          chosen-root)
        nil)))
)

;;; ---------- 처음 시작 때 메뉴 한 번 (v0.1.0) ----------
;;; 설치 파일이 ED_MENU_PENDING = 설치 경로 로 적어 둔 경우에만. 설치 도우미(ED_INSTALL) 안에서는 하지 않음
;;; 명령(CUILOAD) 대신 ActiveX MenuGroups 로 불러옴 — 시작하기 세트로 불리는 중에는 명령을 쓸 수 없음
(defun ed:boot:group (name / out)
  (vl-catch-all-apply
    '(lambda ()
       (vlax-for g (vla-get-MenuGroups (vlax-get-acad-object))
         (if (= (strcase (vla-get-Name g)) (strcase name)) (setq out g)))))
  out
)

(defun ed:boot:menu-pending (/ pend cuix g f r)
  (setq pend (ed:normalize-path (getenv "ED_MENU_PENDING")))
  (if (and ed:*root* (not ed:*installing*) (/= pend "")
           (= (strcase pend) (strcase (ed:normalize-path ed:*root*))))
    (progn
      (setenv "ED_MENU_PENDING" "")
      (setq cuix (vl-string-translate "/" "\\" (ed:join-path ed:*root* "Menu/ED_CAD_Tools.cuix")))
      (cond
        ((not (findfile cuix))
          (prompt (strcat "\n[ED Tools] 메뉴 파일이 없어 메뉴를 넣지 못했습니다: " cuix)))
        (T
          ;; 옛 ED 메뉴, 그리고 다른 폴더(이전 판)에서 불러온 ED 메뉴는 먼저 내림
          (if (setq g (ed:boot:group "EDCADTOOLS")) (vl-catch-all-apply 'vla-Unload (list g)))
          (if (setq g (ed:boot:group "ED"))
            (progn
              (setq f (vl-catch-all-apply 'vla-get-MenuFileName (list g)))
              (if (not (and (= (type f) 'STR) (= (strcase f) (strcase cuix))))
                (vl-catch-all-apply 'vla-Unload (list g)))))
          ;; BricsCAD: 이 폴더에 남은 옛 .cui·.resz (cuix 보다 오래됨)는 지움 — 두면 새 cuix 대신 옛 메뉴를 씀
          (if (ed:boot:bcad-p) (ed:boot:bcad-clear-stale cuix))
          (if (not (ed:boot:group "ED"))
            (setq r (vl-catch-all-apply 'vla-Load
                      (list (vla-get-MenuGroups (vlax-get-acad-object)) cuix))))
          (if (ed:boot:group "ED")
            (prompt "\n[ED Tools] ED 메뉴를 넣었습니다 — 리본 'ED Tools 01·02' 탭, 풀다운 'ED_Tools' (풀다운이 안 보이면 ED_SHOW_MENUBAR)")
            (progn
              (prompt (strcat "\n[ED Tools] 메뉴를 자동으로 넣지 못했습니다"
                              (if (vl-catch-all-error-p r) (strcat " (" (vl-catch-all-error-message r) ")") "")
                              ". 손으로 넣기: CUILOAD → [찾아보기] → 아래 파일 → [로드]"))
              (prompt (strcat "\n             " cuix))))))))
  nil
)

;;; ---------- BricsCAD 메뉴 맞추기 (2026-12-11) ----------
;;; BricsCAD 는 cuix 를 불러올 때 같은 폴더에 .cui·.resz 를 만들고 그 뒤로는 그것을 메뉴로 씀 (cuix 를 바꿔도 옛 메뉴가 남음).
;;; 켤 때 cui 가 없으면 ED 메뉴가 빠짐. 내리고 .cui·.resz 를 지운 뒤 cuix 를 불러오면 묻는 창 없이 새로 만듦 (BricsCAD V27 확인)
(defun ed:boot:bcad-p () (wcmatch (strcase (getvar "PRODUCT")) "BRICSCAD*"))
;;; 파일 고친 시각 (년 월 일 시 분 초 밀리초) / nil
(defun ed:boot:ftime (f / s)
  (if (setq s (vl-file-systime f)) (list (nth 0 s) (nth 1 s) (nth 3 s) (nth 4 s) (nth 5 s) (nth 6 s) (nth 7 s))))
;;; 파일 a 가 b 보다 먼저 고쳐졌나 (a 가 없으면 T, b 가 없으면 nil)
(defun ed:boot:older-p (a b / ta tb)
  (setq ta (ed:boot:ftime a) tb (ed:boot:ftime b))
  (cond ((null tb) nil)
        ((null ta) T)
        (T (while (and ta (= (car ta) (car tb))) (setq ta (cdr ta) tb (cdr tb)))
           (and ta (< (car ta) (car tb))))))
;;; cuix 옆의 .cui 가 cuix 보다 오래되었으면 .cui·.resz 를 지움 → 지웠으면 T
(defun ed:boot:bcad-clear-stale (cuix / base)
  (setq base (substr cuix 1 (- (strlen cuix) 5)))
  (if (and (findfile (strcat base ".cui")) (ed:boot:older-p (strcat base ".cui") cuix))
    (progn (vl-file-delete (strcat base ".cui")) (vl-file-delete (strcat base ".resz")) T)))
;;; 켤 때마다: ED 메뉴가 이 설치 폴더의 .cui 이고 그 .cui 가 cuix 보다 오래되었으면 다시 불러옴 (BricsCAD 만, 메뉴를 넣지 않은 사람은 그대로)
(defun ed:boot:bcad-menu-sync (/ cuix cui g f r)
  (if (and ed:*root* (not ed:*installing*) (ed:boot:bcad-p))
    (progn
      (setq cuix (vl-string-translate "/" "\\" (ed:join-path ed:*root* "Menu/ED_CAD_Tools.cuix"))
            cui (substr cuix 1 (1- (strlen cuix))))
      (if (and (findfile cuix)
               (setq g (ed:boot:group "ED"))
               (= (type (setq f (vl-catch-all-apply 'vla-get-MenuFileName (list g)))) 'STR)
               (= (strcase f) (strcase cui))
               (ed:boot:older-p cui cuix))
        (progn
          (vl-catch-all-apply 'vla-Unload (list g))
          (ed:boot:bcad-clear-stale cuix)
          (setq r (vl-catch-all-apply 'vla-Load (list (vla-get-MenuGroups (vlax-get-acad-object)) cuix)))
          (if (ed:boot:group "ED")
            (prompt "\n[ED Tools] BricsCAD ED 메뉴를 새 메뉴 파일로 바꿨습니다.")
            (prompt (strcat "\n[ED Tools] BricsCAD ED 메뉴를 다시 넣지 못했습니다"
                            (if (vl-catch-all-error-p r) (strcat " (" (vl-catch-all-error-message r) ")") "")
                            ". 손으로 넣기: CUILOAD → [찾아보기] → " cuix)))))))
  nil
)

(setq ed:*root* (ed:bootstrap-root))
(if ed:*root*
  (progn
    (load (ed:join-path ed:*root* "Core/ED_CORE.lsp"))
    (ed:core-init)
    (if (findfile (ed:join-path ed:*root* "Core/ED_MENU_HELP.lsp"))
      (progn
        (setq ed:*menu-help-load-result*
          (vl-catch-all-apply 'load (list (ed:join-path ed:*root* "Core/ED_MENU_HELP.lsp"))))
        (if (vl-catch-all-error-p ed:*menu-help-load-result*)
          (prompt (strcat "\n[ED Tools] 메뉴 도움말 로드 실패: "
                          (vl-catch-all-error-message ed:*menu-help-load-result*)))))
      (prompt "\n[ED Tools] 메뉴 도움말이 설치되지 않았습니다."))
    (ed:boot:menu-pending)
    (ed:boot:bcad-menu-sync))
  (prompt "\n[ED Tools] 설치를 취소했거나 폴더가 올바르지 않습니다. APPLOAD를 다시 실행하세요."))
(princ)
