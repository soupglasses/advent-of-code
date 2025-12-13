#!/usr/bin/env python3
"""
Day 04: Printing Department

https://adventofcode.com/2025/day/4
"""

import sys
import numpy as np
from scipy import ndimage

DAY = "04"
Data = np.ndarray

KERNEL = np.array([[1, 1, 1], [1, 0, 1], [1, 1, 1]])


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else f"inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as file:
        lines = file.read().splitlines()

    return np.array([[1 if char == "@" else 0 for char in line] for line in lines])


def lonely_cells(data: Data) -> Data:
    neighbours = ndimage.correlate(data, KERNEL, mode="constant", cval=0)
    return (neighbours < 4) & (data == 1)


def part_1(data: Data):
    return lonely_cells(data).sum()


def part_2(data: Data):
    count = 0
    while (lonely := lonely_cells(data)).any():
        count += lonely.sum()
        data = data - lonely
    return count


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
