require "spec"
require_relative 'spiral_matrix'

Rspec.describe SpiralMatrix do
  context "Task 1" do
    it "Test 1" do
      # skip
      actual = SpiralMatrix.new(0).matrix
      expected = []
      expect(actual).to eq expected
    end

    it "trivial_spiral" do
      actual = SpiralMatrix.new(1).matrix
      expected = [[1]]
      # assert_equal expected, actual
      expect(actual).to eq expected
    end

    it "spiral_of_size_2" do
      actual = SpiralMatrix.new(2).matrix
      expected = [[1, 2], [4, 3]]
      # assert_equal expected, actual
      expect(actual).to eq expected
    end

    it "trivial_spiral" do
      actual = SpiralMatrix.new(3).matrix
      expected = [[1, 2, 3], [8, 9, 4], [7, 6, 5]]
      # assert_equal expected, actual
      expect(actual).to eq expected
    end

    it "trivial_spiral" do
      actual = SpiralMatrix.new(4).matrix
      expected = [[1, 2, 3, 4], [12, 13, 14, 5], [11, 16, 15, 6], [10, 9, 8, 7]]
      # assert_equal expected, actual
      expect(actual).to eq expected
    end

    it "trivial_spiral" do
      actual = SpiralMatrix.new(5).matrix
      expected = [[1, 2, 3, 4, 5], [16, 17, 18, 19, 6], [15, 24, 25, 20, 7], [14, 23, 22, 21, 8], [13, 12, 11, 10, 9]]
      # assert_equal expected, actual
      expect(actual).to eq expected
    end
  end
end
