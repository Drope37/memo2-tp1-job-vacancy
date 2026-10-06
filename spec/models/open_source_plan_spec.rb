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

  it 'should allow activating an offer below the active offers limit' do
    expect { described_class.new.verify_active_offers_limit(4) }.not_to raise_error
  end

  it 'should not allow activating an offer when the active offers limit is reached' do
    expect { described_class.new.verify_active_offers_limit(5) }
      .to raise_error(ActiveOffersLimitReachedError, 'You can have at most 5 active offers')
  end
end
