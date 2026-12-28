cask "realtimex@1.2.455-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.455-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "19d97bc99e5e2faaaf765a55ab7de3b6ff502e854b0b34a6cee99d874390fc71",
         intel: "60c6a2cee6f822a5bffe36b8e5f71416077360cf16f0ed9d25334269be85abd6"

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
