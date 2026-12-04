class Kapp < Formula
  desc "Kapp"
  homepage "https://carvel.dev/kapp/"
  version "v0.66.3"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp/releases/download/v0.66.3/kapp-darwin-arm64"
      sha256 "aff52d7e503ccda0fdff355dee96094bd20620b3f064840ebcfae428dd362f93"
    else
      url "https://github.com/carvel-dev/kapp/releases/download/v0.66.3/kapp-darwin-amd64"
      sha256 "a9193ea7251f309082fe32f4763689ddc04cee5e00d5a61d6a9fe5ae99b23d9a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/carvel-dev/kapp/releases/download/v0.66.3/kapp-linux-arm64"
      sha256 "abe8120683ca8f59d7b8b4ddb65398431f8a71d0e0a5934351371fe02c7c8d85"
    else
      url "https://github.com/carvel-dev/kapp/releases/download/v0.66.3/kapp-linux-amd64"
      sha256 "b115e720875b6cb660922bfc7b5f29cc63a70e2847b457d0c8c7dc435130d1eb"
    end
  end

  def install
    bin.install stable.url.split("/")[-1] => "kapp"
    
  end

  test do
    system "#{bin}/kapp", "version"
  end
end

