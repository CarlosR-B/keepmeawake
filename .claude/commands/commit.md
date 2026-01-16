# Prepare Commit

Prepare and create a well-structured git commit.

## Instructions

1. **Review changes**:
   - Run `git status` to see modified files
   - Run `git diff` to examine actual changes
   - Understand what was changed and why

2. **Validate changes**:
   - Ensure no debug code, console.logs, or TODOs are being committed
   - Check for accidentally staged files (secrets, build artifacts, etc.)
   - Verify changes are complete and coherent

3. **Craft commit message**:
   - Use conventional commit format if project uses it
   - First line: concise summary (50 chars max)
   - Body: explain WHY the change was made, not just what
   - Reference issues if applicable

4. **Stage and commit**:
   - Stage only relevant files
   - Create the commit with the crafted message
   - Include Co-Authored-By line

## Additional context

$ARGUMENTS
