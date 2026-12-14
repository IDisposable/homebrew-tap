class Syncmkv < Formula
  desc "Set the Matroska segment title of MKV files from tags or file names"
  homepage "https://github.com/IDisposable/syncmkv"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.0/syncmkv_v1.2.0_darwin_arm64.tar.gz"
      sha256 "1520af407cd5eda736b836c304306f7a4d50a77081ecf13128482505acad8f7a"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.0/syncmkv_v1.2.0_darwin_amd64.tar.gz"
      sha256 "241de4348fd4d6ce6c2149895f35f3e3508ddc193eafa1b6d0f248d01fd49a82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.0/syncmkv_v1.2.0_linux_arm64.tar.gz"
      sha256 "40a8f344256bb974710288f22165f5e165e11831d664d9aeee23199f895dcf2a"
    end
    on_intel do
      url "https://github.com/IDisposable/syncmkv/releases/download/v1.2.0/syncmkv_v1.2.0_linux_amd64.tar.gz"
      sha256 "03be854a6718721524e5c264d347a171cce85e89863de841962a3c3511cb71cc"
    end
  end

  def install
    bin.install "syncmkv"
  end

  test do
    assert_match "syncmkv v#{version}", shell_output("#{bin}/syncmkv -version")
  end
end
