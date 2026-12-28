class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.1.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "442c7e28583c4b0cd01056bf3f7561fc12c3a7c5a1ee051c8355385432b0177e"
    sha256 cellar: :any_skip_relocation, ventura:       "0e8b211273bf2683324e6dfc1f2cf3a983311f6d66ce7f20daebc8173ff3d872"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d70282370168765f5fdfd3deae179177ae9c49398339fbfed1dcc8f1e3abcb49"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1db586a1e8310ce4628fb99927905fb6cf6ec57afa2e8883c15de909ca0a3a44"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.0/heynestor_0.1.0_darwin_arm64.tar.gz"
      sha256 "c6ac4b5fb6d1963c9833d05ffc90636729269fecdb7b69958224c9c86f82bffb"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.0/heynestor_0.1.0_darwin_amd64.tar.gz"
      sha256 "1e8e277863ffd8b25d41e8fc5b5e5aaf93b3dd1f9b255b1779f9e197a885261d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.0/heynestor_0.1.0_linux_arm64.tar.gz"
      sha256 "0f0afa928321048ea475b820d6f05f89f66c9991aee411882313d1b28080f538"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.0/heynestor_0.1.0_linux_amd64.tar.gz"
      sha256 "a60c4ff70fe0ccd1bca93b4e1c97c6ead802b1ea74dd16ac1906200dfcea593a"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
