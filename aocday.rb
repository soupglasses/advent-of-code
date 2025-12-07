#!/usr/bin/env ruby
# frozen_string_literal: true

require 'pathname'

# This class provides a standardized framework for solving daily AoC puzzles by:
# - Automatically loading input and example data from standardized file paths
# - Providing a consistent interface for part 1 and part 2 solutions
# - Supporting test-driven development with automatic test generation
# - Enabling quick switching between example and actual puzzle inputs
#
# @note Design Philosophy - This class is intentionally designed to be OPTIONAL
#   in its use. Day classes (e.g., Day01, Day02) do not depend on their {AoCDay}
#   inheritance and will still function independently without any further code
#   changes. This is to help readability of linked solutions, without requiring
#   knowledge of what {AoCDay} is used for.
#
# @example Usage with inheritance
#   class Day01 < AoCDay
#     def initialize(data)
#       @lines = data.split("\n")
#     end
#
#     def part1
#       @lines.count
#     end
#
#     def part2
#       @lines.sum(&:length)
#     end
#   end
#
#   # Runs part1 then part2 automatically, pretty printing the results to stdout
#
# @example Usage without inheritance
#   class Day01
#     def initialize(data)
#       @lines = data.split("\n")
#     end
#
#     def part1
#       @lines.count
#     end
#
#     def part2
#       @lines.sum(&:length)
#     end
#   end
#
#   # Equivalent to what AoCDay will run automatically
#   day = Day01.new(File.read("inputs/example_01.txt"))
#   pp day.part1
#   pp day.part2
#
# @example Running with example input
#   # Uses ./inputs/example_01.txt from where day_01.rb is defined
#   $ ruby day_01.rb
#   42
#   67
#
# @example Running with actual input
#   # Uses inputs/input_01.txt from where day_01.rb is defined
#   $ ATTEMPT=true ruby day_01.rb
#   421
#   6769
#
# @example Running tests
#   # Compares outputs against outputs/example_01.txt and outputs/input_01.txt
#   # Skips tests at runtime cleanly if a line or file is missing.
#   $ TEST=true ruby day_01.rb
#   Run options: --seed 15606
#
#   # Running:
#
#   ..SS
#
#   Finished in 0.000617s, 6483.5391 runs/s, 3241.7696 assertions/s.
#
#   4 runs, 2 assertions, 0 failures, 0 errors, 2 skips
#
#   You have skipped tests. Run with --verbose for details.
#
# @example File structure expected
#   day_01.rb
#   inputs/
#     example_01.txt      # Example input for day 1
#     example_01_1.txt    # Alternative: first example
#     example_01_2.txt    # Alternative: second example
#     input_01.txt        # Actual puzzle input
#   outputs/
#     example_01.txt      # Expected outputs (line 1: part1, line 2: part2)
#     input_01.txt        # Expected outputs (line 1: part1, line 2: part2)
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

  # Extracts the day number from the class name.
  #
  # @return [String] The numeric portion of the class name (e.g., "01" from "Day01")
  #
  # @example
  #   Day01.day  #=> "01"
  #   Day15.day  #=> "15"
  def self.day
    name[/\d+/]
  end

  # Determines the base directory where the day class file is located.
  #
  # This method uses Ruby's method introspection to find the source file
  # location of the part1 method, ensuring correct file paths even when
  # the script is run from different directories.
  #
  # @return [Pathname] The directory containing the day class file
  #
  # @api private
  def self.base_dir
    @base_dir ||= begin
      known_method = instance_method(:part1)
      source_file = known_method.source_location&.first
      source_file ? Pathname.new(source_file).dirname : Pathname.pwd
    end
  end

  # Constructs a file path for input or output files.
  #
  # @param folder [String, Symbol] The folder name ('inputs' or 'outputs')
  # @param type [String, Symbol] The file type (:example or :input)
  # @param nth [Integer, nil] Optional number for multiple part-dependent files
  # @return [Pathname] Full path to the requested file
  #
  # @example
  #   Day01.file_path('inputs', :example)      #=> "inputs/example_01.txt"
  #   Day01.file_path('inputs', :example, 2)   #=> "inputs/example_01_2.txt"
  #   Day01.file_path('outputs', :input)       #=> "outputs/input_01.txt"
  #
  # @api private
  def self.file_path(folder, type, nth = nil)
    filename = "#{type}_#{day}#{nth ? "_#{nth}" : ''}.txt"
    base_dir.join(folder.to_s, filename)
  end

  # Creates a new instance from a dynamically determined file.
  #
  # @param type [Symbol] The file type (:example or :input)
  # @param nth [Integer, nil] Optional number for multiple example files
  # @return [AoCDay] A new instance initialized with the file's contents
  # @raise [Errno::ENOENT] If the file doesn't exist
  #
  # @api private
  def self.new_from_dynamic_file(type, nth)
    new(file_path('inputs', type, nth).read)
  end

  # Creates a new instance from an example input file.
  #
  # @param nth [Integer, nil] Optional number for multiple example files
  #   (e.g., 1 for example_01_1.txt, 2 for example_01_2.txt)
  # @return [AoCDay] A new instance initialized with the example input
  # @raise [Errno::ENOENT] If the example file doesn't exist
  #
  # @example
  #   day = Day01.new_from_example_file      # Uses example_01.txt
  #   day = Day01.new_from_example_file(1)   # Uses example_01_1.txt
  def self.new_from_example_file(nth = nil)
    new_from_dynamic_file(:example, nth)
  end

  # Creates a new instance from the actual puzzle input file.
  #
  # @param nth [Integer, nil] Optional number for multiple input files
  # @return [AoCDay] A new instance initialized with the actual input
  # @raise [Errno::ENOENT] If the input file doesn't exist
  #
  # @example
  #   day = Day01.new_from_input_file   # Uses input_01.txt
  def self.new_from_input_file(nth = nil)
    new_from_dynamic_file(:input, nth)
  end

  # Runs the {part1} and {part2} solutions, printing the results to stdout.
  #
  # This method handles different execution modes based on environment variables:
  # - ATTEMPT -> When true, runs using actual actual input, otherwise it uses example input
  # - TEST -> When true, configures and runs minitest instead of solving to stdout
  #
  # It also handles multiple example files intelligently, trying to load
  # separate example files for part 1 and part 2 if a generic example file
  # doesn't exist.
  #
  # @return [void]
  #
  # @example Running with example input
  #   $ ruby day_01.rb
  #   42
  #   67
  #
  # @example Running with actual input
  #   $ ATTEMPT=true ruby day_01.rb
  #   421
  #   6769
  def self.run
    day_part2 = nil

    if %w[true yes y 1 on].include? ENV['ATTEMPT']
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

  # Dynamically creates a Minitest test class for the day's solution.
  #
  # This method generates test classes that compare the solutions against
  # expected outputs stored in the outputs/ directory. Each test file should
  # contain two lines: the expected result for part1 and part2.
  #
  # @param type [Symbol] The type of test (:example or :input)
  # @param nth [Integer, nil] Optional number for multiple test files
  # @return [Class] The created or existing test class
  #
  # @example Output file format (outputs/example_01.txt)
  #   42
  #   67
  #
  # @note Requires gems 'minitest' and 'active_support' to be installed
  #
  # @api private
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

  # Finalizes the class by automatically running it if invoked directly.
  #
  # This method checks if the current file is being run as a script
  # (rather than being required as a library) and automatically calls
  # {run} if so.
  #
  # @return [void]
  #
  # @api private
  def self.finalize
    run if caller.last&.include?("/day_#{day}.rb:")
  end

  # Hook called when {AoCDay} is inherited.
  #
  # This sets up a TracePoint to automatically call {finalize} when the
  # subclass definition is complete, enabling automatic execution when
  # day files are run directly.
  #
  # @param base [Class] The class inheriting from {AoCDay}
  # @return [void]
  #
  # @api private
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
