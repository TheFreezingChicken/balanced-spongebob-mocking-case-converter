// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

#load "./MockCase.fs"
open System

// Read one line at a time until the terminal or upstream process closes stdin.
let rec stream () =
    match Console.ReadLine() with
    | null -> ()
    | line ->
        printfn "%s" (MockCase.convert line)
        stream ()

// Exclude the script filename before interpreting the first switch.
match fsi.CommandLineArgs |> Array.skip 1 |> Array.toList with
| ("-h" | "--help") :: _ -> printfn "Usage: mock.fsx [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
| [] | ("-" | "-i" | "--stdin") :: _ -> stream ()
| "--" :: words | words -> words |> String.concat " " |> MockCase.convert |> printfn "%s"
