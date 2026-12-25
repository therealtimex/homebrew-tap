cask "realtimex@1.2.428-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.428-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f3388870b9fc16730f9557ab0b5dcdbbe2e8e8b5f9c81aea5cb337f910bba2fc",
         intel: "ce9065d0087a2addbf94612eeee57a636bbdf6c4520769d66b94d8dce9e4d534"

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
