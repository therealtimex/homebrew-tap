cask "realtimex@1.2.333-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.333-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d7ff76f3ca1dc481f839113dddcbc6a574a0d5c0235d29aebde016065908aa52",
         intel: "498d9d4be7aada0f586bf1e3ff51fc049aa95de1e6a491e33c4689a9735a5ac3"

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
