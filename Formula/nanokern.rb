class Nanokern < Formula
  desc "Run isolated Linux workloads and agent sessions on Apple silicon"
  homepage "https://github.com/tjorvi/nanokern"
  url "https://github.com/tjorvi/nanokern/releases/download/v0.1.15/nanokern-0.1.15-darwin-arm64.tar.gz"
  version "0.1.15"
  sha256 "704877e6273869c5c9994d2975b3d3af6266d0c7033588d3273e70dbe4799b78"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/nanokern", "bin/nanoagent", "bin/nanostore"
    libexec.install "libexec/nano-borderguard"
    share.install "share/nanokern"
  end

  test do
    system bin/"nanostore", "--help"
    assert_equal "nanokern #{version}", shell_output("#{bin}/nanokern version").strip
    assert_equal (share/"nanokern/borderguard/catalog").realpath.to_s,
                 shell_output("#{bin}/nanokern catalog").strip
    assert_path_exists libexec/"nano-borderguard"
    system "/usr/bin/codesign", "--verify", "--strict", bin/"nanokern"
  end
end
