# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Preserve literal backslashes by reading the argument from the environment.
BEGIN {
    srand()
    print mock_case(ENVIRON["MOCK_CASE_TEXT"])
    exit
}
