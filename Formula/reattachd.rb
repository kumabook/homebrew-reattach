class Reattachd < Formula
  desc "Remote control daemon for tmux sessions"
  homepage "https://github.com/kumabook/Reattach"
  version "2.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.1/reattachd-darwin-aarch64.tar.gz"
      sha256 "b914f4e8315e307bc8d279dd0016ebfaa51a61aa3741a33067897bb6ea61a0d1"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.1/reattachd-darwin-x86_64.tar.gz"
      sha256 "54f8d9979555ffd361abf129f0e97d7af5008a466eeaabb6f47e051e97674b0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.1/reattachd-linux-aarch64-gnu.tar.gz"
      sha256 "d60f9637f7ea4873c4275b749210fe74a7572332f1edad97c7426012994ba686"
    else
      url "https://github.com/kumabook/Reattach/releases/download/v2.2.1/reattachd-linux-x86_64-musl.tar.gz"
      sha256 "734339cb491c8ae57fcaad013263433098b89f535af0cf1074421b1fe20cd624"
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
