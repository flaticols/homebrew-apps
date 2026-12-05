cask "labelapp" do
  version "0.1.0"
  sha256 "cc1f312fae09132385bf7dd761492151bf4411aba02669a2eb3f93bf8087319b"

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
