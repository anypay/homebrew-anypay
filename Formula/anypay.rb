# Official Anypay CLI (Go), installed from public GitHub release assets of
# anypay/anypay-cli. SHA-256 values come from the release's checksums.txt.
# To bump: update BUILD_VERSION and the four values below from the new
# release's checksums.txt.

BUILD_VERSION = "0.1.0".freeze

DARWIN_ARM_SHA256 = "d8bc7c21636bbdda410e354356ad0564e8ba8ea569573c0616e41a96e797e8ae".freeze
DARWIN_AMD_SHA256 = "bd9fe887da82c12ebdb1c7389965826976465e92ebef0bf97bec9a86c2caa2da".freeze
LINUX_ARM_SHA256 = "559f2d56208641db87c63fc947195249459fddf83735e86a5d1c9fb7b9ad6fad".freeze
LINUX_AMD_SHA256 = "e04c5812547c8e1ba1440fb044dddb169aee0672bdbe32eedb5e133e8df1a456".freeze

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
