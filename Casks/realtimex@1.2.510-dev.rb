cask "realtimex@1.2.510-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.510-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "904196b02f9521223829117652c3930564c3e8040b07cf72c2b2d2aef9dc259d",
         intel: "b8899d1620d2b026f6665a21fb2d641d12519f66d643227e1da40e8a1fcfe0c8"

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
