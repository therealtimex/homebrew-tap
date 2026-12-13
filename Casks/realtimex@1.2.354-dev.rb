cask "realtimex@1.2.354-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.354-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "844d795493941eab52210bffe2ddade988ab26a5de4bb60d7bb98b9c24ace897",
         intel: "56849b169694f74751cc201e758cd3381fdbdcb5f8cf1c4b9069ae753604ab39"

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
