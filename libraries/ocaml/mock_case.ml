(* SPDX-FileCopyrightText: 2026 The Freezing Chicken *)
(* SPDX-License-Identifier: AGPL-3.0-only *)

(** Return a copy with balanced random casing of ASCII letters. *)
let convert text =
  (* Keep streak state local to this conversion. *)
  let up = ref false and p = ref 0.5 in
  String.map (fun c ->
    let lo = Char.lowercase_ascii c and hi = Char.uppercase_ascii c in
    (* Skip uncased bytes. Each repeat halves the next repeat probability. *)
    if lo = hi then c
    else begin
      if Random.float 1.0 < !p then p := !p /. 2.0
      else (up := not !up; p := 0.25);
      if !up then hi else lo
    end
  ) text
