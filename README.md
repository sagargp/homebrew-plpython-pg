# homebrew-plpython-pg

A Homebrew tap providing PostgreSQL 18 compiled from source with `plpython3u` support.

Homebrew's official `postgresql@18` formula omits `plpython3u` (the PL/Python3 untrusted procedural language). This tap builds PostgreSQL from source with `--with-python`, enabling `plpython3u` for use with projects like [plangraph](https://gitlab.inviarobotics.net/software/plangraph).

## Install

```bash
brew tap sagargp/plpython-pg
brew install postgresql-plpython
```

Add to your `~/.zshenv`:

```bash
export PATH="$(brew --prefix postgresql-plpython)/bin:$PATH"
```

## Dependencies

Installed automatically by Homebrew:

- `icu4c@78`
- `openssl@3`
- `python@3.13`

## Included extensions

All `contrib` extensions are built and installed, including:

- `pgcrypto`
- `pg_stat_statements`
- `uuid-ossp`
- and the rest of the standard contrib set

## Upgrading

```bash
# Check if a new 18.x release is available
brew livecheck sagargp/plpython-pg/postgresql-plpython

# Upgrade
brew upgrade postgresql-plpython
```

To bump the formula to a new upstream version manually, update `url`, `sha256`, and the version in `Formula/postgresql-plpython.rb`, then open a PR.

## Conflicts

This formula conflicts with `postgresql@17`, `postgresql@16`, and `libpq` to avoid `pg_config` and binary collisions.
