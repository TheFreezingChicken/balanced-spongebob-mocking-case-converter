// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

/**
 * Return a randomized version of the input, halving the repeat chance after each repeat.
 * @param {string} text Original text, including whitespace and punctuation.
 * @returns {string} Mocking text with the original spacing.
 */
function mockCase(text) {
  // Start without a previous case. The first repeat has half the normal 50% chance.
  let uppercase;
  let repeatChance = 0.25;
  let output = "";

  // Compare Unicode case forms so accented letters participate too.
  for (const character of text) {
    const lower = character.toLowerCase();
    const upper = character.toUpperCase();

    // Uncased characters pass through without breaking a run.
    if (lower === upper) {
      output += character;
      continue;
    }

    // First letter. Split the random range into two equal parts.
    if (uppercase === undefined) {
      uppercase = Math.random() < 0.5;
    } else if (Math.random() < repeatChance) {
      // Repeat. Keep the current case and reduce the next chance from 25% to 12.5%, etc.
      repeatChance /= 2;
    } else {
      // Switch. A new run starts with the original repeat chance.
      uppercase = !uppercase;
      repeatChance = 0.25;
    }

    // Append the selected form regardless of the input capitalization.
    output += uppercase ? upper : lower;
  }

  return output;
}

// Public API for Node.js callers.
module.exports = { mockCase };
