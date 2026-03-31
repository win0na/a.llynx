<div align="center">

# a.llynx

`/ə lɪŋks/`

a local multi-provider cli/api proxy.

current work is centered on the antigravity module; the broader shape is a proxy for the most common providers.

<p>
  <a href="#quickstart">quickstart</a> •
  <a href="#rebuild">rebuild</a> •
  <a href="#common-commands">common commands</a>
</p>

</div>

## quickstart

```sh
git clone https://github.com/win0na/a.llynx.git ~/a.llynx
cd ~/a.llynx
nix build
./result/bin/allynx --help
```

## rebuild

```sh
nix build
```

## common commands

```sh
nix fmt
nix flake check
nix flake update
cargo test
```

## current scope

- antigravity is the implemented module today
- future scope includes the common provider set
- the repo currently exposes a linux package through flakes for downstream consumption
