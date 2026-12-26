cask "realtimex@1.2.433-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.433-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c968ad083b405e679a27db6e0e837763ea825765b60cfc5c4d1a3f8f88d34c77",
         intel: "0faeac52bb3818b3ff2285e0c76cf6fbc010a6796f7dbf750e71f3e67098ba22"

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
