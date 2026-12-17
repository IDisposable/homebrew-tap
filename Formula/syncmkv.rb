class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.1/syncmkv_v1.3.1_darwin_arm64.tar.gz"
      sha256 "da8e07ef24c339caaac00e81ed6d72b2e45e904eddde7a6abebed1b3ffa99937"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.1/syncmkv_v1.3.1_darwin_amd64.tar.gz"
      sha256 "95781e9b4c13acdc1e63f19e83d1c94cedd1724b4f1ceadb7ba65915776d481d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.1/syncmkv_v1.3.1_linux_arm64.tar.gz"
      sha256 "74c549dedacb5df35eeedfcec597613910f12d4b215d95aae1c4b566350657be"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.1/syncmkv_v1.3.1_linux_amd64.tar.gz"
      sha256 "bb13fa62bfc718512be1ce02fc37f869a098c582c9561a70399624107aef992a"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
