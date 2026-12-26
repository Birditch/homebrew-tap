# 由 scripts/package.py formula 按 v0.6.0 的发布文件生成，不要手工修改。
class Whalebridge < Formula
  desc "Relay and tunnel to the services on your own computers"
  homepage "https://github.com/Birditch/WhaleBridge"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.6.0/whalebridge-darwin-arm64"
      sha256 "1ae800f1aa677c9cc470d80ca2aa4be3a65bc1039b6f7d4997b4ef1c551ffce9"
    end
    on_intel do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.6.0/whalebridge-darwin-amd64"
      sha256 "7f3b39a75c5b2b31cefbd15b82d995f85f74346a30c3b8db0e2fe243ace13510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.6.0/whalebridge-linux-arm64"
      sha256 "34a5e7d5099cb602d01ebfee49a933e7d2df34537d617865a30f83b11341a67d"
    end
    on_intel do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.6.0/whalebridge-linux-amd64"
      sha256 "7cedf91ead10f2c8216214b565f81487db6ea5928435cbcd71556119fcaf11f3"
    end
  end

  def install
    bin.install Dir["whalebridge-*"].first => "whale"
  end

  service do
    run [opt_bin/"whale", "daemon", "--wait"]
    keep_alive true
    log_path var/"log/whalebridge.log"
    error_log_path var/"log/whalebridge.log"
  end

  def caveats
    <<~EOS
      第一次使用，先登录这台电脑，它会在后台保持连接：
        whale login
      然后把一个服务接出去，例如本机的 SSH 或 3000 端口上的网页：
        whale service add ssh
        whale service add web 3000

      whale login 会自己装好后台服务，通常不需要别的。想改由 Homebrew 管理，
      两种方式只用一种：
        whale stop                        已经登录过的话，先停掉 whale 自己装的
        brew services start whalebridge
        whale login --no-service          还没有登录的话；先后顺序不要紧
      Homebrew 启动的服务在登录之前只是等着，不会反复重启。

      卸载前请先运行 whale uninstall，它会停掉后台服务、
      在门户注销这台电脑并删除本机的登记；然后再 brew uninstall whalebridge。
    EOS
  end

  test do
    assert_match "WhaleBridge #{version}", shell_output("#{bin}/whale version")
  end
end
