class DeltaExplain < Formula
  desc "Make Delta pruning visible: CLI for partition pruning and data skipping in Delta Lake"
  homepage "https://github.com/cdelmonte-zg/delta-explain"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.2/delta-explain-aarch64-apple-darwin.tar.gz"
      sha256 "3b6fc3be9d2125126dd40e43025746120070d63ad06a0c82c340dbc917032180"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.2/delta-explain-x86_64-apple-darwin.tar.gz"
      sha256 "edf7afeb504cc36d18365087cf39db7e34e8b63bd3061ecdb9e4111b5a61e864"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.2/delta-explain-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ad6384877b518c49f8f6b052c15e91844770ec72436b39f0a7b8d1a86391980"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.2/delta-explain-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80bdbd5abcc3efe2e200cee33ceaf7c21c44e98d8abde9ddc0ca5e5dc135abd7"
    end
  end

  def install
    bin.install "delta-explain"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/delta-explain --version")
  end
end
