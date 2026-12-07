require_relative "../lib/read_input.rb"

class Day03
  include ReadInput

  TREE         = "#".freeze
  TREE_MATCHER = Regexp.new(TREE).freeze

  HORIZONTAL_SIDE = Data.define(:x, :y, :length)

  SHAPE = Data.define(:horizontal_sides) do
    def square?
      vertically_aligned? && equal_lengths?
    end

    private

    def height
      (horizontal_sides.first.y - horizontal_sides.last.y).abs
    end

    def vertically_aligned?
      horizontal_sides.first.x == horizontal_sides.last.x
    end

    def equal_lengths?
      horizontal_sides.first.length == horizontal_sides.last.length \
        && height == horizontal_sides.first.length
    end
  end

  def part_1
    square_count = 0

    side_combinations.combination(2).lazy.each do |combination|
      combination.first.product(combination.last).each do |horizontal_sides|
        square_count += 1 if SHAPE.new(horizontal_sides:).square?
      end
    end

    square_count
  end

  def part_2
  end

  private

  def side_combinations
    @side_combinations ||= begin
      rows = []

      lines.each.with_index do |line, y|
        next if line.scan(TREE_MATCHER).length < 2

        row   = []
        x_pos = []

        line.each_char.with_index do |char, x|
          x_pos << x if char == TREE
        end

        x_pos.combination(2).lazy.each do |values|
          row << HORIZONTAL_SIDE.new(
            x: values.first,
            y:,
            length: values.last - values.first
          )
        end

        rows << row
      end

      rows
    end
  end
end

puts Day03.new.part_1
puts Day03.new.part_2
