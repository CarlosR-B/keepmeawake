# Refactor Code

Refactor code to improve quality without changing behavior.

## Instructions

1. **Identify target**: Use `$ARGUMENTS` to determine what to refactor. If not specified, identify candidates based on code smells.

2. **Analyze current state**:
   - Understand the existing functionality completely
   - Identify tests that cover this code
   - Document current behavior

3. **Plan refactoring**:
   - Extract methods for long functions (>20 lines)
   - Reduce complexity (nested conditionals, long parameter lists)
   - Improve naming for clarity
   - Remove duplication (DRY)
   - Apply appropriate design patterns

4. **Execute safely**:
   - Make small, incremental changes
   - Preserve external behavior exactly
   - Run tests after each change if available

5. **Verify**: Ensure all existing tests still pass.

## Target

$ARGUMENTS
