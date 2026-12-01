#!/usr/bin/env python3
"""
Day 01: Dusty Shed

https://adventofcode.com/2026/day/1
"""

import sys
import polars as pl

DAY = "01"
Data = pl.DataFrame


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else f"inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as file:
        lines = pl.Series(file.read().split()).cast(pl.Int64).value_counts()

    return lines


def part_1(data: Data):
    return data.top_k(3, by="count")[""].product()


def part_2(data: Data):
    return data.bottom_k(3, by="count")[""].product()


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
