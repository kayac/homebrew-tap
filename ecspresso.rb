class Ecspresso < Formula
  desc 'ecspresso is a deployment tool for Amazon ECS'
  version '3.0.1'
  homepage 'https://github.com/kayac/ecspresso'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/kayac/ecspresso/releases/download/v3.0.1/ecspresso_3.0.1_darwin_arm64.tar.gz'
      sha256 'aa2d31be1e9d4491a5b19c27fda14ee507cb54475f22f8181fd016eb2678c56c'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/ecspresso/releases/download/v3.0.1/ecspresso_3.0.1_darwin_amd64.tar.gz'
      sha256 '3314bb032ca6cbb83191d293879e786b5f00fbb8def36fbc1481f06899874953'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/kayac/ecspresso/releases/download/v3.0.1/ecspresso_3.0.1_linux_arm64.tar.gz'
      sha256 '3559d9e03dc6412b550219c2f76144135637000bddda53205aaef03e5de31fa3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/kayac/ecspresso/releases/download/v3.0.1/ecspresso_3.0.1_linux_amd64.tar.gz'
      sha256 '7ab90ec65e71e0197d0d54d0f95dd0c6b7a454f8b772cc2b51ff81b1ded59f74'
    end
  end

  head do
    url 'https://github.com/kayac/ecspresso.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'cmd/ecspresso/ecspresso'
      system 'mv', 'cmd/ecspresso/ecspresso', '.'
    end
    bin.install 'ecspresso'
  end
end
