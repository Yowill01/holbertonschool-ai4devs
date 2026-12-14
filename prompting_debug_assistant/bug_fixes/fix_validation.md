## Bug 1 – bug1_fixed.py
- **Input**: [1,2,3,4,5], n=3
- **Expected Output**: [3,4,5]
- **Actual Output**: [3,4,5] ✅

- **Input**: [1,2,3,4,5], n=5
- **Expected Output**: [1,2,3,4,5]
- **Actual Output**: [1,2,3,4,5] ✅

- **Input**: [1,2,3,4,5], n=1
- **Expected Output**: [5]
- **Actual Output**: [5] ✅

- **Input**: [1,2,3,4,5], n=0
- **Expected Output**: []
- **Actual Output**: [] ✅

- **Input**: [1,2,3,4,5], n=7 (n greater than the list)
- **Expected Output**: [1,2,3,4,5]
- **Actual Output**: [1,2,3,4,5] ✅

- **Input**: [], n=2
- **Expected Output**: []
- **Actual Output**: [] ✅

**Fix applied**: `items[-n:]` instead of `items[len(items) - n + 1:]`. This was the alternative from the debug log, chosen because the first suggestion fails when n is greater than the length of the list.
**Manual tweaks**: None.

## Bug 2 – bug2_fixed.py
- **Input**: [90, 85, 77]
- **Expected Output**: 84.0
- **Actual Output**: 84.0 ✅

- **Input**: [70, 65]
- **Expected Output**: 67.5
- **Actual Output**: 67.5 ✅

- **Input**: []
- **Expected Output**: None
- **Actual Output**: None ✅

- **Input**: [100]
- **Expected Output**: 100.0
- **Actual Output**: 100.0 ✅

- **Input**: the original grades dictionary (Alice, Bob, Carla with an empty list)
- **Expected Output**: `Alice: 84.0`, `Bob: 67.5`, `Carla: N/A`, and no crash
- **Actual Output**: `Alice: 84.0`, `Bob: 67.5`, `Carla: N/A` ✅

**Fix applied**: `average` returns `None` for an empty list and `report` prints `N/A`.
**Manual tweaks**: None.

## Bug 3 – bug3_fixed.js
- **Input**: prices '49.99', '19.50', '5.25'
- **Expected Output**: total 74.74, average 24.91
- **Actual Output**: `Total: 74.74`, `Average: 24.91` ✅

- **Input**: empty cart
- **Expected Output**: total 0, average 0 (no NaN)
- **Actual Output**: total 0, average 0 ✅

- **Input**: one item priced '10'
- **Expected Output**: total 10.00, average 10.00
- **Actual Output**: 10.00, 10.00 ✅

**Fix applied**: `Number(item.price)` before adding, and `toFixed(2)` when printing, because the sum is `74.74000000000001` due to floating point rounding.
**Manual tweaks**: (1) Added a guard in `averagePrice` for an empty cart, because it returned `NaN` (0 divided by 0). This was not in the AI suggestion. (2) Added `module.exports` at the end so the functions can be tested from another file.

## Bug 4 – bug4_fixed.js
- **Input**: names `['Ana', 'Luis', undefined]`
- **Expected Output**: `Hello, Ana`, `Hello, Luis`, `Hello, stranger`, `Done`
- **Actual Output**: `Hello, Ana`, `Hello, Luis`, `Hello, stranger`, `Done` ✅

**Fix applied**: closed the missing parenthesis: `console.log(greet(name));`.
**Manual tweaks**: None.

## Bug 5 – bug5_fixed.c
- **Input**: {1,2,3,4,5,6}, size 6
- **Expected Output**: 21
- **Actual Output**: 21 ✅

- **Input**: {7}, size 1
- **Expected Output**: 7
- **Actual Output**: 7 ✅

- **Input**: {7}, size 0
- **Expected Output**: 0
- **Actual Output**: 0 ✅

- **Input**: {-1,-2,3}, size 3
- **Expected Output**: 0
- **Actual Output**: 0 ✅

**Fix applied**: `sum_array` receives the size as a second parameter, and `main` computes it with `sizeof(numbers) / sizeof(numbers[0])`, where `numbers` is still a real array. It compiles without warnings with `-Wall -Wextra`.
**Manual tweaks**: None.

## Bug 6 – bug6_fixed.py
- **Input**: 100,000 draws from ["Ana", "Luis", "Marta", "Pedro"]
- **Expected Output**: 0 errors, every result is in the list, all 4 names appear
- **Actual Output**: 0 errors, 0 results outside the list, all 4 names appear ✅

- **Input**: ["Solo"]
- **Expected Output**: Solo
- **Actual Output**: Solo ✅

- **Input**: [] (empty list)
- **Expected Output**: IndexError (not handled on purpose, there is nobody to pick)
- **Actual Output**: IndexError ✅

**Fix applied**: `random.choice(participants)`, which needs no index. The original failed about 20% of the draws.
**Manual tweaks**: None. The empty list is a known limitation that I did not handle.
