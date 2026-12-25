cask "realtimex@1.2.426-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.426-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "14105cbef1778b9c3d2ef7540b169fa06ee1ac4c7749e5cbf15d25408f73b5db",
         intel: "acbe19e097722abe43335934ed1fc5628bd0b9a4ed8a1fe253191089e107e4d9"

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
