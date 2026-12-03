# typed: false
# frozen_string_literal: true

# `dekkfix` is the Dekkfix customer command line: sign in and manage bookings.
# A self-contained binary, attached to this repository's navio-cli-<version>
# releases by noddi-backend-api's ncli-binary-publish workflow. The
# update-formula workflow rewrites version and checksums on each release.
class Dekkfix < Formula
  desc "Command-line client for Dekkfix bookings"
  homepage "https://github.com/noddi-tech/homebrew-tap"
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/noddi-tech/homebrew-tap/releases/download/navio-cli-#{version}/dekkfix-#{version}-darwin-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/noddi-tech/homebrew-tap/releases/download/navio-cli-#{version}/dekkfix-#{version}-darwin-x86_64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  # Built on Ubuntu 24.04, so glibc 2.39 is the floor.
  on_linux do
    on_intel do
      url "https://github.com/noddi-tech/homebrew-tap/releases/download/navio-cli-#{version}/dekkfix-#{version}-linux-x86_64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    target = if OS.mac?
      Hardware::CPU.arm? ? "darwin-arm64" : "darwin-x86_64"
    else
      "linux-x86_64"
    end
    bin.install "dekkfix-#{version}-#{target}" => "dekkfix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dekkfix --version")
  end
end
