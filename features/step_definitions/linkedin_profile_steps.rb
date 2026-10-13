When('I apply with LinkedIn profile {string}') do |linkedin_url|
  if File.exist?("#{Padrino.root}/tmp/emails/applicant@test.com")
    File.delete("#{Padrino.root}/tmp/emails/applicant@test.com")
  end
  fill_in('job_application_form[applicant_email]', with: 'applicant@test.com')
  fill_in('job_application_form[applicant_name]', with: 'Juan')
  fill_in('job_application_form[applicant_surname]', with: 'Perez')
  fill_in('job_application_form[applicant_birth_date]', with: '1998-04-20')
  fill_in('job_application_form[linkedin_profile_url]', with: linkedin_url)
  click_button('Apply')
end

Then('I should see an invalid LinkedIn profile error message') do
  page.should have_content(InvalidLinkedInProfileError.new.message)
end

Given('someone applied with the email {string} and LinkedIn profile {string}') do |email, linkedin_url|
  applicant = Applicant.new(email:, name: 'Juan', surname: 'Perez', birth_date: '1998-04-20',
                            linkedin_profile_url: linkedin_url)
  offer = JobOfferRepository.new.search_by_title('Python Developer').first
  job_application = JobApplication.create_for(applicant:, offer:, application_date: Date.today)
  JobApplicationRepository.new.save(job_application)
end

Then('I should see a link to {string} for {string}') do |linkedin_url, email|
  within('tr', text: email) do
    page.should have_link(linkedin_url, href: linkedin_url)
  end
end

Then('I should not see a LinkedIn link for {string}') do |email|
  within('tr', text: email) do
    page.should have_no_css('a[href*="linkedin.com"]')
  end
end
