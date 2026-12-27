cask "realtimex@1.2.443-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.443-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "87c3df288d7b75a77faad276e933054ba7a5f9ee0ba0ca2d114178ef36ff4944",
         intel: "1a288882d10901c8e3446c9cccd185553fb32f35d17f6d56aed5b5a490cc8d63"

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
