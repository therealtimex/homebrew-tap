cask "realtimex@1.2.419-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.419-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1f04e63b1988eed818f5bb600ff86310909cfb25aa9ce809a83b76208438cbb1",
         intel: "f5e67946ddd2aa7dcec0c9ddb146cea1cb4a03ecc625a4a339deb9171eb7b902"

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
