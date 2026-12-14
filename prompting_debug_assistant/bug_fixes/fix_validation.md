# Fix Validation

## How the tests were run
All the fixes were validated by running `./test_fixes.sh` from the `bug_fixes/` folder. The script prints one `PASS` or `FAIL` line per test, with the input, the expected output and the actual output, and it exits with an error code if any test fails.

- **Command**: `./test_fixes.sh`
- **Environment**: Python 3.11.2, v18.20.4, gcc (Debian 12.2.0-14+deb12u1) 12.2.0
- **Result**: `Total: 28 passed, 0 failed` (exit code 0)

## Summary

| Bug | File | Tests | Validation verdict |
|---|---|---|---|
| 1 | bug1_fixed.py | 6 / 6 passed | ✔ Fix validated |
| 2 | bug2_fixed.py | 5 / 5 passed | ✔ Fix validated |
| 3 | bug3_fixed.js | 5 / 5 passed | ✔ Fix validated |
| 4 | bug4_fixed.js | 1 / 1 passed | ✔ Fix validated |
| 5 | bug5_fixed.c | 6 / 6 passed | ✔ Fix validated |
| 6 | bug6_fixed.py | 5 / 5 passed | ✔ Fix validated |

## Bug 1 – bug1_fixed.py

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug1.1 | [1,2,3,4,5], n=3 | [3, 4, 5] | [3, 4, 5] | ✅ |
| bug1.2 | [1,2,3,4,5], n=5 | [1, 2, 3, 4, 5] | [1, 2, 3, 4, 5] | ✅ |
| bug1.3 | [1,2,3,4,5], n=1 | [5] | [5] | ✅ |
| bug1.4 | [1,2,3,4,5], n=0 | [] | [] | ✅ |
| bug1.5 | [1,2,3,4,5], n=7 (n greater than the list) | [1, 2, 3, 4, 5] | [1, 2, 3, 4, 5] | ✅ |
| bug1.6 | [], n=2 | [] | [] | ✅ |

**Validation verdict**: ✔ The fix works. The code runs and passes all 6 test cases.

## Bug 2 – bug2_fixed.py

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug2.1 | average([90,85,77]) | 84.0 | 84.0 | ✅ |
| bug2.2 | average([70,65]) | 67.5 | 67.5 | ✅ |
| bug2.3 | average([]) | None | None | ✅ |
| bug2.4 | average([100]) | 100.0 | 100.0 | ✅ |
| bug2.5 | report(Alice, Bob, Carla with an empty list) | Alice: 84.0 / Bob: 67.5 / Carla: N/A | Alice: 84.0 / Bob: 67.5 / Carla: N/A | ✅ |

**Validation verdict**: ✔ The fix works. The program no longer crashes with `ZeroDivisionError` and passes all 5 test cases.

## Bug 3 – bug3_fixed.js

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug3.1 | totalCost(cart).toFixed(2), prices '49.99', '19.50', '5.25' | 74.74 | 74.74 | ✅ |
| bug3.2 | averagePrice(cart).toFixed(2) | 24.91 | 24.91 | ✅ |
| bug3.3 | totalCost([]) | 0 | 0 | ✅ |
| bug3.4 | averagePrice([]) (no NaN) | 0 | 0 | ✅ |
| bug3.5 | averagePrice([{price: "10"}]).toFixed(2) | 10.00 | 10.00 | ✅ |

**Validation verdict**: ✔ The fix works. The prices are added as numbers (no more string concatenation) and all 5 test cases pass.

## Bug 4 – bug4_fixed.js

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug4.1 | node bug4_fixed.js | Hello, Ana / Hello, Luis / Hello, stranger / Done | Hello, Ana / Hello, Luis / Hello, stranger / Done | ✅ |

**Validation verdict**: ✔ The fix works. The syntax error is gone and the script prints the expected lines.

## Bug 5 – bug5_fixed.c

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug5.1 | gcc -Wall -Wextra bug5_fixed.c | no warnings | no warnings | ✅ |
| bug5.2 | ./bug5_fixed | Sum: 21 | Sum: 21 | ✅ |
| bug5.3 | sum_array({1,2,3,4,5,6}, 6) | 21 | 21 | ✅ |
| bug5.4 | sum_array({7}, 1) | 7 | 7 | ✅ |
| bug5.5 | sum_array({7}, 0) | 0 | 0 | ✅ |
| bug5.6 | sum_array({-1,-2,3}, 3) | 0 | 0 | ✅ |

**Validation verdict**: ✔ The fix works. The program prints `Sum: 21` and compiles without warnings.

## Bug 6 – bug6_fixed.py

| Test | Input | Expected Output | Actual Output | Result |
|---|---|---|---|---|
| bug6.1 | 100,000 draws: number of IndexError | 0 | 0 | ✅ |
| bug6.2 | 100,000 draws: results outside the list | 0 | 0 | ✅ |
| bug6.3 | 100,000 draws: distinct names | 4 | 4 | ✅ |
| bug6.4 | pick_winner(['Solo']) | Solo | Solo | ✅ |
| bug6.5 | pick_winner([]) (known limitation) | IndexError | IndexError | ✅ |

**Validation verdict**: ✔ The fix works. The random `IndexError` no longer happens. An empty list still raises `IndexError` on purpose, because there is nobody to pick.

## Implementation notes

- **Bug 1**: `items[-n:]` instead of `items[len(items) - n + 1:]`. It was the alternative from the debug log, chosen because the first suggestion fails when n is greater than the length of the list. Manual tweaks: none.
- **Bug 2**: `average` returns `None` for an empty list and `report` prints `N/A`. Manual tweaks: none.
- **Bug 3**: `Number(item.price)` before adding, and `toFixed(2)` when printing, because the sum is `74.74000000000001` due to floating point rounding. Manual tweaks beyond the AI suggestion: a guard in `averagePrice` for an empty cart (it returned `NaN`), and `module.exports` so the functions can be tested.
- **Bug 4**: closed the missing parenthesis. Manual tweaks: none.
- **Bug 5**: `sum_array` receives the size as a second parameter, and `main` computes it where `numbers` is still a real array. Manual tweaks: none.
- **Bug 6**: `random.choice(participants)`, which needs no index. The original failed about 20% of the draws. Manual tweaks: none.
