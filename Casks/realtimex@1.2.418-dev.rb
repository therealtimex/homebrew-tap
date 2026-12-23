cask "realtimex@1.2.418-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.418-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2400641641db35303176b2d028387f0394ea3bc98b002401febd6d12b9f4561b",
         intel: "8d3831fef89e22abf1d71359acb74a18d5f78ea57de74839c5d0150526b756fe"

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
