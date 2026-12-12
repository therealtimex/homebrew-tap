cask "realtimex@1.2.346-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.346-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c891e9c68b92f9b7a09fef14cf18b76616f16d5bd2050e69488049f8d0556f22",
         intel: "4549a4928f1415febf083655ff269ce56e0b003f874a64da87dbf15eb1edd362"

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
