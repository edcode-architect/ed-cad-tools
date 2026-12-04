;;; ED CAD Tools - 설치 버전 폴더 전환 (UTF-8, ED CAD TOOLS License 1.0)
;;; This only updates the ED_TOOLS_HOME AutoLISP/CAD environment variable.
;;; It does not edit the Windows Registry or any PGP file directly.

(defun c:ED_SWITCH_HOME (/ selected folder normalized i c)
  (prompt "\n[ED Tools] 사용할 버전 폴더의 ED_BOOTSTRAP.lsp를 선택하세요.")
  (setq selected (getfiled "ED_BOOTSTRAP.lsp 선택" "ED_BOOTSTRAP.lsp" "lsp" 0))
  (if selected
    (progn
      (setq normalized "" i 1)
      (while (<= i (strlen selected))
        (setq c (substr selected i 1))
        (setq normalized (strcat normalized (if (= c "\\") "/" c)))
        (setq i (1+ i)))
      (setq folder (vl-filename-directory normalized))
      (if (and folder
               (= (strcase (vl-filename-base normalized)) "ED_BOOTSTRAP")
               (findfile (strcat folder "/Core/ED_CORE.lsp")))
        (progn
          (setenv "ED_TOOLS_HOME" folder)
          (prompt (strcat "\n[ED Tools] 선택한 버전 폴더: " folder))
          (prompt "\n[ED Tools] CAD 재시작 후 선택한 폴더의 ED_BOOTSTRAP.lsp를 APPLOAD로 로드하세요."))
        (prompt "\n[ED Tools] 선택한 폴더는 올바른 ED Tools 설치 폴더가 아닙니다.")))
    (prompt "\n[ED Tools] 변경하지 않았습니다."))
  (princ)
)
(prompt "\n[ED Tools] 설치된 다른 버전을 선택하려면 ED_SWITCH_HOME을 입력하세요.")
(princ)
