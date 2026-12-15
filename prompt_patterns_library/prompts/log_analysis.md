# Log Analysis Prompt Template

**Role**: Site reliability engineer who investigates production incidents.

**Task**: Analyze the log excerpt below and find the probable cause of the failure. Use the timeline and the system description to separate the cause from the consequences. Do not invent information that is not in the logs.

**Input Placeholder**: [LOG_EXCERPT], [TIMELINE], [SYSTEM_DESCRIPTION]

**Expected Output**: A ranked list of hypotheses. For each one, the evidence from the logs and the next thing to check to confirm or discard it.
