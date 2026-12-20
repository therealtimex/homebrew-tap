cask "realtimex@1.2.393-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.393-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "3c5f43b877f2da6e0cb8106b6a3b41419cb99afff4dd6ecb307727a07a82d2aa",
         intel: "9dd2ba6d2058adfc8e653540e5adfab060bf12646e852a3c0d7de5651b7a28f8"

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
