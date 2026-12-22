cask "sonus" do
  version "1.1.0"
  sha256 "e2d0c81028c72445adccf036a07df28f45fc6002b41dea5114561ed0016df931"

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
