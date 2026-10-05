Feature: Premium subscription
  In order to publish offers without limits
  As a job offerer
  I want to have a premium subscription


  # Deprecated by US3.2 (free plan becomes the default)
  Rule: Every registered user has a premium subscription by default

    @wip
    Scenario: PS1 - A new user has a premium subscription
      Given I register with email "premium@test.com" 
      When I log in with email "premium@test.com"
      Then I should see "premium@test.com (Premium)"

  Rule: The plan is shown in parentheses next to the email

    @wip
    Scenario: PS2 - A logged in user sees the plan next to the email
      Given I am logged in as job offerer
      Then I should see "offerer@test.com (Premium)"

  Rule: A premium user can create unlimited offers

    @wip
    Scenario: PS3 - A premium user with many offers can create one more
      Given I am logged in as job offerer
      And I have 10 offers in my offers list
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see a offer created confirmation message
      And I should see "Programmer vacancy" in my offers list