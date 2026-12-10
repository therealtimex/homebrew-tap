cask "realtimex@1.2.340-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.340-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "4a619862a80765d01a737ca3be7285459183e486a135a23c9168192353659fb3",
         intel: "7e3f1c1d8c46b0e6461c8b8f79a9dc36983af79260a765b041eda7cdcd83938d"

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
