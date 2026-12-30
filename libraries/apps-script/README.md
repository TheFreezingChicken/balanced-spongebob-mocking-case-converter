# Balanced Mock Case for Google Apps Script

Add [`MockCase.gs`](MockCase.gs) to your Apps Script project. All script files in that project
can call the global function. For a Sheets custom function, use `=mockCase(A1)` after saving the
project.

```javascript
function demo() {
  console.log(mockCase("Are you sure?"));
}
```

Sheets can cache results. Run the demo in the editor for a fresh draw on every invocation.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
