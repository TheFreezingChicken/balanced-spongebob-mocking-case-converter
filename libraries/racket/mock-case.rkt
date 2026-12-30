#lang racket
;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

(provide mock-case)

;; Return a randomized copy. Only cased letters change the local streak.
(define (mock-case text)
  (define up #f)
  (define p 0.5)
  (list->string
   (for/list ([c (in-string text)])
     (define lo (char-downcase c))
     (define hi (char-upcase c))
     ;; A switch restores the first repeat chance. Repeats halve it.
     (unless (char=? lo hi)
       (if (< (random) p)
           (set! p (/ p 2))
           (begin (set! up (not up)) (set! p 0.25))))
     (if up hi lo))))
