require 'spec_helper'
require_relative '../../models/free_plan'

describe FreePlan do
  subject(:plan) { described_class.new }

  it 'should allow a new offer below the monthly limit' do
    expect { plan.verify_offer_limit(2) }.not_to raise_error
  end

  it 'should not allow a new offer when the monthly limit is reached' do
    expect { plan.verify_offer_limit(3) }
      .to raise_error(OfferLimitReachedError, 'You reached the limit of 3 offers per month of your plan')
  end

  it 'should have no monthly cost' do
    expect(described_class.new.monthly_cost(3)).to eq 0
  end
end
