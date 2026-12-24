# typed: false
# frozen_string_literal: true

# `noddi` is the Noddi customer command line: sign in and manage bookings.
# A self-contained binary, attached to this repository's navio-cli-<version>
# releases by noddi-backend-api's ncli-binary-publish workflow. The
# update-formula workflow rewrites version and checksums on each release.
class Noddi < Formula
  desc "Command-line client for Noddi bookings"
  homepage "https://github.com/navio-tech/homebrew-tap"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/navio-tech/homebrew-tap/releases/download/navio-cli-#{version}/noddi-#{version}-darwin-arm64"
      sha256 "999c131abade0c4e9754f6e44ded805f669c286844040e009ac4b0a895d02ac6"
    end
    on_intel do
      url "https://github.com/navio-tech/homebrew-tap/releases/download/navio-cli-#{version}/noddi-#{version}-darwin-x86_64"
      sha256 "6b28d74fc345648117022de58a8482792ef2d2cd3dffe45faff0ce0ada066209"
    end
  end

  # Built on Ubuntu 24.04, so glibc 2.39 is the floor.
  on_linux do
    on_intel do
      url "https://github.com/navio-tech/homebrew-tap/releases/download/navio-cli-#{version}/noddi-#{version}-linux-x86_64"
      sha256 "e99ebbd341bc6e605b2365d61793242f569c08547d94d507432566067bc13c1e"
    end
  end

  def install
    target = if OS.mac?
      Hardware::CPU.arm? ? "darwin-arm64" : "darwin-x86_64"
    else
      "linux-x86_64"
    end
    bin.install "noddi-#{version}-#{target}" => "noddi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noddi --version")
  end
end
