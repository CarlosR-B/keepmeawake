---
name: testing
description: Testing best practices for Python projects including pytest patterns and test organization
allowed-tools: Read, Edit, Write, Bash, Grep, Glob
---

# Testing Best Practices

Guidelines for writing and organizing tests in Python projects.

## Test Framework

Use pytest as the primary test framework:

```bash
pip install pytest pytest-cov
```

## Test Organization

```
project/
├── src/
│   └── module.py
└── tests/
    ├── __init__.py
    ├── conftest.py      # Shared fixtures
    ├── test_module.py   # Unit tests
    └── integration/
        └── test_integration.py
```

## Naming Conventions

- Test files: `test_<module>.py`
- Test functions: `test_<behavior>_<condition>_<expected>`

```python
def test_parse_duration_with_minutes_returns_seconds():
    assert parse_duration("5m") == 300

def test_parse_duration_with_invalid_input_raises_error():
    with pytest.raises(ValueError):
        parse_duration("invalid")
```

## Fixtures

Use fixtures for reusable test setup:

```python
# conftest.py
import pytest

@pytest.fixture
def sample_config():
    return {"duration": "5m", "verbose": True}

# test_module.py
def test_process_config(sample_config):
    result = process(sample_config)
    assert result.duration == 300
```

## Parametrized Tests

Test multiple inputs efficiently:

```python
@pytest.mark.parametrize("input,expected", [
    ("5m", 300),
    ("1h", 3600),
    ("1h30m", 5400),
])
def test_parse_duration(input, expected):
    assert parse_duration(input) == expected
```

## Mocking

Mock external dependencies:

```python
from unittest.mock import patch, MagicMock

def test_caffeinate_called_with_correct_args():
    with patch("subprocess.run") as mock_run:
        keep_awake(duration=300)
        mock_run.assert_called_once_with(
            ["caffeinate", "-dim", "-t", "300"],
            check=True
        )
```

## Coverage

Run tests with coverage:

```bash
pytest --cov=src --cov-report=term-missing
```

Aim for >80% coverage on business logic.

## Test Categories

Use markers for test categorization:

```python
@pytest.mark.slow
def test_long_running_operation():
    ...

@pytest.mark.integration
def test_external_api():
    ...
```

Run specific categories:
```bash
pytest -m "not slow"
pytest -m integration
```
