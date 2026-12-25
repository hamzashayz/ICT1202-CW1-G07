#!/bin/sh
# Run from the project folder: sh tests/run_tests.sh
bin=$(mktemp)
gcc -std=c11 -Wall -Wextra -Werror src/bodabodafarecalculator.c -o "$bin" || exit 1
fail=0
check() { # zone, student answer, text that must appear
    out=$(printf '%s\n%s\n' "$1" "$2" | "$bin")
    case $out in
        *"$3"*) echo "PASS  zone=$1 id=$2 -> $3" ;;
        *) echo "FAIL  zone=$1 id=$2 expected $3"; fail=1 ;;
    esac
}
paid="Amount payable:   UGX"
badzone="Rejected: Destination zone code"
badid="Rejected: Student ID shown"
check 1 0 "$paid 2000"
check 1 1 "$paid 1600"
check 2 0 "$paid 3500"
check 2 1 "$paid 2800"
check 3 0 "$paid 5000"
check 3 1 "$paid 4000"
check 4 0 "$paid 8000"
check 4 1 "$paid 6400"
check 0 1 "$badzone"
check 5 1 "$badzone"
check abc 1 "$badzone"
check 1.5 1 "$badzone"
check 2abc 1 "$badzone"
check 2 2 "$badid"
check 2 -1 "$badid"
check 2 yes "$badid"
check 2 1xyz "$badid"
rm -f "$bin"
exit $fail
