cask "rad" do
  version "16"
  sha256 "8e7d5e80da7108b79608659d5307a6ed94a2ffa648a23e8684ff67dfb73a0bc6"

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
