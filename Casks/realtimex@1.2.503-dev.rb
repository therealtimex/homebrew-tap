cask "realtimex@1.2.503-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.503-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "eed670b2b357d424e7d2b2f11109b61f462d7b96251f9077d61900fd9112a2a0",
         intel: "1232e6d4e65719f09ebec3725ed443ba5c6e34948ab79acf24c4741df68b1653"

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
