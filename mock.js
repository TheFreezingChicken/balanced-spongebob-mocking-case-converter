// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

// Editor controls. The deferred script runs after the page elements exist.
const source = document.querySelector("#source");
const result = document.querySelector("#result");
const copy = document.querySelector("#copy");

/** Refresh the result and clear feedback about the previous copy. */
function refresh() {
  result.value = mockCase(source.value);
  copy.textContent = "Copy text";
  copy.disabled = !result.value;
}

// Live preview. Typing and shuffling both draw a fresh sequence of cases.
source.addEventListener("input", refresh);
source.addEventListener("focus", () => source.select(), { once: true });
document.querySelector("#shuffle").addEventListener("click", refresh);
refresh();

// Clipboard action. If browser permissions block copying, select the text for manual copying.
copy.addEventListener("click", async () => {
  try {
    await navigator.clipboard.writeText(result.value);
    copy.textContent = "Copied!";
  } catch {
    result.select();
    copy.textContent = "Selected — copy manually";
  }
});
