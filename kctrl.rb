class Kctrl < Formula
  desc "Kctrl"
  homepage "https://carvel.dev/kapp-controller/"
  version "v0.61.2"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.2/kctrl-darwin-arm64"
      sha256 "0d69a3b006df103a8015800894f4a5d248d1e022df393cb4450cc6ca7972e3f0"
    else
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.2/kctrl-darwin-amd64"
      sha256 "4d2dcef3b58f2110ca2dc57263531a48066f2896fe6d18cbfd0ad7d645b20141"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.2/kctrl-linux-arm64"
      sha256 "b209ebb2da79e6fe6ab8ed07b35745c80d9e0c9c9fc1ca494f2ff72ccb348b84"
    else
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.2/kctrl-linux-amd64"
      sha256 "cd04c0bb61e227dca7689640d7b2462b78967fd293d421d750a6581a4d081684"
    end
  end

  def install
    bin.install stable.url.split("/")[-1] => "kctrl"
    
  end

  test do
    system "#{bin}/kctrl", "version"
  end
end

