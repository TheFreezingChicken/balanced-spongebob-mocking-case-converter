-- SPDX-FileCopyrightText: 2026 The Freezing Chicken
-- SPDX-License-Identifier: AGPL-3.0-only

-- Install once in the target schema. Each invocation gets its own streak.
CREATE OR REPLACE FUNCTION mock_case(input_text text) RETURNS text
LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    up boolean := false;
    p double precision := 0.5;
    c text;
    lo text;
    hi text;
    result text := '';
BEGIN
    -- Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.


    -- Read one character at a time and compare its two case forms.
    FOREACH c IN ARRAY string_to_array(input_text, NULL) LOOP
        lo := lower(c);
        hi := upper(c);
        -- Keep punctuation and spaces without consuming a random draw.
        IF lo = hi THEN
            result := concat(result, c);
            CONTINUE;
        END IF;

        -- A repeat halves the odds again. A switch starts a new streak at 25%.
        IF random() < p THEN
            p := p * 0.5;
        ELSE
            up := NOT up;
            p := 0.25;
        END IF;

        -- Append the chosen form while preserving the original order.
        result := concat(result, CASE WHEN up THEN hi ELSE lo END);
    END LOOP;

    RETURN result;
END;
$$;
