class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.1.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "f7cbd5292f0587437cc0c0bfa672884cac3fc08820cdd4477f69af455a61b935"
    sha256 cellar: :any_skip_relocation, ventura:       "0caa9b6ec14b873c0ad63ee3dfaa46951ffd3a9fdc8b2b7071912a927926a924"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1af486555da1d93e4b450f50a573691e47e16f7761c252a5ce1925ec11fbd096"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ce1bd0f63dd4bc19db6a342ba17ff181310a09b2eb950297b514e48bf3321fc5"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.1/heynestor_0.1.1_darwin_arm64.tar.gz"
      sha256 "731cba1d2c32d22a892d69b867e15b19e71f9030cb05a86e25bd5a44490d6788"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.1/heynestor_0.1.1_darwin_amd64.tar.gz"
      sha256 "0ac1ccc59840e512c5c587af3d4bba76e24480f3ac9307955c55eec229d193c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.1/heynestor_0.1.1_linux_arm64.tar.gz"
      sha256 "25fe0834343f9dcdb9f3213f315461cd9d071b7698221006ee9344a66a5f2a53"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.1/heynestor_0.1.1_linux_amd64.tar.gz"
      sha256 "047c7134bcc7e4051dad22bd70f1ab83149eda9d88e201838532e4a64d09eaed"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
