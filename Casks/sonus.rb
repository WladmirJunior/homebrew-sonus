cask "sonus" do
  version "1.3.0"
  sha256 "1c191f12ecfc3bfa8c8a8fe144cb9da480242230a0970ef2a9b731713e07e561"

  url "https://github.com/WladmirJunior/sonus-releases/releases/download/v#{version}/Sonus.dmg"
  name "Sonus"
  desc "Native voice dictation and narration"
  homepage "https://sonus.eosor.com/"

  depends_on macos: :tahoe

  app "Sonus.app"

  uninstall quit: "com.eosor.sonus"

  caveats <<~EOS
    Grant Sonus microphone, input monitoring and text insertion permissions
    in System Settings when prompted. Speech recognition uses system models.
  EOS
end
