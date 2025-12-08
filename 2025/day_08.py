#!/usr/bin/env python3
"""
Day 08: Playground

https://adventofcode.com/2025/day/8
"""

import sys
from functools import reduce
import operator

import numpy as np
from scipy.spatial.distance import pdist, squareform
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components, minimum_spanning_tree


DAY = "08"
Data = np.ndarray


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else f"inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as file:
        lines = file.read().split()

    return np.array([[int(num) for num in line.split(",")] for line in lines])


def count_clusters(points: Data, n_edges: int) -> np.ndarray:
    n_points = len(points)
    distances = pdist(points)

    # Rough sorting to find the n smallest edges.
    n_edges = min(n_edges, distances.size)
    nearest_indices = np.argpartition(distances, n_edges - 1)[:n_edges]

    # Restore point-indexes from the flattened upper-triangle representation.
    # Inefficient, using large triu_indices table rather than calculating indexes directly.
    iu, ju = np.triu_indices(n_points, k=1)
    i = iu[nearest_indices]
    j = ju[nearest_indices]

    # Use a undirected sparse adjacency matrix to calculate the connected points.
    row = np.concatenate([i, j])
    col = np.concatenate([j, i])
    data = np.ones(row.size)
    adj_matrix = csr_matrix((data, (row, col)), shape=(n_points, n_points))
    _, labels = connected_components(adj_matrix, directed=False)

    return np.bincount(labels)


def part_1(data: Data) -> int:
    is_example_data = data.shape[0] == 20
    depth = 10 if is_example_data else 1000

    return reduce(operator.mul, np.sort(count_clusters(data, depth))[-3:][::-1])


def part_2(data: Data) -> int:
    distances_matrix = squareform(pdist(data))
    # Part 2 can use Kruskal's algorithmn directly.
    mst = minimum_spanning_tree(distances_matrix)

    # Longest edge will be the last edge to create the full tree.
    i, j = np.unravel_index(mst.argmax(), mst.shape)

    return int(data[i][0] * data[j][0])


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
