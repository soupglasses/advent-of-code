#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require 'minitest'

class Day03 < AoCDay
  def initialize(data)
    @battery_banks =
      data
      .split("\n")
      .map(&:to_i)
  end

  def max_in_bank(bank, n)
    bank = bank.to_s.chars
    result = ''

    (n - 1).downto(0).each do |i|
      possible_digits = i > 0 ? bank[...-i] : bank
      next_digit = possible_digits.max
      result += next_digit
      bank = bank[bank.index(next_digit) + 1...]
    end

    result.to_i
  end

  def part1
    @battery_banks
      .map { max_in_bank(_1, 2) }
      .sum
  end

  def part2
    @battery_banks
      .map { max_in_bank(_1, 12) }
      .sum
  end
end

class Day03Test < Minitest::Test
  def setup
    @day = Day03.new_from_example_file
  end

  def test_max_in_bank_two
    # Example 1
    assert_equal 98, @day.max_in_bank(987_654_321_111_111, 2)
    assert_equal 89, @day.max_in_bank(811_111_111_111_119, 2)
    assert_equal 78, @day.max_in_bank(234_234_234_234_278, 2)
    assert_equal 92, @day.max_in_bank(818_181_911_112_111, 2)
  end

  def test_max_in_bank_twelve
    # Example 2
    assert_equal 987_654_321_111, @day.max_in_bank(987_654_321_111_111, 12)
    assert_equal 811_111_111_119, @day.max_in_bank(811_111_111_111_119, 12)
    assert_equal 434_234_234_278, @day.max_in_bank(234_234_234_234_278, 12)
    assert_equal 888_911_112_111, @day.max_in_bank(818_181_911_112_111, 12)
  end
end
