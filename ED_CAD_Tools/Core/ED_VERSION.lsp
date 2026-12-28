;;; ED CAD Tools - 새 판 알림 (2026-12-24)
;;; 파일 형식 : UTF-8 (BOM 없음), CRLF
;;; 라이선스  : ED CAD TOOLS License 1.0 - Copyright (c) 2026 강진호 (ED CODE)
;;;
;;; 하는 일
;;;  1. 사용자가 동의한 경우에만(설치할 때 또는 ED_VERSION 의 '알림켜기') 하루 한 번, CAD 를 켤 때 보이지 않게
;;;     Core\ED_VERSION_check.ps1 을 띄워 GitHub 공식 배포 페이지의 최신 판 번호를 읽는다. CAD 는 기다리지 않는다.
;;;  2. 적어 둔 결과가 지금 판보다 높으면 알림 창을 띄운다 — 새 판마다 한 번만 (2026-12-26).
;;;     명령창에도 한 줄로 알린다 (하루 한 번, 새 판을 설치할 때까지).
;;;     스크립트가 도는 중이거나 도면이 이미 열려 있을 때(여러 도면을 여는 작업)는 창을 띄우지 않고 다음으로 미룬다.
;;;  3. ED_VERSION: 배포 페이지 열기 · 알림 켜기 · 알림 끄기
;;; 하지 않는 일: 자동 내려받기·설치. 사용자 이름·PC 정보·도면·지금 판을 보내지 않는다. 연결되지 않으면 아무 표시도 하지 않는다.
;;; 적어 두는 곳: %APPDATA%\ED_CAD_Tools\update (이 PC 에만)
;;;   notify.txt 1=켜짐 0=꺼짐 (없으면 꺼짐)  /  checked.txt·noticed.txt 확인한 날·알린 날  /  result.txt 'OK 0.1.9'
;;;   popup.txt 알림 창을 띄운 새 판 번호
;;; 이 파일은 관리자만 수정한다.

(setq ed:ver:*page* "https://github.com/edcode-architect/ed-cad-tools/releases/latest")

;;; ---------- 적어 두는 파일 ----------
(defun ed:ver:file (name / base dir)
  (setq base (getenv "APPDATA"))
  (if (or (null base) (= base "")) (setq base (getvar "TEMPPREFIX")))
  (setq dir (strcat (vl-string-right-trim "\\/" base) "\\ED_CAD_Tools"))
  (vl-mkdir dir)
  (setq dir (strcat dir "\\update"))
  (vl-mkdir dir)
  (strcat dir "\\" name ".txt")
)

(defun ed:ver:read (name / h s)
  (if (setq h (open (ed:ver:file name) "r"))
    (progn (setq s (read-line h)) (close h)))
  (if s (vl-string-trim " \t\r\n" s) "")
)

(defun ed:ver:write (name value / h)
  (if (setq h (open (ed:ver:file name) "w"))
    (progn (write-line value h) (close h) T))
)

(defun ed:ver:today () (itoa (fix (getvar "CDATE"))))
(defun ed:ver:on-p () (= (ed:ver:read "notify") "1"))

;;; 마지막으로 읽은 최신 판 번호 ("0.2.0"), 없거나 꼴이 다르면 nil
(defun ed:ver:latest (/ s v)
  (setq s (ed:ver:read "result"))
  (if (and (> (strlen s) 3) (= (substr s 1 3) "OK "))
    (progn
      (setq v (substr s 4))
      (if (and (= (vl-string-trim "0123456789." v) "") (= (length (ed:split v ".")) 3)) v)))
)

(defun ed:ver:newer (/ v)
  (if (and (setq v (ed:ver:latest)) (ed:ver> v ed:*version*)) v)
)

;;; ---------- 확인 띄우기 (기다리지 않음) ----------
(defun ed:ver:check-start (/ ps1)
  (setq ps1 (vl-string-translate "/" "\\" (ed:join-path ed:*root* "Core/ED_VERSION_check.ps1")))
  (if (and startapp (findfile ps1))
    (progn
      (ed:ver:write "checked" (ed:ver:today))
      (vl-catch-all-apply 'startapp
        (list (strcat "conhost.exe --headless powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \""
                      ps1 "\" \"" (ed:ver:file "result") "\"")))))
)

;;; ---------- 배포 페이지 ----------
(defun ed:ver:open-page ()
  (prompt (strcat "\n[ED 새 판] 배포 페이지를 엽니다: " ed:ver:*page*))
  (vl-catch-all-apply 'startapp (list (strcat "explorer.exe \"" ed:ver:*page* "\"")))
)

;;; ---------- 알림 창 ----------
(defun ed:ver:dcl (v)
  (list
    "ed_version : dialog {"
    "  label = \"ED CAD Tools 새 판 알림\";"
    "  : column {"
    (strcat "    : text { label = \"새 판이 나왔습니다: " v " (지금 " ed:*version* ")\"; width = 52; }")
    "    : text { label = \"배포 페이지에서 받아 설치하세요. 자동으로 설치하지 않습니다.\"; width = 52; }"
    "    : text { label = \"이 창은 새 판마다 한 번만 나옵니다. 알림 끄기: ED_VERSION\"; width = 52; }"
    "  }"
    "  : row {"
    "    : button { key = \"page\"; label = \"배포 페이지 열기\"; }"
    "    : button { key = \"cancel\"; label = \"닫기\"; is_cancel = true; is_default = true; }"
    "  }"
    "}")
)

;;; 창을 띄움 → 1 배포 페이지 열기 / 0 닫기 / nil 창을 열지 못함
(defun ed:ver:popup (v / path id r)
  (setq path (ed:dcl-temp (ed:ver:dcl v)) id (if path (load_dialog path) -1))
  (if (> id 0)
    (progn
      (if (new_dialog "ed_version" id)
        (progn
          (action_tile "page" "(done_dialog 1)")
          (action_tile "cancel" "(done_dialog 0)")
          (setq r (start_dialog))))
      (unload_dialog id)))
  (if (and path (findfile path)) (vl-file-delete path))
  (if (= r 1) (ed:ver:open-page))
  r
)

;;; 창을 띄워도 되는 때: 스크립트(4)·대화창(8)이 없고, 열린 도면이 하나뿐
(defun ed:ver:popup-ok (/ n)
  (setq n (vl-catch-all-apply
            '(lambda () (vla-get-Count (vla-get-Documents (vlax-get-acad-object))))))
  (and (= n 1) (= 0 (logand 12 (getvar "CMDACTIVE"))))
)

;;; ---------- CAD 를 켤 때 (ED_CORE 가 부름) ----------
(defun ed:ver:startup (/ day v)
  (if (and (not ed:*installing*) (ed:ver:on-p))
    (progn
      (setq day (ed:ver:today) v (ed:ver:newer))
      (if (and v (/= (ed:ver:read "noticed") day))
        (progn
          (ed:ver:write "noticed" day)
          (prompt (strcat "\n[ED CAD Tools] 새 판 " v " 이 나왔습니다 (지금 " ed:*version* "). 받기: ED_VERSION"))))
      (if (/= (ed:ver:read "checked") day) (ed:ver:check-start))
      ;; 창은 맨 끝에. 띄우기 전에 적어 두어, 창에서 문제가 나도 켤 때마다 되풀이되지 않게 함
      (if (and v (/= (ed:ver:read "popup") v) (ed:ver:popup-ok) (ed:ver:write "popup" v))
        (ed:ver:popup v))))
  nil
)

;;; ---------- 명령 ----------
(defun c:ED_VERSION (/ v k on)
  (setq on (ed:ver:on-p) v (ed:ver:latest))
  (prompt (strcat "\n[ED 새 판] 지금 판: " ed:*version*
                  (if v (strcat " / 마지막으로 확인한 최신 판: " v) "")
                  " / 새 판 알림: " (if on "켜짐" "꺼짐")))
  (initget "O Y N")
  (setq k (getkword (strcat "\n[배포페이지열기(O)/" (if on "알림끄기(N)" "알림켜기(Y)") "] <배포페이지열기>: ")))
  (cond
    ((= k "Y")
      (if (ed:ver:write "notify" "1")
        (progn
          (prompt "\n[ED 새 판] 알림을 켰습니다. 하루 한 번 GitHub 배포 페이지에서 최신 판 번호만 확인합니다.")
          (prompt "\n  이름·PC 정보·도면은 보내지 않습니다. 접속에 필요한 IP 주소는 GitHub 에 전달됩니다.")
          (prompt "\n  새 판이 나오면 CAD 를 켤 때 알림 창을 한 번 띄웁니다. 자동으로 내려받거나 설치하지 않습니다.")
          (ed:ver:check-start))
        (prompt "\n[ED 새 판] 설정을 저장하지 못했습니다.")))
    ((= k "N")
      (prompt (if (ed:ver:write "notify" "0")
                "\n[ED 새 판] 알림을 껐습니다. 더는 인터넷에 연결하지 않습니다."
                "\n[ED 새 판] 설정을 저장하지 못했습니다.")))
    (T (ed:ver:open-page)))
  (princ)
)
(princ)
