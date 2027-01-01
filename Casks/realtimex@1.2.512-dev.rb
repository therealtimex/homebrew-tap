cask "realtimex@1.2.512-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.512-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d131cd4d64dac9f834d788e6e336c95e4530d4aa6b1df3e264d1d5a571e943d9",
         intel: "3c025d869dfafed52251ff471d2db846adcd0b73bc574bd3db71c53e86191bef"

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
