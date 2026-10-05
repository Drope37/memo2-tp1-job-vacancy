Feature: Free subscription
  In order to use the application at no cost
  As a job offerer
  I want to have a free subscription

  Rule: The plan is chosen when registering and free is selected by default

    @wip
    Scenario: FS1 - The registration form has the free plan selected by default
      When I access the registration page
      Then the plan "Free" should be selected

    @wip
    Scenario: FS2 - Register without changing the plan gives a free subscription
      Given I register with email "free@test.com"
      When I log in with email "free@test.com"
      Then I should see "free@test.com (Free)"

    @wip
    Scenario: FS3 - Register choosing the free plan gives a free subscription
      Given I register with email "free@test.com" and plan "Free"
      When I log in with email "free@test.com"
      Then I should see "free@test.com (Free)"

    @wip
    Scenario: FS4 - Register choosing the premium plan gives a premium subscription
      Given I register with email "premium@test.com" and plan "Premium"
      When I log in with email "premium@test.com"
      Then I should see "premium@test.com (Premium)"

  Rule: A free user can create up to 3 offers per calendar month

    Background:
      Given I am logged in as a "Free" job offerer
      And today is "2026-10-15"

    @wip
    Scenario: FS5 - A free user can create the third offer of the month
      Given I created 2 offers this month
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see a offer created confirmation message
      And I should see "Programmer vacancy" in my offers list

    @wip
    Scenario: FS6 - A free user cannot create a fourth offer in the same month
      Given I created 3 offers this month
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see "You reached the limit of 3 offers per month of your plan"
      And I should not see "Programmer vacancy" in my offers list

    @wip
    Scenario: FS7 - Offers created in previous months do not count
      Given I created 3 offers on "2026-09-20"
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see a offer created confirmation message
      And I should see "Programmer vacancy" in my offers list

  Rule: Users that already exceed the limit keep their offers

    @wip
    Scenario: FS8 - Existing offers over the limit are kept
      Given I am logged in as a "Free" job offerer
      And today is "2026-10-15"
      And I created 5 offers this month
      When I access the my offers list page
      Then I should see 5 offers in my offers list
