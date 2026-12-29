cask "realtimex@1.2.466-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.466-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "09892f9c0f44d2124f7d295011a078dbdfef81c3f370e4df6ac8e8a2facd57c5",
         intel: "9bea34423f6f4a6b04ae76fa65626002291548d1ae0b79f8ffd9f7fab525cf2a"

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
