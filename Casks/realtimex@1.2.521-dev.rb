cask "realtimex@1.2.521-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.521-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d0f4bd888d599228bc8a75668d0405527ed5cf0c1093b9f842e8190ca772b641",
         intel: "ca3e169e7f6adcdb1ee706d6ba858bdf697727f6f5bb28a1106c4de69900e3c0"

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
