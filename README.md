# Genesys Messenger iOS (SwiftUI + GitHub Actions)

Proyek SwiftUI minimalis untuk menjalankan Genesys Cloud Mobile Messenger SDK (v3.0.0) di iOS dengan build otomatis melalui GitHub Actions (`macos-26` + XcodeGen).

## Struktur Folder
- `.github/workflows/ios-build.yml` — Workflow GitHub Actions untuk membuat artifact `.ipa` unsigned
- `project.yml` — Spesifikasi proyek XcodeGen (iOS 15.0+, SPM `GenesysCloud` branch `main`)
- `Sources/GenesysMessengerApp.swift` — Entry point `@main`
- `Sources/GenesysConfig.swift` — Placeholder `deploymentId` & `domain`
- `Sources/ContentView.swift` — Layar utama dengan tombol Mulai Chat
- `Sources/GenesysChatContainer.swift` — Bridge `UIViewControllerRepresentable`
- `Sources/GenesysChatViewController.swift` — Wrapper `MessengerAccount` & `ChatController`

## Cara Konfigurasi
1. **Lewat GitHub Secrets (disarankan):** buka **Settings → Secrets and variables → Actions → New repository secret**, lalu tambahkan:
   - `GENESYS_DEPLOYMENT_ID` — Deployment Key dari Genesys Cloud Admin
   - `GENESYS_DOMAIN` — domain region, contoh `apse1.pure.cloud` (tanpa `https://` atau `apps.`)
2. **Atau edit langsung:** ubah nilai di `Sources/GenesysConfig.swift` (hanya disarankan untuk repo **Private**).

## Cara Build
Buka tab **Actions** → pilih **Build iOS (Unsigned IPA)** → klik **Run workflow**. Setelah selesai, unduh artifact `genesys-ios-unsigned-ipa` (otomatis terhapus dalam 1 hari).
