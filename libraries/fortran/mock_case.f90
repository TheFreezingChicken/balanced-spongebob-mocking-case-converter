! SPDX-FileCopyrightText: 2026 The Freezing Chicken
! SPDX-License-Identifier: AGPL-3.0-only

module mock_case_lib
    implicit none
contains
    function mock_case(text) result(output)
        character(len=*), intent(in) :: text
        character(len=len(text)) :: output
        integer :: i, lo, hi
        real(8) :: p, draw
        logical :: up
        ! Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        up = .false.
        p = 0.5d0
        output = text

        ! Read one character at a time and compare its two case forms.
        do i = 1, len(text)
            lo = iachar(text(i:i))
            if (lo >= 65 .and. lo <= 90) lo = lo + 32
            hi = lo - 32
            ! Keep punctuation and spaces without consuming a random draw.
            if (lo < 97 .or. lo > 122) cycle

            ! A repeat halves the odds again. A switch starts a new streak at 25%.
            call random_number(draw)
            if (draw < p) then
                p = p * 0.5d0
            else
                up = .not. up
                p = 0.25d0
            end if

            ! Append the chosen form while preserving the original order.
            output(i:i) = achar(merge(hi, lo, up))
        end do

    end function mock_case
end module mock_case_lib
