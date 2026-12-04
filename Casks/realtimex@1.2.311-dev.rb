cask "realtimex@1.2.311-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.311-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5a82ee5d92f049c676871e18edfcd7b739d9dc605c92387e0d6c439daa407dc6",
         intel: "0b4d57524bb25db707ce6ef8cc35f6673c7bef5014476ff660823adce1f3b556"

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
