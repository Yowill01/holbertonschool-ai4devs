## Bug 1 – bug1.py
**Intended Behavior**: Return the last n items of a list.
**Issue Type**: Off-by-one error.
**Notes**: The start index is computed as `len(items) - n + 1`, so the slice skips one item. `last_n([10, 20, 30, 40, 50], 2)` returns `[50]` instead of `[40, 50]`.

## Bug 2 – bug2.py
**Intended Behavior**: Print the average grade of each student.
**Issue Type**: Runtime exception.
**Notes**: Carla has an empty list of scores, so `sum(values) / len(values)` divides by zero and raises `ZeroDivisionError` after Alice and Bob are printed.

## Bug 3 – bug3.js
**Intended Behavior**: Compute the total and the average price of the items in a cart.
**Issue Type**: Misuse of data types.
**Notes**: The prices are strings, so `total += item.price` concatenates instead of adding. The total prints as `049.9919.505.25` and the average is `NaN`.

## Bug 4 – bug4.js
**Intended Behavior**: Print a greeting for each name in a list, using a default greeting when the name is missing.
**Issue Type**: Syntax error.
**Notes**: The call `console.log(greet(name);` is missing a closing parenthesis, so the script does not run at all and Node reports `SyntaxError: missing ) after argument list`.

## Bug 5 – bug5.c
**Intended Behavior**: Return the sum of all the elements of an integer array.
**Issue Type**: Logical error.
**Notes**: Inside `sum_array`, `arr` is a pointer, so `sizeof(arr) / sizeof(arr[0])` does not give the number of elements. On a 64-bit system it gives 2, and the program prints `Sum: 3` instead of `Sum: 21`.

## Bug 6 – bug6.py
**Intended Behavior**: Pick a random participant from a list.
**Issue Type**: Misuse of a library function.
**Notes**: `random.randint(0, len(participants))` includes the upper bound, so the index can be equal to the length of the list. The program fails with `IndexError` at random, about one draw in five.
