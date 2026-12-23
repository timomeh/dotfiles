# dotfiles

- managed with mise
- used across different machines

## Setup

1. Clone dotfiles:

```sh
git clone git@github.com:timomeh/dotfiles.git ~/dotfiles
```

2. Install mise: https://mise.jdx.dev

```sh
curl https://mise.run | sh
```

3. Preview a workstation bootstrap with mise:

```sh
MISE_AUTO_ENV=true MISE_GLOBAL_CONFIG_FILE="$HOME/dotfiles/.config/mise/config.toml" mise -E shell,broccoli bootstrap --dry-run
```

After reviewing the plan, run the same command without `--dry-run` and add
`--save-env` to remember the roles on this machine. The env is set in `miserc.local.toml`, which is not committed.

You may need to trust first:

```sh
mise trust ~/dotfiles
```

## Operating systems and roles

`.config/mise/miserc.toml` enables automatic platform selection. Mise loads
`config.macos.toml` on macOS and `config.linux.toml` on Linux, in addition to
the shared `config.toml`.

Roles can be selected separately

- `config.shell.toml` contains shell tooling
- `config.turbo.toml` contains tools for my "Turbo" workstation
- `config.broccoli.toml` contains tools for my "Broccoli" workstation
