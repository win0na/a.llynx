<div align="center">

# a.llynx

`/æ lɪŋks/`

a local multi-provider cli/api proxy.

current work is centered on the antigravity module; the broader shape is a proxy for the most common providers.

<p>
  <a href="#quickstart">quickstart</a> •
  <a href="#usage">usage</a> •
  <a href="#build">build</a>
</p>

</div>

## quickstart

```sh
git clone https://github.com/win0na/a.llynx.git ~/a.llynx
cd ~/a.llynx
nix build
./result/bin/allynx --help
```

## usage

```sh
export ALLYNX_WORKDIR="$HOME/allynx"
mkdir -p "$ALLYNX_WORKDIR"

allynx --cwd "$ALLYNX_WORKDIR" setup
allynx --cwd "$ALLYNX_WORKDIR" login
allynx --cwd "$ALLYNX_WORKDIR" status
allynx --cwd "$ALLYNX_WORKDIR" ask hello
allynx --cwd "$ALLYNX_WORKDIR" serve --port 48317
```

for a pasted-code login flow:

```sh
export ALLYNX_WORKDIR="$HOME/allynx"
allynx --cwd "$ALLYNX_WORKDIR" login --no-browser
```

## build

for a quick local build:

```sh
nix build
./result/bin/allynx --help
```

for common repository workflows:

```sh
nix build
nix fmt
nix flake check
nix flake update
cargo test
```

## current scope

- antigravity is the implemented module today
- future scope includes the common provider set
- the repo currently exposes a linux package through flakes for downstream consumption
