# typed: strict
# frozen_string_literal: true

# Bento terminal.
class Bento < Formula
  desc "Full-screen terminal workspace for one project"
  homepage "https://starkdroid.github.io/Bento-Terminal/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.1/bento_darwin_arm64"
      sha256 "c4ca698dc7ab9aad28cf656d9bf638aa411bcb30c135635e24e59e74d5b0c909"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.1/bento_darwin_amd64"
      sha256 "d9677802f95cfe77450561ccf5cbb6d91d0ecbd960372f3da79d964fb06f95ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.1/bento_linux_arm64"
      sha256 "b435bdcb1c0736a0465f56a3ca73e349043e9131135641c4a8f3fb59429b74b6"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.12.1/bento_linux_amd64"
      sha256 "3461f90affc90ff19dd68ad6bff8ae35b21300ac2c5a95fa2911cf50f4f85cc4"
    end
  end

  def install
    bin.install Dir["bento_*"].first => "bento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bento --version")
  end
end
