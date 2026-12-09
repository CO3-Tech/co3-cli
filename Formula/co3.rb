# Generated for co3 1.0.11. Edits are overwritten by the next release.
class Co3 < Formula
  desc "Command-line interface for the CO3 API"
  homepage "https://docs.co3.tech"
  version "1.0.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.11/co3_1.0.11_darwin-arm64.tar.gz"
      sha256 "99118b381e1a8abe0db26129fb7ff79673f1c1e0809bd7412a5ef5ddf6369a6d"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.11/co3_1.0.11_darwin-x64.tar.gz"
      sha256 "3fe2322e031b799a3a2febc4a0144202d3c9f3ebaec48b79ca932cc7dc3668e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.11/co3_1.0.11_linux-arm64.tar.gz"
      sha256 "d3d00d08c5d84e4a5a89fa94ed8683a68650d1e94e879497da84d8cf2e228a36"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.11/co3_1.0.11_linux-x64.tar.gz"
      sha256 "71cc85ba7ce8b946e7632a45961e3d9636d48a7bd0a22853ad2a801cb538a80f"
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
