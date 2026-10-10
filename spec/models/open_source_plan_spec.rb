require 'spec_helper'
require_relative '../../models/open_source_plan'

describe OpenSourcePlan do
  let(:plan) { described_class.new }

  it 'should allow new offers without limit' do
    expect { plan.verify_offer_limit(100) }.not_to raise_error
  end

  it 'should accept only .org emails' do
    expect { plan.valid_email?('test@test.org') }.not_to raise_error
  end

  it 'should reject non .org emails' do
    expect { plan.valid_email?('test@test.com') }.to raise_error(OrgEmailRequiredError)
  end

  describe 'monthly_cost' do
    subject(:plan) { described_class.new }

    it 'should be free with no active offers' do
      expect(plan.monthly_cost(0)).to eq 0
    end

    it 'should be free with 5 active offers' do
      expect(plan.monthly_cost(5)).to eq 0
    end

    it 'should charge 2 for the sixth active offer' do
      expect(plan.monthly_cost(6)).to eq 2
    end

    it 'should charge 2 for each active offer after the fifth' do
      expect(plan.monthly_cost(7)).to eq 4
    end
  end
end
