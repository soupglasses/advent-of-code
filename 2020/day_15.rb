#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require_relative '../std++'

class Day15 < AoCDay
  def setup(data)
    @starting_numbers =
      data
      .split(',')
      .map(&:to_i)
  end

  def play_game(nums, end_turn)
    game = nums.each_with_index.to_h
    last_played = nums.last
    new_number = true

    ((nums.length + 1)..end_turn).each do |turn|
      if new_number
        game[last_played] = turn - 2
        last_played = 0
        new_number = false
        next
      end

      count = game[last_played]
      game[last_played] = turn - 2
      last_played = turn - 2 - count

      new_number = true unless game.include?(last_played)
    end

    last_played
  end

  def part1
    play_game(@starting_numbers, 2020)
  end

  def part2
    play_game(@starting_numbers, 30_000_000)
  end
end
