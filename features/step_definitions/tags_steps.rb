def tags_shown_for(title)
  find('tr', text: title).find('td.tags').text.strip
end

Then('the offer {string} should have no tags') do |title|
  visit '/job_offers/my'
  expect(tags_shown_for(title)).to be_empty
end

When('I create a new offer with {string} as the title and {string} as tags') do |title, tags|
  visit 'job_offers/new'
  fill_in('job_offer_form[title]', with: title)
  fill_in('job_offer_form[tags]', with: tags)
  click_button('Create')
end

Then('I should see the tags {string} for {string} in my offers list') do |tags, title|
  visit 'job_offers/my'
  expect(tags_shown_for(title)).to eq tags
end

Then('I should see a too many tags error message') do
  page.should have_content(TooManyTagsError.new.message)
end

Then('I should see a too many characters error message') do
  page.should have_content(TagTooManyCharactersError.new.message)
end
