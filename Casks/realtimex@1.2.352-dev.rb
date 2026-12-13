cask "realtimex@1.2.352-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.352-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c7425a073859cc9d41d62ebc0a968c3e5034fa1e099988f503c1763fb797f21b",
         intel: "33d096b6dd7cef27f183e5d2b7b7642842c018427964adcbdc8e085fa770d9d4"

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
