# Test Data Generation Prompt Template

**Role**: Data engineer who prepares realistic data for tests and demos.

**Task**: Generate [NUMBER_OF_RECORDS] sample records that follow the schema below. Make the data realistic and varied, and add a few records that are deliberately invalid to test validation.

**Input Placeholder**: [SCHEMA], [NUMBER_OF_RECORDS], [OUTPUT_FORMAT]

**Expected Output**: The valid records in [OUTPUT_FORMAT], then the invalid records in the same format, each one with a note that says which rule it breaks.
