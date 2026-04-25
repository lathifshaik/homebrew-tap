cask "youtube-shorts-blocker" do
  version "1.0.0"
  sha256 "a8d5eee08710ea70ddde8c4894df92de7b58ae472ed42cbe776c76855f4eb3f2"

  url "https://github.com/lathifshaik/youtube-shorts-blocker/releases/download/v#{version}/YouTube.Shorts.Blocker.zip"
  name "YouTube Shorts Blocker"
  desc "Safari extension that completely removes YouTube Shorts"
  homepage "https://github.com/lathifshaik/youtube-shorts-blocker"

  app "YouTube Shorts Blocker.app"

  postflight do
    system_command "/usr/bin/open", args: ["-a", "YouTube Shorts Blocker"]
  end

  zap trash: [
    "~/Library/Containers/com.user.youtube-shorts-blocker",
    "~/Library/Group Containers/com.user.youtube-shorts-blocker",
  ]
end
