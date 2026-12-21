cask "realtimex@1.2.395-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.395-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "97379388909910c38d3478133b6a6c7e91aa891612f4ac686e917efd54f3b4c0",
         intel: "61a954ba888b636755984aeeb174176d26ee482f8b08ce988b2f3a7e60ee089a"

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
