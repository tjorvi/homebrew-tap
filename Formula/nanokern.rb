class Nanokern < Formula
  desc "Run isolated Linux workloads and agent sessions on Apple silicon"
  homepage "https://github.com/tjorvi/nanokern"
  url "https://github.com/tjorvi/nanokern/releases/download/v0.1.3/nanokern-0.1.3-darwin-arm64.tar.gz"
  version "0.1.3"
  sha256 "09701169cf6aa1078e5bec29ede10294dee916bb45cf5dad1b40202ab9de8bdd"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/nanokern", "bin/nanoagent"
    libexec.install "libexec/nano-borderguard"
    share.install "share/nanokern"
  end

  test do
    assert_equal "nanokern #{version}", shell_output("#{bin}/nanokern version").strip
    assert_equal (share/"nanokern/borderguard/catalog").realpath.to_s,
                 shell_output("#{bin}/nanokern catalog").strip
    assert_path_exists libexec/"nano-borderguard"
    system "/usr/bin/codesign", "--verify", "--strict", bin/"nanokern"
  end
end
