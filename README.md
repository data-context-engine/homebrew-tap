# dce

`dce` is the command line tool of DCE (Data Context Engine). It lets an LLM query your warehouse and find the context it needs. This repo holds the releases, the Homebrew formula and the install script.

## Install with Homebrew

```bash
brew install data-context-engine/tap/dce
```

## Install with the script

The script downloads the newest release for your platform and checks it against `checksums.txt`. It needs only `sh`, and `curl` or `wget`. On Linux, `dce` needs glibc: it does not run on Alpine.

```bash
curl -fsSLO https://raw.githubusercontent.com/data-context-engine/homebrew-tap/main/install.sh
sh install.sh
```

Set `DCE_VERSION` to `X.Y.Z`, `dce-vX.Y.Z`, or a major such as `v0`. Set `DCE_INSTALL_DIR` to change the folder.

## Run it in GitHub Actions

Use the action [data-context-engine/actions/dce](https://github.com/data-context-engine/actions#dce).

## Releases

Each release has a tag `dce-vX.Y.Z`. See the [releases](https://github.com/data-context-engine/homebrew-tap/releases).

The release job of `dce` writes `Formula/dce.rb` and `install.sh`. Do not change them by hand.
