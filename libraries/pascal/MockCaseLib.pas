{ SPDX-FileCopyrightText: 2026 The Freezing Chicken }
{ SPDX-License-Identifier: AGPL-3.0-only }

unit MockCaseLib;
{$mode objfpc}{$H+}
interface
function MockCase(text: string): string;
implementation

function MockCase(text: string): string;
var
    up: Boolean;
    p: Double;
    i: Integer;
    lo, hi: Char;
begin
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up := False;
    p := 0.5;
    Result := text;

    // Read one character at a time and compare its two case forms.
    for i := 1 to Length(text) do begin
        hi := UpCase(text[i]);
        lo := hi;
        if hi in ['A'..'Z'] then lo := Chr(Ord(hi) + 32);
        // Keep punctuation and spaces without consuming a random draw.
        if lo = hi then Continue;

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if Random < p then p := p * 0.5
        else begin
            up := not up;
            p := 0.25;
        end;

        // Append the chosen form while preserving the original order.
        if up then Result[i] := hi else Result[i] := lo;
    end;

end;
end.
