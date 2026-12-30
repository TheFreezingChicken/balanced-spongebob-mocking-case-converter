# Balanced Mock Case for Haxe

Put [`MockCase.hx`](MockCase.hx) at the root of your Haxe class path. Save the example beside it
as `Main.hx` and run `haxe --main Main --interp`.

```haxe
class Main {
    static function main() {
        trace(MockCase.convert("Are you sure?"));
    }
}
```

String indexing and Unicode case mappings depend on the Haxe target.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
