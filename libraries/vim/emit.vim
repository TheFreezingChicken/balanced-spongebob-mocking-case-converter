" SPDX-FileCopyrightText: 2026 The Freezing Chicken
" SPDX-License-Identifier: AGPL-3.0-only

" Load the library from the shell launcher and send only its result to stdout.
execute 'source ' . fnameescape($MOCK_LIBRARY)
call writefile(split(MockCase($MOCK_TEXT), "\\n", 1), '/dev/stdout', 'a')
qa!
