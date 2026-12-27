cask "realtimex@1.2.440-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.440-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b523ca44b8d19b813c48bc1ec7a5270d3eb0ec86d9a1705a44df66f43c091a1b",
         intel: "e7f98ae780c162fd53f2168ae7b1887b5ca3d7664a17aeda84a698250768c5ec"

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
