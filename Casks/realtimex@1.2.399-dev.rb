cask "realtimex@1.2.399-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.399-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ea993167157aa4e3966fa5429dcfae2006ec8db301c4f5e8c63389d2d4aadbce",
         intel: "29b231a3a961feaaeadc5c54af30292c1f3b0b2ce5d956966df3494be22e4661"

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
