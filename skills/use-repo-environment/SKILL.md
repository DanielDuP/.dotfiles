---
name: use-repo-environment
description: List configured environments and run a repository's script or command with credentials through envrun. Use when a command needs project secrets or environment variables.
---

# Use repository credentials

1. Run `envlist` to list configured environments.
2. Match a listed name to the repository's name, preferring its origin remote name over a worktree directory name. If no clear match exists, ask which to use or use `configure-op-environments` when setup is requested.
3. Run the requested command from the project directory with the matching name:

   ```zsh
   envrun 'my-repo' pnpm dev
   # Any executable or script works:
   envrun 'my-repo' python scripts/example.py
   ```

Keep the command within the requested scope. Secrets are injected into the child process; do not copy them to files, print them, or use `eval`. For pipelines or variable expansion that need credentials, wrap the command in an explicit child shell, e.g. `envrun my-repo sh -c 'command1 | command2'`.
