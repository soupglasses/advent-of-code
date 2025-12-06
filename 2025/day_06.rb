#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'

class Day06 < AoCDay
  def initialize(data)
    *numbers, operators = data.split("\n")

    @numbers = numbers
    @operators = operators.split.map(&:to_sym)
  end

  def part1
    numbers = @numbers.map { _1.split.map(&:to_i) }

    ([@operators] + numbers)
      .transpose
      .map { |operator, *numbers| numbers.inject(operator) }
      .sum
  end

  def part2
    numbers = @numbers
              .map { _1.split('') }.transpose.map { _1.join('') }
              .chunk { _1.chars.all?(' ') }.reject { |is_space, _| is_space }.map(&:last)
              .map { _1.map(&:to_i) }

    @operators
      .zip(numbers)
      .map { |operator, numbers| numbers.inject(operator) }
      .sum
  end
end
