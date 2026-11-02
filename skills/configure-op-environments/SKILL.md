---
name: configure-op-environments
description: Create or update local environment name mappings for envrun when the user asks to configure an environment.
---

Write mappings to `${XDG_CONFIG_HOME:-$HOME/.config}/zsh/op-environments.local`, preserving existing entries. Use the repository name and the supplied 1Password Environment ID:

```zsh
OP_ENVIRONMENTS+=(
  my-repo 'environment-id'
)
```
