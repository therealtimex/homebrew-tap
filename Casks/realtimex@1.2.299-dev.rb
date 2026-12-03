cask "realtimex@1.2.299-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.299-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f94a35fa4f841d2ffb81b9af119fb044beadd06fbba929d10fafb6b48a967514",
         intel: "bd501c57c17b2cb0b4de3a01a5166c7d4f7e44844d384e297a869550b59553c3"

  # Use the #{arch} variable in your URL
  url "https://github.com/therealtimex/realtimex/releases/download/v#{version}/RealTimeX.AI-#{version}#{arch}.dmg"

  name "RealTimeX"
  desc "Find powerful AI Agents for RealTimeX"
  homepage "https://realtimex.ai/"

  app "RealTimeX.AI.app"

  preflight do
    system_command "/usr/bin/osascript",
                   args: ["-e", 'tell application "RealTimeX.AI" to quit']
  end

  caveats <<~EOS
    RealTimeX.AI will be placed in Applications.
  EOS
end
