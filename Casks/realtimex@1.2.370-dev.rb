cask "realtimex@1.2.370-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.370-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b518db51f739d0c80aa0e143d9bcd25a4e7ec9b7859833e01c84d0392f5c2f2f",
         intel: "2f03310dbd8974191d7cb10bbb14bce029cfc8aa84b831be4de3132b4e06f3c5"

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
