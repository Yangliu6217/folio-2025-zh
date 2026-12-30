# Folio 2025 Chinese localization

An unofficial localization patch for [Bruno Simon's Folio 2025](https://github.com/brunosimon/folio-2025). It adds a Chinese/English switch, translated interface and selected in-world labels, a Chinese font, and screen-relative driving.

Run these commands from this patch repository in PowerShell with Git and Node.js installed.

```powershell
git clone https://github.com/brunosimon/folio-2025.git ../folio-2025
git -C ../folio-2025 checkout 70764a9
./install.ps1 -Target ../folio-2025
Set-Location ../folio-2025
Copy-Item .env.example .env
npm install --force
npm run dev
```

The installer checks for the supported upstream commit and a clean working tree before copying files. Some in-world images, brands and 3D lettering remain untranslated.

The original project is copyright Bruno Simon and licensed under the [MIT license](UPSTREAM-LICENSE.md). Patch code and translations use the [MIT license](LICENSE). The bundled Noto Sans SC subset uses the [SIL Open Font License](overlay/static/fonts/NotoSansSC-LICENSE.txt). Upstream third-party assets may carry separate rights. This project is unofficial and unaffiliated with Bruno Simon.
