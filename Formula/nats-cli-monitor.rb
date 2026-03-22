class NatsCliMonitor < Formula
  desc "Real-time terminal dashboard for monitoring NATS servers"
  homepage "https://github.com/ahmedraad/nats-cli-monitor"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ahmedraad/nats-cli-monitor/releases/download/v0.1.0/nats-cli-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "805efe2514666a854482831e9205931081f775ebdbfb18932e9510a1c7e10d74"
    else
      url "https://github.com/ahmedraad/nats-cli-monitor/releases/download/v0.1.0/nats-cli-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "2baa721800298fe21e4b59b86d36509562254800cd3a4403b950fa4793527dd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ahmedraad/nats-cli-monitor/releases/download/v0.1.0/nats-cli-monitor-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f91888f61ee4ce492cb1387215b8c21633e65378a84de950247fa2456dbb8386"
    else
      url "https://github.com/ahmedraad/nats-cli-monitor/releases/download/v0.1.0/nats-cli-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04ec80e7de5dd9208e0c6b69231c103d3746bf1011c506e083b182b3fbbc7393"
    end
  end

  def install
    bin.install "nats-cli-monitor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nats-cli-monitor --version")
  end
end
