class Lyn < Formula
  desc "CLI tool for checking weather"
  homepage "https://src.timharek.no/tim/lyn"
  url "https://src.timharek.no/tim/lyn/archive/v1.5.0.tar.gz"
  sha256 "5b9380a1c885d6f20ed178f213d8d96b2612e4327d670f58d45ff7808adaf54a"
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
