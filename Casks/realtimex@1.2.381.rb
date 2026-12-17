cask "realtimex@1.2.381" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.381"

  # Provide both SHA256 hashes
  sha256 arm:   "590c2c66f52a8ce64b9cc4d94b44784c9c79fc3771f879ea4ba05d351fbebc95",
         intel: "2914913e825aeab392443062a370484245b9414d75fb53dad33b3c46148831f8"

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
