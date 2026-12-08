cask "realtimex@1.2.326-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.326-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c153d42608609760eadfef49f892bdf8011a4d8aa0c1452d90c102bbc4acc1e5",
         intel: "765b9abab2970e21d0e8ee84b8d4a63a57a5a97a33e3a6ca83b3f5d34604add0"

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
