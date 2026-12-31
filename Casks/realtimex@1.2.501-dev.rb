cask "realtimex@1.2.501-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.501-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "680b6499fdc739cd9ae1b51ca776913e4e07fe2cf4ae9ea0cd46a7f49b056ae2",
         intel: "ee877513a407198882f7cba0e8390d0f2c61b35da23d50441df3f09d5d2f8b1b"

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
