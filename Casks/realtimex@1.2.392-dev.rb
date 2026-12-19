cask "realtimex@1.2.392-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.392-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "a572e0582843b73ab43799e565e845e1b1190f7fed87b5b0bf05ee261e324718",
         intel: "ec59e893eb0fac8747a025a2d3ea2d6edeb7b1a2a74bcdd9ff27ada2d8b8029a"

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
