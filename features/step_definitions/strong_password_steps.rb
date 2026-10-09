Then('I should see the password rules') do
  expect(page).to have_content('Min. 8 characters, uppercase, lowercase and special character (!@#$%^&*).')
end

When('I register with password {string}') do |password|
  register(password:, confirmation: password)
end
