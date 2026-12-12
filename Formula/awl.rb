# SPDX-License-Identifier: AGPL-3.0-only

class Awl < Formula
  desc "Local-first CLI for Markdown-based coding-agent worklogs"
  homepage "https://github.com/giacomobartoloni/awl"
  license "AGPL-3.0-only"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.1/awl_0.5.1_darwin_arm64.tar.gz"
      sha256 "b0480dbd05c67658dbb8832a98e4872f65171a9acfea48e8ba9612c9fe76edec"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.1/awl_0.5.1_darwin_amd64.tar.gz"
      sha256 "e68d3f405af94b81a3699ee264611794ce0191178aab2cbbb1a97a4a54083428"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.1/awl_0.5.1_linux_arm64.tar.gz"
      sha256 "7196c8edd9546cb7c7b0079844e6e66174cb3f88f9bb45d019b6b18ff719d630"
    end

    on_intel do
      url "https://github.com/giacomobartoloni/awl/releases/download/v0.5.1/awl_0.5.1_linux_amd64.tar.gz"
      sha256 "4d2688d0a00829cf88e6d8f4642ff162edd2cb7fad1c5d18462746f6891500c2"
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
