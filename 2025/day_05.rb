#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require_relative '../std++'
require 'minitest'

class Day05 < AoCDay
  def setup(data)
    ranges, ingredients =
      data
      .split("\n\n", 2)

    @ranges =
      ranges
      .split
      .map { _1.split('-', 2).map(&:to_i) }
      .map { (_1.._2) }

    @ingredients =
      ingredients
      .split
      .map(&:to_i)
  end

  def part1
    @ingredients.count { |ingredient| @ranges.any? { |range| range.include?(ingredient) } }
  end

  def part2
    @ranges.sort_by(&:first).each_with_object([]) do |range, merged|
      if merged.empty? || !range.touching?(merged.last)
        merged << range
      else
        merged[-1] = merged.last.union(range)
      end
    end.sum(&:size)
  end
end
