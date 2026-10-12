Then('the {string} offer should have the deactivate button') do |title|
  visit '/job_offers/my'
  expect(offer_row(title)).to have_button('Deactivate')
end

Then('the {string} offer should not have the deactivate button') do |string|
  visit '/job_offers/my'
  expect(offer_row(string)).not_to have_button('Deactivate')
end

When('I deactivate the {string} offer') do |title|
  visit '/job_offers/my'
  within(offer_row(title)) { click_button('Deactivate') }
end

Then('I should not see {string} in the offers list') do |title|
  visit '/job_offers'
  expect(page).not_to have_content(title)
end
