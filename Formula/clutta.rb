class Clutta < Formula
  desc "Monitor whether business workflows reach their expected completion"
  homepage "https://clutta.io"
  version "0.3.1"

  depends_on :macos

  on_arm do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.1/clutta-darwin-arm64"
    sha256 "e2d9577c1b9bbd1e3a973afc73f26faa2ce7cbecde6e74bd8077bc9648234ec5"
  end

  on_intel do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.1/clutta-darwin-amd64"
    sha256 "11374ca4e571a5ca7e147af9daee365947fe37525a860786f94619d7c80730f2"
  end

  def install
    binary = Hardware::CPU.arm? ? "clutta-darwin-arm64" : "clutta-darwin-amd64"
    bin.install binary => "clutta"
  end

  test do
    assert_match "clutta", shell_output("#{bin}/clutta --help").downcase
  end
end
