require 'spec_helper'

describe Tags do
  it 'should contain the tags provided' do
    tags = Tags.new(['ruby', 'python'])
    expect(tags.names).to eq ['ruby', 'python']
  end
  
  describe 'empty?' do
    it 'should be true when no tags are provided' do
      tags = Tags.new
      expect(tags.empty?).to be true
    end

    it 'should be false when tags are provided' do
      tags = Tags.new(['ruby', 'python'])
      expect(tags.empty?).to be false
    end
  end
end