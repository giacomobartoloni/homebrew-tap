# SPDX-License-Identifier: AGPL-3.0-or-later

cask "mathboard" do
  arch arm: "aarch64", intel: "x64"

  version "1.17.1"
  sha256 arm:   "cf641efd9d7816fcc6e8c28aaf0aeae277d0104c3ac8b7afce954a02388b4639",
         intel: "eb78ded0ee2484fdec99b2fcc0bd893ab7f05478f928534cd3e2b69889b24767"

  url "https://github.com/giacomobartoloni/mathboard/releases/download/v#{version}/MathBoard_#{version}_#{arch}.dmg"
  name "MathBoard"
  desc "Open-source math whiteboard for teachers and tutors"
  homepage "https://mathboard.app/"

  depends_on :macos

  app "MathBoard.app"

  caveats <<~EOS
    MathBoard is currently an unsigned, unnotarized public beta.
    Installation via Homebrew does not bypass macOS Gatekeeper.
    See: https://github.com/giacomobartoloni/mathboard/blob/main/docs/desktop/UNSIGNED_BETA.md
  EOS
end
