# typed: false
# frozen_string_literal: true

# Formula for jamformer — Export your Jamf configuration as Terraform HCL.
# Tap: Jamf-Concepts/homebrew-tap
class Jamformer < Formula
  desc "Export your Jamf configuration as Terraform HCL"
  homepage "https://github.com/Jamf-Concepts/jamformer"
  license "MIT"

  if OS.mac?
    url "https://github.com/Jamf-Concepts/jamformer/releases/download/v0.8.0/jamformer-0.8.0-darwin-universal.tar.gz"
    sha256 "e1590c6befe9a558df9ef78fb1809fe917abce8e587fcc39c81966c2a4210841"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Jamf-Concepts/jamformer/releases/download/v0.8.0/jamformer-0.8.0-linux-amd64.tar.gz"
    sha256 "3e2322c6a3d363c8a1a14e5f133be725fb51c444236aa021d783be2797394232"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/Jamf-Concepts/jamformer/releases/download/v0.8.0/jamformer-0.8.0-linux-arm64.tar.gz"
    sha256 "875f7e7ebd3943bf956c204c83699e30546b9711c8d46a0d2a1fc4823432bea8"
  end

  def install
    bin.install "jamformer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jamformer --version")
  end
end
