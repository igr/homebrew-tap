cask "rad" do
  version "29"
  sha256 "2b643c698022e0ab85b35dc5727c3e316aaf0df694c271825e284fc691ce3571"

  url "https://github.com/igr/rad/releases/download/v#{version}/RAD-#{version}.zip"
  name "RAD"
  desc "Browse code, review Git changes and run AI CLIs on local projects"
  homepage "https://github.com/igr/rad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "RAD.app"

  zap trash: [
    "~/.config/rad",
    "~/Library/Application Support/RAD",
  ]
end
