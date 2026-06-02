## RTK command policy

When running shell commands, use RTK by default.

For supported shell commands, prefix the command with `rtk`.

Examples:
- Use `rtk git status --short --branch`, not `git status --short --branch`.
- Use `rtk ls -la`, not `ls -la`.
- Use `rtk find . -maxdepth 2 -type f`, not `find . -maxdepth 2 -type f`.
- Use `rtk grep "pattern" .`, not `grep "pattern" .`.

Only skip RTK when:
1. Running an RTK meta-command such as `rtk gain`.
2. RTK fails and native command execution is required to make progress.
3. Exact native output is required for correctness.

Follow the detailed instructions in @RTK.md.

## Branch Naming
- Use `type/TICKET_short_description_for_branch`.
- `type` must follow Conventional Commits types, such as `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, or `perf`.
- Example: `chore/AURORA-0000_update_package_install_method`
- If a ticket number is not provided, ask the user for it before creating the branch name.

## Pull Request Naming
- Use `type/TICKET: short description`.
- `type` must follow Conventional Commits types, such as `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, or `perf`.
- Example: `chore/AURORA-0000: update package install method`
- PR descriptions should be written in Markdown and list all changes clearly.
- When creating or editing PR descriptions from the shell, do not inline Markdown that contains backticks, `$`, or glob characters; write the body to a file or use a quoted heredoc so the shell does not expand it.
- Always create PRs as drafts unless the user explicitly says otherwise.

## Working Rules
- Prefer small, focused changes that match the existing code style.
- Reuse the repo's current patterns before introducing new abstractions.
- Keep code CommonJS unless the surrounding file already uses another module style.
- Avoid adding dependencies unless they clearly solve the task.
- Do not edit generated files unless the user explicitly asks.


## Testing Expectations
- Run the smallest relevant test set first.
- Prefer unit tests for business logic changes.
- Add or update HTTP tests when changing request/response behavior.
- If a change affects config or validation, check the relevant schema and update tests alongside the code.

## Code Quality
- Keep functions and modules focused.
- Preserve existing error handling and logging conventions.
- Add comments only when the code is not self-evident.
- Follow the existing lint and formatting rules in the repository.

## Safety
- Do not use destructive git commands unless explicitly requested.
- Do not overwrite unrelated user changes.
- Do not bypass pre-commit hooks unless the user explicitly asks for it.
- If a change spans multiple files, verify the full diff before finishing.