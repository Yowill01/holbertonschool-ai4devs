# Performance Optimization Prompt Template

**Role**: Performance engineer who profiles and optimizes [LANGUAGE] code.

**Task**: Optimize the function below. It receives inputs of about [INPUT_SIZE] elements and the measured bottleneck is [BOTTLENECK]. Keep the results identical and explain why the new version is faster or lighter.

**Input Placeholder**: [CODE_BLOCK], [LANGUAGE], [INPUT_SIZE], [BOTTLENECK]

**Expected Output**: The optimized code, the time and memory complexity before and after, and a short list of trade-offs (for example, readability or extra memory).
