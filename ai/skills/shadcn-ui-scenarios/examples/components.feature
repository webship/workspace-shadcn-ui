Feature: The demo's modals, menus and command palette
  The step pack's demo: a modal named by its title, a confirmation that stays open on a click outside it, a menu named
  by its button with a sub-menu, and the command palette.

  # The demo template: bash cmd-shadcn-ui-project.sh shadcnapp --install

  Scenario: A modal opened, answered and closed, the focus back on its button
    Given I go to "/"
    When I open the "Edit profile" modal
    Then the focus should be inside the "Edit profile" modal
    When I press the "Save changes" button in the "Edit profile" modal
    Then no modal should be on screen
    And the focus should be back on the "Edit profile" button
    And the toast "Profile saved" should be on screen

  Scenario: A confirmation that stays until it is answered
    Given I go to "/"
    When I open the "Are you absolutely sure?" modal with the "Delete account" button
    Then the "Are you absolutely sure?" modal should ask for a confirmation
    When I click outside the "Are you absolutely sure?" modal
    Then the "Are you absolutely sure?" modal should be on screen
    When I press the "Cancel" button in the "Are you absolutely sure?" modal
    Then no modal should be on screen

  Scenario: A menu with a sub-menu, and the command palette
    Given I go to "/"
    Then "API" should be disabled in the menu of the "My account" button
    When I choose "Invite users > Email" in the menu of the "My account" button
    Then I should see "Last menu choice: Email"
    When I open the command palette
    And I search for "bil" in the command palette
    And I run "Billing" from the command palette
    Then I should see "Last command: Billing"
