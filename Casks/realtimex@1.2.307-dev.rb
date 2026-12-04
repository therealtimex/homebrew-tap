cask "realtimex@1.2.307-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.307-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "a0fa667bfb22c72524d63d8aae80db69e4f8a69ee1639ebb031823a08d687d16",
         intel: "31dfe577127fe6a37408acd731d585c83d61325a05a8f49d6bab7f5dfed1cc28"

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
