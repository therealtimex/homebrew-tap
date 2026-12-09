cask "realtimex@1.2.335-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.335-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2c0953f3a3faf7e56923fa6a89e2529b7fd1dcad69c252d1c15159a0456a6bf8",
         intel: "0b3ab024717208d9b33c62ed437532a944005c69dc7e834b941b316854f9682e"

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
