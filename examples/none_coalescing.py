"""Python 3.16 の ?? と or を比較する。"""

for value in (None, 0, False, "", [], 42):
    result = value ?? 100
    expected = value if value is not None else 100
    assert result == expected
    print(f"{value!r:>5}  ?? 100 → {result!r:<5}  or 100 → {value or 100!r}")

# 左辺が None 以外なら右辺は評価されない。
assert (0 ?? (1 / 0)) == 0
assert (None ?? None ?? "guest") == "guest"
