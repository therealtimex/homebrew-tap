cask "realtimex@1.2.359-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.359-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "010c1b54b022b08c90255c80f272fd39c114172b8d4ffe29a6e49297e95afe9a",
         intel: "2c789e5e758ad2a6407c4b3ae72d5c10182df80c0d589378feb77fc8e36ae2c5"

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
