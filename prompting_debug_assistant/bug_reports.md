# Bug Reports

## Bug Report – bug1.py
- **File**: `bug_snippets/bug1.py` (fixed in `bug_fixes/bug1_fixed.py`)
- **Summary**: Off-by-one error in slicing. `last_n([10, 20, 30, 40, 50], 2)` returned `[50]` instead of `[40, 50]`, and `last_n(numbers, 1)` returned `[]`.
- **Root Cause**: The start index was computed as `len(items) - n + 1`. The extra `+ 1` moves the start one position to the right, so the function always returned `n - 1` items.
- **Resolution**:
  - **AI suggestion**: change the start index to `len(items) - n`.
  - **AI alternative, chosen**: `items[-n:]`. Both versions pass for valid `n`, but the first one is wrong when `n` is larger than the list (with `n = 7` it returned only 2 items), and `items[-n:]` returns the whole list.
  - **Manual edits**: none.

  ```python
  # Before
  start = len(items) - n + 1
  return items[start:]

  # After
  return items[-n:]
  ```
- **Lesson Learned**: Test the edges of the input range (`n = 0`, `n = 1`, `n = len(items)`, `n > len(items)`), not only a typical value. A fix that works for the example can still fail on an edge, so compare the alternatives before choosing one.

## Bug Report – bug2.py
- **File**: `bug_snippets/bug2.py` (fixed in `bug_fixes/bug2_fixed.py`)
- **Summary**: Runtime exception. The program printed the averages of Alice and Bob and then crashed with `ZeroDivisionError: division by zero` on Carla.
- **Root Cause**: `average` computed `sum(values) / len(values)` without checking for an empty list. Carla had no scores, so `len(values)` was 0.
- **Resolution**:
  - **AI suggestion**: guard the empty list in `average`.
  - **AI alternative, chosen**: return `None` for an empty list and print `N/A` in `report`. Returning `0.0` also worked, but it looks like a real grade of zero.
  - **Manual edits**: none.

  ```python
  # Before
  return sum(values) / len(values)

  # After
  if not values:
      return None
  return sum(values) / len(values)
  ```
- **Lesson Learned**: Any division should ask "can the divisor be zero?". Decide what an empty input means (here, "no data") and represent it explicitly instead of hiding it with a fake value.

## Bug Report – bug3.js
- **File**: `bug_snippets/bug3.js` (fixed in `bug_fixes/bug3_fixed.js`)
- **Summary**: Misuse of data types. The total printed as the text `049.9919.505.25` and the average as `NaN`, instead of `74.74` and `24.91`.
- **Root Cause**: The prices are strings (`'49.99'`). When one operand of `+` is a string, JavaScript concatenates instead of adding, so `total` became a long string. Dividing that string by a number gives `NaN`.
- **Resolution**:
  - **AI suggestion**: convert each price with `Number(item.price)` before adding.
  - **AI alternatives tested**: `parseFloat(item.price)`, and adding the prices in cents. All three fix the concatenation. `Number` and `parseFloat` give `74.74000000000001` because of floating point rounding, so the result is shown with `toFixed(2)`.
  - **Manual edits (made during validation, beyond the first suggestion)**: a guard in `averagePrice` that returns 0 for an empty cart (it returned `NaN`, 0 divided by 0), and `module.exports` so the functions can be tested.

  ```javascript
  // Before
  total += item.price;

  // After
  total += Number(item.price);
  ```
- **Lesson Learned**: Convert data to the right type where it enters the program, especially values that look like numbers but are strings. Also remember that decimal sums need rounding when they are displayed.

## Bug Report – bug4.js
- **File**: `bug_snippets/bug4.js` (fixed in `bug_fixes/bug4_fixed.js`)
- **Summary**: Syntax error. Node refused to run the file: `SyntaxError: missing ) after argument list`, pointing at line 11. Nothing was printed, not even the greetings before the error.
- **Root Cause**: The call `console.log(greet(name);` has two opening parentheses and only one closing one.
- **Resolution**:
  - **AI suggestion**: close the parenthesis: `console.log(greet(name));`.
  - **Manual edits**: none.

  ```javascript
  // Before
  console.log(greet(name);

  // After
  console.log(greet(name));
  ```
- **Lesson Learned**: A syntax error stops the whole file before anything runs. Run a syntax check or a linter (`node --check file.js`, `semistandard`) before executing, and read the line number in the error message.

## Bug Report – bug5.c
- **File**: `bug_snippets/bug5.c` (fixed in `bug_fixes/bug5_fixed.c`)
- **Summary**: Logical error. The program printed `Sum: 3` instead of `Sum: 21`. It compiled, but with a warning.
- **Root Cause**: When an array is passed to a function it decays to a pointer. Inside `sum_array`, `sizeof(arr) / sizeof(arr[0])` is the size of an `int *` divided by the size of an `int` (8 / 4 = 2 on a 64-bit system), not the number of elements. Only the first two elements were added. The compiler had warned: `'sizeof' on array function parameter 'arr' will return size of 'int *'`.
- **Resolution**:
  - **AI suggestion**: add a `size` parameter to `sum_array` and compute the length in `main`, where `numbers` is still a real array.
  - **AI alternative tested**: the same fix with a `LEN(a)` macro at the call site.
  - **Manual edits**: none.

  ```c
  /* Before */
  int sum_array(int arr[])
  {
      int size = sizeof(arr) / sizeof(arr[0]);

  /* After */
  int sum_array(int arr[], int size)
  {
  ```
- **Lesson Learned**: In C a function cannot know the length of an array it receives, so pass it explicitly. Compile with `-Wall -Wextra` and treat warnings as clues, because here the compiler had already pointed at the bug.

## Bug Report – bug6.py
- **File**: `bug_snippets/bug6.py` (fixed in `bug_fixes/bug6_fixed.py`)
- **Summary**: Misuse of a library function. The program failed at random with `IndexError: list index out of range`. In 100,000 draws the original failed about 20,000 times.
- **Root Cause**: `random.randint(a, b)` includes both ends, unlike `range`. With four participants, `randint(0, 4)` can return 4, and `participants[4]` does not exist. The error is intermittent, about one draw in five, which made it easy to miss.
- **Resolution**:
  - **AI suggestion**: use `random.randint(0, len(participants) - 1)`.
  - **AI alternatives tested**: `random.randrange(len(participants))` and `random.choice(participants)`. In 100,000 draws all three gave 0 errors and returned all 4 names. `random.choice` was chosen because it needs no index at all.
  - **Manual edits**: none. An empty list still raises `IndexError` on purpose, because there is nobody to pick.

  ```python
  # Before
  index = random.randint(0, len(participants))
  return participants[index]

  # After
  return random.choice(participants)
  ```
- **Lesson Learned**: Read the documentation for the bounds of library functions instead of assuming they work like `range`. Intermittent bugs need many repetitions to show up, so test random behavior in a loop and prefer a function that removes the index calculation.
