"""Day-0 smoke test: confirms the test/lint/type toolchain is wired up.

Replace/extend once real unit tests exist for apps/, platform/, agents/.
"""

import pytest


@pytest.mark.unit
def test_toolchain_is_wired_up() -> None:
    assert 1 + 1 == 2
