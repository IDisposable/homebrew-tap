class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.3/syncmkv_v1.3.3_darwin_arm64.tar.gz"
      sha256 "0f75fa18c2218c6a4efacb22086e0949afb453aa16728fcc40d521992003f9f3"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.3/syncmkv_v1.3.3_darwin_amd64.tar.gz"
      sha256 "cc41b5c41227602b8c0a0ec7264a3475e1b53f68bef781b9071f956207bdfd89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.3/syncmkv_v1.3.3_linux_arm64.tar.gz"
      sha256 "fd6c00d762d9d7f51d1a9409839bf0faa9e6e46314ecdcd98389f35b55e74a78"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.3/syncmkv_v1.3.3_linux_amd64.tar.gz"
      sha256 "ff7c1ff30fdff4f32d4e95d5bc1a4e0868d6028cdfb424f4938e66ac972863a2"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
