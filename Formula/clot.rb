class Clot < Formula
  desc "Sub-100ms local CI gate, open-source auto-fixer, anti-cheat linter, secret scanner, and merge queue"
  homepage "https://henriquemeireles7.github.io/clot/"
  version "0.12.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/henriquemeireles7/clot/releases/download/v0.12.0/clot-macos-arm64.tar.gz"
    sha256 "d1e1efb63325e467db787da90fb87dfc640361b984158b9b5de8c7019965e110"

    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/henriquemeireles7/clot/releases/download/v0.12.0/clot-linux-x86_64.tar.gz"
      sha256 "e5eaddfee1f7bf7bad020041ed3abf3d347453f30793a2657316e2355f4813d8"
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
        clot fix . --dry-run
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

    fix_output = shell_output("#{bin}/clot fix #{testpath}/bad --apply")
    assert_match "fixed", fix_output.downcase
    clean_output = shell_output("#{bin}/clot check #{testpath}/bad")
    assert_match "PASS", clean_output
  end
end
