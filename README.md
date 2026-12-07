# Markdown Formatter for OpenIDEA

A standalone Markdown formatter modeled on PyCharm's Markdown style. Use **Reformat Code** on a document or selection to normalize heading spacing, list markers and indentation, block quotes, blank lines, and table layout. The formatter runs inside OpenIDEA as WebAssembly. It does not launch PyCharm, require Python, or change the formatter for `.py` files.

## Install and try it

1. Download `igallart.markdown-formatter-0.1.1.oiplugin` from [v0.1.1](https://github.com/igallart/openidea-markdown-formatter/releases/tag/v0.1.1).
2. In **Settings › Plugins**, open the gear menu, choose **Install Plugin from Package File…**, and select the downloaded file. Choose **Markdown Formatter** as the formatter for Markdown.
3. In a `.md` file, type a heading with three spaces after `#` and run **Reformat Code**. With default settings, `#   Heading` becomes `# Heading`. Plugin settings also let you preserve or normalize list markers and choose aligned, compact, or tight tables.

## Compatibility and permissions

- **Plugin API:** `^1.21`; built with the `1.21.0` SDK from OpenIDEA `v0.1.58`. This is a plugin API version, not the desktop app version.
- The plugin alone does **not** format the contents of Python fences, dispatch a reformat to the fence under the caret, or implement formatter-off regions. Wrapping at the project's effective right margin needs a host that supplies the margin; on `v0.1.58` no width is supplied, so the formatter does not hard-wrap to the project's column.
- [OpenIDEA #8310](https://github.com/l0ng-ai/openidea/pull/8310) contains separate host/editor changes for that behavior. This plugin opts into the proposed host feature through its `formatMarkdownCodeFences` setting (on by default). A compatible host can format supported fenced code in trusted projects; turn the setting off to leave fence bodies alone. Installing this package does not install the proposed host changes. No claim of byte-for-byte PyCharm parity is made.
- **No requested capabilities.** The formatting provider receives document text, reads its own settings, and returns text edits. It requests no network, process, or filesystem access.

## Build and test

Use Rust with the `wasm32-wasip2` target and put the `openidea-plugin` CLI from [OpenIDEA v0.1.58](https://github.com/l0ng-ai/openidea/releases/tag/v0.1.58) on `PATH`. The release was built with Rust `1.100.1`. Cargo fetches the Rust SDK from a pinned upstream Git commit; no host checkout is required.

```sh
rustup target add wasm32-wasip2
cargo test --locked
./scripts/build.sh
openidea-plugin pack .             # unsigned local build
```

The release package is signed by publisher `igallart` (Ed25519 public key: `qsYWXADtEKcNx2tE/oGpP4vznTkAB/FsCaZhc3ycF54=`). Use `openidea-plugin check <file.oiplugin>` to check a downloaded package; compare the SHA-256 with the one in the release notes.

## Credits and license

The formatter and tests come from [OpenIDEA #8310, commit `6272bb1`](https://github.com/l0ng-ai/openidea/pull/8310/commits/6272bb1407c2d2590902690e35155362b3f5b931), by Isaac Gallart Bochons and OpenIDEA contributors. The public plugin ID, build metadata, and distribution are maintained here. PyCharm is a JetBrains product used as a style reference; this project is not affiliated with or endorsed by JetBrains. See [LICENSE](LICENSE) (Apache-2.0) and [NOTICE](NOTICE) for attribution and dependency notices.
