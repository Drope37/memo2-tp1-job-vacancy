Then('the offer {string} should have no tags') do |job_offer_title|
  job_offer = JobOfferRepository.new.search_by_title(job_offer_title).first
  expect(job_offer.tags).to be_empty
end
