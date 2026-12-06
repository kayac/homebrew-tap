class Sqsjkr < Formula
  desc 'SQS Job Kicker is the simple worker to invoke command from SQS message'
  version '0.5.1'
  homepage 'https://github.com/kayac/sqsjkr'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/kayac/sqsjkr/releases/download/v0.5.1/sqsjkr_0.5.1_darwin_arm64.tar.gz'
      sha256 '917ba9bffd7946f95b4901c0e650d91807047a45a2680fe970d8a285d5e1ee25'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/sqsjkr/releases/download/v0.5.1/sqsjkr_0.5.1_darwin_amd64.tar.gz'
      sha256 'daed16db545bb30d073f7a02781c2c6ed2dbb91920e9bdd701e6a5c39b62457a'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/kayac/sqsjkr/releases/download/v0.5.1/sqsjkr_0.5.1_linux_arm64.tar.gz'
      sha256 'd6d854dafc51386f39cc3e1cea3b9ba2ae2e1627af7b8e15da2101b72e51788a'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/sqsjkr/releases/download/v0.5.1/sqsjkr_0.5.1_linux_amd64.tar.gz'
      sha256 '2aeed73758c9899d62640810c859f7fc42edbfd3bd4bcde62ecacb2e2494661b'
    end
  end

  head do
    url 'https://github.com/kayac/sqsjkr.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'sqsjkr'
  end

  test do
    system "#{bin}/sqsjkr", '-h'
  end
end
