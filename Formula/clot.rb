class Clot < Formula
  desc "Sub-100ms local CI gate, anti-cheat linter, secret scanner, and merge queue"
  homepage "https://github.com/henriquemeireles7/clot"
  version "0.11.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/henriquemeireles7/clot/releases/download/v0.11.1/clot-macos-arm64.tar.gz"
    sha256 "ebff4550c22355ef288820103494a3ae1959cbeb4539b434f6933ecb5dc96ef0"

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/henriquemeireles7/clot/releases/download/v0.11.1/clot-linux-arm64.tar.gz"
      sha256 "d14f5a50b11d76306bf0b16db02a3cb7ad60ef724c7629a78d164f71722d68c4"
    end

    on_intel do
      url "https://github.com/henriquemeireles7/clot/releases/download/v0.11.1/clot-linux-x86_64.tar.gz"
      sha256 "76edcc15b4bb4d2130569478c09024ef4513177e1d9d92f92cbaa0a7dc032821"
    end
  end

  def install
    chmod 0755, ["clot", "clot-scan", "clot-issue"]
    bin.install "clot", "clot-scan", "clot-issue"
  end

  def caveats
    <<~EOS
      Release tarballs are dual-signed with SLH-DSA-SHAKE-128s + Ed25519.
      To verify a downloaded release directory offline, run:
        clot verify-release <dir>

      Check your repository setup without modifying files:
        clot doctor . --json
    EOS
  end

  test do
    assert_match "clot #{version}", shell_output("#{bin}/clot version")
    assert_match "clot-scan #{version}", shell_output("#{bin}/clot-scan --version")
    assert_predicate bin/"clot-issue", :executable?

    (testpath/"bad").mkpath
    (testpath/"bad/demo.test.ts").write("test.skip('demo', () => {})\n")
    tamper_output = shell_output("#{bin}/clot check #{testpath}/bad", 1)
    assert_match "guard/test-tamper", tamper_output

    (testpath/"good").mkpath
    (testpath/"good/demo.test.ts").write("test('demo', () => {})\n")
    clean_output = shell_output("#{bin}/clot check #{testpath}/good")
    assert_match "PASS", clean_output
  end
end
