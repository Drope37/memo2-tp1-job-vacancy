require 'spec_helper'
require_relative '../../models/billing_report_entry'

describe BillingReportEntry do
  let(:user) { User.new(name: 'Joe', email: 'joe@doe.com', crypted_password: 'secure_pwd', plan: PremiumPlan.new) }
  let(:entry) { described_class.new(user:, offers: 3, active_offers: 1) }

  it 'should have the email of the user' do
    expect(entry.email).to eq 'joe@doe.com'
  end

  it 'should have the plan name of the user' do
    expect(entry.plan_name).to eq 'Premium'
  end

  it 'should have the offers and active offers of the user' do
    expect(entry.offers).to eq 3
    expect(entry.active_offers).to eq 1
  end
end
