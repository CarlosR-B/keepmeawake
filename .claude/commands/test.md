# Run Tests

Execute tests and analyze results.

## Instructions

1. **Discover test framework**: Check for pytest, unittest, or other test configurations.

2. **Run tests**:
   - If `$ARGUMENTS` specifies files/patterns, run those specific tests
   - Otherwise, run the full test suite
   - Use verbose output to capture details

3. **On failure**:
   - Identify the root cause of each failing test
   - Suggest specific fixes
   - Check if failures are due to code bugs or outdated tests

4. **Report**:
   - Total tests: passed/failed/skipped
   - Coverage if available
   - Performance of slow tests (>1s)

## Target

$ARGUMENTS
