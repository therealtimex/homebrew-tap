cask "realtimex@1.2.331-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.331-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "a6b6c4d8ca18c1dfea69c5c9071725b2b17e67de9e6bd228d0a7ba15e2b2c756",
         intel: "aaf0c20cdb9c605cffb72af4996e8145dc4786a9aa2254ca346024e133feac9b"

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
