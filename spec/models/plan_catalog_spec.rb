require 'spec_helper'
require_relative '../../models/plan_catalog'

describe PlanCatalog do
  it 'should have the free plan as default' do
    expect(described_class.default.name).to eq 'Free'
  end

  it 'should find a plan by its name' do
    expect(described_class.named('Premium').name).to eq 'Premium'
  end

  it 'should not find an unknown plan' do
    expect { described_class.named('Gold') }.to raise_error(UnknownPlanError)
  end

  it 'should list the names of the plans' do
    expect(described_class.names).to eq ['Free', 'Premium', 'Open Source']
  end
end
