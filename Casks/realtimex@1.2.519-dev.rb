cask "realtimex@1.2.519-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.519-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "52d861064693aeccc3569ca8961d3a3ee7441bd1efaae1107192f4e058ff66ca",
         intel: "24fd89e65bb663250a02ae99cdfa7872e8ec4c12b7169b06c4157f7452e84fc0"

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
