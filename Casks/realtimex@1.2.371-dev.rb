cask "realtimex@1.2.371-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.371-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "641dc04040fb6ef6bfd04bb554b6056c4be0dfed19ec1fe1fa8a0fb740db8603",
         intel: "80f5b7beddd45b8448fd2cc1499fccd8060a4cf317ba722d0bffc22f203a4473"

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
