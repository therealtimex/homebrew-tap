cask "realtimex@1.2.360-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.360-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "616967da7aa08a4890553a8c955ab6e55ca5357f025c409b557fc1e5d64bb85b",
         intel: "71c70264f90455a6d09f9f893daba05b88092e1d757d5e534b73215c334e4324"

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
