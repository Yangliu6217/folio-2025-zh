# Folio 2025 中文补丁

基于 [Bruno Simon 的 Folio 2025](https://github.com/brunosimon/folio-2025) 制作的非官方汉化补丁。包含中英文切换、中文交互提示、Noto Sans SC 中文字体和屏幕方向驾驶控制。

本仓库只包含替换文件，需要自行获取原项目。适配原项目提交 `70764a9`，其他版本可能需要手动合并。

## 安装

在 PowerShell 中运行

```powershell
git clone https://github.com/brunosimon/folio-2025.git folio-2025
git -C folio-2025 checkout 70764a9
Copy-Item -Path ./overlay/* -Destination ./folio-2025 -Recurse -Force
Set-Location folio-2025
Copy-Item .env.example .env
npm install --force
npm run dev
```

## 许可和来源

原项目由 Bruno Simon 创作，适用 [MIT 许可证](UPSTREAM-LICENSE.md)。补丁中基于原项目修改的文件保留原许可证与版权声明。本补丁中新增代码及翻译采用 MIT 许可。

`overlay/static/fonts/FolioSC.woff2` 是 Noto Sans SC 的子集，遵循 [SIL Open Font License 1.1](overlay/static/fonts/NotoSansSC-LICENSE.txt)。上游项目中的字体、素材、作品截图及品牌标识可能有各自的权利和许可，使用或再分发前请自行核实。此补丁不附带上游字体 Pally 或原作品截图。

本项目与 Bruno Simon 无官方关联。汉化尚未覆盖所有场景贴图与作品截图。
