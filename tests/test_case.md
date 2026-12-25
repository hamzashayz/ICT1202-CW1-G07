# Test cases

All results below passed with `sh tests/run_tests.sh` (gcc, Linux).

| # | Zone | Student | Expected result        |
|---|------|---------|------------------------|
| 1 | 1    | 0       | Pay UGX 2000           |
| 2 | 1    | 1       | Pay UGX 1600           |
| 3 | 2    | 0       | Pay UGX 3500           |
| 4 | 2    | 1       | Pay UGX 2800           |
| 5 | 3    | 0       | Pay UGX 5000           |
| 6 | 3    | 1       | Pay UGX 4000           |
| 7 | 4    | 0       | Pay UGX 8000           |
| 8 | 4    | 1       | Pay UGX 6400           |
| 9 | 0    | -       | Rejected: zone code    |
| 10 | 5   | -       | Rejected: zone code    |
| 11 | abc | -       | Rejected: zone code    |
| 12 | 1.5 | -       | Rejected: zone code    |
| 13 | 2abc | -      | Rejected: zone code    |
| 14 | 2   | 2       | Rejected: student ID   |
| 15 | 2   | -1      | Rejected: student ID   |
| 16 | 2   | yes     | Rejected: student ID   |
| 17 | 2   | 1xyz    | Rejected: student ID   |

These are our own cases, not the lecturer's numbered test rows.
