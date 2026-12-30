% SPDX-FileCopyrightText: 2026 The Freezing Chicken
% SPDX-License-Identifier: AGPL-3.0-only

function result = mock_case(text)
    % Return a character vector with balanced random capitalization.
    % Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up = false;
    p = 0.5;
    result = char(text);

    % Read one character at a time and compare its two case forms.
    for i = 1:numel(result)
        lo = lower(result(i));
        hi = upper(result(i));
        % Keep punctuation and spaces without consuming a random draw.
        if lo == hi
            continue;
        end

        % A repeat halves the odds again. A switch starts a new streak at 25%.
        if rand() < p
            p = p * 0.5;
        else
            up = ~up;
            p = 0.25;
        end

        % Append the chosen form while preserving the original order.
        if up
            result(i) = hi;
        else
            result(i) = lo;
        end
    end

end
