#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'
require 'set'

class Day07 < AoCDay
  def initialize(data)
    start, *chain = data.split("\n")

    @start = start.index('S')
    @chain = chain.select { _1.include?('^') }
  end

  def part1
    beams = Set.new([@start])
    count = 0

    @chain.each do |line|
      beams = beams.flat_map do |beam|
        if line[beam] == '^'
          count += 1
          [beam - 1, beam + 1]
        else
          [beam]
        end
      end.to_set
    end

    count
  end

  def part2
    beams = {}
    beams[@start] = 1

    @chain.each do |line|
      beams.keys.each do |beam|
        next unless line[beam] == '^'

        beams[beam - 1] = beams.fetch(beam - 1, 0) + beams[beam]
        beams[beam + 1] = beams.fetch(beam + 1, 0) + beams[beam]
        beams[beam] = 0
      end
    end

    beams.values.sum
  end
end
