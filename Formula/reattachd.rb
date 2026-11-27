class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.0/reattachd-darwin-aarch64.tar.gz"
      sha256 "d42edf01f6da0ef35974625e82c6cc06b6217d6a7f96b94bfb9a629f1cfea7dd"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.0/reattachd-darwin-x86_64.tar.gz"
      sha256 "62b167f536c23799b038fce949b656f9a60f67fd97c79d89a970f02ee3148b33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.0/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "1e3611488eefb3ff1f1c981a8b2e9fa56ee8bc1b5643f7901d3e36d267909886"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.1.0/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "fa81517ff728ddfc09b4c47220e943e9a05cc663cd9fba84201300aee6d67e55"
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
