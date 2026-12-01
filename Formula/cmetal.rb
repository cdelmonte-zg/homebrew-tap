class Cmetal < Formula
  desc "Small exercises to learn advanced C concepts - inspired by rustlings"
  homepage "https://github.com/cdelmonte-zg/cmetal"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdelmonte-zg/cmetal/releases/download/v0.5.0/cmetal-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1860b8289422cf76287520b599d110a1765dfe7209a91cca726786fb7524c91"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/cmetal/releases/download/v0.5.0/cmetal-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "454d6fe6186a1ddf85c4deef8411ff032be6a6b2d12ba660ebe1d1b69364e89e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cdelmonte-zg/cmetal/releases/download/v0.5.0/cmetal-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e75994766cbfb4d609cf10ed3073b0f0ac30aa823c0983532d6d053671d40fbe"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/cmetal/releases/download/v0.5.0/cmetal-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61430a2dc345606758876033320cbaf99b6bfd09c7d6936eb699c65fb3941174"
    end
  end

  def install
    bin.install "cmetal"
  end

  def caveats
    <<~EOS
      The curriculum is embedded in the binary. To get started:
        cmetal init my-c-exercises
        cd my-c-exercises && cmetal
      A C compiler with C11 support (gcc or clang) is also required.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmetal --version")
  end
end
