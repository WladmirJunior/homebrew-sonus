cask "sonus" do
  version "1.2.1"
  sha256 "9c90603b3cba45acbcde4573e8439fa4d6623200190655343026ac197db2c59f"

  url "https://github.com/WladmirJunior/sonus-releases/releases/download/v#{version}/Sonus.dmg"
  name "Sonus"
  desc "Native voice dictation and narration"
  homepage "https://sonus.eosor.com/"

  depends_on macos: :tahoe

  app "Sonus.app"

  uninstall quit: "com.eosor.sonus.mac"

  caveats <<~EOS
    Grant Sonus microphone, input monitoring and text insertion permissions
    in System Settings when prompted. Speech recognition uses system models.
  EOS
end
