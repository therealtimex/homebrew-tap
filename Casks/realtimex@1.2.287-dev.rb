cask "realtimex@1.2.287-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.287-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8cbffe635d0e4643f75149b3f9959c070abfbbe39b5f76cf30d6dc23e93fba11",
         intel: "dcf7e52fd721d9b00bfdb2cea9746721774573f66ee9cc76904744d9793aa94d"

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
