# Skills

## Available skills

| Skill                | Purpose                                                                                                          | Requirements                                     |
| -------------------- | ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------ |
| `review`             | Review code changes. Give findings with evidence and a merge risk in plain technical English.                    | Git. GitHub CLI for GitHub pull request reviews. |
| `out-of-the-tar-pit` | Apply Out of the Tar Pit to find essential state and logic and reduce accidental complexity.                     | None.                                            |
| `simplify`           | Review completed work and apply missed opportunities for simplicity.                                             | None.                                            |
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

Pi:

```sh
pi install git:github.com/ivanlemeshev/skills
```

Use `/skill:<skill-name>` in Pi, such as `/skill:review`.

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

Pi:

```sh
pi update --extensions
```

## Remove

Codex and Claude Code also remove the marketplace with these commands.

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

Pi:

```sh
pi remove git:github.com/ivanlemeshev/skills
```

To install one skill without the plugin, use `gh skill install ivanlemeshev/skills <skill-name> --agent <codex|claude-code> --scope user`. Update it with `gh skill update <skill-name>`.

## Release

Run the release from `main` after checks pass. `mise run release` defaults to a patch release and updates the versions in `plugins/lem/.claude-plugin/plugin.json` and `package.json` to match the release tag. Pass `minor` or `major` when needed.

```sh
mise run check
mise run release
```

The task stages and commits all changes, pushes `main`, then creates and pushes a version tag. GitHub Actions checks the tag and creates the GitHub release.

## License

[MIT](LICENSE).
