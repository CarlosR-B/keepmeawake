---
name: code-quality
description: Code quality standards including review criteria, refactoring patterns, and maintainability guidelines
allowed-tools: Read, Edit, Grep, Glob
---

# Code Quality Standards

Apply these quality standards when reviewing, writing, or modifying code.

## Review Checklist

### Correctness
- [ ] Logic is sound and handles all cases
- [ ] Edge cases are considered (empty inputs, nulls, boundaries)
- [ ] Error handling is comprehensive
- [ ] No off-by-one errors

### Security
- [ ] No hardcoded secrets
- [ ] Input is validated/sanitized
- [ ] No injection vulnerabilities
- [ ] Secure defaults are used

### Performance
- [ ] No unnecessary loops or iterations
- [ ] Appropriate data structures used
- [ ] No memory leaks or resource exhaustion
- [ ] Lazy loading where appropriate

### Maintainability
- [ ] Code is self-documenting
- [ ] Functions are single-purpose
- [ ] No magic numbers (use constants)
- [ ] Consistent naming conventions

## Refactoring Patterns

### Extract Method
When a function is doing too much:
```python
# Before
def process():
    # 50 lines of mixed logic

# After
def process():
    validate_input()
    transform_data()
    save_results()
```

### Replace Magic Numbers
```python
# Before
if retry_count > 3:

# After
MAX_RETRIES = 3
if retry_count > MAX_RETRIES:
```

### Simplify Conditionals
```python
# Before
if x is not None and x != "" and len(x) > 0:

# After
if x:  # For most cases
```

## Code Smells to Avoid

1. **Long Methods**: Keep functions under 20 lines
2. **Deep Nesting**: Maximum 3 levels of indentation
3. **Long Parameter Lists**: Use objects/dataclasses for >3 params
4. **Duplicate Code**: Extract shared logic
5. **Dead Code**: Remove unused functions/variables
6. **Comments Explaining Bad Code**: Rewrite the code instead

## Testing Requirements

- Unit tests for business logic
- Integration tests for external dependencies
- Edge case coverage
- Meaningful test names describing behavior
