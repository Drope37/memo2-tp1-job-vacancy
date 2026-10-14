require 'spec_helper'
require_relative '../../models/offer_search'

describe OfferSearch do
  let(:job_offer) { JobOffer.new({ title: 'Ruby developer' }, TagList.new(%w[ruby rails])) }

  it 'should match an offer that has the searched tag' do
    expect(described_class.new('rails').matches?(job_offer)).to be true
  end

  it 'should not match an offer that does not have the searched tag' do
    expect(described_class.new('elixir').matches?(job_offer)).to be false
  end

  it 'should match an offer whose title contains the searched text' do
    expect(described_class.new('Ruby dev').matches?(job_offer)).to be true
  end

  it 'should match an offer by its tag regardless of capitalization' do
    expect(described_class.new('RAILS').matches?(job_offer)).to be true
  end

  it 'should match an offer by its title regardless of capitalization' do
    expect(described_class.new('ruby DEV').matches?(job_offer)).to be true
  end

  it 'should match an offer that has the searched tags in a row' do
    expect(described_class.new('ruby,rails').matches?(job_offer)).to be true
  end

  it 'should ignore the spaces around the searched tags' do
    expect(described_class.new('ruby, rails').matches?(job_offer)).to be true
  end
end
