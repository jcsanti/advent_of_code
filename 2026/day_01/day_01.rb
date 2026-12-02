require_relative "../lib/read_input.rb"

class Day01
  include ReadInput

  def part_1
    multiply(Range.new(-3, -1))
  end

  def part_2
    multiply(Range.new(0, 2))
  end

  private

  def multiply(range)
    lines
      .tally
      .sort { |array, other| array.last <=> other.last }[range]
      .map { |array| array.first.to_i }
      .inject(&:*)
  end
end

puts Day01.new.part_1
puts Day01.new.part_2
