cask "realtimex@1.2.464-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.464-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "acaaf7767418bd72ad5e9a5bb7279cdb116657a5480e821831fd9b75a4803cd6",
         intel: "18f8548ac3651355e222929d38617fe47fc7e98435f2bdb5590468a16d5eb69e"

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
