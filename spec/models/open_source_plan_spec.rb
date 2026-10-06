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
end
