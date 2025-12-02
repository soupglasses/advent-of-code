#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../../aocday'
require 'minitest'

class Day02 < AoCDay
  attr_reader :ranges

  def setup(data)
    @ranges =
      data
      .split(',')
      .map { |elem| elem.split('-').map(&:to_i) }
  end

  def next_mirrored_digit(digit)
    str_digit = digit.to_s

    # Odd Case
    return next_mirrored_digit(('1' + '0' * str_digit.size).to_i) if str_digit.size.odd?

    # All nines Case
    return next_mirrored_digit(('1' + '0' * str_digit.size).to_i) if str_digit.chars.all?('9')

    # Split case
    middle = str_digit.size / 2
    left = str_digit[...middle]
    right = str_digit[middle...]

    ((left <= right ? left.succ : left) * 2).to_i
  end

  def next_magic_digit(digit)
    str_digit = digit.to_s

    # Single digit case
    return next_magic_digit(10) if str_digit.size == 1

    # All nines case
    return next_magic_digit(('1' + '0' * str_digit.size).to_i) if str_digit.chars.all?('9')

    middle = str.size / 2
    shortest = Float::INFINITY

    (1..middle).each do |size|
      next unless str_digit.size % size == 0

      # N case
      next_value = (str_digit[...size] * (str_digit.size / size)).to_i
      shortest = next_value if digit < next_value && next_value < shortest

      # N + 1 case
      next_value = (str_digit[...size].to_i.succ.to_s * (str_digit.size / size)).to_i
      shortest = next_value if digit < next_value && next_value < shortest
    end

    # Wraparound case
    return next_magic_digit(('1' + '0' * str_digit.size).to_i) if shortest == Float::INFINITY

    shortest
  end

  def find_digits_for(func, start_range, end_range)
    Enumerator
      .produce(start_range) { method(func).call(_1) }
      .take_while { _1 <= end_range }
      .drop(1)
  end

  def part1
    @ranges
      .map { |(start_range, end_range)| find_digits_for(:next_mirrored_digit, start_range.pred, end_range) }
      .flatten
      .sum
  end

  def part2
    @ranges
      .map { |(start_range, end_range)| find_digits_for(:next_magic_digit, start_range.pred, end_range) }
      .flatten
      .sum
  end
end

class Day02Test < Minitest::Test
  def setup
    @day = Day02.new_from_input_file
  end

  def test_next_mirrored_digit
    assert_equal 22, @day.next_mirrored_digit(11), 'should be non inclusive'
    assert_equal 1010, @day.next_mirrored_digit(99), 'should do 99 -all nines-> 100 -odd-> 1000 -split-> 1010'

    # Example 1
    assert_equal 99, @day.next_mirrored_digit(95)
    assert_equal 1010, @day.next_mirrored_digit(998)
    assert_equal 1_188_511_885, @day.next_mirrored_digit(1_188_511_880)
    assert_equal 222_222, @day.next_mirrored_digit(222_220)
    assert_equal 446_446, @day.next_mirrored_digit(446_443)
    assert_equal 38_593_859, @day.next_mirrored_digit(38_593_856)
  end

  def test_next_magic_digit
    assert_equal 124_124, @day.next_magic_digit(123_456), 'should do 3+1 case'
    assert_equal 614_614, @day.next_magic_digit(614_234), 'should do 3 case'
    assert_equal 615_615, @day.next_magic_digit(614_614), 'should do 3+1 case'
    assert_equal 616_161, @day.next_magic_digit(615_615), 'should do 2 case'
    assert_equal 111, @day.next_magic_digit(99), 'should do all nines case to 1 case'
    assert_equal 222, @day.next_magic_digit(200), 'should do 1 case'
    assert_equal 222, @day.next_magic_digit(169), 'should do 1+1 case'
    assert_equal 11, @day.next_magic_digit(1), 'should do single digit case to 1 case'

    # Example 2
    assert_equal 11, @day.next_magic_digit(11 - 1)
    assert_equal 22, @day.next_magic_digit(11)
    assert_equal 999, @day.next_magic_digit(998 - 1)
    assert_equal 1010, @day.next_magic_digit(999)
    assert_equal 1_188_511_885, @day.next_magic_digit(1_188_511_880 - 1)
    assert_equal 222_222, @day.next_magic_digit(222_220 - 1)
    assert_equal 446_446, @day.next_magic_digit(446_443 - 1)
    assert_equal 38_593_859, @day.next_magic_digit(38_593_856 - 1)
    assert_equal 565_656, @day.next_magic_digit(565_653 - 1)
    assert_equal 824_824_824, @day.next_magic_digit(824_824_821 - 1)
    assert_equal 2_121_212_121, @day.next_magic_digit(2_121_212_118 - 1)
  end
end
