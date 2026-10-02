Feature: Tags
  In order to distinguish offers by topic
  As a job offerer
  I want to add tags to my offers

  Background:
    Given I am logged in as job offerer

  Rule: An offer by default has no tags
    @wip
    Scenario: T1 - Create an offer without tags
      When I create a new offer with "Programmer vacancy" as the title
      Then I should see "Programmer vacancy" in my offers list
      And the offer "Programmer vacancy" should have no tags

  Rule: An offer can have maximum 5 tags
    @wip
    Scenario: T2 - Create an offer with 5 tags
      When I create a new offer with "Programmer vacancy" as the title and "ruby,java,python,go,rust" as tags
      Then I should see the tags "ruby,java,python,go,rust" for "Programmer vacancy" in my offers list
    @wip
    Scenario: T3 - Try to create an offer with 6 tags
      When I create a new offer with "Programmer vacancy" as the title and "ruby,java,python,go,rust,elixir" as tags
      Then I should see an too many tags error message
      And I should not see "Programmer vacancy" in my offers list

  Rule: A tag can have maximum 20 characters
    @wip
    Scenario: T4 - Create an offer with a tag of 20 characters
      When I create a new offer with "Programmer vacancy" as the title and "abcdefghijklmnopqrst" as tags
      Then I should see the tags "abcdefghijklmnopqrst" for "Programmer vacancy" in my offers list
    @wip
    Scenario: T5 - Try to create an offer with a tag of 21 characters
      When I create a new offer with "Programmer vacancy" as the title and "abcdefghijklmnopqrstu" as tags
      Then I should see an too many characters error message
      And I should not see "Programmer vacancy" in my offers list

  Rule: Tags are case insensitive
    @wip
    Scenario: T6 - Tags in uppercase are shown in lowercase
      When I create a new offer with "Programmer vacancy" as the title and "RUBY" as tags
      Then I should see the tags "ruby" for "Programmer vacancy" in my offers list

  Rule: Repeated tags are deduplicated
    @wip
    Scenario: T7 - Repeated tags are shown once
      When I create a new offer with "Programmer vacancy" as the title and "ruby,ruby" as tags
      Then I should see the tags "ruby" for "Programmer vacancy" in my offers list
    @wip
    Scenario: T8 - Tags that differ only in case are shown once
      When I create a new offer with "Programmer vacancy" as the title and "Ruby,ruby" as tags
      Then I should see the tags "ruby" for "Programmer vacancy" in my offers list
    @wip
    Scenario: T9 - Create an offer with 6 tags where one is repeated
      When I create a new offer with "Programmer vacancy" as the title and "ruby,java,python,go,rust,ruby" as tags
      Then I should see the tags "ruby,java,python,go,rust" for "Programmer vacancy" in my offers list

  Rule: Tags are shown in the list of all offers
    @wip
    Scenario: T10 - Tags are visible in the offers list
      Given I have an active "Programmer vacancy" offer with "ruby,java" as tags
      When I access the offers list page
      Then I should see the tags "ruby,java" for "Programmer vacancy" in the offers list