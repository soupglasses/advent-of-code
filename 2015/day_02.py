#!/usr/bin/env python3
"""
Day 02: I Was Told There Would Be No Math

https://adventofcode.com/2015/day/2
"""

import heapq
from math import prod


def parse_data(path):
    return [list(map(int, line.split("x"))) for line in open(path).readlines()]


def rect_sides(line):
    return [line[0] * line[1], line[1] * line[2], line[2] * line[0]]


def part_1(data):
    return sum(2 * sum(x) + min(x) for x in map(rect_sides, data))


def part_2(data):
    return sum(2 * sum(heapq.nsmallest(2, line)) + prod(line) for line in data)


def main():
    import sys

    data = parse_data(
        sys.argv[1] if len(sys.argv) > 1 else f"inputs/example_{__file__[-5:-3]}.txt"
    )

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
