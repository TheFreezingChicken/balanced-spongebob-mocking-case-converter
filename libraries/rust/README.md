# Balanced Mock Case for Rust

Copy [`mock_case.rs`](mock_case.rs) into `src/` next to `main.rs`. Add the random number
dependency with `cargo add rand[`mock_case.rs`](mock_case.rs)0.9`.

```rust
mod mock_case;

fn main() {
    let output = mock_case::convert("Are you sure?");
    println!("{output}");
}
```

The function borrows a string slice and returns an owned String. Run the example with `cargo run`.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
