Feature: Billing report
  In order to see the statistics of the users
  As the administrator of Job Vacancy
  I want an endpoint with a report of the users

  Rule: The report lists every user with their email, plan, offers and active offers

    Background:
      Given there are no users

    @wip
    Scenario: RE1 - The report is empty when there are no users
      When I request the billing report
      Then the billing report should be empty

    @wip
    Scenario: RE2 - The report includes every user
      Given the following users exist:
        | email               | plan        | offers | active_offers |
        | free@test.com       | Free        | 2      | 1             |
        | premium@test.com    | Premium     | 3      | 0             |
        | opensource@test.org | Open Source | 6      | 6             |
      When I request the billing report
      Then the billing report should contain:
        | email               | plan        | offers | active_offers |
        | free@test.com       | Free        | 2      | 1             |
        | premium@test.com    | Premium     | 3      | 0             |
        | opensource@test.org | Open Source | 6      | 6             |