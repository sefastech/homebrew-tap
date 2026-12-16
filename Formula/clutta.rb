class Clutta < Formula
  desc "Monitor whether business workflows reach their expected completion"
  homepage "https://clutta.io"
  version "0.3.3"

  depends_on :macos

  on_arm do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.3/clutta-darwin-arm64"
    sha256 "1ee2bf78976205cf9aed379595c54fec8dae8133ec8b15a6ceba10d97e79f854"
  end

  on_intel do
    url "https://github.com/sefastech/clutta-cli-releases/releases/download/v0.3.3/clutta-darwin-amd64"
    sha256 "ff5898450334edb575e576638bcee871a47c5eed63a66a1a2b476ed1c6682ba8"
  end

  def install
    binary = Hardware::CPU.arm? ? "clutta-darwin-arm64" : "clutta-darwin-amd64"
    bin.install binary => "clutta"
  end

  test do
    assert_match "clutta", shell_output("#{bin}/clutta --help").downcase
  end
end
