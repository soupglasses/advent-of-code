#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'

class Day11 < AoCDay
  def initialize(data)
    @devices = data.split("\n").map do |device|
      name, connections = device.split(': ', 2)
      [name, connections.split]
    end.to_h
  end

  def count(from, to)
    @memo ||= {}
    @memo[[from, to]] ||= begin
      ends, rest = (@devices[from] || []).partition { _1 == to }

      rest.sum { count(_1, to) } + ends.count
    end
  end

  def part1
    count('you', 'out')
  end

  def part2
    [count('svr', 'dac') * count('dac', 'fft') * count('fft', 'out'),
     count('svr', 'fft') * count('fft', 'dac') * count('dac', 'out')].sum
  end
end
