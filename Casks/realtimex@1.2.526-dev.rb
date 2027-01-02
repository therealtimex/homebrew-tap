cask "realtimex@1.2.526-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.526-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "dfa8a695c439c58d6babc0f5927dd5ec770d8912f9848ce021f3b4de7bb56c95",
         intel: "8f4a640c72e30d3709e9726652d1082abc12e93bfa5dd175ee3b79a9a740e563"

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
