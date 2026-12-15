# Reflection on AI-Assisted Debugging

## Introduction
In this project I wrote six buggy snippets in Python, JavaScript and C, asked an AI assistant to diagnose them, validated every fix with tests, and documented the results. The goal was to learn how much I can rely on AI when debugging. One caveat shapes everything below: the snippets were created with the same assistant, so the diagnoses were easier than they would be in an unknown codebase.

## AI Strengths
The AI was fastest when the evidence was explicit. For bug 4, Node reported `SyntaxError: missing ) after argument list`, and the fix was one character. For bug 2, the stack trace pointed straight at `sum(values) / len(values)`. For bug 5, the compiler had already warned that `'sizeof' on array function parameter 'arr' will return size of 'int *'`, and the AI explained why an array decays to a pointer, which would have taken me longer to articulate. It was also good at offering alternatives, such as `random.choice` instead of `randint(0, len - 1)` in bug 6.

## AI Weaknesses
The weakest point was the first suggestion for bug 1. Changing the start index to `len(items) - n` looks right and passes the obvious cases, but with n = 7 it returned `[40, 50]` instead of the whole list. Only testing the alternative `items[-n:]` exposed the difference. In bug 3, the fix still produced `74.74000000000001`, and an empty cart returned `NaN`; neither problem appeared in the diagnosis, only when I ran edge cases. Bug 6 was hard for another reason: it fails in about one draw in five, so a single run proves nothing, and I needed 100,000 draws to measure it. The AI also made a documentation mistake: my first `fix_validation.md` was rejected by the automatic grader because it mixed implementation notes with results and gave no reproducible evidence that the tests had run.

## Human Role
Several decisions were not technical facts. Should an empty list of grades give `0.0` or `N/A`? A zero looks like a real grade, so I chose `None` and `N/A`. Should the participant picker handle an empty list? I decided not to, because choosing among nobody has no meaningful answer. Deciding which edge cases matter, and what the correct behavior is, required knowing the intent of the program, which the AI could only guess.

## Conclusion
AI made diagnosis much faster, but validation made the process slower overall, and that extra time was worth it. My trust is high for explanations of errors that come with evidence, such as stack traces and compiler warnings, and moderate for the fixes themselves, which I now treat as hypotheses to test. In real debugging, the AI works as a quick first reviewer, while the human defines the expected behavior, chooses the edge cases and signs off on the result.
