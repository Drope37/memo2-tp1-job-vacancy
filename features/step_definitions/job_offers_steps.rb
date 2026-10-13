OFFER_CREATED_MESSAGE = 'Offer created'.freeze
OFFER_UPDATED_MESSAGE = 'Offer updated'.freeze
OFFER_DELETED_MESSAGE = 'Offer deleted'.freeze
REGISTRATION_MENU = 'register'.freeze
JOB_OFFERS_MENU = 'Job offers'.freeze

When(/^I browse the default page$/) do
  visit '/'
end

Given(/^I am logged in as job offerer$/) do
  @offerer = UserRepository.new.find_by_email('offerer@test.com')
  log_in(@offerer.email)
  page.should have_content('offerer@test.com')
end

When(/^I create a new offer with "(.*?)" as the title$/) do |title|
  visit '/job_offers/new'
  fill_in('job_offer_form[title]', with: title)
  click_button('Create')
end

Then(/^I should see a offer created confirmation message$/) do
  page.should have_content(OFFER_CREATED_MESSAGE)
end

Then(/^I should see a offer updated confirmation message$/) do
  page.should have_content(OFFER_UPDATED_MESSAGE)
end

Then(/^I should see a offer deleted confirmation message$/) do
  page.should have_content(OFFER_DELETED_MESSAGE)
end

Then(/^I should see "(.*?)" in my offers list$/) do |content|
  visit '/job_offers/my'
  page.should have_content(content)
end

Then(/^I should not see "(.*?)" in my offers list$/) do |content|
  visit '/job_offers/my'
  page.should_not have_content(content)
end

Then(/^I should see a registration menu$/) do
  page.should have_content(REGISTRATION_MENU)
end

Then(/^I should see a job offers menu$/) do
  page.should have_content(JOB_OFFERS_MENU)
end

Given(/^I have "(.*?)" offer in my offers list$/) do |offer_title|
  JobOfferRepository.new.delete_all

  visit '/job_offers/new'
  fill_in('job_offer_form[title]', with: offer_title)
  click_button('Create')
end

When(/^I change the title to "(.*?)"$/) do |new_title|
  click_link('Edit')
  fill_in('job_offer_form[title]', with: new_title)
  click_button('Save')
end

And(/^I delete it$/) do
  click_button('Delete')
end

def create_offers(amount, on:, active: false)
  amount.times do |number|
    offer = JobOffer.new(title: "Offer #{number}", location: 'a nice job', description: 'a nice job',
                         created_on: on, is_active: active)
    offer.owner = @offerer
    JobOfferRepository.new.save(offer)
  end
end

Given('I have {int} offers in my offers list') do |amount|
  create_offers(amount, on: ClockRepository.new.current_date)
end

Given('I created {int} offers this month') do |amount|
  create_offers(amount, on: ClockRepository.new.current_date)
end

Given('I created {int} offers on {string}') do |amount, date|
  create_offers(amount, on: Date.parse(date))
end

Then('I should see {int} offers in my offers list') do |amount|
  expect(page).to have_xpath('//table//tr[td]', count: amount)
end

def offer_row(title)
  find(:xpath, "//tr[td[contains(normalize-space(.), '#{title}')]]")
end

Given('I have {int} active offers in my offers list') do |amount|
  create_offers(amount, on: ClockRepository.new.current_date, active: true)
end

Given('I have an inactive {string} offer in my offers list') do |title|
  offer = JobOffer.new(title:, location: 'a nice job', description: 'a nice job')
  offer.owner = @offerer
  JobOfferRepository.new.save(offer)
end

Given('I have an active {string} offer in my offers list') do |title|
  offer = JobOffer.new(title:, location: 'a nice job', description: 'a nice job', is_active: true)
  offer.owner = @offerer
  JobOfferRepository.new.save(offer)
end

When('I activate the {string} offer') do |title|
  visit '/job_offers/my'
  within(offer_row(title)) { click_button('Activate') }
end

Then('the {string} offer should be active') do |title|
  visit '/job_offers/my'
  expect(offer_row(title)).not_to have_button('Activate')
end

Then('the {string} offer should not be active') do |title|
  visit '/job_offers/my'
  expect(offer_row(title)).to have_button('Activate')
end
