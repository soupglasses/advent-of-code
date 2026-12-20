#!/usr/bin/env python3
"""
Day 04: Perilous Pier

https://adventofcode.com/2026/day/4
"""

import sys
from itertools import combinations

Data = list[str]


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else "inputs/example_04.txt"

    with open(path, encoding="utf-8") as file:
        return [line for line in file.read().splitlines()]


def strong_period(word: str) -> int:
    known = [(i, c) for i, c in enumerate(word) if c != "?"]
    D = {j - i for (i, a), (j, b) in combinations(known, 2) if a != b}
    return next(p for p in range(1, len(word) + 1) if all(d % p for d in D))


def part_1(data: Data) -> int:
    return sum(map(strong_period, data))


def part_2(data: Data) -> int:
    return strong_period("".join(data))


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
