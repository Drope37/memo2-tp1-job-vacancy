def search_result_titles
  all('table tr td:first-child').map { |cell| cell.text.strip }
end

When('I search the offers for {string}') do |query|
  visit '/job_offers/latest'
  fill_in('q', with: query)
  click_button('search')
end

Then('I should see {string} in the search results') do |title|
  expect(search_result_titles).to include(title)
end

Then('I should not see {string} in the search results') do |title|
  expect(search_result_titles).not_to include(title)
end

Then('I should see no offers in the search results') do
  expect(search_result_titles).to be_empty
end
