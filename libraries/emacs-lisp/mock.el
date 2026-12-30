;;; mock.el --- Batch converter -*- lexical-binding: t; -*-
;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

;; Load the library without printing startup messages.
(load (expand-file-name "./mock-case.el"
                        (file-name-directory load-file-name)) nil t)

;; Consume the remaining arguments before Emacs can interpret them as file names.
(let* ((args command-line-args-left)
       (mode (or (car args) "-")))
  (setq command-line-args-left nil)
  (cond
   ((member mode '("-h" "--help")) (princ "Usage: mock.el [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]\n"))
   ((member mode '("-" "-i" "--stdin"))
    ;; In batch mode read-string reads one line of stdin and signals EOF at the end.
    (condition-case nil
        (while t (princ (mock-case (read-string ""))) (terpri))
      (end-of-file nil)))
   (t
    (princ (mock-case (mapconcat #'identity (if (equal mode "--") (cdr args) args) " ")))
    (terpri))))
