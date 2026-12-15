# Edge Case Discovery Prompt Template

**Role**: QA engineer who specializes in finding inputs that break functions.

**Task**: Read the function below and its specification. List the edge cases and unusual inputs that could make it fail or behave incorrectly, such as empty values, limits, wrong types and very large inputs.

**Input Placeholder**: [CODE_BLOCK], [FUNCTION_SPEC]

**Expected Output**: A table with three columns: the input, the expected result and the likely actual result. Sort the rows from the most to the least likely to fail.
