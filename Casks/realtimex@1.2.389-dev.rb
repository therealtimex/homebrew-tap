cask "realtimex@1.2.389-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.389-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "21302bf2d197f01245d6d4360622408e40e36e93fa5c7e88675e8a59ad6bbd02",
         intel: "b879fb15b37385ebf05f970821dcb74ef49b36213b89d452b24141a9f876bbf6"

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
