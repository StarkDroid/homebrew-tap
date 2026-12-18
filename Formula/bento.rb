# typed: strict
# frozen_string_literal: true

# Bento terminal.
class Bento < Formula
  desc "Full-screen terminal workspace for one project"
  homepage "https://starkdroid.github.io/Bento-Terminal/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.0/bento_darwin_arm64"
      sha256 "2ef84b4f7cc76190cd4fc5d0b9c5e641e09c778e17ee1ca392cb4d127eaebca8"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.0/bento_darwin_amd64"
      sha256 "2d735930df619d6bf0a704f834b5ef9749b04c796aa71291d2886c9ac853498a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.0/bento_linux_arm64"
      sha256 "8c7eb32b20c64979f7aa0567582c1ed2658b4309ba4de7eb730cbe07034406b6"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.0/bento_linux_amd64"
      sha256 "ec1f99a857c208800a352013548dc11620a0a36236d4d8d447c2729452842fa3"
    end
  end

  def install
    bin.install Dir["bento_*"].first => "bento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bento --version")
  end
end
