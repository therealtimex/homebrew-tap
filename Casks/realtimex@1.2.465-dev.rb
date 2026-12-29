cask "realtimex@1.2.465-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.465-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bce4699e63bced9d2a5a2165fc5c2c465cf196e97765bff42b124bd68b050ef4",
         intel: "c3a2e33433e12d7f78f8611c2d371d4527796c1e523a8ed5ad3991040f566b8c"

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
