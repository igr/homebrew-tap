cask "rad" do
  version "12"
  sha256 "42d30f8e09608a9d4e1094fd58bca44ea74f3683acb59c871c882436c09a9dfa"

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
