class Yr < Formula
  desc "CLI tool for checking weather"
  homepage "https://src.timharek.no/tim/yr"
  url "https://src.timharek.no/tim/yr/archive/v1.1.1.tar.gz"
  sha256 "292fe4054bfce0b050291abd3bca1462598709bc95d74e7ae1bebee5df61c1ca"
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
