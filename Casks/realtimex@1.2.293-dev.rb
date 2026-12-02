cask "realtimex@1.2.293-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.293-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "155d09f57c24aaf5f6306c88a178955b50efaa7ce269afa93170a1b72e04b8ce",
         intel: "dbb808aa0d28a87fe6e386642faa4e8ef8b75838b38910f1926efed25a97f067"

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
