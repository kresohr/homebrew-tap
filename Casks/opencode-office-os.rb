cask "opencode-office-os" do
  version "1.0.1"
  sha256 "5e9587622b9a1c18b934ed761be10d26a47b7a39a7f462943ee2215dfcf868bf"

  url "https://github.com/kresohr/opencode-office-agents/releases/download/v#{version}/opencode-office-os-#{version}-arm64.dmg"
  name "OpenCode Office OS"
  desc "Retro single-room robot office UI for OpenCode agents"
  homepage "https://github.com/kresohr/opencode-office-agents"

  livecheck do
    url "https://github.com/kresohr/opencode-office-agents/releases/latest"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "OpenCode Office OS.app"

  caveats <<~EOS
    OpenCode Office OS is ad-hoc signed but not notarized by Apple. On first
    launch, macOS may report that the app is damaged or cannot be verified.

    Open System Settings > Privacy & Security, scroll to the notice about
    "OpenCode Office OS", and click "Open Anyway" (once per install).
  EOS
end
