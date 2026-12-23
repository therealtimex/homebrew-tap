cask "realtimex@1.2.415-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.415-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "eda94f4cbc00aa586cf27f40d46e274d2117000298be7a2dab0f2a6aa6452089",
         intel: "97ce03b0f4cdd3e368682c75812061e09a0141709f0785bb77634cee20b352e5"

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
