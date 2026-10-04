require 'spec_helper'

describe Tags do
  it 'should contain the tags provided' do
    tags = described_class.new(%w[ruby python])
    expect(tags.names).to eq %w[ruby python]
  end

  it 'should contain the right number of tags provided' do
    tags = described_class.new(%w[ruby python java rust node])
    expect(tags.names.length).to eq 5
  end

  it 'should raise a Too many tags error if there are more than 5 tags provided' do
    expect { described_class.new(%w[ruby python java rust javascript node]) }.to raise_error(TooManyTagsError)
  end

  describe 'empty?' do
    it 'should be true when no tags are provided' do
      tags = described_class.new
      expect(tags.empty?).to be true
    end

    it 'should be false when tags are provided' do
      tags = described_class.new(%w[ruby python])
      expect(tags.empty?).to be false
    end
  end
end
