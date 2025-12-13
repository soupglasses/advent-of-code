#!/usr/bin/env python3
"""
Day 09: Movie Theater

https://adventofcode.com/2025/day/9
"""

import sys
from itertools import combinations, compress

from shapely import Point, Polygon, box


class Day09:
    def __init__(self):
        path = sys.argv[1] if len(sys.argv) >= 2 else "inputs/example_09.txt"

        with open(path, encoding="utf-8") as file:
            lines = file.read().splitlines()

        self.points = [
            Point(int(x), int(y)) for x, y in (line.split(",", 1) for line in lines)
        ]

        self.rectangles = [
            box(
                min(p1.x, p2.x),
                min(p1.y, p2.y),
                max(p1.x, p2.x),
                max(p1.y, p2.y),
            )
            for p1, p2 in combinations(self.points, 2)
        ]

        self.mul_points = [
            (x2 - x1 + 1) * (y2 - y1 + 1)
            for x1, y1, x2, y2 in (rect.bounds for rect in self.rectangles)
        ]

    def part_1(self) -> int:
        return int(max(self.mul_points))

    def part_2(self) -> int:
        tiles_shape = Polygon(self.points)

        return int(
            max(compress(self.mul_points, map(tiles_shape.contains, self.rectangles)))
        )


def main():
    day_09 = Day09()

    print(day_09.part_1())
    print(day_09.part_2())


if __name__ == "__main__":
    main()
