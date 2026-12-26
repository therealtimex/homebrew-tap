cask "realtimex@1.2.435-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.435-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "6c8073d6035ccacec4b32b282c06fec9ea32664e1dc05f92dd38f0bb9b4b0fa6",
         intel: "8ece93787d3ca238425b7d63307df4962eb7f33f5aac31731da7db09dc462e68"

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
