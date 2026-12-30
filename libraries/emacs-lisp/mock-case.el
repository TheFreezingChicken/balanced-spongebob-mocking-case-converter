;;; mock-case.el --- Balanced capitalization -*- lexical-binding: t; -*-
;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

(defun mock-case (text)
  "Return TEXT with balanced random capitalization."
  ;; Begin at half the draw range and keep state local to this call.
  (let ((up nil) (p 0.5))
    (concat
     (mapcar (lambda (c)
               ;; Skip punctuation. Repeats halve the next chance.
               (unless (= (upcase c) (downcase c))
                 (if (< (random 16777216) (* p 16777216))
                     (setq p (/ p 2))
                   (setq up (not up) p 0.25)))
               (if up (upcase c) (downcase c)))
             text))))

(provide 'mock-case)
;;; mock-case.el ends here
