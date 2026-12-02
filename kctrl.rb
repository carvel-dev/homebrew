class Kctrl < Formula
  desc "Kctrl"
  homepage "https://carvel.dev/kapp-controller/"
  version "v0.61.1"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.1/kctrl-darwin-arm64"
      sha256 "f6c5b2b2ca0c9b6fe5bcea6335a00096f8ac18e3192f5cdf145ed4a515abc260"
    else
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.1/kctrl-darwin-amd64"
      sha256 "5b761d9d85e10bbc04437aeb38a76d25fdb7dd0482c108914e5d34a99b7edc3a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.1/kctrl-linux-arm64"
      sha256 "878b063985dbccf95d7ec30a70f23d3b2d9e96b9e29f91b7079fb97cc7cd8425"
    else
      url "https://github.com/carvel-dev/kapp-controller/releases/download/v0.61.1/kctrl-linux-amd64"
      sha256 "d16742b9f893063ec5a44d0ad706f3f959411df45f513f5b865984695b16b748"
    end
  end

  def install
    bin.install stable.url.split("/")[-1] => "kctrl"
    
  end

  test do
    system "#{bin}/kctrl", "version"
  end
end

