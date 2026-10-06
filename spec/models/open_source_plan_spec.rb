require 'spec_helper'
require_relative '../../models/open_source_plan'

describe OpenSourcePlan do
  it 'should allow new offers without limit' do
    plan = described_class.new
    expect { plan.verify_offer_limit(100) }.not_to raise_error
  end
end
