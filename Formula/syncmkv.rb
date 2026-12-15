class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.3/syncmkv_v1.2.3_darwin_arm64.tar.gz"
      sha256 "ec314e8e744fafb95911edbbcfdc2c4f10e6d7a1d08763528430d9dcf32b3d92"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.3/syncmkv_v1.2.3_darwin_amd64.tar.gz"
      sha256 "c38dfb9145154a2651e8891aa820b5f6c75c215a469b28763bf17fc7503ae160"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.3/syncmkv_v1.2.3_linux_arm64.tar.gz"
      sha256 "0235b4508a905626fbe3c820440c3b6d6c5d99ea9c2a61b21fcf7d4fcf9cb102"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.3/syncmkv_v1.2.3_linux_amd64.tar.gz"
      sha256 "99817813ddeb0a9c134a74c681d1e2047d165146ddeb11c7139acbd8ce9ff259"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
