class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.2.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "2fbe6de2665d9c3b46525e023893f82047ce8c6207efe055f4863bf89de2b4dd"
    sha256 cellar: :any_skip_relocation, ventura:       "7e5e2ec621c5c422b685fa799be709e35d3ffc3abaae8f16ffa49b75e0316e63"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "51478cc1cafd9e6b3317d01c1e6e576fa7df53bdf26bff0019da196da7d44bf6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2998b3e7287f6f3fe24ac6dc6e4f2599976db873f1f7589ef73c0451e9edcfba"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.1/heynestor_0.2.1_darwin_arm64.tar.gz"
      sha256 "f5ec73588a1eb837d6c9754d250611d781e0deaa637a22d9fed494d36e8bc13b"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.1/heynestor_0.2.1_darwin_amd64.tar.gz"
      sha256 "c081fd69461ce4feea0db1ef247b190052bb2fa8703dfdd5257b513fdd2a2bbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.1/heynestor_0.2.1_linux_arm64.tar.gz"
      sha256 "089d851496698bd3492552c703833e932e47176f5057b51c2e4c046ab083798a"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.1/heynestor_0.2.1_linux_amd64.tar.gz"
      sha256 "7fcd930bdfb7ab2a3fda81f144a571c3eb68591efe208888f9052f8173ef08b9"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
