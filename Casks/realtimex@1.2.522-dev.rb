cask "realtimex@1.2.522-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.522-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "eb3660d1ff75ead025ff526e5db025fa8a8dde41a7c465e4d50072996c7bc49f",
         intel: "46f2c931e143b4ed435a82a25caaaa95e233db324e1a7b1657313b6681fb2100"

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
