Feature: The shadcn/ui plugin on the dashboard
  Once the plugin is activated and installed, the sites folders offer the shadcn/ui builder, each AI folder
  lists the items of its kind the plugin ships, and the Plugins page lists the plugin with what it ships.

  # Settings lists every plugin that was added; the package and what the plugin ships are on its own page.
  Scenario: Settings lists the plugin, and its own page names its package and what it ships
    Given I am on "/settings"
     Then I should see "shadcn/ui"
     When I go to "/settings/plugin/shadcn-ui"
     Then I should see "@webship.co/workspace-shadcn-ui"
      And I should see "cmd-shadcn-ui-project.sh"
      And I should see "shadcn-ui-app-builder"

  Scenario: A sites folder offers the shadcn/ui builder
    Given I am on "/dev"
     Then "option[value='cmd-shadcn-ui-project.sh']" should be attached

  # The AI folders are searched by name: with every plugin on, a folder lists more than one page of items.
  Scenario: The AI Agents folder lists the agents the plugin ships
    Given I am on "/ai-agents?q=shadcn-ui-"
     Then I should see "shadcn-ui-app-builder"
      And I should see "shadcn-ui-tester"

  Scenario: The AI Skills folder lists the skill the plugin ships
    Given I am on "/ai-skills?q=shadcn-ui-scenarios"
     Then I should see "shadcn-ui-scenarios"

  Scenario: The AI Commands folder lists the command the plugin ships
    Given I am on "/ai-commands?q=shadcn-ui-test"
     Then I should see "shadcn-ui-test"

  Scenario: The AI Prompts folder lists the prompts the plugin ships
    Given I am on "/ai-prompts?q=shadcn-ui-"
     Then I should see "shadcn-ui-build-and-test"
      And I should see "shadcn-ui-scenarios-for-an-app"
