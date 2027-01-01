cask "realtimex@1.2.508-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.508-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8b66dd668c5e3ad54eabbad82e3b2aafd09e35c1dca1a7f9a1af4d5e493124ce",
         intel: "f4096bf4820093723e65c42aefae4b4a2f064a0a944ec4978eedd8dbd4260c3d"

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
