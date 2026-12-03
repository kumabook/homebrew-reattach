class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "3.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.1/reattachd-darwin-aarch64.tar.gz"
      sha256 "e364c126688b0ac3edb9d606673f6770bf7f4451acd49b2e55017eeaf233e299"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.1/reattachd-darwin-x86_64.tar.gz"
      sha256 "a90779928d8f83a942a25b6396bd9ac8c25888b500372083de124e0bc276895c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.1/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "13872a37962b99980f0a1cb2e243f2817f02484165529f7229c9a1121de064fa"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v3.0.1/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "4f0dda4ffaaa325326c3f47334733c1655a25ad8dfe1d73b80a8861a20fb7c43"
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
