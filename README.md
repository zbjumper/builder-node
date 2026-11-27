# builder-node

## 概述

本仓库提供用来在 gitlab-runner 中执行的 Docker 镜像文件

## 使用

构建 Node.js 26 镜像 `zbjumper/builder-node:2.0.0-alpha.1-node26`：

```shell
./build.sh
```

### 在 Apple Silicon Mac 上构建 GitLab CI 镜像

GitLab Runner 如果运行在 x86_64（Intel/AMD）的 Ubuntu 机器上，需要使用 `linux/amd64` 镜像。在 Apple Silicon Mac 上构建并推送时执行：

```shell
./build.sh --push --platform linux/amd64
```

`--platform linux/amd64` 指定目标架构。`--push` 在构建成功后推送镜像。不需要推送时去掉 `--push`。

Mac 会通过模拟构建 x86_64 镜像，速度可能较慢，无需另外准备 x86_64 构建机器。不传 `--platform` 时，Docker 使用默认目标平台，在 Apple Silicon Mac 上通常是 `linux/arm64`。

### GitLab CI 的 pnpm 版本和缓存

镜像已启用 Corepack。项目通过 `package.json` 的 `packageManager` 指定 pnpm 的精确版本。
CI 可设置 `COREPACK_HOME: "${CI_PROJECT_DIR}/.corepack"`，并在使用 pnpm 的 job 中将
`.corepack/` 加入 `cache.paths`。缓存未命中时 Corepack 会下载 pnpm，恢复缓存后会复用已有版本。
