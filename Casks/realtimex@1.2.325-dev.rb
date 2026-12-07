cask "realtimex@1.2.325-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.325-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "7503153154f0a2c37e63505bf49d407db34bc9691c3b022808df76ae63e7e3c2",
         intel: "a7ff7908a688206cd0caa566aeffac2844aec0c2b00f8268b8feebdb62fddcd3"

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
