cask "realtimex@1.2.300-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.300-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b4e0d215ceadee10984fcb2e91e5f3b7cdc40698c07746b29badbe780864c4a8",
         intel: "60064e547a845bb5fd579a38179d378591ce613a016dc5391d28c83d8bbc19b0"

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
