class Migadu < Formula
  desc "CLI tool for interacting with Migadu"
  homepage "https://src.timharek.no/tim/migadu"
  url "https://src.timharek.no/tim/migadu/archive/v0.0.1.tar.gz"
  sha256 "a45e2b430c18ce61f666ce10e33469f1ffda8eea3a9d855cff9c89c99b2b17df"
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
