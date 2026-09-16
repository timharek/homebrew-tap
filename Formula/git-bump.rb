class GitBump < Formula
  desc "Easily tag new versions (semver) with git."
  homepage "https://src.timharek.no/tim/git-bump"
  url "https://src.timharek.no/tim/git-bump/archive/v0.4.0.tar.gz"
  sha256 "b24f25f069a9009b8d21d13496f9141df94d8f03dd24fc5f1b9e02962ddfd582"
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
