<!-- SPDX-License-Identifier: Apache-2.0 -->

## <!-- SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com> -->

## applyTo: "\*_/_.py"

# Python Standards

## Version & Style

- Python 3.8+ minimum, prefer 3.11+
- Type hints on all function parameters and returns
- Google-style docstrings
- Black formatter (line-length 120)
- isort for import sorting
- flake8 + mypy for linting

## SPDX Header

<!-- REUSE-IgnoreStart -->

```python
# SPDX-License-Identifier: Apache-2.0  # LF infra repos
# SPDX-License-Identifier: EPL-1.0     # ODL project repos
# SPDX-FileCopyrightText: 2025 Anil Belur <askb23@gmail.com>
```

<!-- REUSE-IgnoreEnd -->

## Function Pattern

```python
from typing import List, Optional

def filter_items(items: List[str], prefix: Optional[str] = None) -> List[str]:
    """Filter items by optional prefix.

    Args:
        items: List of item strings.
        prefix: Optional prefix filter.

    Returns:
        Filtered list of items.

    Raises:
        ValueError: If items is empty.
    """
    if not items:
        raise ValueError("items cannot be empty")
    if prefix:
        return [i for i in items if i.startswith(prefix)]
    return items
```

## Testing

- pytest with fixtures
- unittest.mock for external dependencies
- Test both success and error paths
