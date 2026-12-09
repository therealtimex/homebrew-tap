cask "realtimex@1.2.334-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.334-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d8f80a5063c11d06b5f718179cbdd10ab8f40122b295e4474ea19ae41d622c98",
         intel: "10b62a09570889df4dd767e67d141d0f5e2fbc514bbdb9045748e8ab44b96835"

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
