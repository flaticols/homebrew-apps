cask "labelapp" do
  version "0.2.0"
  sha256 "67249aaeea16dec797a188a9820fde7e751ea81ef8cb60a6126661a283d7fdae"

  url "https://github.com/flaticols/labelapp/releases/download/v#{version}/LabelApp-#{version}.dmg"
  name "LabelApp"
  desc "Label designer and USB print utility for Brother P-Touch printers"
  homepage "https://github.com/flaticols/labelapp"

  depends_on macos: :ventura

  app "LabelApp.app"

  zap trash: [
    "~/Library/Application Support/dev.labelapp.labelapp",
    "~/Library/Preferences/dev.flaticols.labelapp.plist",
    "~/Library/Saved Application State/dev.flaticols.labelapp.savedState",
  ]
end
