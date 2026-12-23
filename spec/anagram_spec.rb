require "rspec"
require 'anagram.rb'

RSpec.describe Anagram do
  context "Task 1" do
    it "no_matches" do
      detector = Anagram.new('diaper')
      anagrams = detector.match(%w[hello world zombies pants])
      expected = %w[]
      expect(anagrams).to eq expected
    end

    it "detects_two_anagrams" do
      # skip
      detector = Anagram.new('solemn')
      anagrams = detector.match(%w[lemons cherry melons])
      expected = %w[lemons melons]
      expect(anagrams).to eq expected
    end

    it "does_not_detect_anagram_subsets" do
#     skip
      detector = Anagram.new('good')
      anagrams = detector.match(%w[dog goody])
      expected = %w[]
      # assert_equal expected, anagrams
      expect(anagrams).to eq expected
    end

    it "detects_anagram" do
      detector = Anagram.new('listen')
      anagrams = detector.match(%w[enlists google inlets banana])
      expected = %w[inlets]
      expect(anagrams).to eq expected
    end
    
    it "detects_three_anagrams" do
      detector = Anagram.new('allergy')
      anagrams = detector.match(%w[gallery ballerina regally clergy largely leading])
      expected = %w[gallery regally largely]
      expect(anagrams).to eq expected
    end

    it "detects_multiple_anagrams_with_different_case" do
      detector = Anagram.new('nose')
      anagrams = detector.match(%w[Eons ONES])
      expected = %w[Eons ONES]
      expect(anagrams).to eq expected
    end
    
    it "does_not_detect_non_anagrams_with_identical_checksum" do
      detector = Anagram.new('mass')
      anagrams = detector.match(%w[last])
      expected = %w[]
      expect(anagrams).to eq expected
    end

    it "detects_anagrams_case_insensitively" do
      detector = Anagram.new('Orchestra')
      anagrams = detector.match(%w[cashregister Carthorse radishes])
      expected = %w[Carthorse]
      expect(anagrams).to eq expected
    end
    
    it "detects_anagrams_using_case_insensitive_subject" do
      detector = Anagram.new('Orchestra')
      anagrams = detector.match(%w[cashregister carthorse radishes])
      expected = %w[carthorse]
      expect(anagrams).to eq expected
    end

    it "detects_anagrams_using_case_insensitive_possible_matches" do
      detector = Anagram.new('orchestra')
      anagrams = detector.match(%w[cashregister Carthorse radishes])
      expected = %w[Carthorse]
      expect(anagrams).to eq expected
    end
    
    it "does_not_detect_an_anagram_if_the_original_word_is_repeated" do
      detector = Anagram.new('go')
      anagrams = detector.match(%w[goGoGO])
      expected = %w[]
      expect(anagrams).to eq expected
    end

    it "anagrams_must_use_all_letters_exactly_once" do
      detector = Anagram.new('tapper')
      anagrams = detector.match(%w[patter])
      expected = %w[]
      expect(anagrams).to eq expected
    end
    
    it "words_are_not_anagrams_of_themselves" do
      detector = Anagram.new('BANANA')
      anagrams = detector.match(%w[BANANA])
      expected = %w[]
      expect(anagrams).to eq expected
    end

    it "words_are_not_anagrams_of_themselves_even_if_letter_case_is_partially_different" do
      detector = Anagram.new('BANANA')
      anagrams = detector.match(%w[Banana])
      expected = %w[]
      expect(anagrams).to eq expected
    end
    
    it "words_are_not_anagrams_of_themselves_even_if_letter_case_is_completely_different" do
      detector = Anagram.new('BANANA')
      anagrams = detector.match(%w[banana])
      expected = %w[]
      expect(anagrams).to eq expected
    end

    it "words_other_than_themselves_can_be_anagrams" do
      detector = Anagram.new('LISTEN')
      anagrams = detector.match(%w[LISTEN Silent])
      expected = %w[Silent]
      expect(anagrams).to eq expected
    end
  end
end
