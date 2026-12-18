cask "realtimex@1.2.387-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.387-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2a83a778f53d12307ba67bbd7d5b08a95c876c3c9c82b5911fadda930d526b5a",
         intel: "94d2e46245497055ab8d8218ec91ca809364e12c2e828138f13d266c7b2a77d3"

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
