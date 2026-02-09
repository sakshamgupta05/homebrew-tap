class Cmdvault < Formula
  desc "CLI cmdvault tool"
  homepage "https://github.com/sakshamgupta05/cmdvault"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sakshamgupta05/cmdvault/releases/download/v0.1.5/cmdvault-darwin-arm64.tar.gz"
      sha256 "3a88522e862963e151e3bceb5d0203f3f5be2ffc3efc7fe95725201b3f9c7f45"
    else
      url "https://github.com/sakshamgupta05/cmdvault/releases/download/v0.1.5/cmdvault-darwin-amd64.tar.gz"
      sha256 "1c1b0e34ea07d6a118d62f4d4c833ae2462b27d98e4abf25891e76755c825aa5"
    end
  end

  def install
    bin.install "cmdvault-darwin-arm64" => "cmdvault" if Hardware::CPU.arm?
    bin.install "cmdvault-darwin-amd64" => "cmdvault" if Hardware::CPU.intel?
  end

#   # TODO: Add test command to verify installation
#   test do
#     system "#{bin}/cmdvault", "--version"
#   end
end