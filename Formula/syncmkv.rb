class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.2/syncmkv_v1.2.2_darwin_arm64.tar.gz"
      sha256 "e382d53d41db4c7309d67c1a329f69644702e9ec068637fc9d4408fabe362ce7"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.2/syncmkv_v1.2.2_darwin_amd64.tar.gz"
      sha256 "f8f53ceb6ba39a13eaac7d1b949578f75e21cd551d679b7012b2046162745652"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.2/syncmkv_v1.2.2_linux_arm64.tar.gz"
      sha256 "b78edfb62df57d2a83881de600d5de3706251ec6601623aa667fec63bc5b6d83"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.2/syncmkv_v1.2.2_linux_amd64.tar.gz"
      sha256 "5c980d601b3046d0bb5a37b3b211b727b48820bb022288238ccee2dce13b861d"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
