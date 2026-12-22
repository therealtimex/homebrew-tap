cask "realtimex@1.2.403-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.403-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b72cd1073772eb26dba9f8bbf7067702470d59959d95d68a598dbc920206d529",
         intel: "8055efe8cd4f247690dde3611b0146abfa22ffcf2a1d7c497f1db68ee881a566"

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
