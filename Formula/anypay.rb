# DRAFT — DO NOT MERGE onto main.
#
# This formula is intended to replace anypay-go 0.0.7 with the official
# Go CLI from anypay/anypay-cli. It is not installable yet:
#   - anypay/anypay-cli is a private repository
#   - v0.1.0 has not been published (no GitHub Release assets)
#   - a public Homebrew tap cannot fetch private release assets without
#     a token, and this formula must not embed a token
#
# Leave Formula/anypay.rb on main pointing at anypay-go 0.0.7 until a
# public v0.1.0 (or later) exists at a public URL.
#
# The sha256 values below are from a local, unpublished GoReleaser build
# of anypay-cli@0c924d2 stamped as v0.1.0. Official release artifacts
# will differ (ldflags bake in version, commit, and build date). Replace
# these with checksums.txt from the published release before merging.

BUILD_VERSION = "0.1.0".freeze

DARWIN_ARM_SHA256 = "72768dde862a3545a1f7a15a4eee591455d71bd882022299c2466ff7296ca639".freeze
DARWIN_AMD_SHA256 = "4d2ff60a7d3294fc24f50797c78dce6d7dbf83bc16a16b0b1def200e54866ea2".freeze
LINUX_ARM_SHA256 = "86477551bd69a5202862ecc1541fee6a32a9219d3176f5c56696cb031df602dd".freeze
LINUX_AMD_SHA256 = "36e6faac9531967a265438934669abf09be032120cca641209e8bc2f70a94b81".freeze

class Anypay < Formula
  desc "Official CLI for Anypay - Bitcoin & Stablecoin Payments"
  homepage "https://www.anypayx.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anypay/anypay-cli/releases/download/v#{BUILD_VERSION}/anypay_Darwin_arm64.tar.gz"
      sha256 DARWIN_ARM_SHA256
    end

    on_intel do
      url "https://github.com/anypay/anypay-cli/releases/download/v#{BUILD_VERSION}/anypay_Darwin_x86_64.tar.gz"
      sha256 DARWIN_AMD_SHA256
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anypay/anypay-cli/releases/download/v#{BUILD_VERSION}/anypay_Linux_arm64.tar.gz"
      sha256 LINUX_ARM_SHA256
    end

    on_intel do
      url "https://github.com/anypay/anypay-cli/releases/download/v#{BUILD_VERSION}/anypay_Linux_x86_64.tar.gz"
      sha256 LINUX_AMD_SHA256
    end
  end

  def install
    bin.install "anypay"
  end

  test do
    system bin/"anypay", "--version"
  end
end
