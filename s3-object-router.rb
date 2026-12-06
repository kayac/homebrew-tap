class S3ObjectRouter < Formula
  desc 'S3 object router'
  version '0.1.1'
  homepage 'https://github.com/kayac/s3-object-router'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/kayac/s3-object-router/releases/download/v0.1.1/s3-object-router_0.1.1_darwin_arm64.tar.gz'
      sha256 'f84aacca1bbd5a1c08a659bf1c263656670bd042ef6725b3aca6913bc04399e4'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/s3-object-router/releases/download/v0.1.1/s3-object-router_0.1.1_darwin_amd64.tar.gz'
      sha256 'fe3f4bc7a44bbcb50c4c6679637020ae708506bcd1c91cab66812a55803232d1'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/kayac/s3-object-router/releases/download/v0.1.1/s3-object-router_0.1.1_linux_arm64.tar.gz'
      sha256 'd000ea1ed298fc2c587d4f46cdaafdf1982ff5daf5fd76d459e2d97cdde33d3f'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/s3-object-router/releases/download/v0.1.1/s3-object-router_0.1.1_linux_amd64.tar.gz'
      sha256 '1f2db90bff357f79ec962c1b7bfa242f1e6b472ac93dee4fd3208253b688deb3'
    end
  end

  head do
    url 'https://github.com/kayac/s3-object-router.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 's3-object-router'
  end

  test do
    system "#{bin}/s3-object-router", '-h'
  end
end
