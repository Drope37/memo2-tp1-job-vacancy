When('I apply with LinkedIn profile {string}') do |linkedin_url|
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
