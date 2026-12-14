class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.1/syncmkv_v1.2.1_darwin_arm64.tar.gz"
      sha256 "3d9bd6adf957f6a8c099f58aab85ba6cb49fdf745a468b729158787d74b263e0"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.1/syncmkv_v1.2.1_darwin_amd64.tar.gz"
      sha256 "319a28b2e16aff08fd966ee3bc9787ab54fb44521dfa2aa956a6385b216e4bb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.1/syncmkv_v1.2.1_linux_arm64.tar.gz"
      sha256 "ddff2e167a0ed74d1e11c24f9d2da837fd33bb694dc2dccb1d7aa5a84aeb560c"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.1/syncmkv_v1.2.1_linux_amd64.tar.gz"
      sha256 "c335ed766c3d5eabf935df94c3f8eaa73862b46d71bbb925f05783deff164eb3"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
