#!/usr/bin/env python3
"""
Day 02: Fulminating Farmland

https://adventofcode.com/2026/day/2
"""

import sys
from itertools import pairwise

COLORS = "roygbv"
N = len(COLORS)

DAY = "02"
Data = list[int]


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else f"inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as file:
        return [0] + [COLORS.index(c) for c in file.read().strip()]


def dist(a: int, b: int) -> int:
    return (b - a - 1) % N + 1


def part_1(data: Data) -> int:
    return sum(dist(a, b) for a, b in pairwise(data))


def part_2(data: Data) -> int:
    return part_1(sorted(data, key=lambda c: -c % N))


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
