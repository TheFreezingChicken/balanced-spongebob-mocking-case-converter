;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

;; Resolve the converter from the path SBCL assigned to the running script.
(load (merge-pathnames "./mock-case.lisp" *load-truename*))
(setf *random-state* (make-random-state t))

;; Use NIL for EOF, leaving the empty string available for blank lines.
(let* ((args (rest sb-ext:*posix-argv*))
       (mode (or (first args) "-")))
  (cond
    ((member mode '("-h" "--help") :test #'equal) (write-line "Usage: mock.lisp [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"))
    ((member mode '("-" "-i" "--stdin") :test #'equal)
     (loop for line = (read-line *standard-input* nil nil)
           while line do (write-line (mock-case line)) (finish-output)))
    (t (let ((words (if (equal mode "--") (rest args) args)))
         (write-line (mock-case (format nil "~{~a~^ ~}" words)))))))
