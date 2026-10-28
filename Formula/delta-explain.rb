class DeltaExplain < Formula
  desc "Make Delta pruning visible: CLI for partition pruning and data skipping in Delta Lake"
  homepage "https://github.com/cdelmonte-zg/delta-explain"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.1/delta-explain-aarch64-apple-darwin.tar.gz"
      sha256 "69f5e1dce4232f3dc6ea12e29a34c24f8f3407f20a03abb4f15ec4cc1dc8f5cd"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.1/delta-explain-x86_64-apple-darwin.tar.gz"
      sha256 "1d3a4444e0fde39e5195e40cf3cb468fbefcab71012c2048bca166fee2fd546e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.1/delta-explain-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2702f25c17e691336abb98cf3f866b46988a10eec601b4fa8acce43a6d750c81"
    end
    on_intel do
      url "https://github.com/cdelmonte-zg/delta-explain/releases/download/v0.8.1/delta-explain-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0562b80abdda50de6794b18dc6cc5274d8afe0e68aaf0b520dc724b0adcc714"
    end
  end

  def install
    bin.install "delta-explain"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/delta-explain --version")
  end
end
