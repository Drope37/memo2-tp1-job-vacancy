Then('I should see the password rules') do
  expect(page).to have_content('Min. 8 characters, uppercase, lowercase and special character ( ¿?¡!#%/()= ).')
end

When('I register with password {string}') do |password|
  register(password:, confirmation: password)
end

Then('I should see an error message due to not strong password') do
  expect(page).to have_content('Password is not strong enough')
end

Then('the email field should contain {string}') do |email|
  expect(find_field('registration_form[email]').value).to eq email
end

Then('the password field should be empty') do
  expect(find_field('registration_form[password]').value.to_s).to be_empty
end

Then('the password confirmation field should be empty') do
  expect(find_field('registration_form[password_confirmation]').value.to_s).to be_empty
end

Given('a user is registered with email {string} and password {string}') do |email, password|
  UserRepository.new.save(User.new(name: DEFAULT_NAME, email:, crypted_password: Crypto.encrypt(password)))
end

When('I log in with email {string} and password {string}') do |email, password|
  visit '/login'
  fill_in('user[email]', with: email)
  fill_in('user[password]', with: password)
  click_button('Login')
end
