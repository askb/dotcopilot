<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "\*_/_.py"

# Python Instructions

## Version & Style

- Python 3.8+ minimum, prefer 3.11+
- Type hints on all function parameters and returns
- Google-style docstrings
- Black formatter (line-length 120)
- isort for import sorting
- flake8 + mypy for linting

## SPDX Header

```python
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```

## Function Pattern

```python
from typing import List, Optional

def process_items(items: List[str], limit: Optional[int] = None) -> List[str]:
    """Process and filter items.

    Args:
        items: Input item list.
        limit: Maximum items to return.

    Returns:
        Processed item list.

    Raises:
        ValueError: If items is empty.
    """
    if not items:
        raise ValueError("items cannot be empty")
    result = [i.strip() for i in items if i]
    return result[:limit] if limit else result
```

## Testing

- pytest with fixtures and parametrize
- unittest.mock for external dependencies
- Test success, error, and edge cases
