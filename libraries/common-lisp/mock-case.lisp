;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

(defun mock-case (text)
  "Return a randomized copy of TEXT with shorter case streaks."
  ;; Keep state local so each string starts with equal odds.
  (let ((up nil) (p 0.5d0))
    (map 'string
         (lambda (c)
           ;; Skip uncased characters and halve the probability on each repeat.
           (unless (char= (char-upcase c) (char-downcase c))
             (if (< (random 1.0d0) p)
                 (setf p (/ p 2))
                 (setf up (not up) p 0.25d0)))
           (if up (char-upcase c) (char-downcase c)))
         text)))
