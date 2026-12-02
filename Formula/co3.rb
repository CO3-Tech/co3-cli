# Generated for co3 1.0.10. Edits are overwritten by the next release.
class Co3 < Formula
  desc "Command-line interface for the CO3 API"
  homepage "https://docs.co3.tech"
  version "1.0.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.10/co3_1.0.10_darwin-arm64.tar.gz"
      sha256 "ed78764ccc02517fe1cd3a79cfd42fb61224f098825c2a56a8d123418f4dbfcb"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.10/co3_1.0.10_darwin-x64.tar.gz"
      sha256 "bea8a769aa721a193724fbcef44860d97c5644bdf66fac5df6122e9e9cdd0b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.10/co3_1.0.10_linux-arm64.tar.gz"
      sha256 "6c4aa3850a745dfe7a5d3a6031f30009422ac949313a06b19607c7658ecb6f02"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.10/co3_1.0.10_linux-x64.tar.gz"
      sha256 "39126345b44d4e17bb50359e590fecaec8f283591c92933cd460263b354f5381"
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
