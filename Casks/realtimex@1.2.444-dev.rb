cask "realtimex@1.2.444-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.444-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "097d456a5aa1bfbc43545da509a4d04c74bcf4e9c77e90197b333b9c0dec5893",
         intel: "e430c7caf69e2d7e378727ba2f07f3f29194b26e9a99d7ea253449ea9480a47b"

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
