#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative '../aocday'

RULE_REGEX = /\A(?<name>[A-Za-z ]+): (?<left_first>\d+)-(?<left_last>\d+) or (?<right_first>\d+)-(?<right_last>\d+)\Z/

class Day16 < AoCDay
  def initialize(data)
    rules, ticket, nearby_tickets = data.split("\n\n", 3)

    @rules = rules.split("\n").map do |rule|
      rule = RULE_REGEX.match(rule)

      [
        rule[:name],
        Range.new(rule[:left_first].to_i, rule[:left_last].to_i),
        Range.new(rule[:right_first].to_i, rule[:right_last].to_i)
      ]
    end

    @ticket = ticket.split("\n").last.split(',').map(&:to_i)
    @nearby_tickets = nearby_tickets.split("\n").drop(1).map do |ticket|
      ticket.split(',').map(&:to_i)
    end
  end

  def in_rule?(rule, value)
    _, left, right = rule

    left.include?(value) || right.include?(value)
  end

  def invalid_fields(ticket)
    ticket.filter do |value|
      !@rules.any? { |rule| in_rule?(rule, value) }
    end
  end

  def collapse_columns(columns)
    columns = columns.dup
    while columns.any? { _1.instance_of?(Array) }
      target = columns.find_index { _1.instance_of?(Array) && _1.size == 1 }
      target_value = columns[target].first
      columns[target] = target_value
      columns = columns.map { _1.instance_of?(Array) ? _1 - [target_value] : _1 }
    end
    columns
  end

  def part1
    @nearby_tickets
      .map { invalid_fields(_1) }
      .flatten
      .sum
  end

  def part2
    column_names = @nearby_tickets
                   .reject { !invalid_fields(_1).empty? }
                   .transpose
                   .map { |col| @rules.select { |rule| col.all? { |value| in_rule?(rule, value) } }.map(&:first) }
                   .then { collapse_columns(_1) }

    @ticket
      .zip(column_names)
      .select { |_, name| name.include?('departure') }
      .map(&:first)
      .inject(:*)
  end
end
