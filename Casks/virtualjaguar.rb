cask "virtualjaguar" do
  version "3.15.0"
  sha256 "5a8f8f1ac5bbdcd8c1b035ed5d790cc9ab5b5ad255182eca986c1fae5f770dd6"

  url "https://github.com/libretro/virtualjaguar-libretro/releases/download/v#{version}/VirtualJaguar-#{version}-macos-universal.zip"
  name "Virtual Jaguar"
  desc "Atari Jaguar and Jaguar CD emulator"
  homepage "https://jaguar.provenance-emu.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Virtual Jaguar.app"

  zap trash: [
    "~/Library/Application Support/VirtualJaguar",
    "~/Library/Saved Application State/io.github.libretro.VirtualJaguar.savedState",
  ]
end
