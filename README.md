# AI 工具速查库

按手头的问题找工具，打开卡片就能照着做。

## 痛点速查表

| 我遇到的问题 | 工具 | 安装范围 |
| --- | --- | --- |
| AI 写前端老用过时写法，想换成现代浏览器原生方案 | [Modern Web Guidance](tools/modern-web-guidance.md) | 按项目安装 |

## 收录新工具

在 Codex 中打开本仓库，发一个工具名或官方链接。仓库里的 [AGENTS.md](AGENTS.md) 定义了卡片格式和更新步骤。

## 发布到 GitHub Pages

1. 把这个目录的内容提交到 GitHub 仓库的 `main` 分支。
2. 打开仓库的 **Settings → Pages**，选择 **Deploy from a branch → main → /docs**，保存。
3. 发布后，在同一页点击 **Visit site**。常规 GitHub Pages 站点可以公开访问。

以后新增或修改卡片，用 PowerShell 7 在仓库根目录运行 `pwsh -File build.ps1`，再提交源文件和生成的 `docs/`。本地可直接打开 `docs/index.html`。

[GitHub Pages 官方发布说明](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)

