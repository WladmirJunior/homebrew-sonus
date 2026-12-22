cask "sonus" do
  version "1.2.0"
  sha256 "44d0d8d018a8eff7801292ccf9a0bdc25914c22f8de0cda6b2b04590918139b5"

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
