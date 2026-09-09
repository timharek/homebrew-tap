class Yr < Formula
  desc "CLI tool for checking weather"
  homepage "https://src.timharek.no/tim/yr"
  url "https://src.timharek.no/tim/yr/archive/v1.1.0.tar.gz"
  sha256 "239c4811a5844c814fc798d9a10b0f4712887e60a1cba8166df0ebafde85f2a1"
  license "GPLv3"
  deprecate! date: "2026-02-23", because: "it has been replaced by https://src.timharek.no/tim/lyn"

  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.Version=v#{version}",
           "-o", bin/"yr", "./cmd/yr"
  end

  test do
    system "#{bin}/yr", "--version"
  end
end
