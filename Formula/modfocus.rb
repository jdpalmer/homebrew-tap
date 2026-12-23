class Modfocus < Formula
  desc "Terminal task organizer with a spreadsheet-style workflow"
  homepage "https://github.com/jdpalmer/modfocus"
  url "https://github.com/jdpalmer/modfocus/archive/refs/tags/26.12.1.tar.gz"
  sha256 "b5120754b864751e7911e7f3b3f0c8b336a386fe216f2fffdd17524d28c15df5"
  license "MIT"
  head "https://github.com/jdpalmer/modfocus.git", branch: "main"

  depends_on "jdpalmer/tap/modc" => :build

  def install
    system "modc", "build", "-M", ".", "--release", "-o", "modfocus"
    bin.install "modfocus"
  end

  test do
    assert_predicate bin/"modfocus", :executable?
    assert_match "usage: modfocus", shell_output("#{bin}/modfocus --help 2>&1")
  end
end
