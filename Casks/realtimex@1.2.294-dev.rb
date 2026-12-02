cask "realtimex@1.2.294-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.294-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c88f59eb7518c178175d8d9eed9a3a5b5c44655e3b0fb2d06483dfd0e5f5cb87",
         intel: "39ebb3320c9819e2c976281cb7f4acc4e443ce40a67368c2ceb75dad8c107aab"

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
