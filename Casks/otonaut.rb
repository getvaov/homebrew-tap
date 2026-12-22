# Şablon: scripts/release.sh sürüm ve sha256 alanlarını doldurup getvaov/homebrew-tap Casks/otonaut.rb olarak yazar.
cask "otonaut" do
  version "0.11.0"
  sha256 "faa71735022f19ce51bab3494970565a0bfc3b25798c0766fa7360d02d7f2b27"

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
