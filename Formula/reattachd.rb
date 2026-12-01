class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "3.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.0/reattachd-darwin-aarch64.tar.gz"
      sha256 "c206cff31159aa582f04ca1ad1e019508ebc4a33e750106eac778c72e9b00b56"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.0/reattachd-darwin-x86_64.tar.gz"
      sha256 "d2da1d93df50cc542dcd603c31147d9a5ebc1994fad82b05aed5e922f0328050"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.0/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "75c91c0ddeacb5fcf58aa95e6c8807a8ecfccc65cad30c42f44405947c1277e3"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.0/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "a9df6797629b19cb4527ffe467504b89d1fcf55639c1dec92d18b1d8b7d338fd"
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
