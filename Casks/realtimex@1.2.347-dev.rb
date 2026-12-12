cask "realtimex@1.2.347-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.347-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "69c2716087bede355bb099a0a1ad791a55a65f9131b0adc59fea30f6f583bd78",
         intel: "bfa7cee9eba1b031bfeb1931789516d0ad1b98011690d4a0380e28d040c636fd"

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
