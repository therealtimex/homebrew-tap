cask "realtimex@1.2.332-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.332-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bf34f9763a3384926d95ac7a6f4e6b90303c233f303f1223e33855d76db65d14",
         intel: "36e74427f61b831673b192ed74be9201c1094a11aabd37ad6151ae083034d556"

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
