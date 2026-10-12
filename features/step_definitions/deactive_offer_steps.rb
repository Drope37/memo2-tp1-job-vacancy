Then('the {string} offer should have the deactivate button') do |title|
  visit '/job_offers/my'
  expect(offer_row(title)).to have_button('Deactivate')
end