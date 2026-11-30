cask "realtimex@1.2.288-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.288-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b9f5421782d2311b7ff1703a8b4d421b59ab61504dae7e745688b7f97bf6b7f6",
         intel: "1bfa150db8139e8521c1e9d0f9aff067a918247bdf3fb72aa5bd4557381fc698"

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
