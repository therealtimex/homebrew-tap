cask "realtimex@1.2.429-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.429-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ae39aebe5bba21ecff87eec688a7d3f54f63c1121ab58ba4a7190b27bd3cd6fa",
         intel: "4dc9007babeba0331eb036b7e2a42b23e40e4816bfc6a77be33dc734a52dcf75"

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
