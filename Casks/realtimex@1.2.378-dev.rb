cask "realtimex@1.2.378-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.378-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "23875e0012e0814461221395a1bfdfb72611c415c4f40fd9cf06079d8b68cb2e",
         intel: "93b371e9775d4f8334b472d1c5bd626afcb39560aed077078ce14d31fe09e1c4"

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
