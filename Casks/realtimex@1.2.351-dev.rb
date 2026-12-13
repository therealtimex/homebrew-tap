cask "realtimex@1.2.351-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.351-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ca1a1c61ac3c318bf9e3460879f07d6981c566c7adee3e4a43338b01f5f48baf",
         intel: "c022adb54ef6c6de21a370e7c35c8ccb8e082476fd7c855ec662c3e5faf8bf67"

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
