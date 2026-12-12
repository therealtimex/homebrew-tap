cask "realtimex@1.2.348-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.348-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b1e2bdefc49db97be4b5732fbff164da50fa1dbfb5b055d53c919e0e550ebbbe",
         intel: "ecbd3c6cd6075c49217e56d062ae2be4cdf7d3056c871073a47290b4ccbda13f"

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
