Feature: The demo's components answer
  As the owner of the app
  I want its modals, menus, lists and fields to open, answer and close
  So that a build that came out broken is caught before anything else is tested

  # Placed by the workspace's testing setup for the demo template, as a starting point: it is yours to change. The
  # steps find each component the way a person reads it, and wait for its own state and the end of its animations.

  @critical
  Scenario: A modal opened with its button, answered with one of its own
    Given I go to "/"
    When I open the "Edit profile" modal
    Then the "Edit profile" modal should say "Make changes to your profile here."
    When I press the "Cancel" button in the "Edit profile" modal
    Then no modal should be on screen
    And the focus should be back on the "Edit profile" button

  @critical
  Scenario: A picker: an option picked, then the next one at once
    Given I go to "/"
    When I pick "Banana" in the "Fruit" picker
    Then the "Fruit" picker should show "Banana"
    When I pick "Apple" in the "Fruit" picker
    Then the "Fruit" picker should show "Apple"

  Scenario: A menu opened, read and closed
    Given I go to "/"
    When I open the menu of the "My account" button
    Then the menu of the "My account" button should list "Billing"
    When I close the menu of the "My account" button
    Then no menu should be on screen

  Scenario: The form, sent empty
    Given I go to "/"
    When I press "Create account"
    Then the "Username" field should report "Username must be at least 2 characters."
    And the "Email" field should be flagged as invalid
