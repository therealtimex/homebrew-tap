cask "realtimex@1.2.439-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.439-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2d060dd459a7ddef3fd5565594bea65f50f4d9289f826606b47c3db41178a106",
         intel: "e8e8f25cb9d7641e8d649a89f93b497ef796d3fb72eb00f260d4d47d0b991d08"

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
