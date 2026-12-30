cask "realtimex@1.2.475-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.475-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "e51d9e00bf3bcd95a747c24708efa565f172819b418690d654ac71d1e124662e",
         intel: "4ebf3fedd60921852588295daf3f1a669e92ce654b0c192c25e5b31c6a42ae4d"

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
