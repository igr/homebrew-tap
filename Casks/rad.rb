cask "rad" do
  version "23"
  sha256 "a9e200e46399f30c293cbf7d2b45f2e79064ee7a63348ea5c7b82be7c935abeb"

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
