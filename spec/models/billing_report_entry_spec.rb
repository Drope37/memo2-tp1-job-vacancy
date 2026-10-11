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

  it 'should have the monthly cost of the plan of the user' do
    expect(entry.amount).to eq 100
  end

  it 'should calculate the monthly cost with the active offers of the user' do
    open_source_user = User.new(name: 'Org', email: 'org@doe.org', crypted_password: 'secure_pwd',
                                plan: OpenSourcePlan.new)
    open_source_entry = described_class.new(user: open_source_user, offers: 8, active_offers: 7)

    expect(open_source_entry.amount).to eq 4
  end
end
