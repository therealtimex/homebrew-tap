cask "realtimex@1.2.438-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.438-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "938f040d10516784a56768a146b50e69fb9939f9ba6acb2787aed5a388c5cf7e",
         intel: "d0f87cab10400d081da75994c2191d84d88ac520d05f3c5e03cd34868eef239d"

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
