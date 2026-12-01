# typed: strict
# frozen_string_literal: true

# Bento terminal.
class Bento < Formula
  desc "Full-screen terminal workspace for one project"
  homepage "https://starkdroid.github.io/Bento-Terminal/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.10.0/bento_darwin_arm64"
      sha256 "33531ada6b7ea5344eeba3b727b31a69c668e4b2ac20fdc509dc322f9755f409"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.10.0/bento_darwin_amd64"
      sha256 "a08fc01eac8f29577e6a4eed02c58c9a4b7fd07b4ace89a664a85ecdec9d60d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.10.0/bento_linux_arm64"
      sha256 "569437dea42085c8d065bd9d5407e85d08fcf63555e56dbf85e3cb9293ce0951"
    end

    on_intel do
      url "https://github.com/StarkDroid/Bento-Terminal/releases/download/v0.10.0/bento_linux_amd64"
      sha256 "f759eff86280a175b3b2f63445ec5b646a7e1b053a82be0eb42692a20c64a1d6"
    end
  end

  def install
    bin.install Dir["bento_*"].first => "bento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bento --version")
  end
end
