% SPDX-FileCopyrightText: 2026 The Freezing Chicken
% SPDX-License-Identifier: AGPL-3.0-only

-module(mock_case).
-export([convert/1]).

%% Return a UTF-8 binary. Start with a fair choice between the two cases.
convert(Text) ->
    {Parts, _} = lists:mapfoldl(fun step/2, {false, 0.5}, unicode:characters_to_list(Text)),
    unicode:characters_to_binary(Parts).

%% Leave the streak alone when a code point has no distinct case forms.
step(C, {Up, P} = State) ->
    Lo = string:lowercase([C]),
    Hi = string:uppercase([C]),
    case Lo =:= Hi of
        true -> {Lo, State};
        false ->
            %% Halve the probability after each repeat and reset it on a switch.
            {Next, _} = NewState = case rand:uniform() =< P of
                true -> {Up, P / 2};
                false -> {not Up, 0.25}
            end,
            Form = case Next of true -> Hi; false -> Lo end,
            {Form, NewState}
    end.
