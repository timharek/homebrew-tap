class Lyn < Formula
  desc "CLI tool for checking weather"
  homepage "https://src.timharek.no/tim/lyn"
  url "https://src.timharek.no/tim/lyn/archive/v1.5.2.tar.gz"
  sha256 "6b06897a194f12c877e7c99d26faa25702ce285468c8a81c66e0996c65b310da"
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
