cask "realtimex@1.2.380-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.380-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "62c6ebdb65f9017afcfffbcc816c5fca091d5ca7799ebc13f0321457546199c0",
         intel: "31430fee4690f5844cbd602358e1b3f0a3f59edacf06426f27afa78aa683e89d"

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
