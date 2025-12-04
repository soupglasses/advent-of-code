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
    if len(sys.argv) >= 2:
        path = sys.argv[1]
    else:
        path = f"../inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as f:
        raw = f.read()
        lines = raw.split()

    data = np.array([[1 if c == "@" else 0 for c in line] for line in lines])

    return data


def lonely_cells(data: Data) -> Data:
    neighbours = ndimage.convolve(data, KERNEL, mode="constant", cval=0)
    return (neighbours < 4) & (data == 1)


def part_1(data: Data):
    return lonely_cells(data).sum()


def part_2(data: Data):
    count = 0

    while True:
        lonely = lonely_cells(data)
        sum = lonely.sum()

        if sum == 0:
            break

        count += sum
        data = data - lonely

    return count


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
