class Jem < Formula
  desc "Terminal text editor in the spirit of MicroEMACS"
  homepage "https://github.com/jdpalmer/jem"
  url "https://github.com/jdpalmer/jem/archive/refs/tags/26.12.0.tar.gz"
  sha256 "93fe463aebc034a64d376d9dbb8ea9a282229fe949a0265c7aa227b8cb24aa27"
  license "MIT"
  head "https://github.com/jdpalmer/jem.git", branch: "main"

  depends_on "jdpalmer/tap/modc" => :build

  def install
    system "modc", "build", "-M", ".", "--release", "-o", "jem"
    bin.install "jem"
  end

  test do
    assert_predicate bin/"jem", :executable?
  end
end
