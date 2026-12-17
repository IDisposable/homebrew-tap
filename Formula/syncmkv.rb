class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.2/syncmkv_v1.3.2_darwin_arm64.tar.gz"
      sha256 "21ad4b7222321ff17052e0dbbd815de07aeefa2e8f057e76c4afa1488eeba96c"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.2/syncmkv_v1.3.2_darwin_amd64.tar.gz"
      sha256 "4dc16410ea5d68719083233809e215e75bada1d726b0b47f39bd5d57e23b171f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.2/syncmkv_v1.3.2_linux_arm64.tar.gz"
      sha256 "f3fd9cfff4755e93aee9403ad9bc07657616ce7f9e3dbbb273c889df9f568376"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.2/syncmkv_v1.3.2_linux_amd64.tar.gz"
      sha256 "c1ad1a46761546e1cecfd12b01f7754c7b6013669b1dac1f7694684e46834af1"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
