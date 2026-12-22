cask "sonus" do
  version "1.1.0"
  sha256 "b374712a9f406bd9ae4deddfebc607a3d60a6541ccde23ae62adde6384ae3165"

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
