cask "sonus" do
  version "1.0.0"
  sha256 "a1fceca4fc8804c6d80fafbaec42173b7fff99a94942e267719ecdaee76661d2"

  url "https://github.com/WladmirJunior/sonus-releases/releases/download/v#{version}/Sonus.zip"
  name "Sonus"
  desc "Native voice dictation and narration"
  homepage "https://github.com/WladmirJunior/sonus-releases"

  depends_on macos: :tahoe

  app "Sonus.app"

  uninstall quit: "com.eosor.sonus.mac"

  caveats <<~EOS
    Grant Sonus microphone, input monitoring and text insertion permissions
    in System Settings when prompted. Speech recognition uses system models.
  EOS
end
