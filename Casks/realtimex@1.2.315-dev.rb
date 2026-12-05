cask "realtimex@1.2.315-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.315-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8af55761260cee12a561e9f1ceb1229371d3bfa3f48ef66a383dd33549624378",
         intel: "5d01a6be01ff137428766cf3a02f598525f717360f7444477b8b98bbee8eff7c"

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
