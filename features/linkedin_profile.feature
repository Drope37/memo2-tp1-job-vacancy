Feature: LinkedIn profile in the job application
  In order to give the offerer more context about my professional profile
  As an applicant
  I want to add my LinkedIn profile to my application

  Rule: The LinkedIn profile is optional and must be a valid linkedin.com link

    Background:
      Given a "Web Programmer" and a "DevOps Engineer" offers exist in the offers list
      And I access the offer form

    Scenario: LI1 - Apply with a valid LinkedIn profile
      When I apply with LinkedIn profile "https://www.linkedin.com/in/juanperez"
      Then I should receive a mail with offerer info

    Scenario: LI2 - Apply with a LinkedIn profile without www
      When I apply with LinkedIn profile "https://linkedin.com/in/juanperez"
      Then I should receive a mail with offerer info
    @wip
    Scenario: LI3 - Apply with a LinkedIn profile without https
      When I apply with LinkedIn profile "www.linkedin.com/in/juanperez"
      Then I should receive a mail with offerer info

    Scenario: LI4 - Apply without a LinkedIn profile
      When I apply
      Then I should receive a mail with offerer info

    Scenario: LI5 - Cannot apply with an invalid link
      When I apply with LinkedIn profile "juanperez"
      Then I should see an invalid LinkedIn profile error message

    Scenario: LI6 - Cannot apply with a link that is not from LinkedIn
      When I apply with LinkedIn profile "https://www.github.com/juanperez"
      Then I should see an invalid LinkedIn profile error message

    Scenario: LI7 - Cannot apply with a domain that only ends like LinkedIn
      When I apply with LinkedIn profile "https://fakelinkedin.com/in/juanperez"
      Then I should see an invalid LinkedIn profile error message

  Rule: The offerer can open the LinkedIn profile from the applicants list

    Background:
      Given I am logged in as job offerer
      And I create a new offer with "Python Developer" as the title

    Scenario: LI8 - An applicant with a LinkedIn profile has a link to it
      Given someone applied with the email "applicant@test.com" and LinkedIn profile "https://www.linkedin.com/in/juanperez"
      When I access the my offers list page
      And I see the applicants list for "Python Developer"
      Then I should see a link to "https://www.linkedin.com/in/juanperez" for "applicant@test.com"

    Scenario: LI9 - An applicant without a LinkedIn profile has no link
      Given someone applied with the email "applicant@test.com"
      When I access the my offers list page
      And I see the applicants list for "Python Developer"
      Then I should not see a LinkedIn link for "applicant@test.com"