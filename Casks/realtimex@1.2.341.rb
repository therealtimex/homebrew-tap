cask "realtimex@1.2.341" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.341"

  # Provide both SHA256 hashes
  sha256 arm:   "51b635e28b1b18d8d4c6952e2fc093a4d18c8bd47d2a42126d2d8a0ae2a43cdc",
         intel: "8bfb49ec137531b128c77596e5f2625a4e1aa2905ca2a3b7c9e4ca4599e9b00e"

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
