require 'spec_helper'

describe TagList do
  it 'should contain the tags provided' do
    tag_list = described_class.new(%w[ruby python])
    expect(tag_list.tags.map(&:name)).to eq %w[ruby python]
  end

  it 'should contain the right number of tags provided' do
    tag_list = described_class.new(%w[ruby python java rust node])
    expect(tag_list.tags.length).to eq 5
  end

  it 'should raise a Too many tags error if there are more than 5 tags provided' do
    expect { described_class.new(%w[ruby python java rust javascript node]) }.to raise_error(TooManyTagsError)
  end

  it 'should keep a repeated tag only once' do
    tag_list = described_class.new(%w[ruby ruby])
    expect(tag_list.tags.map(&:name)).to eq %w[ruby]
  end

  it 'should keep a repeated tag only once regardless of capitalization' do
    tag_list = described_class.new(%w[ruby RUBY RuBy])
    expect(tag_list.tags.map(&:name)).to eq %w[ruby]
  end

  it 'should accept 6 tags when one of them is repeated' do
    tag_list = described_class.new(%w[ruby java rust python node RUBY])
    expect(tag_list.tags.map(&:name)).to eq %w[ruby java rust python node]
  end

  it 'should ignore empty tags' do
    tag_list = described_class.new(['', 'ruby', '', 'python'])
    expect(tag_list.tags.map(&:name)).to eq %w[ruby python]
  end

  describe 'empty?' do
    it 'should be true when no tags are provided' do
      tag_list = described_class.new
      expect(tag_list.tags.empty?).to be true
    end

    it 'should be false when tags are provided' do
      tag_list = described_class.new(%w[ruby python])
      expect(tag_list.tags.empty?).to be false
    end
  end

  describe 'has_tag?' do
    let(:tag_list) { described_class.new(%w[ruby rails]) }

    it 'should be true when it has the tag' do
      expect(tag_list.has_tag?('rails')).to be true
    end

    it 'should be false when it does not have the tag' do
      expect(tag_list.has_tag?('elixir')).to be false
    end

    it 'should be false when the tag only matches partially' do
      expect(tag_list.has_tag?('rail')).to be false
    end
  end

  describe 'includes_in_a_row?' do
    let(:tag_list) { described_class.new(%w[java go ruby]) }

    it 'should be true when it has the tags in the same order and next to each other' do
      expect(tag_list.includes_in_a_row?(%w[java go])).to be true
    end

    it 'should be false when it has the tags in another order' do
      expect(tag_list.includes_in_a_row?(%w[go java])).to be false
    end

    it 'should be false when the tags are not next to each other' do
      expect(tag_list.includes_in_a_row?(%w[java ruby])).to be false
    end

    it 'should be false when no tags are searched' do
      expect(tag_list.includes_in_a_row?([])).to be false
    end
  end
end
