class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.3.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "8124b7b628b5a9693ffb6516343b03b8b9058c406a54e62364ede4d79d6fbcdc"
    sha256 cellar: :any_skip_relocation, ventura:       "5f7206a729ff411a1dc7386f4e543eccf5cef14af82281a1269c4b753c96956a"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ceae61ef54865ac2550664aef131b4fa10ab123f61773364dd3212ebf6efb143"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "82732de48770940846f90f36249c88bb7f7189bc2abc9296a9b063c95fb230f6"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.3.0/heynestor_0.3.0_darwin_arm64.tar.gz"
      sha256 "cbc791203a48f8fe4c4d5831e3fa624890b2d10d7f15bcab6bc0cbf8fdcaefbb"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.3.0/heynestor_0.3.0_darwin_amd64.tar.gz"
      sha256 "bc67bf4d1c95295b619052cbe8a0e549e14684ed409f89f06bf2e711d47d0f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.3.0/heynestor_0.3.0_linux_arm64.tar.gz"
      sha256 "366c1cf34da116b0d36a4f97682f77961f2b40ebf4d3954a7f80892f856ac98e"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.3.0/heynestor_0.3.0_linux_amd64.tar.gz"
      sha256 "8acc27007a4d4e478433ce140c086e75c444b71475bf7515e84fa75d1f99707d"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
