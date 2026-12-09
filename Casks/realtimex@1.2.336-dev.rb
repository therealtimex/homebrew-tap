cask "realtimex@1.2.336-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.336-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5aecee95b6544a8369e59964d47d428b7a04b9ef68f50d70145a488604bfddd2",
         intel: "cec1c3bf7ef30f6868ad861c497e50f4c68813577e32082020f5f2a41a0381a3"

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
