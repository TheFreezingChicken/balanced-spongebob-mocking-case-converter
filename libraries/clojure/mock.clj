#!/usr/bin/env clojure
;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

;; Resolve the source relative to the script rather than the shell directory.
(load-file (str (.getParent (.getAbsoluteFile (java.io.File. *file*)))
                "/mock_case.clj"))

;; Process stdin lazily to keep memory independent of total input size.
(let [args *command-line-args*
      mode (first args)]
  (cond
    (#{"-h" "--help"} mode) (println "Usage: mock.clj [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")
    (or (nil? mode) (#{"-" "-i" "--stdin"} mode))
    (doseq [line (line-seq *in*)] (println (mock-case/convert line)) (flush))
    :else
    (println (mock-case/convert (apply str (interpose " " (if (= mode "--") (rest args) args)))))))
