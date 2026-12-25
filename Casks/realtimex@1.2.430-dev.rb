cask "realtimex@1.2.430-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.430-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f5288b5f16944ab2e652a93368edb34a22649a8ce9acf433ef8f3ee3cd10362a",
         intel: "a55d0081ced4fe491ab231567e69ce5deac3de1bdbd09a0a43f5f986ebd06b76"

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
