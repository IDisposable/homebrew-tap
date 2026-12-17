class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.0/syncmkv_v1.3.0_darwin_arm64.tar.gz"
      sha256 "15b08e8ebf61b1e980ad51d0a8d60efe573d07caddc6ba63cb98b2dbb1a072b8"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.0/syncmkv_v1.3.0_darwin_amd64.tar.gz"
      sha256 "1c9f65dd2072a9f7286a6cc6bc81014c39674e1096e7f5960a7568c0d3077dd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.0/syncmkv_v1.3.0_linux_arm64.tar.gz"
      sha256 "812c0206cbfb42ec5929ab97cf2c86ff01f7fab1373642765204e6040420a9f5"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.3.0/syncmkv_v1.3.0_linux_amd64.tar.gz"
      sha256 "b26069c2f0756a8c19bc5301acc1d1f799e17168db4b91ad65fe307c97693fd8"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
