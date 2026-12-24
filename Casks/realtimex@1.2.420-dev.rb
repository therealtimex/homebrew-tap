cask "realtimex@1.2.420-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.420-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "01d57e31fbd943e29a46f0c721b9d2c6d238d1f31b90449999d56ce3d2d3303b",
         intel: "caa5d5f46251123bad78d3c274a20df40e5bfede133f1e9d67e727b855c5575b"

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
