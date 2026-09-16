class Lyn < Formula
  desc "CLI tool for checking weather"
  homepage "https://src.timharek.no/tim/lyn"
  url "https://src.timharek.no/tim/lyn/archive/v1.5.1.tar.gz"
  sha256 "cde8d1676b30f5b7e26267b3b8ce3be78aee2cfd7d9866e0905ebafa55397a50"
  license "GPLv3" 

  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.Version=v#{version}",
           "-o", bin/"lyn", "./cmd/lyn"
  end

  test do
    system "#{bin}/lyn", "--version"
  end
end
