cask "chalkmd" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "53041bb29c359ef73e560c78c5f74c91df0f0983aae9c8aaa95fdd446248408f"

  url "https://chalkmd.sakshamgupta.dev/downloads/ChalkMD-#{version}-#{arch}.dmg"
  name "ChalkMD"
  desc "Local-first Markdown notes with Mermaid diagrams, Excalidraw sketches, and optional sync"
  homepage "https://chalkmd.sakshamgupta.dev"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ChalkMD.app"

  zap trash: [
    "~/Library/Application Support/app.chalkmd.desktop",
    "~/Library/Caches/app.chalkmd.desktop",
    "~/Library/Preferences/app.chalkmd.desktop.plist",
    "~/Library/Saved Application State/app.chalkmd.desktop.savedState",
  ]
end
