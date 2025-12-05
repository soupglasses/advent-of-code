#!/usr/bin/env ruby

require_relative '../std++'

PATH = ARGV[0] || File.join(__dir__, 'inputs', 'example_04.txt')

camp_assignment_pairs = File.read(PATH).chomp.split("\n")
                            .map do |section_pair|
  section_pair
    .split(/,|-/)
    .map(&:to_i)
    .each_slice(2)
    .map { Range.new(_1, _2) }
end

def part_1(data)
  data.count { _1.cover?(_2) || _2.cover?(_1) }
end

def part_2(data)
  data.count { _1.intersect?(_2) }
end

puts part_1(camp_assignment_pairs)
puts part_2(camp_assignment_pairs)
