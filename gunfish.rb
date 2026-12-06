class Gunfish < Formula
  version '0.7.0'
  homepage 'https://github.com/kayac/gunfish'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/kayac/Gunfish/releases/download/v0.7.0/Gunfish_v0.7.0_darwin_arm64.tar.gz'
      sha256 '1574a4248fc496329b8f47c324b51c9d7ac8ec01566452ff1790e0e59e4ef29d'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/Gunfish/releases/download/v0.7.0/Gunfish_v0.7.0_darwin_amd64.tar.gz'
      sha256 '8956e4ab4f2fceb5c1cdc512a8a1bc5da2ec2654d0566e45760f47638cad966d'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/kayac/Gunfish/releases/download/v0.7.0/Gunfish_v0.7.0_linux_arm64.tar.gz'
      sha256 '58ff10fcbd809d31c78a7acea06a7793922bb39b774805778dfc83bf642accfe'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/Gunfish/releases/download/v0.7.0/Gunfish_v0.7.0_linux_amd64.tar.gz'
      sha256 '339815f1d395686b7601d413d3ef54571df306d30c835532c15573c47065f23b'
    end
  end

  head do
    url 'https://github.com/kayac/gunfish.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'gunfish'
  end

  test do
    system "#{bin}/gunfish", '-h'
  end
end
