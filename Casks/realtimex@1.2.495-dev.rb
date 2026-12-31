cask "realtimex@1.2.495-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.495-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "b17b8b464de9b09f0f93941cc9dd9036a17158037be7e366091ab579cf8216da",
         intel: "bd9800bc31be3e016a20a15163568127d11cb8a7f1c354e8f86d5cbb114d035d"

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
