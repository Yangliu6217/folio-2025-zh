# Folio 2025 中文补丁

[English](README.en.md)

这是基于 [Bruno Simon 的 Folio 2025](https://github.com/brunosimon/folio-2025) 的非官方中文补丁。提供中文与英文切换、中文交互提示、中文字体和按屏幕方向驾驶。

## 安装

需要 Git、Node.js 和 PowerShell。以下命令在补丁仓库目录运行，脚本会检查上游版本和未提交的改动。

```powershell
git clone https://github.com/brunosimon/folio-2025.git ../folio-2025
git -C ../folio-2025 checkout 70764a9
./install.ps1 -Target ../folio-2025
Set-Location ../folio-2025
Copy-Item .env.example .env
npm install --force
npm run dev
```

打开终端显示的本地地址。浏览器左上角可以切换语言，选择会保存在浏览器中。WASD 和方向键按画面方向驾驶。

补丁适配上游提交 `70764a9`。脚本会拒绝有未提交修改的仓库和其他版本，避免覆盖已有工作。换版本需要自行合并修改。安装会修改目标仓库中的文件。

## 已知限制

汉化覆盖菜单、操作提示、地图、成就和部分三维展牌。原作内部分图像、视频画面、品牌名称和立体文字仍为原文。课程画面上的中文是一行说明，并非逐字翻译。

这是汉化补丁，不包含上游的完整游戏。发布者、原作者、课程与其他展示项目之间不存在本补丁所暗示的官方关联。

## 许可与素材

原项目 © 2025 Bruno Simon，适用 [MIT 许可证](UPSTREAM-LICENSE.md)。本仓库的修改保留该许可，新增的补丁代码和翻译同样以 MIT 许可发布，详见 [LICENSE](LICENSE)。

`overlay/static/fonts/FolioSC.woff2` 是 Noto Sans SC 子集，使用 [SIL Open Font License 1.1](overlay/static/fonts/NotoSansSC-LICENSE.txt)。上游的 Pally 字体、第三方作品截图及品牌素材未在本补丁中重新分发。上游资源的许可可能各不相同，公开部署或再分发完整游戏前，请核实所用素材的权利。
