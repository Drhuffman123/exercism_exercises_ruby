class Anagram
  def initialize(subject)
    @subject = subject
  end

  def match(candidates)
    find(@subject, candidates)
  end

  def count_per_char(word) # : Hash
    char_counts = Hash.new { |hash, key| hash[key] = 0 }
    word.each_char do |chr|
      char_counts[chr.downcase] += 1
    end
    char_counts.to_a.sort_by { |k, _| k }.to_h
  end
  def char_cnts_overlap(subject, maybe_word)
    count_per_char(subject) == count_per_char(maybe_word)
  end
  def find(subject, candidates)
    winners = Array.new # Array(String).new
    candidates.map { |maybe_anagram|
      if subject.downcase != maybe_anagram.downcase
        if char_cnts_overlap(subject, maybe_anagram)
          winners << maybe_anagram
        end
      end
    }
    winners
  end
end