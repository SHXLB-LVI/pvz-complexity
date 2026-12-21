# 第一次发到 GitHub

推荐先建一个 **Private** 仓库，确认内容后再从仓库设置改为 **Public**。发布由你自己操作。

## 方法一 · PowerShell

1. 登录 GitHub，点右上角 **+** → **New repository**，仓库名可用 `pvz-complexity`。创建时让仓库保持空白，别选 **Add a README file**、许可证或 GitHub 的 .gitignore 模板，因为本地已有文件。
2. 在本项目文件夹内打开 PowerShell。你当前电脑的路径如下。如果移动或解压到别处，先换成自己的路径。

```powershell
Set-Location -LiteralPath 'D:\py\pvz_complexity_paper'
git init -b main
git status --short --ignored
git add -- .gitignore README.md PUBLISH.zh-CN.md paper lean scripts .github
git diff --cached --stat
```

3. 确认暂存清单只有论文、Lean 源码及说明。若 Git 提示没有提交身份，运行下面两条设置本仓库身份，替换为自己的名字和 GitHub **Settings → Emails** 显示的地址。想避免公开邮箱时，使用页面提供的 GitHub noreply 地址。

```powershell
git config user.name '你的 GitHub 显示名'
git config user.email '你的 GitHub 邮箱或 noreply 地址'
```

4. 提交并推送。把下面地址换成 GitHub 新仓库页面上显示的 HTTPS 地址。

```powershell
git commit -m "Add paper and Lean proofs"
git remote add origin https://github.com/YOUR-USERNAME/pvz-complexity.git
git push -u origin main
```

   首次推送通常会弹出浏览器登录。按 Git Credential Manager 的提示进行授权。Git 的 HTTPS 推送不能输入普通账户密码。
5. 刷新 GitHub 仓库首页。打开 README 的 PDF 链接，在 **Actions** 检查 **Lean checks** 是否通过。熟悉后可在 **Releases → Draft a new release** 创建 `v0.1.0` 并上传论文 PDF。

[GitHub 官方命令行指南](https://docs.github.com/en/migrations/importing-source-code/using-the-command-line-to-import-source-code/adding-locally-hosted-code-to-github)

## 方法二 · 网页上传

创建仓库后点 **uploading an existing file**，已有提交时使用 **Add file → Upload files**。如果收到发布 ZIP，先解压，再把里面的文件和目录拖入上传页，保持 `paper/`、`lean/` 和 `scripts/` 的层级。ZIP 本身可作为 Release 附件。若需启用自动检查，确认隐藏的 `.github/workflows/lean.yml` 也上传到了对应位置。GitHub 网页无需上传本地 `.lake/`、`build/` 或游戏文件。

[GitHub 官方网页上传指南](https://docs.github.com/en/repositories/working-with-files/managing-files/adding-a-file-to-a-repository)

## 发布前

- 可在 `paper/main.tex` 的 `\author{}` 写上署名，然后重建 PDF。避免公开私人信息。
- 想授予他人复用和修改代码的权利时，可以自行选择合适的许可证。此交付预留给作者决定。
- 发布文案可写「广义通关问题的复杂度上界，及通用电路模型的完全性」。涉及固定原版的说法请保留论文中的范围说明。

