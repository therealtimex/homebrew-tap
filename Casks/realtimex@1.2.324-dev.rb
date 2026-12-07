cask "realtimex@1.2.324-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.324-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "303eed926c52f7adb055589706885c4b67c959fe29dd269cc0f4604e9d439129",
         intel: "b92e88edf200839f833ca48c9ee82eeb5cd1b73fad928546c0a2656a24a570b1"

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
