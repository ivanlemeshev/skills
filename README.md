# Skills

## Available skills

| Skill                | Purpose                                                                                                          | Requirements                                     |
| -------------------- | ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------ |
| `review`             | Review code changes. Give findings with evidence in plain technical English.                                     | Git. GitHub CLI for GitHub pull request reviews. |
| `out-of-the-tar-pit` | Apply Out of the Tar Pit to find essential state and logic and reduce accidental complexity.                     | None.                                            |
| `technical-writing`  | Write and edit technical prose and code comments. Remove redundant sentences. Draft and review design documents. | None.                                            |

## Install from GitHub

Codex:

```sh
codex plugin marketplace add ivanlemeshev/skills
codex plugin add lem@lem-skills
```

Claude Code:

```sh
claude plugin marketplace add ivanlemeshev/skills
claude plugin install lem@lem-skills --scope user
```

Use `$lem:<skill-name>` in Codex or `/lem:<skill-name>` in Claude Code.

## Update

Codex:

```sh
codex plugin marketplace upgrade lem-skills
codex plugin add lem@lem-skills
```

Claude Code:

```sh
claude plugin marketplace update lem-skills
claude plugin update lem@lem-skills
```

## Remove

These commands uninstall the plugin and remove the marketplace.

Codex:

```sh
codex plugin remove lem@lem-skills
codex plugin marketplace remove lem-skills
```

Claude Code:

```sh
claude plugin uninstall lem@lem-skills --scope user
claude plugin marketplace remove lem-skills
```

To install one skill without the plugin, use `gh skill install ivanlemeshev/skills <skill-name> --agent <codex|claude-code> --scope user`. Update it with `gh skill update <skill-name>`.

## Release

Set the `version` in `plugins/lem/.claude-plugin/plugin.json`, then run the release from `main` after checks pass. `mise run release` defaults to a patch release. Pass `minor` or `major` when needed.

```sh
mise run check
mise run release
```

The task stages and commits all changes, pushes `main`, then creates and pushes a version tag. GitHub Actions checks the tag and creates the GitHub release.

## License

[MIT](LICENSE).
