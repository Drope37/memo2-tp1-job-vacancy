Feature: Open Source subscription
  In order to use the application at no cost
  As a non-profit organization
  I want to have an Open Source subscription

  Rule: Only .org emails can register with the Open Source plan

    @wip
    Scenario: OSS1 - Register with a .org email choosing the Open Source plan
      Given I register with email "opensource@test.org" and plan "Open Source"
      When I log in with email "opensource@test.org"
      Then I should see "opensource@test.org (Open Source)"

    @wip
    Scenario: OSS2 - Cannot register with a non .org email choosing the Open Source plan
      When I register with email "john@test.com" and plan "Open Source"
      Then I should see "The Open Source plan requires a .org email"

  Rule: An Open Source user can create unlimited offers
    
    @wip
    Scenario: OSS3 - An Open Source user with many offers can create one more
      Given I am logged in as a "Open Source" job offerer
      And I have 10 offers in my offers list
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see a offer created confirmation message
      And I should see "Programmer vacancy" in my offers list

  Rule: An Open Source user can have at most 5 active offers at the same time

    Background:
      Given I am logged in as a "Open Source" job offerer
      And I have an inactive "Programmer vacancy" offer in my offers list

    @wip
    Scenario: OSS4 - An Open Source user can activate the fifth offer
      Given I have 4 active offers in my offers list
      When I activate the "Programmer vacancy" offer
      Then I should see "Offer activated"
      And the "Programmer vacancy" offer should be active

    @wip
    Scenario: OSS5 - An Open Source user cannot activate a sixth offer
      Given I have 5 active offers in my offers list
      When I activate the "Programmer vacancy" offer
      Then I should see "You can have at most 5 active offers"
      And the "Programmer vacancy" offer should not be active