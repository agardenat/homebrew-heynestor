class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.2.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "d2a64270e2670ceb88c74164785dfd04a23f965bc4218728928aea967b7d9c9c"
    sha256 cellar: :any_skip_relocation, ventura:       "66ccb611431e81a2d9985e285b0763d75cb1d95057b7d4a08a30dd1db3f73c1f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3eb1ab484a17e714780aae738b0d01d84e0acf1c336ad19e85e8d54bab596031"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ec56211305c8ad2f77612f7ec8729b6e994d9eaab5eff1f39ebc8732009b6d6d"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.0/heynestor_0.2.0_darwin_arm64.tar.gz"
      sha256 "d38a965f0c677f09d00289665d409ff0748fb893d97bea60c63e81d412d4021e"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.0/heynestor_0.2.0_darwin_amd64.tar.gz"
      sha256 "f6615faff3a222af9101f50b2fcde66f1cdef29698611205b0566514457ab3a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.0/heynestor_0.2.0_linux_arm64.tar.gz"
      sha256 "78c1a82e995e8cdea280f3da3565fee524bc7908fd4fc1196e8b53ddac571b6b"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.2.0/heynestor_0.2.0_linux_amd64.tar.gz"
      sha256 "a8d700c96faf44d88cf69933582139610be464a9e8010fa6a40153e95bd8a2be"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
