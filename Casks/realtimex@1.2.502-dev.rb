cask "realtimex@1.2.502-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.502-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "7bc2c02c7e577a466e9eb5e3a3b6ade78caf131c76771aa4866a70aab7ca7a00",
         intel: "c37a3bb0957428d0f2f9e1909b4c2223be27fb5a79dddda1f3e490394f89eb3a"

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
