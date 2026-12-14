cask "airseek" do
  version "0.1.0"
  sha256 "db43dc921d134ccb34d553b73893242346dab1b612f180ab6eefb7d530c2c851"

  url "https://github.com/arcmere/airseek/releases/download/v#{version}/Airseek-#{version}.dmg"
  name "Airseek"
  desc "Wi-Fi analyser for channels, site surveys and connection checks"
  homepage "https://arcmere.app/airseek/"

  livecheck do
    url "https://arcmere.app/airseek/update/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Airseek.app"

  zap trash: [
    "~/Library/Application Support/Airseek",
    "~/Library/Application Support/app.arcmere.airseek",
    "~/Library/Caches/app.arcmere.airseek",
    "~/Library/Logs/Airseek",
    "~/Library/Preferences/app.arcmere.airseek.plist",
    "~/Library/WebKit/app.arcmere.airseek",
  ]
end
