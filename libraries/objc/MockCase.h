// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

#import <Foundation/Foundation.h>

/// Return text with balanced random capitalization.
static inline NSString *MockCase(NSString *text) {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    BOOL up = NO;
    double p = 0.5;
    NSMutableString *result = [NSMutableString string];

    // Read one character at a time and compare its two case forms.
    for (NSUInteger i = 0; i < text.length;) {
        NSRange range = [text rangeOfComposedCharacterSequenceAtIndex:i];
        i = NSMaxRange(range);
        NSString *c = [text substringWithRange:range];
        NSString *lo = c.lowercaseString;
        NSString *hi = c.uppercaseString;
        // Keep punctuation and spaces without consuming a random draw.
        if ([lo isEqualToString:hi]) { [result appendString:c]; continue; }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (arc4random() / 4294967296.0 < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        [result appendString:(up ? hi : lo)];
    }

    return result;
}
