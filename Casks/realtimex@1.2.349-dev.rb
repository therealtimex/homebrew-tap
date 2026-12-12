cask "realtimex@1.2.349-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.349-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "522bbb44e3d3ff1cea3315611399c2655c5a3eae76327581f668e6d712ad180f",
         intel: "45e2a7927fee78bb3ad28d4b1cc1942ee0b27c91b0d372f3705ca4be4d0129d1"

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
