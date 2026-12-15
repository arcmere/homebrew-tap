cask "airseek" do
  version "0.1.1"
  sha256 "b8b6a9215a0327f98d7b3b4d433046c7880a8f18b881046c6dd4be2751eb522a"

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
