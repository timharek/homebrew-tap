class Migadu < Formula
  desc "CLI tool for interacting with Migadu"
  homepage "https://src.timharek.no/tim/migadu"
  url "https://src.timharek.no/tim/migadu/archive/v0.1.1.tar.gz"
  sha256 "9677846ca18620352eb5c3d31d17681cb33d1f54b490e773148610e2212f65f8"
  license "GPLv3" 

  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.Version=v#{version}",
           "-o", bin/"migadu", "./cmd/migadu"
  end

  test do
    system "#{bin}/migadu", "--version"
  end
end
