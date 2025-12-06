#!/usr/bin/env ruby
# frozen_string_literal: true

require 'pathname'

# AoCDay is a base class designed for handling Advent of Code (AoC) challenges.
# It abstracts the process of loading input and example data, and provides
# a standardized structure for solving challenge tasks part 1 and part 2.
class AoCDay
  def initialize(data)
    raise NotImplementedError, "#{self.class}#initialize(data) must be implemented without super"
  end

  def part1
    raise NotImplementedError, "#{self.class}#part1() must be implemented"
  end

  def part2
    raise NotImplementedError, "#{self.class}#part2() must be implemented"
  end

  def self.day
    # Extracts the day from the class name.
    name[/\d+/]
  end

  def self.base_dir
    @base_dir ||= begin
      known_method = instance_method(:part1)
      source_file = known_method.source_location&.first
      source_file ? Pathname.new(source_file).dirname : Pathname.pwd
    end
  end

  def self.file_path(folder, type, nth = nil)
    filename = "#{type}_#{day}#{nth ? "_#{nth}" : ''}.txt"
    base_dir.join(folder.to_s, filename)
  end

  def self.new_from_dynamic_file(type, nth)
    new(file_path('inputs', type, nth).read)
  end

  def self.new_from_example_file(nth = nil)
    new_from_dynamic_file(:example, nth)
  end

  def self.new_from_input_file(nth = nil)
    new_from_dynamic_file(:input, nth)
  end

  def self.run
    day_part2 = nil

    if %w[true yes y 1 on].include? ENV['AOC_ATTEMPT']
      day = new_from_input_file
    else
      begin
        day = new_from_example_file
      rescue Errno::ENOENT
        day = new_from_example_file(1)
        day_part2 = new_from_example_file(2)
      end
    end

    day_part2 ||= day

    if %w[true yes y 1 on].include? ENV['TEST']
      require 'minitest/autorun'
      create_test_class(:example)
      create_test_class(:input)
      return
    end

    pp day.part1
    pp day_part2.part2
  end

  def self.create_test_class(type, nth = nil)
    require 'minitest'
    require 'active_support/core_ext/string/inflections'

    test_class_name = "Test#{name}#{type.to_s.titleize}#{nth ? "_#{nth}" : ''}"

    # Return existing class if its already defined
    return Object.const_get(test_class_name) if Object.const_defined?(test_class_name)

    parent_class = self

    Object.const_set(test_class_name, Class.new(Minitest::Test) do
      # To make part1 always run before part2.
      i_suck_and_my_tests_are_order_dependent!

      define_method(:setup) do
        output_file = parent_class.file_path('outputs', type, nth)
        return unless output_file.exist?

        @day = parent_class.send("new_from_#{type}_file", nth)

        lines = output_file.read.strip.split("\n")
        @expected_part1 = lines[0]&.to_i if lines[0]
        @expected_part2 = lines[1]&.to_i if lines[1]
      end

      # TODO: nth file support
      define_method(:test_part1) do
        skip 'No expected output for part 1' unless @expected_part1
        assert_equal @expected_part1, @day.part1
      end

      define_method(:test_part2) do
        skip 'No expected output for part 2' unless @expected_part2
        assert_equal @expected_part2, @day.part2
      end
    end)
  end

  def self.finalize
    run if caller.last&.include?("/day_#{day}.rb:")
  end

  def self.inherited(base)
    super

    TracePoint.trace(:end) do |t|
      if base == t.self
        base.finalize
        t.disable
      end
    end
  end
end
