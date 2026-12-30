-- SPDX-FileCopyrightText: 2026 The Freezing Chicken
-- SPDX-License-Identifier: AGPL-3.0-only

--- Return text with balanced ASCII capitalization.
local function mock_case(text: string): string
    -- Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    local up, p = false, 0.5
    local result = {}

    -- Read one character at a time and compare its two case forms.
    for i = 1, #text do
        local c = text:sub(i, i)
        local lo, hi = c:lower(), c:upper()
        -- Keep punctuation and spaces without consuming a random draw.
        if not c:match("[A-Za-z]") then
            result[i] = c
        else

        -- A repeat halves the odds again. A switch starts a new streak at 25%.
            if math.random() < p then
                p = p * 0.5
            else
                up = not up
                p = 0.25
            end

        -- Append the chosen form while preserving the original order.
            result[i] = up and hi or lo
        end
    end

    return table.concat(result)
end

return mock_case
