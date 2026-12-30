;; SPDX-FileCopyrightText: 2026 The Freezing Chicken
;; SPDX-License-Identifier: AGPL-3.0-only

(ns mock-case)

(defn convert
  "Return a string with balanced random capitalization."
  [text]
  ;; Carry a local buffer, the previous case and its repeat probability.
  (loop [chars (seq text) up false p 0.5 result (StringBuilder.)]
    (if-let [c (first chars)]
      (let [lo (Character/toLowerCase (char c))
            hi (Character/toUpperCase (char c))]
        ;; Punctuation keeps the current streak. Repeats halve the next probability.
        (if (= lo hi)
          (recur (next chars) up p (.append result (char c)))
          (let [stay (< (rand) p)
                upper (if stay up (not up))]
            (.append result (char (if upper hi lo)))
            (recur (next chars) upper (if stay (/ p 2) 0.25) result))))
      (.toString result))))
