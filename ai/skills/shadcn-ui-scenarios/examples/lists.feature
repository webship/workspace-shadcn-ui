Feature: The demo's lists, tabs, form and toasts
  The step pack's demo: a picker and a combobox named by their label, tabs, a form that reports its errors, and a toast
  with an action.

  # The demo template: bash cmd-shadcn-ui-project.sh shadcnapp --install

  Scenario: A picker and a combobox
    Given I go to "/"
    When I pick "Banana" in the "Fruit" picker
    Then the "Fruit" picker should show "Banana"
    And the "Fruit" picker should not offer "Grapes"
    When I search "tok" in the "City" combobox and pick "Tokyo"
    Then the "City" combobox should show "Tokyo"

  Scenario: Tabs and an accordion item
    Given I go to "/"
    When I show the "Password" tab
    Then the "Password" tab panel should say "Change your password here."
    And the "Team" tab should not be available
    When I open the "Is it accessible?" accordion item
    Then the "Is it accessible?" accordion item should say "WAI-ARIA"

  Scenario: A form sent empty, then a toast answered
    Given I go to "/"
    When I press "Create account"
    Then the "Create account" form should show 4 errors
    And the "Email" field should report "Enter a valid email address."
    When I press "Show toast"
    Then the toast "Event has been created" should be on screen
    When I press "Undo" in the "Event has been created" toast
    Then I should see "Undone: 1"
