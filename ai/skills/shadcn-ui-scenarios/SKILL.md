---
name: shadcn-ui-scenarios
description: Write and fix webship-js scenarios for a shadcn/ui app (on the Radix base) with the shadcn/ui step pack (`@webship-js/shadcn-ui-steps`) in the Webship Workspace — the pack's phrases for modals, sheets, menus, pickers, comboboxes, the command palette, tabs, accordion items, popovers, tooltips, toasts, checkboxes, switches, radio groups and form errors, how the steps name things (a modal by its title, a menu and a popover by their button, a field and a picker by its label), the waits built into them, the traps found on real apps, and three example features that pass. Use when writing a feature for a shadcn/ui app, choosing the phrase for a modal, a menu or a picker, or reading why a shadcn/ui scenario failed.
---

# shadcn-ui-scenarios

Scenarios for shadcn/ui apps in a Webship Workspace (`~/workspace`), a container-based workspace (DDEV by default),
with webship-js and [`@webship-js/shadcn-ui-steps`](https://github.com/webship/shadcn-ui-steps). An app of the
shadcn/ui builder (`cmd-shadcn-ui-project.sh`) gets the pack with `bash cmd-tools-testing.sh <app>`; the suite runs
in the app's container (`bash cmd-tools-testing.sh <app> --run`).

shadcn/ui's components are built on Radix primitives: what a person reads is their ARIA (a modal's title, a menu's
button, a field's label) and their state, which Radix writes on them (`aria-expanded`, `aria-selected`,
`aria-checked`, `data-state`), and they animate in and out. The steps find each component by its role and its name and
wait for what it says: its state, the end of its animations. They never wait a fixed time.

## The phrases

Check them against the installed pack before you use them
(`grep -hE "^(Given|When|Then)\(" node_modules/@webship-js/shadcn-ui-steps/tests/step-definitions/*.steps.js`).

**Modals, sheets, popovers, tooltips**: a modal and a sheet by their title, a popover and a tooltip by their button.

```gherkin
When I open the "Edit profile" modal
When I open the "Are you absolutely sure?" modal with the "Delete account" button
Then the "Are you absolutely sure?" modal should ask for a confirmation
Then the "Edit profile" modal should say "Make changes to your profile here."
When I press the "Save changes" button in the "Edit profile" modal
When I press Escape in the "Edit profile" modal
When I click outside the "Settings" sheet
Then no modal should be on screen
And the focus should be back on the "Edit profile" button
When I open the popover of the "Dimensions" button
Then the popover of the "Dimensions" button should say "Set the dimensions for the layer."
When I show the tooltip of the "Add to library" button
Then the tooltip of the "Add to library" button should read "Saves the item to your library"
```

**Menus and the command palette**: a menu by the button that opens it, "A > B" through a sub-menu.

```gherkin
When I choose "Invite users > Email" in the menu of the "My account" button
Then "API" should be disabled in the menu of the "My account" button
Then "Status Bar" should be checked in the menu of the "View options" button
When I open the command palette
When I search for "bil" in the command palette
Then the command palette should list "Billing" under "Settings"
When I run "Billing" from the command palette
```

**Pickers, comboboxes, tabs, accordion items**: a picker and a combobox by their label.

```gherkin
When I pick "Banana" in the "Fruit" picker
Then the "Fruit" picker should show "Banana"
Then the "Fruit" picker should not offer "Grapes"
When I search "lon" in the "City" combobox and pick "London"
Then the "City" combobox should show "London"
When I show the "Password" tab
Then the "Team" tab should not be available
When I open the "Is it accessible?" accordion item
Then the "Is it accessible?" accordion item should say "WAI-ARIA"
```

**Checkboxes, switches, radio groups, form errors, toasts**:

```gherkin
When I tick the "Accept terms and conditions" checkbox
When I set the "Airplane Mode" switch to on
When I pick "Compact" in the "Density" radio group
Then the "Username" field should be flagged as invalid
Then the "Username" field should report "Username must be at least 2 characters."
Then the "Create account" form should show 4 errors
Then the toast "Event has been created" should be on screen
When I press "Undo" in the "Event has been created" toast
Then the "The upload failed" toast should go away by itself
```

webship-js's own steps still go to an address (`Given I go to "/"`), read the page (`Then I should see "Components
demo"`), fill in fields (`When I fill in "Username" with "…"`) and press buttons (`When I press "Create account"`).

## The traps

- **The page behind an open modal is hidden.** Radix sets `aria-hidden` on the rest of the page while a modal or a
  sheet is open: a role query of webship-js finds nothing there. The pack's steps look inside the modal; close it before
  a step of webship-js reads the page.
- **Controls only while open.** A trigger's `aria-controls`, and a closed accordion item's content, are there only
  while open: read a popover, a picker's options or an item's text after the step that opens it.
- **A combobox is named by its label and its value** when its button is labelled by both (as the docs' example is):
  the pack finds it by its label alone.
- **The CLI's `combobox` is not on Radix.** `npx shadcn add combobox` adds one on another primitives library; on the
  Radix base a combobox is a popover with a command list, which the pack reads.
- **A menu item's name includes its shortcut** ("Profile⇧⌘P"): the pack matches the item's text without it.
- **The command palette's keys are the app's.** Control+K is the docs' example; give the keys your app listens for
  (`When I open the command palette with the keys "Meta+K"`), or its button.
- **A field's error is in its field group**, a `role="alert"` text not tied to the control: the pack reads it there.
- **webship-js's own press does not wait for an animation**: follow `When I press "…"` with `When I wait for the
  animations to finish` before reading what it opened.
- **No fixed waits.** The steps wait on the components' own signals; a Then step waits for what it expects.

## The examples

Three features that pass, each against the app it names:

- [`examples/components.feature`](examples/components.feature): the demo template
  (`bash cmd-shadcn-ui-project.sh shadcnapp --install`): a modal, a confirmation, a menu and the command palette.
- [`examples/lists.feature`](examples/lists.feature): the same app: a picker, a combobox, tabs, a form and a toast.
- [`examples/starter.feature`](examples/starter.feature): a new app made with the CLI
  (`bash cmd-shadcn-ui-project.sh shadcnnew --template starter --install`), its one page, before any component is added.

## The book

For any automated functional testing in this work (a Gherkin feature, a step definition, choosing a
step, a test run and its failures), read the book *Automated Functional Testing Recipes* first.

- **Where.** Use the first that exists: `.claude/automated-functional-testing-recipes/` in the project,
  `~/.claude/automated-functional-testing-recipes/` (installed by webship/webship-js-ai-agent,
  webship/webship-js-skills or webship/ai-agents), or
  https://github.com/webship/webship-js-ai-agent/tree/2.0.x/automated-functional-testing-recipes
- **How.** Its `README.md` first, then the chapter that matches the task (one file per chapter,
  named by its subject), not the single complete file.
- **Which wins.** The installed webship-js package and the step pack are the source of truth for
  step phrasing. When they differ from the book, follow them and say so.
- **For shadcn/ui.** Start with `ch08-modal-dialog-testing.md` (modals and sheets, opened, answered and closed),
  `ch07-waiting-dynamic-content.md` (why a wait names its signal, never a time), `ch06-form-testing-recipes.md`
  (fields, pickers, checkboxes, switches and radio groups) and `ch15-accessibility-testing.md` (names a person reads).
