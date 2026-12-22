# Benchmark Tasks

Language: Python 3.11, standard library only. Each task is designed for 15–30 minutes.

## Task 1 - User Validation

**Requirements**: Write `create_user(data, users)` that validates a new user and adds it to a list.

**Inputs**: `data`, a dict `{"name": str, "email": str}`; `users`, a list of existing users.

**Outputs**: The tuple `(201, user)` with an added integer `id`, or `(400, {"error": message})`.

**Acceptance Criteria**:
- A valid user returns 201, gets id 1, 2, 3... and is added to `users`
- A missing or blank `name` returns 400
- An email without exactly one `@`, with nothing before it, or with no `.` after it returns 400
- A duplicate email (ignoring upper/lower case) returns 400
- A rejected user is not added to `users`

## Task 2 - Word Frequency Counter

**Requirements**: Write `top_words(text, n)` that returns the most frequent words in a text.

**Inputs**: `text`, a string; `n`, an integer.

**Outputs**: A list of up to `n` tuples `(word, count)`.

**Acceptance Criteria**:
- Counting ignores upper/lower case
- Words are sequences of letters and digits; punctuation separates them
- Results are sorted by count (highest first), then alphabetically
- Empty text or `n <= 0` returns `[]`
- `top_words("b a B, c a!", 2)` returns `[("a", 2), ("b", 2)]`

## Task 3 - Inventory Report

**Requirements**: Write `inventory_report(rows)` that summarizes a product list.

**Inputs**: `rows`, a list of dicts `{"name": str, "category": str, "price": number, "quantity": int}`.

**Outputs**: A dict `{"total_value": float, "by_category": {category: value}, "low_stock": [names]}`.

**Acceptance Criteria**:
- Value is price × quantity; money results are rounded to 2 decimals
- `low_stock` lists, alphabetically, products with quantity below 5
- Rows with a negative price or quantity are ignored
- An empty list returns `{"total_value": 0.0, "by_category": {}, "low_stock": []}`
