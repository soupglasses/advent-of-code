#!/usr/bin/env python3
"""
Day 10: Factory

https://adventofcode.com/2025/day/10
"""

import re
import sys
from collections import deque
from dataclasses import dataclass
from typing import Callable

DAY = "10"

Indicators = tuple[int, ...]
ButtonGroup = tuple[int, ...]
ButtonGroups = list[ButtonGroup]
Joltages = tuple[int, ...]
Machine = tuple[Indicators, ButtonGroups, Joltages]


@dataclass
class State:
    state: tuple[int, ...]
    button_group: tuple[int, ...]
    depth: int


Data = list[Machine]

RE_LINE = re.compile(r"\[(?P<indicators>.+)\] (?P<buttons>[^{]+)\{(?P<joltages>.+)\}")
RE_BUTTONS = re.compile(r"\(([\d,]+)\)")


def parse_data() -> Data:
    path = sys.argv[1] if len(sys.argv) >= 2 else f"inputs/example_{DAY}.txt"

    with open(path, encoding="utf-8") as file:
        lines = file.read().splitlines()

    machines = []

    for line in lines:
        if not (match := RE_LINE.match(line)):
            raise RuntimeError(f"Line unparseable: {line!r}")

        target = tuple(1 if char == "#" else 0 for char in match.group("indicators"))

        button_groups = [
            tuple(int(num) for num in button.split(","))
            for button in RE_BUTTONS.findall(match.group("buttons"))
        ]

        joltages = tuple(int(num) for num in match.group("joltages").split(","))

        machines.append((target, button_groups, joltages))

    return machines


def toggle_indicators(
    indicators: tuple[int, ...], buttons: ButtonGroup
) -> tuple[int, ...]:
    indicators_list = list(indicators)
    for button in buttons:
        indicators_list[button] = 0 if indicators_list[button] else 1
    return tuple(indicators_list)


def sum_joltages(joltages: tuple[int, ...], buttons: ButtonGroup) -> tuple[int, ...]:
    joltages_list = list(joltages)
    for button in buttons:
        joltages_list[button] += 1
    return tuple(joltages_list)


def BFS(
    next_state_func: Callable[[tuple[int, ...], ButtonGroup], tuple[int, ...]],
    target: tuple[int, ...],
    button_groups: ButtonGroups,
) -> int:
    initial = tuple([0] * len(target))

    visited = set()
    queue = deque(State(initial, button_group, 0) for button_group in button_groups)

    while queue:
        state = queue.popleft()
        state_key = (state.state, state.button_group)

        if state_key in visited:
            continue
        visited.add(state_key)

        next_state = next_state_func(state.state, state.button_group)

        if next_state == target:
            return state.depth + 1

        for buttons in button_groups:
            queue.append(State(next_state, buttons, state.depth + 1))

    raise RuntimeError("No solution found")


def part_1(machines: Data) -> int:
    return sum(
        BFS(toggle_indicators, indicators, button_groups)
        for indicators, button_groups, _ in machines
    )


def part_2(machines: Data) -> int:
    return sum(
        BFS(sum_joltages, joltages, button_groups)
        for _, button_groups, joltages in machines
    )


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
