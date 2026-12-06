cask "labelapp" do
  version "0.3.0"
  sha256 "81dc89705b594e45f80cd1d348b3c44d4a9c5ad79f98c266e1effbaace55ff2d"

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
