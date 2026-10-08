Feature: Deactivate offer
  In order to stop showing an offer to the applicants
  As a job offerer
  I want to deactivate it with a button

  Background:
    Given I am logged in as a "Premium" job offerer

  Rule: Only active offers have the deactivate button

    @wip
    Scenario: DO1 - An active offer has the deactivate button
      Given I have an active "Programmer vacancy" offer in my offers list
      When I access the my offers list page
      Then the "Programmer vacancy" offer should have the deactivate button

    @wip
    Scenario: DO2 - An inactive offer does not have the deactivate button
      Given I have an inactive "Programmer vacancy" offer in my offers list
      When I access the my offers list page
      Then the "Programmer vacancy" offer should not have the deactivate button

  Rule: A deactivated offer is no longer shown in the offers list

    @wip
    Scenario: DO3 - Deactivate an active offer
      Given I have an active "Programmer vacancy" offer in my offers list
      When I deactivate the "Programmer vacancy" offer
      Then I should see "Offer deactivated"
      And the "Programmer vacancy" offer should not be active
      And I should not see "Programmer vacancy" in the offers list