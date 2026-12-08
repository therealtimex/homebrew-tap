cask "realtimex@1.2.330-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.330-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "cf7da53036acf24555edd9268ecef011026a15e3f8a03a47209c916aadc61e21",
         intel: "59fdb86cd82511f5f34b0befcf262fbc54db6a06d4f3a71753c8532a9b723996"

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
