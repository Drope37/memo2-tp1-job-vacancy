Feature: Filter offers by tags
  In order to see the offers I am most interested in
  As an applicant
  I want to search the offers by their tags

  Background:
    Given I have an active "Ruby developer" offer with "ruby,rails" as tags
    And I have an active "Java developer" offer with "java,spring" as tags
    And I have an active "Fullstack developer" offer with "java,ruby" as tags

  Rule: The search box also searches the tags of the offers

    @wip
    Scenario: FT1 - Search an existing tag
      When I search the offers for "rails"
      Then I should see "Ruby developer" in the search results
      And I should not see "Java developer" in the search results
      And I should not see "Fullstack developer" in the search results

    @wip
    Scenario: FT2 - Search a tag that no offer has
      When I search the offers for "elixir"
      Then I should see no offers in the search results

    @wip
    Scenario: FT3 - A tag must match completely
      When I search the offers for "rail"
      Then I should not see "Ruby developer" in the search results

    @wip
    Scenario: FT4 - The search still finds offers by title
      When I search the offers for "Java developer"
      Then I should see "Java developer" in the search results

  Rule: The search is case insensitive

    @wip
    Scenario: FT5 - Search a tag in uppercase
      When I search the offers for "RAILS"
      Then I should see "Ruby developer" in the search results

    @wip
    Scenario: FT6 - Search a title in lowercase
      When I search the offers for "java developer"
      Then I should see "Java developer" in the search results

  Rule: Searching several tags finds the offers that have them in the same order

    @wip
    Scenario: FT7 - Search several tags in the same order as the offer
      When I search the offers for "java,ruby"
      Then I should see "Fullstack developer" in the search results
      And I should not see "Ruby developer" in the search results
      And I should not see "Java developer" in the search results

    @wip
    Scenario: FT8 - Search several tags in a different order
      When I search the offers for "ruby,java"
      Then I should see no offers in the search results

    @wip
    Scenario: FT9 - The offer can have more tags than the searched ones
      Given I have an active "Backend developer" offer with "java,go,ruby" as tags
      When I search the offers for "java,go"
      Then I should see "Backend developer" in the search results

    @wip
    Scenario: FT10 - The searched tags must be next to each other in the offer
      Given I have an active "Backend developer" offer with "java,go,ruby" as tags
      When I search the offers for "java,ruby"
      Then I should not see "Backend developer" in the search results