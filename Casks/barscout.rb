cask "barscout" do
  version "1.0"
  sha256 "ec3398009dc8a9fc907a38b08575c8975692af81ce6dc31d1e497b233ef265a0"

  url "https://github.com/Mcrich23/BarScout/releases/download/#{version}/BarScout.zip"
  name "BarScout"
  desc "Search and open macOS menu bar items"
  homepage "https://github.com/Mcrich23/BarScout"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "BarScout.app"

  uninstall quit: "com.mcrich.barscout"
end
