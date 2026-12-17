# SPDX-License-Identifier: AGPL-3.0-only

class Awl < Formula
  desc "Local-first CLI for Markdown-based coding-agent worklogs"
  homepage "https://github.com/giacomobartoloni/awl"
  license "AGPL-3.0-only"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.1/awl_0.6.1_darwin_arm64.tar.gz"
      sha256 "6947012dfeff6fb0f2479d558230531686ec1f3fb739f2df1435d6978de5ca14"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.1/awl_0.6.1_darwin_amd64.tar.gz"
      sha256 "98c4a1fb39930a6b3d0f9884002a999f8edf20a2b87e38ff1f481e3c15e08a7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.1/awl_0.6.1_linux_arm64.tar.gz"
      sha256 "56ce8b2c993cd97eb6d920e2aab6f7e55d783641eca0131c46973b1e308a3248"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.6.1/awl_0.6.1_linux_amd64.tar.gz"
      sha256 "243d81a8a2b0af4c9ee7f00842ef838e1f6402145e6884a9e69352847d33031a"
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
