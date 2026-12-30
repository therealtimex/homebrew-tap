cask "realtimex@1.2.479-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.479-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "a2c1538131f2c7fda907e3ace5d958da906e6d383caabc69007373e0ad366db6",
         intel: "d52e755526774defe9102c8a8bce45eb8088e242bfbd9e69ebb8930da12eb910"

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
