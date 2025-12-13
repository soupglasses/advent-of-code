#!/usr/bin/env python3
"""
Day 10: Factory

https://adventofcode.com/2025/day/10
"""

import re
import sys

import z3

DAY = "10"

Targets = tuple[int, ...]
Indicators = Targets
Joltages = Targets
ButtonGroup = tuple[int, ...]
ButtonGroups = list[ButtonGroup]
Machine = tuple[Indicators, ButtonGroups, Joltages]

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


def z3_solver(
    button_groups: ButtonGroups, targets: tuple[int, ...], use_modulo: bool
) -> int:
    presses = [z3.Int(f"press{button_idx}") for button_idx in range(len(button_groups))]

    solver = z3.Optimize()
    solver.add(*[press >= 0 for press in presses])

    for position_idx, target_value in enumerate(targets):
        total = sum(
            presses[button_idx]
            for button_idx, button_group in enumerate(button_groups)
            if position_idx in button_group
        )
        solver.add(total % 2 == target_value if use_modulo else total == target_value)

    solver.minimize(sum(presses))
    assert solver.check() == z3.sat

    model = solver.model()
    return sum(model[press].as_long() for press in presses)  # type: ignore


def part_1(machines: Data) -> int:
    return sum(
        z3_solver(button_groups, indicators, use_modulo=True)
        for indicators, button_groups, _ in machines
    )


def part_2(machines: Data) -> int:
    return sum(
        z3_solver(button_groups, joltages, use_modulo=False)
        for _, button_groups, joltages in machines
    )


def main():
    data = parse_data()

    print(part_1(data))
    print(part_2(data))


if __name__ == "__main__":
    main()
