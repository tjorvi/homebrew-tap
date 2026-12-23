class Nanokern < Formula
  desc "Run isolated Linux workloads and agent sessions on Apple silicon"
  homepage "https://github.com/tjorvi/nanokern"
  url "https://github.com/tjorvi/nanokern/releases/download/v0.1.10/nanokern-0.1.10-darwin-arm64.tar.gz"
  version "0.1.10"
  sha256 "5732d1030e81072efbd45f26c63592bf96bfe471e41fd424dc4dad1d9909ed51"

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
