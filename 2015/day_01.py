#!/usr/bin/env python3
"""
Day 01: Not Quite Lisp

https://adventofcode.com/2015/day/1
"""

from itertools import accumulate


def parse_data(path):
    return [1 if c == "(" else -1 for c in open(path).read().strip()]


def part_1(data) -> int:
    return sum(data)


def part_2(data) -> int:
    return next(i + 1 for i, s in enumerate(accumulate(data)) if s == -1)


def main():
    import sys

    data = parse_data(
        sys.argv[1] if len(sys.argv) > 1 else f"inputs/example_{__file__[-5:-3]}.txt"
    )

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
