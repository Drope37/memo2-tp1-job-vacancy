Feature: Strong password
  In order to protect my account from unauthorized access
  As a job offerer
  I want my password to meet minimum security requirements

  Rule: The password rules are shown below the password field

    @wip
    Scenario: SP1 - The registration form shows the password rules
      When I access the registration page
      Then I should see the password rules

  Rule: The password needs at least 8 characters, an uppercase letter, a lowercase letter and a special character

    @wip
    Scenario: SP2 - Register with a strong password of exactly 8 characters
      When I register with password "Abcdefg!"
      Then I should see "User created"

    @wip
    Scenario: SP3 - Cannot register with a password of 7 characters
      When I register with password "Abcdef!"
      Then I should see "The password must have at least 8 characters"

    @wip
    Scenario: SP4 - Cannot register with a password without an uppercase letter
      When I register with password "abcdefg!"
      Then I should see "The password must have at least one uppercase letter"

    @wip
    Scenario: SP5 - Cannot register with a password without a lowercase letter
      When I register with password "ABCDEFG!"
      Then I should see "The password must have at least one lowercase letter"

    @wip
    Scenario: SP6 - Cannot register with a password without a special character
      When I register with password "Abcdefgh"
      Then I should see "The password must have at least one special character"

    @wip
    Scenario: SP7 - A character that is not in the special characters list does not count
      When I register with password "Abcdefg@"
      Then I should see "The password must have at least one special character"

  Rule: Only the rules that are not met are shown

    @wip
    Scenario: SP8 - A password that breaks several rules shows only those rules
      When I register with password "abc"
      Then I should see "The password must have at least 8 characters"
      And I should see "The password must have at least one uppercase letter"
      And I should see "The password must have at least one special character"
      And I should not see "The password must have at least one lowercase letter"

  Rule: The password must be confirmed

    @wip
    Scenario: SP9 - Cannot register when the confirmation does not match
      When I register with name "John", email "strong@test.com", password "Abcdefg!" and confirmation "Abcdefg?"
      Then I should see "Passwords do not match"

  Rule: Valid fields are kept and the weak password is cleared

    @wip
    Scenario: SP10 - Name and email are kept after a weak password
      When I register with name "John", email "strong@test.com", password "abc" and confirmation "abc"
      Then the name field should contain "John"
      And the email field should contain "strong@test.com"
      And the password field should be empty
      And the password confirmation field should be empty

  Rule: Registered users keep their previous password

    @wip
    Scenario: SP11 - A user registered with a weak password can still log in
      Given a user is registered with email "old@test.com" and password "weak"
      When I log in with email "old@test.com" and password "weak"
      Then I should see "old@test.com (Free)"