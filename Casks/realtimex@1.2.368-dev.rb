cask "realtimex@1.2.368-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.368-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ba2431d70c149f0288994bd8092b668f22d486657cda03d0c35290c79eb03433",
         intel: "89489ee9e75c51d0e9e6aeb869b7c86c4f9685d2231b76153e618ea2b20c3b12"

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
