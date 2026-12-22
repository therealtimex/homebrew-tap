cask "realtimex@1.2.401-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.401-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c29384f7ffd992b7405f2ed21cebcd78153a3ecad70246d7495231ecda6555f9",
         intel: "e374b2cc59cbad5302c96dd550e83bdce3945a46162497c2f0cf261e775386db"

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
