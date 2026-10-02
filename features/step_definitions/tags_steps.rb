def tags_shown_for(title)
  find('tr', text: title).find('td.tags').text.strip
end

Then('the offer {string} should have no tags') do |title|
  visit '/job_offers/my'
  expect(tags_shown_for(title)).to be_empty
end
