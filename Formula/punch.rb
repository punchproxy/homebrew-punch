class Punch < Formula
  desc "Programmable proxy stack with TUN engine, smart DNS, and relay selection"
  homepage "https://github.com/punchproxy/punch"
  version "0.1.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/punchproxy/punch/releases/download/v0.1.1/punch-darwin-arm64-v0.1.1.tar.gz"
      sha256 "5e99ad6aff54d18fe95eff7b2792db85285dcb9a99170121f733fbf314b44912"
    end
    on_intel do
      url "https://github.com/punchproxy/punch/releases/download/v0.1.1/punch-darwin-amd64-v0.1.1.tar.gz"
      sha256 "4ff2b187fcb54cacd26f4d6321968cb434b23defe601a5e2f5772bb84e06bad5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/punchproxy/punch/releases/download/v0.1.1/punch-linux-arm64-v0.1.1.tar.gz"
      sha256 "8fc75d9fe4ab968c2e652f3f91726e2a68e5795b201df2de0b62b26ca2845d26"
    end
    on_intel do
      url "https://github.com/punchproxy/punch/releases/download/v0.1.1/punch-linux-amd64-v0.1.1.tar.gz"
      sha256 "938fcfae1f5db422f512d9b38c9f552b985b07634876f3ba9f6b3364b555292b"
    end
  end

  def install
    bin.install "punchd", "punchctl"

    generate_completions_from_executable(bin/"punchctl", "completion")
  end

  service do
    run [opt_bin/"punchd", "-data-dir", var/"punch"]
    require_root true
    keep_alive true
    log_path var/"log/punch.log"
    error_log_path var/"log/punch.log"
  end

  def caveats
    <<~EOS
      punchd needs root privileges to create the TUN device and modify
      routes / system DNS. Start it as a system service with:

        sudo brew services start punch

      Stop it with:

        sudo brew services stop punch

      Runtime state (punch.db, logs) lives under:

        #{var}/punch
        #{var}/log/punch.log

      Talk to a running daemon with:

        punchctl status
    EOS
  end

  test do
    assert_match "punchd", shell_output("#{bin}/punchd -version 2>&1", 0)
    assert_match "punchctl", shell_output("#{bin}/punchctl --help 2>&1", 0)
  end
end
