require 'spec_helper'
require_relative '../../models/premium_plan'

describe PremiumPlan do
  it 'should allow new offers without a limit' do
    expect { described_class.new.verify_offer_limit(100) }.not_to raise_error
  end

  it 'should have a fixed monthly cost without active offers' do
    expect(described_class.new.monthly_cost(0)).to eq 100
  end

  it 'should have the same monthly cost with many active offers' do
    expect(described_class.new.monthly_cost(8)).to eq 100
  end
end
