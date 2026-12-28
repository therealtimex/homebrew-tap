cask "realtimex@1.2.456-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.456-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f12afd6f33d62eb15f58e271d05ad21ce453011d8bf4e134d5eb4c9a744b642a",
         intel: "efa66e3b3e8e4eab6c75fed1794cdff82f79995948d37b3e274f6216cb3547f3"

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
