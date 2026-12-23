class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/data-context-engine/homebrew-tap"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "55904734c31c26f284c11e918cadbc8f06a593a934c794db7a638188e4989c0d"
    end
    on_intel do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "3155b98131da73a3185fa5d0c59349909aadb9a59a907a25a9cd81196afe0fc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "3649a564db93abac34a43f6ff86c07ae632419a2ce128bab65ef5e54a458a7fe"
    end
    on_intel do
      url "https://github.com/data-context-engine/homebrew-tap/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "6e226ed3822ba291b9147d70519e97492c071b53bf1cc5ff2466562bb5a4006b"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
