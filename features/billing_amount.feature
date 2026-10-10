Feature: Billing amount in the report
  In order to charge every user the exact amount
  As the administrator of Job Vacancy
  I want the report to show how much each user has to pay per month

  Rule: The free plan has no cost

    @wip
    Scenario: BI1 - A free user pays nothing
      Given a "Free" user "free@test.com" with 3 offers, 3 of them active
      When I request the billing report
      Then "free@test.com" should have to pay 0

  Rule: The premium plan has a fixed cost of $100

    @wip
    Scenario: BI2 - A premium user without offers pays 100
      Given a "Premium" user "premium@test.com" with 0 offers, 0 of them active
      When I request the billing report
      Then "premium@test.com" should have to pay 100

    @wip
    Scenario: BI3 - A premium user with many offers pays 100
      Given a "Premium" user "premium@test.com" with 8 offers, 8 of them active
      When I request the billing report
      Then "premium@test.com" should have to pay 100

  Rule: The open source plan costs $2 for each active offer after the fifth one

    @wip
    Scenario: BI4 - An open source user with 5 active offers pays nothing
      Given a "Open Source" user "opensource@test.org" with 5 offers, 5 of them active
      When I request the billing report
      Then "opensource@test.org" should have to pay 0

    @wip
    Scenario: BI5 - An open source user with 6 active offers pays 2
      Given a "Open Source" user "opensource@test.org" with 6 offers, 6 of them active
      When I request the billing report
      Then "opensource@test.org" should have to pay 2

    @wip
    Scenario: BI6 - An open source user with 7 active offers pays 4
      Given a "Open Source" user "opensource@test.org" with 7 offers, 7 of them active
      When I request the billing report
      Then "opensource@test.org" should have to pay 4

    @wip
    Scenario: BI7 - Inactive offers of an open source user are not charged
      Given a "Open Source" user "opensource@test.org" with 7 offers, 5 of them active
      When I request the billing report
      Then "opensource@test.org" should have to pay 0