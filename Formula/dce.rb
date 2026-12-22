class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/data-context-engine/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "11f9dbac198f9906d0cf468aeda3b8d94720ba9f91b0d63ebeffc57792d2fed8"
    end
    on_intel do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "c35ef846a8e56c8ff2260d54a11ca05104ce075b67b83ec10cfbffba80b2c4dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "798b5f668fd152f5117c3b6ed250f7622763c30899bb92de0409872caa90d5e6"
    end
    on_intel do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "28f3621070f4ce5e85966a6016554d1307ba6c98ec4a39053012fcd5c435076a"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
