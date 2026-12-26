class Sumr < Formula
  desc "SUMR CLI"
  homepage "https://sumr.co"
  version "0.8.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.8.0/sumr-darwin-arm64.tar.gz"
      sha256 "f728bd1d5da84da4a27695accb580d045df738afba3f238b7cd910450599cb93"
    else
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.8.0/sumr-darwin-x64.tar.gz"
      sha256 "ecd6f01ddc3e59720183017bb24e3bb79c7eb23c5b1b819077d931115549bba8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.8.0/sumr-linux-arm64.tar.gz"
      sha256 "a4bf450c2c0cdb650035b46ed2cb250d44247970c9b9d223959d0ed1d72dd8f4"
    else
      url "https://github.com/SUMRco/homebrew-tap/releases/download/sumr-v0.8.0/sumr-linux-x64.tar.gz"
      sha256 "60d5a5781ffa4ed44907d142802bcd39af93a8fc6c24919fe1cc3879fb0d03e9"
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
