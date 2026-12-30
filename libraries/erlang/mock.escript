#!/usr/bin/env escript
% SPDX-FileCopyrightText: 2026 The Freezing Chicken
% SPDX-License-Identifier: AGPL-3.0-only

%% Load the existing module in memory without writing a beam file.
main(Args) ->
    Dir = filename:dirname(escript:script_name()),
    File = filename:join([Dir, "mock_case.erl"]),
    {ok, mock_case, Binary} = compile:file(File, [binary, report_errors]),
    {module, mock_case} = code:load_binary(mock_case, File, Binary),
    run(Args).

%% Choose a mode before interpreting any argument as text.
run([H | _]) when H =:= "-h"; H =:= "--help" ->
    io:format("Usage: mock.escript [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]~n");
run([]) -> stream();
run([H | _]) when H =:= "-"; H =:= "-i"; H =:= "--stdin" -> stream();
run(["--" | Words]) -> emit(string:join(Words, " "));
run(Words) -> emit(string:join(Words, " ")).

%% Read and emit one Unicode line per iteration until EOF.
stream() ->
    case io:get_line("") of
        eof -> ok;
        Line -> emit(string:chomp(Line)), stream()
    end.

emit(Text) -> io:format("~ts~n", [mock_case:convert(Text)]).
