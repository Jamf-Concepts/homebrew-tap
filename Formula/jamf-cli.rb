# typed: false
# frozen_string_literal: true

# Formula for jamf-cli — CLI for the Jamf platform.
# Tap: Jamf-Concepts/homebrew-tap
class JamfCli < Formula
  desc "CLI for the Jamf platform"
  homepage "https://github.com/Jamf-Concepts/jamf-cli"
  license "MIT"

  if OS.mac?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.40.0/jamf-cli-1.40.0-darwin-universal.tar.gz"
    sha256 "fbec021502fcdadcab25c8c52975a9d82b704e08acf9228255b756ff32fb8ed5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.40.0/jamf-cli-1.40.0-linux-amd64.tar.gz"
    sha256 "54365bd94130dd243cbbcbd2a970374e0cb2408879e0b56ad2e4716bd1fd607e"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/Jamf-Concepts/jamf-cli/releases/download/v1.40.0/jamf-cli-1.40.0-linux-arm64.tar.gz"
    sha256 "0e8f74858056ea29461d03cbe3be7774962cf67080cd98f5102ba73dd668143e"
  end

  def install
    bin.install "jamf-cli"

    generate_completions_from_executable(bin/"jamf-cli", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jamf-cli --version")
  end
end
