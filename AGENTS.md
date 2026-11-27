# AGENTS.md

This file provides guidance to Codex and other AI coding agents when working with this repository.

## MUST

以下规则是强制规则，AI Agent 必须遵守。

* 在对话中，输出结论或者让用户决策时，必须使用中文
* 当需要在项目任意目录创建 `AGENTS.md` 文件时，都要在同目录创建软连接 `CLAUDE.md` 文件：

  ```bash
  ln -s AGENTS.md path/to/CLAUDE.md
  ```
* 同理，当需要创建 `CLAUDE.md` 文件时，必须实际创建 `AGENTS.md`，并创建 `CLAUDE.md` → `AGENTS.md` 的软连接。

## Project Overview

The 2.x series builds one GitLab CI image from `node26/Dockerfile`. It uses
Node.js 26.13.1 on Alpine 3.24 and enables the Corepack pnpm shim. Each project
selects its pnpm version through `packageManager` in `package.json`.

## Build Commands

```bash
./build.sh
```

The current tag is `zbjumper/builder-node:2.0.0-alpha.1-node26`. The builder version
comes from `build.sh` and the `-node26` suffix identifies the Node.js major version.

Pass `--platform linux/amd64` to target an x86_64 runner. Pass `--push` to publish
the tag after the build succeeds.

## Image Contents

The image uses the Asia/Shanghai timezone and USTC Alpine mirrors. It installs
Git and glab 1.133.0 for amd64 or arm64.

Corepack downloads the project's pnpm version on demand. CI jobs can set
`COREPACK_HOME` to a path inside the checkout and cache that directory between jobs.
