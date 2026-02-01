class Cyberstrike < Formula
  desc "AI-powered penetration testing and security assessment CLI"
  homepage "https://cyberstrike.io"
  version "1.0.1"
  license "AGPL-3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CyberStrikeus/cyberstrike.io/releases/download/v#{version}/cyberstrike-darwin-arm64.tar.gz"
      sha256 "7c8d0539ef6bc3330a84557b2bf688a3c9556f6ddb869e64766f80aadf19cd76"
    else
      url "https://github.com/CyberStrikeus/cyberstrike.io/releases/download/v#{version}/cyberstrike-darwin-x64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  def install
    bin.install "cyberstrike"
  end

  test do
    system "#{bin}/cyberstrike", "--version"
  end
end
