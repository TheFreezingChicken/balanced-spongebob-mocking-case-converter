# Balanced Mock Case for Fortran

Compile [`mock_case.f90`](mock_case.f90) before the program that uses its module. For example,
save this as `demo.f90` and run `gfortran mock_case.f90 demo.f90 -o demo`.

```fortran
program demo
    use mock_case_lib, only: mock_case
    implicit none
    print '(A)', mock_case('Are you sure?')
end program demo
```

The result has the same length as the input, including padding. Only ASCII letters change.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
