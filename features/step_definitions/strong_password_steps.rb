Then('I should see the password rules') do
  expect(page).to have_content('Min. 8 characters, uppercase, lowercase and special character ( ¿?¡!#%/()= ).')
end

When('I register with password {string}') do |password|
  register(password:, confirmation: password)
end

Then('I should see an error message due to not strong password') do
  expect(page).to have_content('Password is not strong enough')
end
