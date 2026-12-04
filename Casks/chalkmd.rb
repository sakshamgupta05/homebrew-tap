cask "chalkmd" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "2247a75ccf48e6d58e896205cbf0cc8f65313c9ae67f90926d9020fee89a8591"

  url "https://chalkmd.sakshamgupta.dev/downloads/ChalkMD-#{version}-#{arch}.dmg"
  name "ChalkMD"
  desc "Local-first Markdown notes with Mermaid diagrams, Excalidraw sketches, and optional sync"
  homepage "https://chalkmd.sakshamgupta.dev"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "ChalkMD.app"

  zap trash: [
    "~/Library/Application Support/dev.sakshamgupta.chalkmd",
    "~/Library/Caches/dev.sakshamgupta.chalkmd",
    "~/Library/Preferences/dev.sakshamgupta.chalkmd.plist",
    "~/Library/Saved Application State/dev.sakshamgupta.chalkmd.savedState",
  ]

  caveats <<~EOS
    ChalkMD is currently in public beta and not yet Apple-notarized.
    If macOS Gatekeeper blocks the first launch, install with:
      brew install --cask --no-quarantine sakshamgupta05/tap/chalkmd
    or remove quarantine after installing:
      xattr -dr com.apple.quarantine /Applications/ChalkMD.app
  EOS
end
