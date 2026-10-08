require 'spec_helper'
require_relative '../../models/premium_plan'

describe PremiumPlan do
  it 'should allow new offers without a limit' do
    expect { described_class.new.verify_offer_limit(100) }.not_to raise_error
  end
end
