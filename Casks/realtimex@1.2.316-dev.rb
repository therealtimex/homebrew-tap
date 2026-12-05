cask "realtimex@1.2.316-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.316-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d7095040d719f284c4e4e0eef1483817adc8f9fc7245f46540e9a84499031a66",
         intel: "8a97efaa115330376216b52ca3ea8c2162f36824ef8c498951fc9d38677df3e5"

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
