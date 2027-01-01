cask "realtimex@1.2.509-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.509-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c1c0ca121944fcb788e619cdb92359108adb7469464e05b944d6fae343fe558e",
         intel: "a2e511274db52d131606475d116a299157d39703bea5e04c236c5c4f0639ef67"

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
