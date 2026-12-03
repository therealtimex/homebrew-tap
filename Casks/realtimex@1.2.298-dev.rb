cask "realtimex@1.2.298-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.298-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ccf2b3a6a01e01ac9d4c22b61fedce184b6ecb5d5e5c2e85d0199fa2f04a73ca",
         intel: "3d20fb6feda5de54e58181ad8f4db5f05b885b524434d3a717f3f018cf24a89a"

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
