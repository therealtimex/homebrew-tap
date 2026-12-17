cask "realtimex@1.2.383-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.383-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "7795c2c0a27215b109fd0756a70c284741c39aef17a63c65aa0147be0ed2040e",
         intel: "1587d5d7d57550b260c4745c86b932d923f524f3a9a910c3b7d00b4eb93eab67"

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
