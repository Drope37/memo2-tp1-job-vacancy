def billing_report
  expect(page.status_code).to eq 200
  JSON.parse(page.body)
end

def create_user_with_offers(email:, plan:, offers:, active_offers:)
  user = User.new(name: DEFAULT_NAME, email:, password: DEFAULT_PASSWORD, plan: PlanCatalog.named(plan))
  UserRepository.new.save(user)
  offers.times do |number|
    offer = JobOffer.new(title: "Offer #{number}", location: 'a nice job', description: 'a nice job',
                         is_active: number < active_offers)
    offer.owner = user
    JobOfferRepository.new.save(offer)
  end
end

def report_row(row)
  { 'email' => row['email'], 'plan' => row['plan'],
    'offers' => row['offers'].to_i, 'active_offers' => row['active_offers'].to_i }
end

Given('there are no users') do
  UserRepository.new.delete_all
end

Given('the following users exist:') do |table|
  table.hashes.each do |row|
    create_user_with_offers(email: row['email'], plan: row['plan'],
                            offers: row['offers'].to_i, active_offers: row['active_offers'].to_i)
  end
end

When('I request the billing report') do
  visit '/reports/billing'
end

Then('the billing report should be empty') do
  expect(billing_report).to be_empty
end

Then('the billing report should contain:') do |table|
  report_columns = billing_report.map { |entry| entry.slice(*table.headers) }
  expect(report_columns).to match_array(table.hashes.map { |row| report_row(row) })
end

Given('a {string} user {string} with {int} offers, {int} of them active') do |plan, email, offers, active_offers|
  create_user_with_offers(email:, plan:, offers:, active_offers:)
end

Then('{string} should have to pay {int}') do |email, amount|
  entry = billing_report.find { |report_entry| report_entry['email'] == email }
  expect(entry['amount']).to eq amount
end

Given('a {string} user {string} with {int} offers, {int} of them active') do |plan, email, offers, active_offers|
  create_user_with_offers(email:, plan:, offers:, active_offers:)
end

Then('{string} should have to pay {int}') do |email, amount|
  entry = billing_report.find { |report_entry| report_entry['email'] == email }
  expect(entry['amount']).to eq amount
end
