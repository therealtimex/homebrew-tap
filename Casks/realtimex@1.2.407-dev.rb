cask "realtimex@1.2.407-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.407-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bbc0a088b5efb58a127b00b9a9658ea241e0eb98f87a51267828f1bc88702d72",
         intel: "c6e4c0af78b8c7ab448626cfbf3eb0325cbb1a8abe3e298d0e178f37eb29dad4"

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
