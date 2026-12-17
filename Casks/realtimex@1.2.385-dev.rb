cask "realtimex@1.2.385-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.385-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "9a88388b61799effc800cac5a68dbcf8c44fd26e8e1ef696a45e142822dc3b3f",
         intel: "97b7c95163a713d48bc0674a5bded02046ce6c41d18527197f6380ed8230b682"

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
