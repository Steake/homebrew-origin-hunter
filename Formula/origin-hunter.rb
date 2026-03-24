class OriginHunter < Formula
  desc "Discover origin IPs of websites hidden behind Cloudflare and other WAFs"
  homepage "https://github.com/Steake/origin-hunter"
  version "0.1.0"

  # ── Update these SHA256 values after each release ──────────────────────────
  # Run: shasum -a 256 <asset>.tar.gz
  # for each platform asset from https://github.com/Steake/origin-hunter/releases

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Steake/origin-hunter/releases/download/v#{version}/origin-hunter-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_REPLACE_WITH_SHASUM_AARCH64_DARWIN"
    else
      url "https://github.com/Steake/origin-hunter/releases/download/v#{version}/origin-hunter-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_REPLACE_WITH_SHASUM_X86_64_DARWIN"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Steake/origin-hunter/releases/download/v#{version}/origin-hunter-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_REPLACE_WITH_SHASUM_AARCH64_LINUX"
    else
      url "https://github.com/Steake/origin-hunter/releases/download/v#{version}/origin-hunter-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_REPLACE_WITH_SHASUM_X86_64_LINUX"
    end
  end

  def install
    bin.install "origin-hunter"
  end

  test do
    assert_match "origin-hunter", shell_output("#{bin}/origin-hunter --help 2>&1")
  end
end
