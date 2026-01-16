---
name: python-best-practices
description: Python development best practices including type hints, error handling, and PEP 8 compliance
allowed-tools: Read, Edit, Write, Grep, Glob, Bash
---

# Python Best Practices

Apply these standards when writing or modifying Python code in this project.

## Code Style

- Follow PEP 8 conventions
- Use 4 spaces for indentation (no tabs)
- Maximum line length: 88 characters (Black formatter style)
- Use snake_case for functions and variables
- Use PascalCase for classes
- Use UPPER_CASE for constants

## Type Hints

Always include type hints for:
- Function parameters
- Return values
- Class attributes

```python
def process_duration(duration: str | None) -> int:
    """Convert duration string to seconds."""
    ...
```

## Error Handling

- Use specific exception types, not bare `except:`
- Always provide meaningful error messages
- Use context managers for resource management
- Log errors appropriately before re-raising

```python
try:
    result = parse_duration(input_str)
except ValueError as e:
    logger.error(f"Invalid duration format: {e}")
    raise
```

## Documentation

- Use docstrings for public functions and classes
- Follow Google or NumPy docstring style
- Include type information in docstrings when not using type hints

## Imports

- Group imports: stdlib, third-party, local
- Sort alphabetically within groups
- Prefer explicit imports over wildcards

```python
import os
import sys
from typing import Optional

import pytimeparse

from .utils import helper_function
```

## Security

- Never use `eval()` or `exec()` with user input
- Sanitize all subprocess arguments
- Use `shlex.quote()` for shell commands
- Avoid hardcoded credentials
