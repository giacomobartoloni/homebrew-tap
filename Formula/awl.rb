# SPDX-License-Identifier: AGPL-3.0-only

class Awl < Formula
  desc "Local-first CLI for Markdown-based coding-agent worklogs"
  homepage "https://github.com/giacomobartoloni/awl"
  license "AGPL-3.0-only"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.0/awl_0.6.0_darwin_arm64.tar.gz"
      sha256 "6df321fb8d3f910e18d4071cb32a3a20d063e174b2ee1c7ae7466b6c9d45b444"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.0/awl_0.6.0_darwin_amd64.tar.gz"
      sha256 "227e58edef5d71c07d62f29ebf8ac2ec7c48034a405e2cb0cd9ea6eac8b4e728"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.0/awl_0.6.0_linux_arm64.tar.gz"
      sha256 "5927a837d02b560f9fa9b6bcd6c1ff5e76954b72958d3155462d722a42ae7def"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.0/awl_0.6.0_linux_amd64.tar.gz"
      sha256 "93af24e571ec11f9a602b527d4a72344a20689294dc5b3837941d5bf8c6556ec"
    end
  end

  def install
    bin.install "awl"
  end

  test do
    assert_match "awl #{version}", shell_output("#{bin}/awl --version")
    assert_match "Usage:", shell_output("#{bin}/awl --help")
  end
end
