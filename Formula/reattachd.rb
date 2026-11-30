class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.0/reattachd-darwin-aarch64.tar.gz"
      sha256 "8a568fcc8e9accdb2e219cbd1b1b4bd85b84d7ca7bcc9a6bfd387a8c978e6558"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.0/reattachd-darwin-x86_64.tar.gz"
      sha256 "fdca072a53a68403aa6175cac2788a76c9cea788cc0a9d67d7eb10dc9c88572b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.0/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "de3464ccb4a59526a83b54b98cf0a41eb549e58436cdb97349927736a157ecfd"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.0/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "5e11916320a4752a2e345aa14a63cec5988b4a8f1bc5f1b18d06c481c9bff1eb"
    end
  end

  def install
    bin.install "reattachd"
  end

  service do
    run [opt_bin/"reattachd"]
    keep_alive true
    log_path var/"log/reattachd.log"
    error_log_path var/"log/reattachd.error.log"
  end

  test do
    assert_match "Remote control daemon for tmux sessions",
                 shell_output("#{bin}/reattachd --help")
  end
end
