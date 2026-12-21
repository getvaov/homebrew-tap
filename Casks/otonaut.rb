# Şablon: scripts/release.sh sürüm ve sha256 alanlarını doldurup getvaov/homebrew-tap Casks/otonaut.rb olarak yazar.
cask "otonaut" do
  version "0.8.1"
  sha256 "a06e5722852e26770c5e60a30ecd15739d7edbebd4d8a9b75ff797bb8b199042"

  url "https://github.com/getvaov/otonaut-releases/releases/download/v#{version}/Otonaut_#{version}_aarch64.dmg"
  name "Otonaut"
  desc "Slack ve görev işlerini üstlenen yerel yapay zeka çalışma alanı"
  homepage "https://github.com/getvaov/otonaut-releases"

  # Uygulama kendini güncelleler: `brew upgrade` onu yeniden kurup çalışırken kapatmasın (güncelleme için `brew upgrade --greedy`).
  auto_updates true

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Otonaut.app"

  # Uygulama ad-hoc imzalıdır; karantina işareti kalkmazsa Gatekeeper açılışı engeller.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Otonaut.app"],
        writable_paths: ["{{appdir}}/Otonaut.app"]
  end

  uninstall quit: "app.otonaut.desktop"

  zap trash: [
    "~/Library/Application Support/app.otonaut.desktop",
    "~/Library/Caches/app.otonaut.desktop",
    "~/Library/Preferences/app.otonaut.desktop.plist",
    "~/Library/Saved Application State/app.otonaut.desktop.savedState",
    "~/Library/WebKit/app.otonaut.desktop",
  ]
end
