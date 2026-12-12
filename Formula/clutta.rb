class Clutta < Formula
  desc "Monitor whether business workflows reach their expected completion"
  homepage "https://clutta.io"
  version "0.3.2"

  depends_on :macos

  on_arm do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.2/clutta-darwin-arm64"
    sha256 "38ab64a9be0067bcb3345ffc2c5206230404313375908983afce8f6da8afe78c"
  end

  on_intel do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.2/clutta-darwin-amd64"
    sha256 "f3e8e4d21c7c718f1b2c671755940417941ef554de8cb3316ced3ee43c189526"
  end

  def install
    binary = Hardware::CPU.arm? ? "clutta-darwin-arm64" : "clutta-darwin-amd64"
    bin.install binary => "clutta"
  end

  test do
    assert_match "clutta", shell_output("#{bin}/clutta --help").downcase
  end
end
