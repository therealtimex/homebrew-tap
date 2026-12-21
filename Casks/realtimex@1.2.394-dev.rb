cask "realtimex@1.2.394-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.394-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "06d61a9cdda9e7c048e0d771dbf25679874c8e12ecf2d47f0b96ccec34cc631c",
         intel: "bc24d34f4be62a781ec73f950761b12938f4e3f68d0823e3d7abcd85507465ee"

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
