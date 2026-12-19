/**
 * shadcn/ui for Webship Workspace: a plugin for apps built with shadcn/ui on its Radix base, the accessible React
 * components the component set's CLI copies into an app.
 *
 * What the package carries is placed by the installer from the manifest: the builder in the sites
 * folders, its functions, argparse and machine files (a first feature) under
 * core/scripts/plugins/shadcn-ui/, its AI items (ai/) in the AI folders. The builder makes an app
 * from the shadcn/ui step pack's demo (its components on one page in a Vite app) or a new app made with
 * the component set's own CLI (a Vite app on the Radix base), or takes one from its repository, builds it
 * and serves its production build from a container of its own with Vite's own preview server: Node.js,
 * the app's language, runs in the app's container, never on the machine. The step pack
 * (@webship-js/shadcn-ui-steps) goes into the testing setup of such an app with the core's
 * `cmd-tools-testing.sh <project>`. The dashboard needs nothing drawn for it: the builder is in the
 * Build list because it is a cmd-*-project.sh, the row menus are the core's, the AI items are listed
 * like any other. What register() adds is what the assistant is told.
 *
 * Everything the dashboard is asked for goes through `api`; this package requires nothing from the
 * dashboard's own files, so it can be installed from npm and removed without a trace.
 */

import type { PluginApi } from '@webship.co/workspace-plugin-api';

/** The plugin's name, which its functions are named after (its dash as an underscore: shadcn_ui_*). */
export const PLATFORM = 'shadcn-ui';

/** The commands the installer places in every sites folder. */
export const COMMANDS = ['cmd-shadcn-ui-project.sh'];

/** The agents the installer places in the AI Agents folder. */
export const AGENTS = ['shadcn-ui-app-builder', 'shadcn-ui-tester'];

/** The skill the installer places in the AI Skills folder (a folder each, with its SKILL.md). */
export const SKILLS = ['shadcn-ui-scenarios'];

/** The slash command the installer places in the AI Commands folder. */
export const AI_COMMANDS = ['shadcn-ui-test'];

/** The prompts the installer places in the AI Prompts folder: whole launch commands for a new session. */
export const PROMPTS = ['shadcn-ui-build-and-test', 'shadcn-ui-scenarios-for-an-app'];

/** What the assistant is told about shadcn/ui in this workspace. */
export function assistantContext(): string {
  return [
    'shadcn/ui (a plugin, @webship.co/workspace-shadcn-ui): its builder makes a shadcn/ui app on the Radix base and serves it from a',
    'container of its own, with `bash cmd-shadcn-ui-project.sh <name> --install` from a sites folder (dev, test, sandboxes, demos):',
    'the app is the demo of the shadcn/ui step pack, its components on one page in a Vite app (pinned), or with --template starter',
    'a new Vite app made with the component set\'s own CLI on the Radix base, or a shadcn/ui app of your own with --source, --ref',
    'and --path (built with its own build script, or with Vite alone on --vite-build), built in the app\'s container, where Node.js',
    'runs, and its production build served by Vite\'s own preview server at https://<name>.ddev.site. The app\'s source is in',
    '<name>/app/; components are added to it with the CLI in the container (`ddev exec -d /var/www/html/app npx shadcn add dialog`).',
    'There is no database, and the app has no accounts of the workspace\'s. `--runtime docker`, `podman` or `kubernetes` builds it',
    'on Docker Compose, Podman or a Kubernetes cluster instead of DDEV, at the address that runtime gives.',
    '`bash cmd-tools-testing.sh <name>` sets up webship-js with the step pack @webship-js/shadcn-ui-steps on such an app: its steps',
    'find modals, sheets, menus, pickers, comboboxes, the command palette, tabs, accordion items, popovers, tooltips, toasts,',
    'checkboxes, switches, radio groups and form errors by their roles and labels, and wait for each component\'s own state and',
    'the end of its animations, never a fixed time.',
    `For building or fixing a shadcn/ui app (its build, its server), hand over to the agent \`${AGENTS[0]}\`; for testing one, to \`${AGENTS[1]}\`.`,
    `The plugin also places the skill ${SKILLS.map((a) => `\`${a}\``).join(', ')} (the step pack's phrases) in ai-skills/,`,
    `the command ${AI_COMMANDS.map((a) => `\`/${a} <app>\``).join(', ')} in ai-commands/ and the prompts ${PROMPTS.map((a) => `\`${a}\``).join(' and ')} in ai-prompts/.`,
    'Never run node, npm or npx on the host for a project.',
  ].join(' ');
}

export function register(api: PluginApi): void {
  api.addAssistantContext(assistantContext);
}
