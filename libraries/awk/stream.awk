# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Seed once for the process so consecutive lines get different random draws.
BEGIN { srand() }

# Convert the entire record, including leading and trailing spaces.
{ print mock_case($0); fflush() }
