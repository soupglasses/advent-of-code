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


def part_1(data: Data) -> int:
    # Steps between wraps add up to a full lap: r->o->y->r scores the same as r->r.
    # So count wraps (b <= a) as N each, plus how far past r we end (since we start on r).
    return N * sum(b <= a for a, b in pairwise(data)) + data[-1]


def part_2(data: Data) -> int:
    # Duplicates score a perfect N. The best colors after go backwards from r
    # r->v->b->..., each losing 1 from perfect. Like part 1 the losses add up:
    # r->v->b loses the same as r->b. So score every step as perfect, then subtract
    # the loss of reaching the color furtherst away from r (since we start on r).
    return N * (len(data) - 1) - (N - min(c or N for c in data))


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
