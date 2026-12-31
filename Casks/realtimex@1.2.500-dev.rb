cask "realtimex@1.2.500-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.500-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "e9b083f4678196077c472fa7f8d9d83e6058332a964da0dccaa8100442cec3a2",
         intel: "b07aa6b3586c09520cee236a1b69482559af5a70a58368be893530b536835a53"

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
