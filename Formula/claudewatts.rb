class Claudewatts < Formula
  desc "Estimate the electrical energy your Claude Code sessions consume"
  homepage "https://jonnonz1.github.io/claudewatts/"
  url "https://github.com/jonnonz1/claudewatts/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2812744cdb4ba7c6c5db444627ec5bcf6247a8cc806285b725c349160b5cfa6a"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "claudewatts.py", "town.py", "cwatts"
    (bin/"cwatts").write <<~SHELL
      #!/usr/bin/env bash
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/claudewatts.py" "$@"
    SHELL
    chmod 0755, bin/"cwatts"
  end

  def caveats
    <<~EOS
      To wire claudewatts into your Claude Code statusLine:
        cwatts install claude

      For the optional cyberpunk city visualisation:
        pip3 install pyxel
        cwatts town

      Project page: https://jonnonz1.github.io/claudewatts/
    EOS
  end

  test do
    assert_match "cwatts", shell_output("#{bin}/cwatts --help")
    assert_match "energy", shell_output("#{bin}/cwatts --help").downcase
  end
end
