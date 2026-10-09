Then('I should see the password rules') do
  expect(page).to have_content('Min. 8 characters, uppercase, lowercase and special character (!@#$%^&*).')
end
