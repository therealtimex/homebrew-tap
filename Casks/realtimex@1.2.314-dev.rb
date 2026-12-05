cask "realtimex@1.2.314-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.314-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "93287343e43c6fafa827663d3e5ee71df87faf52f472fd15fd9112193d9318af",
         intel: "8a67b28a2975d535ceca76e6c7b0dea514f341ef03026cb1dd72a339729c9d87"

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
