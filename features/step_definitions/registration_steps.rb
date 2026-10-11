DEFAULT_NAME = 'John'.freeze
DEFAULT_PASSWORD = 'Passw0rd!'.freeze
DEFAULT_EMAIL = 'john@test.com'.freeze

def register(email: DEFAULT_EMAIL, name: DEFAULT_NAME, password: DEFAULT_PASSWORD, confirmation: DEFAULT_PASSWORD,
             plan: nil)
  visit '/register'
  fill_in('registration_form[name]', with: name)
  fill_in('registration_form[email]', with: email)
  fill_in('registration_form[password]', with: password)
  fill_in('registration_form[password_confirmation]', with: confirmation)
  select(plan, from: 'registration_form[plan]') if plan
  click_button('Create')
end

def log_in(email, password = DEFAULT_PASSWORD)
  visit '/login'
  fill_in('user[email]', with: email)
  fill_in('user[password]', with: password)
  click_button('Login')
end

Given('a user is registered with email {string}') do |email|
  UserRepository.new.save(User.new(name: DEFAULT_NAME, email:, password: DEFAULT_PASSWORD))
end

When('I register with email {string}') do |email|
  register(email:)
end

When('I register with name {string}, email {string}, password {string} and confirmation {string}') do |name, email, password, confirmation|
  register(email:, name:, password:, confirmation:)
end

When('I log in with email {string}') do |email|
  log_in(email)
end

When('I register with email {string} and plan {string}') do |email, plan|
  register(email:, plan:)
end

When('I access the registration page') do
  visit '/register'
end

Given('I am logged in as a {string} job offerer') do |plan_name|
  @offerer = User.new(name: DEFAULT_NAME, email: 'subscriber@test.org', password: DEFAULT_PASSWORD,
                      plan: PlanCatalog.named(plan_name))
  UserRepository.new.save(@offerer)
  log_in(@offerer.email)
end

Then('the plan {string} should be selected') do |plan|
  expect(page).to have_select('registration_form[plan]', selected: plan)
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

Then('the name field should contain {string}') do |name|
  expect(find_field('registration_form[name]').value).to eq name
end

Then('the email field should be empty') do
  expect(find_field('registration_form[email]').value.to_s).to be_empty
end

Then('the password field should contain {string}') do |password|
  expect(find_field('registration_form[password]').value).to eq password
end

Then('the password confirmation field should contain {string}') do |confirmation|
  expect(find_field('registration_form[password_confirmation]').value).to eq confirmation
end
