"""Replay the synthetic example offline. Uses only the Python standard library."""
from collections.abc import Callable, Iterable

Event = tuple[str | None, int]
Key = Callable[[Event], object]


def first_by(rows: Iterable[Event], key: Key) -> list[Event]:
    seen: set[object] = set()
    result = []
    for row in rows:
        identity = key(row)
        if identity not in seen:
            result.append(row)
            seen.add(identity)
    return result


def scoped_dedup(rows: Iterable[Event]) -> list[Event] | None:
    items = list(rows)
    # None is HOLD, not an empty successful result.
    if any(not source for source, _ in items):
        return None
    return first_by(items, lambda row: row)


def main() -> None:
    single = [("north", 17), ("north", 17), ("north", 18)]
    multiple = [("north", 17), ("north", 17), ("south", 17), ("south", 18)]
    expected = [("north", 17), ("south", 17), ("south", 18)]
    checks = [
        ("single-source baseline repeats delivery", len(single) == 3),
        ("ID-only removes retry and keeps distinct ID", first_by(single, lambda e: e[1]) == [single[0], single[2]]),
        ("cross-source counterexample rejects ID-only", first_by(multiple, lambda e: e[1]) == [multiple[0], multiple[3]]),
        ("scoped key preserves distinct deliveries in order", scoped_dedup(multiple) == expected),
        ("missing scope holds without emitting a partial result", scoped_dedup(multiple + [(None, 17)]) is None),
        ("scoped rule preserves the original success", scoped_dedup(single) == [single[0], single[2]]),
    ]
    for name, passed in checks:
        print(f"{'PASS' if passed else 'FAIL'} {name}")
    if not all(passed for _, passed in checks):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
