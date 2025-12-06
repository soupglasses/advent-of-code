#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require 'minitest'

class Day02 < AoCDay
  def initialize(data)
    @id_ranges =
      data
      .split(',')
      .map { |elem| elem.split('-').map(&:to_i) }
  end

  def next_double_pattern(digit)
    str_digit = digit.to_s

    # Odd Case
    return next_double_pattern(10**str_digit.size) if str_digit.size.odd?

    # All nines Case
    return next_double_pattern(10**str_digit.size) if str_digit.chars.all?('9')

    # Split case
    middle = str_digit.size / 2
    left = str_digit[...middle]
    right = str_digit[middle...]

    ((left <= right ? left.succ : left) * 2).to_i
  end

  def next_repeating_pattern(digit)
    str_digit = digit.to_s

    # Single digit case
    return next_repeating_pattern(10) if str_digit.size == 1

    # All nines case
    return next_repeating_pattern(10**str_digit.size) if str_digit.chars.all?('9')

    middle = str_digit.size / 2
    best_candidate = Float::INFINITY

    (1..middle).each do |size|
      next unless str_digit.size % size == 0

      # N case
      next_value = (str_digit[...size] * (str_digit.size / size)).to_i
      best_candidate = next_value if digit < next_value && next_value < best_candidate

      # N + 1 case
      next_value = (str_digit[...size].to_i.succ.to_s * (str_digit.size / size)).to_i
      best_candidate = next_value if digit < next_value && next_value < best_candidate
    end

    # Wraparound case
    return next_repeating_pattern(10**str_digit.size) if best_candidate == Float::INFINITY

    best_candidate
  end

  def find_invalid_ids(generator_method, start_id, end_id)
    Enumerator
      .produce(start_id) { method(generator_method).call(_1) }
      .take_while { _1 <= end_id }
      .drop(1)
  end

  def part1
    @id_ranges
      .flat_map { |(start_id, end_id)| find_invalid_ids(:next_double_pattern, start_id - 1, end_id) }
      .sum
  end

  def part2
    @id_ranges
      .flat_map { |(start_id, end_id)| find_invalid_ids(:next_repeating_pattern, start_id - 1, end_id) }
      .sum
  end
end

class Day02Test < Minitest::Test
  def setup
    @day = Day02.new_from_example_file
  end

  def test_next_double_pattern
    assert_equal 22, @day.next_double_pattern(11), 'should be non inclusive'
    assert_equal 1010, @day.next_double_pattern(99), 'should do 99 -all nines-> 100 -odd-> 1000 -split-> 1010'

    # Example 1
    assert_equal 99, @day.next_double_pattern(95)
    assert_equal 1010, @day.next_double_pattern(998)
    assert_equal 1_188_511_885, @day.next_double_pattern(1_188_511_880)
    assert_equal 222_222, @day.next_double_pattern(222_220)
    assert_equal 446_446, @day.next_double_pattern(446_443)
    assert_equal 38_593_859, @day.next_double_pattern(38_593_856)
  end

  def test_next_repeating_pattern
    assert_equal 124_124, @day.next_repeating_pattern(123_456), 'should do 3+1 case'
    assert_equal 614_614, @day.next_repeating_pattern(614_234), 'should do 3 case'
    assert_equal 615_615, @day.next_repeating_pattern(614_614), 'should do 3+1 case'
    assert_equal 616_161, @day.next_repeating_pattern(615_615), 'should do 2 case'
    assert_equal 111, @day.next_repeating_pattern(99), 'should do all nines case to 1 case'
    assert_equal 222, @day.next_repeating_pattern(200), 'should do 1 case'
    assert_equal 222, @day.next_repeating_pattern(169), 'should do 1+1 case'
    assert_equal 11, @day.next_repeating_pattern(1), 'should do single digit case to 1 case'

    # Example 2
    assert_equal 11, @day.next_repeating_pattern(11 - 1)
    assert_equal 22, @day.next_repeating_pattern(11)
    assert_equal 999, @day.next_repeating_pattern(998 - 1)
    assert_equal 1010, @day.next_repeating_pattern(999)
    assert_equal 1_188_511_885, @day.next_repeating_pattern(1_188_511_880 - 1)
    assert_equal 222_222, @day.next_repeating_pattern(222_220 - 1)
    assert_equal 446_446, @day.next_repeating_pattern(446_443 - 1)
    assert_equal 38_593_859, @day.next_repeating_pattern(38_593_856 - 1)
    assert_equal 565_656, @day.next_repeating_pattern(565_653 - 1)
    assert_equal 824_824_824, @day.next_repeating_pattern(824_824_821 - 1)
    assert_equal 2_121_212_121, @day.next_repeating_pattern(2_121_212_118 - 1)
  end
end
