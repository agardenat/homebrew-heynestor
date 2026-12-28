class Heynestor < Formula
  desc "Holographic talking character and chat window for voice assistants"
  homepage "https://github.com/agardenat/heynestor"
  version "0.1.2"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/heynestor/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "03f330872626126bb2e4a436e942c6d31d50befbd7b8a71921a5eab3b82ab86a"
    sha256 cellar: :any_skip_relocation, ventura:       "fd3b7ad0dad854d89e5d8798cd546767ed1d7509607c4a3450922bf5f483b918"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3362872fd7e30308358b6ea02e5db1bfab319cd0a6ee21553b89fa6d42953fee"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1d43e00336b33e1d8a43f9a94bf0d6a485b3912cdf9b3009c0f8dac3a76022e4"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.2/heynestor_0.1.2_darwin_arm64.tar.gz"
      sha256 "7eb019b238ad5457cd57c0910134ef213cc8c6b2b6388df7546b9541756e42be"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.2/heynestor_0.1.2_darwin_amd64.tar.gz"
      sha256 "309af598d8c9140f60281ec7d798dfba08f186c090b935c4d7af072a9e1ddf68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.2/heynestor_0.1.2_linux_arm64.tar.gz"
      sha256 "3779d568f174b5c627d282b3b5758e5d6a088a7e7a9bb387a414cb48e4282e5b"
    end
    on_intel do
      url "https://github.com/agardenat/heynestor/releases/download/v0.1.2/heynestor_0.1.2_linux_amd64.tar.gz"
      sha256 "20c86993eb506d525f169c95fe861fa5ab7123f2527990ce0a41a4bd1950792a"
    end
  end

  def install
    bin.install "heynestor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heynestor version")
  end
end
