cask "realtimex@1.2.289-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.289-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c011d4ad30249418f2c5485fcdea35f253620610c0217fa303e9cc48019294a5",
         intel: "67a91b76efdd5f664f58e008a30f60d5c8e06d06793f8e6dcb70162ec086b1e2"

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
