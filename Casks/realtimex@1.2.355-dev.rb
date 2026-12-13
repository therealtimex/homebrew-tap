cask "realtimex@1.2.355-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.355-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8f3983bf1345a9f629e42c5360d9210527b7cd0ebaa776443407781c70f888d5",
         intel: "335d725fd3a59c4d87bbe3ce6a12f544876ea226345f07514a9a7d34b0de4126"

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
