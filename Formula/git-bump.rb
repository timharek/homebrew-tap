class GitBump < Formula
  desc "Easily tag new versions (semver) with git."
  homepage "https://src.timharek.no/tim/git-bump"
  url "https://src.timharek.no/tim/git-bump/archive/v0.2.0.tar.gz"
  sha256 "0a80f20464a76611faa7d0cdf848c179f3746cdff2f9fd8e31aee5ef44677d1a"
  license "GPLv3" 

  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.Version=v#{version}",
           "-o", bin/"git-bump", "./cmd/git-bump"
  end

  test do
    system "#{bin}/git-bump", "--version"
  end
end
