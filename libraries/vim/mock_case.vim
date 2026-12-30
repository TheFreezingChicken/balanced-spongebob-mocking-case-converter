" SPDX-FileCopyrightText: 2026 The Freezing Chicken
" SPDX-License-Identifier: AGPL-3.0-only

" Return text with balanced random capitalization.
function! MockCase(text) abort
    " Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    let up = 0
    let p = 0.5
    let result = ''

    " Read one character at a time and compare its two case forms.
    for c in split(a:text, '\zs')
        let lo = tolower(c)
        let hi = toupper(c)
        " Keep punctuation and spaces without consuming a random draw.
        if lo ==# hi
            let result .= c
            continue
        endif

        " A repeat halves the odds again. A switch starts a new streak at 25%.
        if rand() / 4294967296.0 < p
            let p *= 0.5
        else
            let up = !up
            let p = 0.25
        endif

        " Append the chosen form while preserving the original order.
        let result .= (up ? hi : lo)
    endfor

    return result
endfunction
