cask "realtimex@1.2.476-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.476-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c77a7c10dba46ebe73e3f05add95bc84804e459bca6adca9e9a1dc58d32b1a5f",
         intel: "07e8670453590f47e9ad18146ae5da9c373a03339ad56ff3aafbc8b606648bad"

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
