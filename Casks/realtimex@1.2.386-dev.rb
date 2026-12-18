cask "realtimex@1.2.386-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.386-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f0c17a83614b7aead7b37311c8a306992432ce161ce2a2eac5ec637b802c86e7",
         intel: "2bbd1561683a633ea0d8099fcae4631a0cd88461ff30b6786d52c4a1f7a11b42"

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
