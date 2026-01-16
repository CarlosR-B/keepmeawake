# Code Review

Perform a comprehensive code review of the specified files or recent changes.

## Instructions

1. **Identify scope**: If `$ARGUMENTS` is provided, review those specific files. Otherwise, review staged changes or recent modifications.

2. **Analyze for**:
   - Code correctness and logic errors
   - Security vulnerabilities (injection, XSS, hardcoded secrets)
   - Performance issues and inefficiencies
   - Code style and readability
   - Error handling completeness
   - Edge cases and boundary conditions

3. **For Python code specifically**:
   - Type hint usage and correctness
   - PEP 8 compliance
   - Proper exception handling
   - Resource management (context managers, file handles)

4. **Output format**:
   - List issues by severity: Critical > High > Medium > Low
   - Provide specific line references
   - Suggest concrete fixes for each issue

## Target

$ARGUMENTS
