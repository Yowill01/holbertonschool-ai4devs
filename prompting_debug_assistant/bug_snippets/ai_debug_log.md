AI assistant used: Claude. Prompt used for every snippet: "This code throws an error / doesn't behave as expected. Can you identify and explain the issue and how to fix it?", followed by the code and the stack trace or output when there was one.

## Bug 1 – bug1.py
**AI Diagnosis**: `start = len(items) - n + 1` is off by one. The slice starts one position too late, so it returns `n - 1` items. `last_n([10, 20, 30, 40, 50], 2)` returns `[50]` instead of `[40, 50]`, and `last_n(numbers, 1)` returns `[]`.
**Suggested Fix**: Change the start index to `len(items) - n`.
**Alternative Fixes Tested**: `return items[-n:]`. Both fixes give the right result for n = 1, 2, 5 and 0. They differ when n is larger than the list: with n = 7 the first fix returns `[40, 50]` (wrong, because the start index becomes negative) and `items[-n:]` returns the whole list.
**Result**: Both fixes work for valid n. `items[-n:]` is the better one because it also handles n greater than the length of the list.

## Bug 2 – bug2.py
**AI Diagnosis**: `average` divides by `len(values)`, and Carla has an empty list of scores, so the division by zero raises `ZeroDivisionError`. The program prints Alice and Bob and then crashes on Carla. Stack trace: `ZeroDivisionError: division by zero` at `return sum(values) / len(values)`.
**Suggested Fix**: Guard the empty list in `average`: `if not values: return 0.0`.
**Alternative Fixes Tested**: Return `None` for an empty list and print `N/A` in `report`. Both fixes tested.
**Result**: Both fixes work. The first prints `Carla: 0.0`, which looks like a real grade of zero. The second prints `Carla: N/A`, which is more honest, so it is the preferred one.

## Bug 3 – bug3.js
**AI Diagnosis**: The prices are strings (`'49.99'`). In `total += item.price`, the `+` operator concatenates when one side is a string, so the total becomes the text `049.9919.505.25`. Dividing that text by a number gives `NaN`, so the average is `NaN`.
**Suggested Fix**: Convert each price to a number before adding: `total += Number(item.price);`.
**Alternative Fixes Tested**: `parseFloat(item.price)`, and a version that adds the prices in cents (`Number(price) * 100`) and divides by 100 at the end. All three tested.
**Result**: All three fix the concatenation. `Number` and `parseFloat` give `74.74000000000001` because of floating point rounding, so the total should be shown with `toFixed(2)` (`74.74`, average `24.91`). The cents version gives exactly `74.74`.

## Bug 4 – bug4.js
**AI Diagnosis**: `console.log(greet(name);` is missing a closing parenthesis, so Node refuses to run the file: `SyntaxError: missing ) after argument list`, pointing at line 11. Nothing is printed, not even the greetings that come before the error.
**Suggested Fix**: Close the parenthesis: `console.log(greet(name));`.
**Alternative Fixes Tested**: None.
**Result**: Fix works as expected. The output is `Hello, Ana`, `Hello, Luis`, `Hello, stranger` and `Done`.

## Bug 5 – bug5.c
**AI Diagnosis**: When an array is passed to a function, it decays to a pointer, so inside `sum_array` the expression `sizeof(arr) / sizeof(arr[0])` is the size of an `int *` divided by the size of an `int`. On a 64-bit system that is 8 / 4 = 2, so only two elements are added and the program prints `Sum: 3` instead of `Sum: 21`. The compiler warns about it: `'sizeof' on array function parameter 'arr' will return size of 'int *'`.
**Suggested Fix**: Add a `size` parameter to `sum_array` and compute the length in `main`, where `numbers` is still a real array.
**Alternative Fixes Tested**: The same fix with a `LEN(a)` macro to compute the length at the call site.
**Result**: Both fixes print `Sum: 21` and compile without warnings with `-Wall -Wextra`.

## Bug 6 – bug6.py
**AI Diagnosis**: `random.randint(a, b)` includes both ends, unlike `range`. With four participants, `randint(0, 4)` can return 4, and `participants[4]` raises `IndexError: list index out of range`. The error is random: it happens about one draw in five.
**Suggested Fix**: Use `random.randint(0, len(participants) - 1)`.
**Alternative Fixes Tested**: `random.randrange(len(participants))` and `random.choice(participants)`.
**Result**: In 100,000 draws the original failed about 20,000 times, and the three fixes failed 0 times and returned all 4 names. `random.choice(participants)` is the simplest, because it needs no index at all.
