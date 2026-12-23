require "rspec"
require "scrabble.rb"

RSpec.describe Scrabble do
  it "lowercase letter" do
    expect(Scrabble.score("a")).to eq(1)
  end

  it "uppercase letter" do
    expect(Scrabble.score("A")).to eq(1)
  end

  it "valuable letter" do
    expect(Scrabble.score("f")).to eq(4)
  end

  it "short word" do
    expect(Scrabble.score("at")).to eq(2)
  end

  it "short, valuable word" do
    expect(Scrabble.score("zoo")).to eq(12)
  end

  it "medium word" do
    expect(Scrabble.score("street")).to eq(6)
  end

  it "medium, valuable word" do
    expect(Scrabble.score("quirky")).to eq(22)
  end

  it "long, mixed-case word" do
    expect(Scrabble.score("OxyphenButazone")).to eq(41)
  end

  it "english-like word" do
    expect(Scrabble.score("pinata")).to eq(8)
  end

  it "empty input" do
    expect(Scrabble.score("")).to eq(0)
  end

  it "entire alphabet available" do
    expect(Scrabble.score("abcdefghijklmnopqrstuvwxyz")).to eq(87)
  end
end
