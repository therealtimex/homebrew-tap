cask "realtimex@1.2.477-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.477-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "093dbcbdbca12e738a8e48d787074098870dfa4be7f027da0a55f8849c4c67b7",
         intel: "2e820befbec0c36b43d51ed4a6349a58d933d3f97e780b10243f9e4143f44785"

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
