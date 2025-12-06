#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require 'minitest'

class Day01 < AoCDay
  def initialize(data)
    @lists =
      data
      .scan(/([LR])(\d+)/)
      .map { |direction, change| direction == 'L' ? -change.to_i : change.to_i }
  end

  def count_passes_over_zero(from_val, change)
    return 0 if change.zero?

    to_val = from_val + change
    to_val = to_val.abs + 100 if to_val <= 0

    passes = to_val / 100
    passes -= 1 if from_val.zero? && change.negative?

    passes
  end

  def part1
    @lists
      .each_with_object([50]) { |change, dials| dials.append((dials.last + change) % 100) }
      .count(0)
  end

  def part2
    @lists
      .each_with_object([[50, 0]]) do |change, accum|
        dial, count = accum.last
        accum.append([(dial + change) % 100, count + count_passes_over_zero(dial, change)])
      end
      .last[1]
  end
end

class Day01Test < Minitest::Test
  def setup
    @day = Day01.new_from_example_file
  end

  def test_count_passes_over_zero_sanity
    assert_equal 1, @day.count_passes_over_zero(50, -50)
    assert_equal 0, @day.count_passes_over_zero(50, -49)
    assert_equal 1, @day.count_passes_over_zero(50, 51)
    assert_equal 0, @day.count_passes_over_zero(0, 0)
    assert_equal 1, @day.count_passes_over_zero(99, 1)
    assert_equal 2, @day.count_passes_over_zero(50, 151)
    assert_equal 2, @day.count_passes_over_zero(1, -101)
  end

  def test_count_passes_over_zero_part2
    assert_equal 1, @day.count_passes_over_zero(50, -68)
    assert_equal 0, @day.count_passes_over_zero(82, -30)
    assert_equal 1, @day.count_passes_over_zero(52, 48)
    assert_equal 0, @day.count_passes_over_zero(0, -5)
    assert_equal 1, @day.count_passes_over_zero(95, 60)
    assert_equal 1, @day.count_passes_over_zero(55, -55)
    assert_equal 0, @day.count_passes_over_zero(0, -1)
    assert_equal 1, @day.count_passes_over_zero(99, -99)
    assert_equal 0, @day.count_passes_over_zero(0, 14)
    assert_equal 1, @day.count_passes_over_zero(14, -82)
  end
end
