Feature: A new app made with the component set's CLI
  The starter template: a Vite app made with the CLI on the Radix base, with the CLI's button and nothing else. Add
  components to it (`npx shadcn add dialog` in the app's container), then scenarios for them.

  # The starter template: bash cmd-shadcn-ui-project.sh shadcnnew --template starter --install

  Scenario: The new app's page is drawn, with nothing open on it
    Given I go to "/"
    Then I should see "Project ready!"
    And no modal should be on screen
    And no menu should be on screen
    And no toast should be on screen

  Scenario: Its one button opens nothing
    Given I go to "/"
    When I press "Button"
    And I wait for the animations to finish
    Then no modal should be on screen
    And no popover should be on screen
