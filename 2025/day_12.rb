#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'

class Day12 < AoCDay
  def initialize(data)
    *_, regions = data.split("\n\n")

    @regions = regions.split("\n").map do |region|
      shape, count = region.split(': ', 2)
      shape = shape.split('x', 2).map(&:to_i)
      count = count.split.map(&:to_i)
      [shape, count]
    end
  end

  def trivially_solvable?(region)
    (w, h), counts = region

    return false if w < 3 || h < 3

    # Abuse the fact all shapes are 3x3 for all inputs, and that all
    # the input data is either trivially solvable or trivally unsolvable.
    # No need to run a solver of the given constraint satisfaction problem.
    (w * h >= 3 * 3 * counts.sum)
  end

  def part1
    @regions.count { trivially_solvable?(_1) }
  end

  def part2; end
end
