# Generated for co3 1.0.13. Edits are overwritten by the next release.
class Co3 < Formula
  desc "Command-line interface for the CO3 API"
  homepage "https://docs.co3.tech"
  version "1.0.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.13/co3_1.0.13_darwin-arm64.tar.gz"
      sha256 "efc37841dabd76a348ecc903043c0dedde5829c174facf68df7838ebe2abb6db"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.13/co3_1.0.13_darwin-x64.tar.gz"
      sha256 "2a5692a082ae0e6e3f0d7a94549728fbd720b6179eba6efc3b34ac7e8e361e95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.13/co3_1.0.13_linux-arm64.tar.gz"
      sha256 "09bdf909594f0adf5a8d1526109bff5a5984425fb08250acbb1a80eb73e002e2"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.13/co3_1.0.13_linux-x64.tar.gz"
      sha256 "43357f2c211b369b8ca0e44f7ae31c3e407bb06e39e44e1a78d6e1bf68db0ebf"
    end
  end

  def install
    bin.install "co3"

    # From the CLI itself, so a shell learns about a command the moment the release
    # carries it. A completion generated at packaging time would be a second source.
    generate_completions_from_executable(bin/"co3", "completion")
  end

  def caveats
    <<~EOS
      Set up a context before the first call:

        co3 context create
    EOS
  end

  test do
    # Runs the binary and asserts the version it reports, which also catches an archive
    # assembled for the wrong platform.
    assert_match version.to_s, shell_output("#{bin}/co3 --version")
  end
end
