Feature: Unique email registration
  In order to publish job offers
  As a job offerer
  I want to register with an email that nobody else uses

  Rule: Email must have a valid format
    @wip
    Scenario: MR1 - Register with a valid and new email
      When I register with email "register@test.com"
      Then I should see "User created"
    
    @wip
    Scenario: MR2 - Cannot register with an invalid email
      When I register with email "register@test"
      Then I should see an invalid email error message

  Rule: Email must be unique
    @wip
    Scenario: MR3 - Cannot register with an email already registered
      Given a user is registered with email "register@test.com"
      When I register with email "register@test.com"
      Then I should see a duplicated email error message

  Rule: Email is case insensitive
    @wip
    Scenario: MR4 - Cannot register with an email already registered in a different case
      Given a user is registered with email "register@test.com"
      When I register with email "REGISTER@test.com"
      Then I should see a duplicated email error message

  Rule: Valid form data is kept when registration fails
    @wip
    Scenario: MR5 - Valid fields are kept and the invalid email is cleared
      Given a user is registered with email "register@test.com"
      When I register with name "John", email "register@test.com", password "Passw0rd!" and confirmation "Passw0rd!"
      Then the name field should contain "John"
      And the email field should be empty
      And the password field should contain "Passw0rd!"
      And the password confirmation field should contain "Passw0rd!"