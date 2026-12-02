# SPDX-License-Identifier: AGPL-3.0-only

class Awl < Formula
  desc "Local-first CLI for Markdown-based coding-agent worklogs"
  homepage "https://github.com/giacomobartoloni/awl"
  license "AGPL-3.0-only"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.4.0/awl_0.4.0_darwin_arm64.tar.gz"
      sha256 "34ff84e7f68d554378803fd5493cc911a80238e89eb501731738035a817efac6"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.4.0/awl_0.4.0_darwin_amd64.tar.gz"
      sha256 "6d092d79bcf81349f3a32a9d0f96a9fd20e3ac59c9524fedee10487a6636606b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.4.0/awl_0.4.0_linux_arm64.tar.gz"
      sha256 "b80757f9a7b137c278f0c9218b3cf23d662aefc1164d58c6a4991db127d1f6f0"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.4.0/awl_0.4.0_linux_amd64.tar.gz"
      sha256 "6b8f0b11227122b5c6aedd9f65ee281d965979d63db1ea9d09d933c5a097aef3"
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
