cask "realtimex@1.2.470-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.470-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d91fcb1dc93c93c90255ec01ad65f9f1b211d3036d7e4d8a5af5aadfb2dda120",
         intel: "40b841d590aa5b44639a8ccbc368b00a1dd77997fff468b5039ff8e23353cdba"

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
