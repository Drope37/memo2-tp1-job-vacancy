Then('the {string} offer should have the deactivate button') do |title|
  visit '/job_offers/my'
  expect(offer_row(title)).to have_button('Deactivate')
end

Then('the {string} offer should not have the deactivate button') do |string|
  visit '/job_offers/my'
  expect(offer_row(string)).not_to have_button('Deactivate')
end
