#!/usr/bin/env python3
"""
Day 04: Perilous Pier

https://adventofcode.com/2026/day/4
"""

import sys

import numpy as np
from scipy.signal import correlate

Data = list[np.ndarray]


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else "inputs/example_04.txt"

    with open(path, encoding="utf-8") as file:
        return [
            np.array([0 if c == "?" else ord(c) - ord("a") + 1 for c in line])
            for line in file.read().splitlines()
        ]


def strong_period(w: np.ndarray) -> int:
    # Clifford, P., & Clifford, R. (2007). Simple deterministic wildcard matching.
    # Information Processing Letters, 101(2), 53-54.
    # https://doi.org/10.1016/j.ipl.2006.08.002

    # Time O(n log n), space O(n). Letters ≥ 1, holes = 0.
    # S[d] = Σ x·y·(x − y)²,  x = w[i], y = w[i+d]
    #      = Σ x³y − 2 Σ x²y² + Σ xy³
    S = correlate(w**3, w) - 2 * correlate(w**2, w**2) + correlate(w, w**3)
    S = S[-len(w) :]  # keep distances d ≥ 0

    return next(p for p in range(1, len(w) + 1) if not S[p::p].any())


def part_1(data: Data) -> int:
    return sum(map(strong_period, data))


def part_2(data: Data) -> int:
    return strong_period(np.concatenate(data))


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
