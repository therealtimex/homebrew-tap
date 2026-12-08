cask "realtimex@1.2.329-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.329-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2aee6e477c21082f5ab2820305f7a1856f12a464762069350cd16f38025da9be",
         intel: "b4e2f6be2e33d74650c1db988e67123987cb9bba89364c783a9ef3950f6ab2d8"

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
