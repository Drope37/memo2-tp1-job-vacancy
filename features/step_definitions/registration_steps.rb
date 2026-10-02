DEFAULT_NAME = 'John'.freeze
DEFAULT_PASSWORD = 'Passw0rd!'.freeze

def register(email:, name: DEFAULT_NAME, password: DEFAULT_PASSWORD, confirmation: DEFAULT_PASSWORD)
  visit '/register'
  fill_in('user[name]', with: name)
  fill_in('user[email]', with: email)
  fill_in('user[password]', with: password)
  fill_in('user[password_confirmation]', with: confirmation)
  click_button('Create')
end

Given('a user is registered with email {string}') do |email|
  UserRepository.new.save(User.new(name: DEFAULT_NAME, email:, password: DEFAULT_PASSWORD))
end

When('I register with email {string}') do |email|
  register(email:)
end

Then('I should see {string}') do |text|
  page.should have_content(text)
end

Then('I should see an invalid email error message') do
  page.should have_content('Email invalid')
end

Then('I should see a duplicated email error message') do
  page.should have_content(DuplicatedEmailError.new.message)
end
