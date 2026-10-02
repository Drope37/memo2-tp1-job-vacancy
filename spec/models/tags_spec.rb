require 'spec_helper'

describe Tags do
  it 'should contain the tags provided' do
    tags = described_class.new(%w[ruby python])
    expect(tags.names).to eq %w[ruby python]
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
