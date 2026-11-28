BUILD_VERSION = "v1.10.0".freeze
AMD_SHASUM_256 = "4e183108a92ec47b49c5799c906841c8271287c462a033f6a87ffb5d4825c962".freeze
ARM_SHASUM_256 = "261aaf2b471ff57ffacf2db64a7b995b000c03facc3257b1f02c9305ce895c70".freeze

class Walletbot < Formula
  desc "Your Money-Sending Robot Friend"
  homepage "https://github.com/anypay/walletbot"

  on_macos do
    on_arm do
      url "https://github.com/anypay/walletbot/releases/download/#{BUILD_VERSION}/walletbot-macos-arm64"
      sha256 ARM_SHASUM_256
    end

    on_intel do
      url "https://github.com/anypay/walletbot/releases/download/#{BUILD_VERSION}/walletbot-macos-x64"
      sha256 AMD_SHASUM_256
    end
  end

  def install
    if Hardware::CPU.arm?
      mv "walletbot-macos-arm64", "walletbot"
    else
      mv "walletbot-macos-x64", "walletbot"
    end

    bin.install "walletbot" => "walletbot"
  end

  test do
    system bin/"walletbot", "--version"
  end
end
