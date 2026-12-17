cask "realtimex@1.2.379-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.379-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "486173311cd1fa5a312af9a0b6cf0ad0e6ad3495aaeb300b53a2b1aa61d6b9ae",
         intel: "f857eb101d3a763eb6f8aa701c2b4af959804157df1443004e635c9685205bbd"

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
