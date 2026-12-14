#!/bin/bash
# Runs every validation test for the fixed snippets and prints PASS/FAIL lines.
cd "$(dirname "$0")" || exit 1
tmp=$(mktemp -d)

bcheck () {
  if [ "$3" == "$4" ]; then r=PASS; else r=FAIL; fi
  echo "$r $1 | $2 | expected: $3 | actual: $4"
}

{
python3 - << 'PY'
import io
import sys
from contextlib import redirect_stdout
sys.path.insert(0, '.')
from bug1_fixed import last_n
from bug2_fixed import average, report
from bug6_fixed import pick_winner


def check(tid, desc, exp, act):
    print("{} {} | {} | expected: {} | actual: {}".format(
        "PASS" if exp == act else "FAIL", tid, desc, exp, act))


base = [1, 2, 3, 4, 5]
check("bug1.1", "last_n([1,2,3,4,5], 3)", [3, 4, 5], last_n(base, 3))
check("bug1.2", "last_n([1,2,3,4,5], 5)", [1, 2, 3, 4, 5], last_n(base, 5))
check("bug1.3", "last_n([1,2,3,4,5], 1)", [5], last_n(base, 1))
check("bug1.4", "last_n([1,2,3,4,5], 0)", [], last_n(base, 0))
check("bug1.5", "last_n([1,2,3,4,5], 7)", [1, 2, 3, 4, 5], last_n(base, 7))
check("bug1.6", "last_n([], 2)", [], last_n([], 2))

check("bug2.1", "average([90,85,77])", 84.0, average([90, 85, 77]))
check("bug2.2", "average([70,65])", 67.5, average([70, 65]))
check("bug2.3", "average([])", None, average([]))
check("bug2.4", "average([100])", 100.0, average([100]))
buf = io.StringIO()
with redirect_stdout(buf):
    report({"Alice": [90, 85, 77], "Bob": [70, 65], "Carla": []})
check("bug2.5", "report(Alice, Bob, Carla with empty list)",
      "Alice: 84.0 / Bob: 67.5 / Carla: N/A",
      " / ".join(buf.getvalue().strip().split("\n")))

p = ["Ana", "Luis", "Marta", "Pedro"]
errors = 0
outside = 0
seen = set()
for _ in range(100000):
    try:
        w = pick_winner(p)
        seen.add(w)
        if w not in p:
            outside += 1
    except IndexError:
        errors += 1
check("bug6.1", "100000 draws: IndexError count", 0, errors)
check("bug6.2", "100000 draws: results outside the list", 0, outside)
check("bug6.3", "100000 draws: distinct names", 4, len(seen))
check("bug6.4", "pick_winner(['Solo'])", "Solo", pick_winner(["Solo"]))
try:
    pick_winner([])
    res = "no error"
except IndexError:
    res = "IndexError"
check("bug6.5", "pick_winner([]) (known limitation)", "IndexError", res)
PY

node -e "
const log = console.log;
console.log = () => {};
const m = require('./bug3_fixed.js');
console.log = log;
function check (id, desc, exp, act) {
  log((exp === act ? 'PASS' : 'FAIL') + ' ' + id + ' | ' + desc +
    ' | expected: ' + exp + ' | actual: ' + act);
}
const cart = [{ price: '49.99' }, { price: '19.50' }, { price: '5.25' }];
check('bug3.1', 'totalCost(cart).toFixed(2)', '74.74', m.totalCost(cart).toFixed(2));
check('bug3.2', 'averagePrice(cart).toFixed(2)', '24.91', m.averagePrice(cart).toFixed(2));
check('bug3.3', 'totalCost([])', 0, m.totalCost([]));
check('bug3.4', 'averagePrice([]) (no NaN)', 0, m.averagePrice([]));
check('bug3.5', 'averagePrice([{price: \"10\"}]).toFixed(2)', '10.00', m.averagePrice([{ price: '10' }]).toFixed(2));
"

out=$(node bug4_fixed.js 2>&1 | tr '\n' '/' | sed 's|/$||; s|/| / |g')
bcheck bug4.1 "node bug4_fixed.js" "Hello, Ana / Hello, Luis / Hello, stranger / Done" "$out"

warn=$(gcc -Wall -Wextra bug5_fixed.c -o "$tmp/b5" 2>&1)
if [ -z "$warn" ]; then w="no warnings"; else w="warnings"; fi
bcheck bug5.1 "gcc -Wall -Wextra bug5_fixed.c" "no warnings" "$w"
bcheck bug5.2 "./bug5_fixed output" "Sum: 21" "$("$tmp/b5")"

cat > "$tmp/t5.c" << 'C'
#include <stdio.h>
#define main original_main
#include "bug5_fixed.c"
#undef main

static void check(const char *id, const char *desc, int exp, int act)
{
    printf("%s %s | %s | expected: %d | actual: %d\n",
           exp == act ? "PASS" : "FAIL", id, desc, exp, act);
}

int main(void)
{
    int a[] = {1, 2, 3, 4, 5, 6};
    int b[] = {7};
    int c[] = {-1, -2, 3};

    check("bug5.3", "sum_array({1,2,3,4,5,6}, 6)", 21, sum_array(a, 6));
    check("bug5.4", "sum_array({7}, 1)", 7, sum_array(b, 1));
    check("bug5.5", "sum_array({7}, 0)", 0, sum_array(b, 0));
    check("bug5.6", "sum_array({-1,-2,3}, 3)", 0, sum_array(c, 3));
    return 0;
}
C
gcc -Wall -Wextra -I. "$tmp/t5.c" -o "$tmp/t5" && "$tmp/t5"
} | tee "$tmp/out.txt"

passed=$(grep -c '^PASS' "$tmp/out.txt")
failed=$(grep -c '^FAIL' "$tmp/out.txt")
echo "Total: $passed passed, $failed failed"
rm -rf "$tmp"
[ "$failed" -eq 0 ]
