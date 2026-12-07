cask "realtimex@1.2.320-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.320-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f28b70b2c0ace99e639dfa84b996174e07c9a04da7f9c3ba8ba8b69c1ff9bfd8",
         intel: "40162f1dc0ea9a033845cf96d9c34e4440ee7b5560cb173d3b8be3fc93e193c8"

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
