# typed: false
# frozen_string_literal: true

# Formula for jamf-cli — CLI for the Jamf platform.
# Tap: Jamf-Concepts/homebrew-tap
class JamfCli < Formula
  desc "CLI for the Jamf platform"
  homepage "https://github.com/Jamf-Concepts/jamf-cli"
  license "MIT"

  if OS.mac?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.39.0/jamf-cli-1.39.0-darwin-universal.tar.gz"
    sha256 "cc5053bfd7b41caa3ec6524071bb95703392b0d1d9a8a1863b6a5cc528b3aafe"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.39.0/jamf-cli-1.39.0-linux-amd64.tar.gz"
    sha256 "1deb584986afb42d6eb17e6a6ff856e81d8c691e1502dcc9b2aaf8461b5de034"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.39.0/jamf-cli-1.39.0-linux-arm64.tar.gz"
    sha256 "425e4fed597a0b3ba205ed9b9496b3ca7095992a92d4c2b24b94776030eea007"
  end

  def install
    bin.install "jamf-cli"

    generate_completions_from_executable(bin/"jamf-cli", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jamf-cli --version")
  end
end
