class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.1/reattachd-darwin-aarch64.tar.gz"
      sha256 "286475f11c94bee07697cce9b332aa3f290e0431ab2c60b09f605e8b46d78477"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.1/reattachd-darwin-x86_64.tar.gz"
      sha256 "1ed74e585ff9f8dda244dc90792e211b82e41b4a880898f2715016c5e4010e15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.1/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "df276363b6dccdd94d5ffe33e4599cb48197fe80a32ca322c933c8861b73b545"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.1/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "81b52c8585c307f7ea7047618cbf2d1ec9ae866d711a12f17813dcac61abb4bb"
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
