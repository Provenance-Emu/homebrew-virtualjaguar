cask "virtualjaguar" do
  version "3.17.0"
  sha256 "8ed6af3a170ebbae78cdd109fd0e259e145137b66a69ec172035bc12f023ae10"

  url "https://github.com/libretro/virtualjaguar-libretro/releases/download/v#{version}/VirtualJaguar-#{version}-macos-universal.zip"
  name "Virtual Jaguar"
  desc "Atari Jaguar and Jaguar CD emulator"
  homepage "https://virtualjaguar.org/"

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
