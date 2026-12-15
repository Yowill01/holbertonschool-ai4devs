# Prompt Use Cases

## Code Quality
- **Refactoring**
  - **Goal**: Improve readability and maintainability without changing behavior
  - **Input**: Source function in [LANGUAGE] and any constraints (public API must not change, no new dependencies)
  - **Output**: Refactored code + an explanation of each change

- **Style Enforcement**
  - **Goal**: Enforce consistent naming and formatting according to a style guide
  - **Input**: Code block and the name of the [STYLE GUIDE] (for example PEP 8 or semistandard)
  - **Output**: Rewritten code + a list of the violations that were fixed

- **Performance Optimization**
  - **Goal**: Reduce running time or memory use of a slow function
  - **Input**: Function in [LANGUAGE], typical input size and the measured bottleneck
  - **Output**: Optimized code + time complexity before and after + trade-offs

## Debugging
- **Error Diagnosis**
  - **Goal**: Find and explain the root cause of an error
  - **Input**: Code, full stack trace or compiler output, and the expected behavior
  - **Output**: Root cause + suggested fix + a way to verify that the fix works

- **Edge Case Discovery**
  - **Goal**: Find inputs that make a function fail or behave incorrectly
  - **Input**: Function and a short description of what it should do
  - **Output**: List of edge-case inputs, each with the expected result and the likely actual result

- **Log Analysis**
  - **Goal**: Identify the probable cause of a failure from application logs
  - **Input**: Log excerpt, approximate timeline and a short description of the system
  - **Output**: Ranked hypotheses + what to check next for each one

## Documentation
- **Docstring Generation**
  - **Goal**: Document a function so that another developer can use it without reading its body
  - **Input**: Function in [LANGUAGE] and the docstring [FORMAT] to follow
  - **Output**: Docstring with description, parameters, return value and exceptions

- **README Drafting**
  - **Goal**: Write a clear README for a project or folder
  - **Input**: Project description, installation steps, folder structure and usage examples
  - **Output**: README in Markdown with title, description, installation, usage and structure sections

- **Code Explanation for Onboarding**
  - **Goal**: Help a new team member understand unfamiliar code
  - **Input**: Code block and the reader's experience level (beginner, intermediate)
  - **Output**: Step-by-step explanation + glossary of the terms used

## Testing
- **Unit Test Generation**
  - **Goal**: Create tests that cover normal, edge and error cases
  - **Input**: Function in [LANGUAGE], its specification and the [TEST FRAMEWORK]
  - **Output**: Test file with named test cases + a list of the cases covered

- **Test Data Generation**
  - **Goal**: Produce realistic sample data for tests and demos
  - **Input**: Data schema (fields, types, constraints) and the number of records
  - **Output**: Valid sample records + a few deliberately invalid records

- **Test Failure Triage**
  - **Goal**: Decide whether a failing test points to a bug in the code or in the test itself
  - **Input**: Failing test output, the test code and the function under test
  - **Output**: Verdict (code bug or test bug) + suggested fix + reasoning
