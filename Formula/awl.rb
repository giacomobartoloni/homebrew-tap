# SPDX-License-Identifier: AGPL-3.0-only

class Awl < Formula
  desc "Local-first CLI for Markdown-based coding-agent worklogs"
  homepage "https://github.com/giacomobartoloni/awl"
  license "AGPL-3.0-only"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.0/awl_0.5.0_darwin_arm64.tar.gz"
      sha256 "7c3306c5bda061347627613e0245aa6b6361f65d09d330f2429f0d22c7f96a1b"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.0/awl_0.5.0_darwin_amd64.tar.gz"
      sha256 "c6b6886b266a889f638b0f06b8b55b5d3ecc33144b564cba543487ddf2c9fec3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.0/awl_0.5.0_linux_arm64.tar.gz"
      sha256 "6c949d486e61aad63b67993253f61e9465bd33bd808b4e0dc849ce4d94869eda"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.0/awl_0.5.0_linux_amd64.tar.gz"
      sha256 "5b672f0314db954dcbea987ea39c1d5b25b4225229544436d825a690e9572c4a"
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
