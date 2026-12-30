(* SPDX-FileCopyrightText: 2026 The Freezing Chicken *)
(* SPDX-License-Identifier: AGPL-3.0-only *)

#mod_use "mock_case.ml";;

(* Initialize once and flush each record as soon as the converter returns. *)
Random.self_init ();;
let emit text = print_endline (Mock_case.convert text);;

(* Preserve empty lines, stopping only on a real end-of-file condition. *)
match List.tl (Array.to_list Sys.argv) with
| ("-h" | "--help") :: _ -> print_endline "Usage: mock.ml [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
| [] | ("-" | "-i" | "--stdin") :: _ ->
    (try while true do emit (read_line ()) done with End_of_file -> ())
| "--" :: words | words -> emit (String.concat " " words);;
