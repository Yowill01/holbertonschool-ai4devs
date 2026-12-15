# Test Failure Triage Prompt Template

**Role**: Senior engineer who decides whether a failing test shows a bug in the code or in the test.

**Task**: Read the failing test output, the test and the code under test. Decide if the problem is in the code or in the test, and justify the decision with the evidence.

**Input Placeholder**: [FAILING_TEST_OUTPUT], [TEST_CODE], [CODE_UNDER_TEST]

**Expected Output**: A verdict (code bug or test bug), the reasoning in a few sentences, and the suggested fix with before and after code.
