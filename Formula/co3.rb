# Generated for co3 1.0.12. Edits are overwritten by the next release.
class Co3 < Formula
  desc "Command-line interface for the CO3 API"
  homepage "https://docs.co3.tech"
  version "1.0.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.12/co3_1.0.12_darwin-arm64.tar.gz"
      sha256 "b342b6c36a04f508864216113f5f0d412067dfe0b73d48a45383de4945d14e8b"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.12/co3_1.0.12_darwin-x64.tar.gz"
      sha256 "ee44c3c859c8c8229208f18d3348c3fcb8c9fe5debc1dadf9c090c6aaf6bb230"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.12/co3_1.0.12_linux-arm64.tar.gz"
      sha256 "4b83275523d7dd7be0c648592372be970d1d045dbbef6718ff664a15280cda72"
    end
    on_intel do
      url "https://github.com/CO3-Tech/co3-cli/releases/download/v1.0.12/co3_1.0.12_linux-x64.tar.gz"
      sha256 "0ae05a2649c762df00cf326186d9e0b91da25d1eea8a654102521bac70515d90"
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
