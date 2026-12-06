class Sumr < Formula
  desc "SUMR CLI"
  homepage "https://sumr.co"
  version "0.7.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.7.0/sumr-darwin-arm64.tar.gz"
      sha256 "b7ebc5787ddbb353629cb0942d57972092e7ba09d483d8f60feb53150a2f5c76"
    else
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.7.0/sumr-darwin-x64.tar.gz"
      sha256 "2ea91d506d0f6769a822373da14f98c3f12617fe855b8a323803e6576a35a9ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.7.0/sumr-linux-arm64.tar.gz"
      sha256 "8dbba00fbb2396af3b854c96304b28f0974d770832d7c1401222d525906559b5"
    else
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.7.0/sumr-linux-x64.tar.gz"
      sha256 "d9130769437f56cc9c32dc19bf747d76db0bee55dd46632aac1754e4914a7f6b"
    end
  end

  def install
    bin.install Dir["sumr-*"][0] => "sumr"

    (bin/"_sumr_cli").write <<~SH
      #!/bin/bash
      exec "#{bin}/sumr" "$@"
    SH

    (bin/"_sumr").write <<~SH
      #!/bin/bash
      "#{bin}/_sumr_cli" "$@"
      _sumr_rc=$?
      return $_sumr_rc 2>/dev/null || exit $_sumr_rc
    SH

    chmod 0755, bin/"_sumr_cli"
    chmod 0755, bin/"_sumr"
  end

  test do
    version_output = shell_output("#{bin}/sumr --version")
    assert_match version.to_s, version_output
    assert_equal version_output, shell_output("#{bin}/_sumr_cli --version")
    assert_equal version_output, shell_output("#{bin}/_sumr --version")
    shell_output("#{bin}/_sumr sumr-formula-test-unknown-command 2>&1", 1)
  end
end
