# Balanced Mock Case for Pascal

Place [`MockCaseLib.pas`](MockCaseLib.pas) on the Free Pascal unit search path. Call `Randomize`
once when your program starts.

```pascal
program Demo;
{$mode objfpc}{$H+}
uses MockCaseLib;
begin
    Randomize;
    WriteLn(MockCase('Are you sure?'));
end.
```

Only ASCII letters change. Save the example as `demo.pas` and compile with `fpc demo.pas`.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
