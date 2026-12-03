#!/usr/bin/env python3
"""
Day 03: Foggy Forest

https://adventofcode.com/2026/day/3
"""

import sys
import numpy as np


def parse_data():
    path = sys.argv[1] if len(sys.argv) >= 2 else "inputs/example_03.txt"

    with open(path, encoding="utf-8") as file:
        return np.array([list(line) for line in file.read().splitlines()]) == "#"


def square(s, t):
    return np.array([(0, t), (t, s), (s, s - t), (s - t, 0)])


def erode(A, Q):
    h, w = A.shape - Q.max(axis=0)
    return np.logical_and.reduce([A[r : r + h, c : c + w] for r, c in Q])


def part_1(A) -> int:
    return sum(erode(A, square(s, 0)).sum() for s in range(1, min(A.shape)))


def part_2(A) -> int:
    return sum(
        erode(A, square(s, t)).sum() for s in range(1, min(A.shape)) for t in range(s)
    )


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
