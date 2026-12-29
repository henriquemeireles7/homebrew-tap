class Bloodbot < Formula
  desc "Subscription-native AI Agent OS and Mission Control written in Blood"
  homepage "https://henriquemeireles7.github.io/bloodbot/"
  version "0.6.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/henriquemeireles7/bloodbot/releases/download/v0.6.0/bloodbot-macos-arm64.tar.gz"
    sha256 "8de6707af5ed34f545ffd579db59bc58ce8528de89039d622c87ad0ed3663940"

    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/henriquemeireles7/bloodbot/releases/download/v0.6.0/bloodbot-linux-x86_64.tar.gz"
      sha256 "d691613893af66436cee924e4f8080ecf88780cc882133b4c37eb709364aec27"
    end
  end

  def install
    chmod 0755, "bloodbot"
    bin.install "bloodbot"
  end

  def caveats
    <<~EOS
      Inspect local providers and environment without modifying files:
        bloodbot doctor --json
        bloodbot templates list --json
        bloodbot open
    EOS
  end

  test do
    assert_match "bloodbot #{version}", shell_output("#{bin}/bloodbot version")
    assert_match "clot-ci-guard", shell_output("#{bin}/bloodbot templates list --json")
  end
end
