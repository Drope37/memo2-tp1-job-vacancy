require 'spec_helper'

describe Tag do
  it 'should create a tag with right name' do
    tag = described_class.new('ruby')
    expect(tag.name).to eq 'ruby'
  end

  it 'should raise a Too many characters error if the tag has more than 20 characters' do
    expect { described_class.new('abcdefghijklmnopqrstu') }.to raise_error(TagTooManyCharactersError)
  end

  it 'should create a tag in lowercase if the name is in uppercase' do
    tag = described_class.new('RUBY')
    expect(tag.name).to eq 'ruby'
  end

  it 'should create a tag with whitespace stripped' do
    tag = described_class.new('  ruby  ')
    expect(tag.name).to eq 'ruby'
  end
end
