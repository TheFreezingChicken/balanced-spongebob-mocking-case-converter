#lang racket
;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

(require "./mock-case.rkt")

;; Match the first switch before joining text, keeping -- as an escape hatch.
(match (vector->list (current-command-line-arguments))
  [(cons (or "-h" "--help") _) (displayln "Usage: mock.rkt [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")]
  [(or '() (cons (or "-" "-i" "--stdin") _))
   ;; Flush on every line for interactive terminals and long pipelines.
   (for ([line (in-lines)])
     (displayln (mock-case line))
     (flush-output))]
  [(cons "--" words) (displayln (mock-case (string-join words)))]
  [words (displayln (mock-case (string-join words)))])
