require_relative "../lib/read_input.rb"

class Day02
  include ReadInput

  PATTERN = %w[r o y g b v].freeze

  def part_1
    calculate_total_distance
  end

  def part_2
    rearrange_program!
    calculate_total_distance
  end

  private

  def program
    @program ||= lines.first
  end

  def rearrange_program!
    waypoints_by_desc_distance = PATTERN[0..0] + PATTERN[1..].reverse

    @program =
      program
        .each_char
        .to_a
        .sort_by { |char| (waypoints_by_desc_distance.index(char)) }
        .join
  end

  def calculate_total_distance
    cursor   = 0
    distance = 0

    program.each_char do |char|
      char_pos = PATTERN.index(char)

      distance +=
        case
        when cursor == char_pos
          PATTERN.length
        when cursor < char_pos
          char_pos - cursor
        when cursor > char_pos
          (PATTERN[cursor..].length + PATTERN[..char_pos].length) - 1
        end

      cursor = char_pos
    end

    distance
  end
end

puts Day02.new.part_1
puts Day02.new.part_2
