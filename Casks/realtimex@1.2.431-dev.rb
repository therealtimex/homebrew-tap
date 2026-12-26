cask "realtimex@1.2.431-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.431-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5a3afca501992f632a7051abd9aa571ae02d638edb65308158a87d03cea44460",
         intel: "0f3fdfe2a91b8ce0c3e9051867e9946d8e24477275c6d50be2dbc603548290e7"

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
