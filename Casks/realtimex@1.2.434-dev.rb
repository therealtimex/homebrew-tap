cask "realtimex@1.2.434-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.434-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "35a65575443271da3d6a5c6b45cf822c220ebc47a1fc397010dd345402074f39",
         intel: "bb19f178d64b58a8ab2a88757d36271a26c5f68498fc613786929bbd5fa4667b"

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
