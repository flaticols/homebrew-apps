cask "labelapp" do
  version "0.4.0"
  sha256 "55f6a8daf36d703635391493396c108a753b0faad40d16b19f6141d704dbbb6b"

  url "https://github.com/flaticols/labelapp/releases/download/v#{version}/LabelApp-#{version}.dmg"
  name "LabelApp"
  desc "Label designer and USB print utility for Brother P-Touch printers"
  homepage "https://github.com/flaticols/labelapp"

  depends_on macos: :ventura

  app "LabelApp.app"
  binary "#{appdir}/LabelApp.app/Contents/MacOS/labelapp"

  zap trash: [
    "~/Library/Application Support/dev.labelapp.labelapp",
    "~/Library/Preferences/dev.flaticols.labelapp.plist",
    "~/Library/Saved Application State/dev.flaticols.labelapp.savedState",
  ]
end
