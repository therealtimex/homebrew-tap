cask "realtimex@1.2.437-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.437-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bf9824a6098570ae1aadf72c18ba04ed647cd6f9f41def4b212e40b2ee7a79ad",
         intel: "edc5c66e2119ebe9da7e598b17870cf5d497bb11573f2d768780d4c353090162"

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
