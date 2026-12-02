# typed: strict
# frozen_string_literal: true

# Bento terminal.
class Bento < Formula
  desc "Full-screen terminal workspace for one project"
  homepage "https://starkdroid.github.io/Bento-Terminal/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.11.0/bento_darwin_arm64"
      sha256 "b1106d4bdfe1db6e216e50c3371935bcfe244365eecd9cd50a1cbcc155e41ac9"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.11.0/bento_darwin_amd64"
      sha256 "47bbd0e01557d81d61b385cc10df9dbf3162fb8c93058c5b487a914dbc91c47c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.11.0/bento_linux_arm64"
      sha256 "b01da8a102577ce99b3d31d37b43713a6b2bf56ca235aaa45df09f851fe21493"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.11.0/bento_linux_amd64"
      sha256 "9127a1e20de5591cc3b2d4e6c9dde6b7db496f8f1a3456d3a7452b500774a801"
    end
  end

  def install
    bin.install Dir["bento_*"].first => "bento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bento --version")
  end
end
