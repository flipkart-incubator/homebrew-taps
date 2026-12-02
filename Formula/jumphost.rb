require_relative "../curl_ipv4_download_strategy"
class Jumphost < Formula
  desc "Flipkart jumphost CLI"
  homepage "https://github.com/flipkart-incubator/homebrew-taps"
  url "https://storage.googleapis.com/brew-jumphost/jumphost-install-v3.4.tar.gz", using: CurlIPv4DownloadStrategy
  sha256 "fa472bf267acd8033dd9612c06edd33dc5bff96fe66ae13ef506d8a762a6b6d6"

  def install
    bin.install "fkst-cli", "setup-jumphost-cli.sh"
    pkgetc.install "fkst-cli.yml"
  end

  def caveats
    <<~EOS
      Jumphost has been installed.
      Please run setup-jumphost-cli.sh to install jumphost related configs.
    EOS
  end

  test do
    assert_path_exists bin/"fkst-cli"
    assert_path_exists pkgetc/"fkst-cli.yml"
  end
end
