cask "realtimex@1.2.310-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.310-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "daa57b3b50770dfb48bb1777bb53e8fd938ae56a2bb4f261dec638da2a358c84",
         intel: "b4a17239e740697f653b1c1efe56ad63f8a7b523cadeba89ffe53c08f4e1e1bc"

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
