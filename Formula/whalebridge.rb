# 由 scripts/package.py formula 按 v0.5.0 的发布文件生成，不要手工修改。
class Whalebridge < Formula
  desc "Relay and tunnel to the services on your own computers"
  homepage "https://github.com/Birditch/WhaleBridge"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.5.0/whalebridge-darwin-arm64"
      sha256 "f88f585011b14bf97a6658d44bcf8bf847068b5a438266fb860923266d6aa59f"
    end
    on_intel do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.5.0/whalebridge-darwin-amd64"
      sha256 "ecd5a6bf659ecbdf82471795ef4158fe5aeb705882a061de4d1a9d19d37b2f85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.5.0/whalebridge-linux-arm64"
      sha256 "5a5d1b967afde7e6b0569bf0bddaf7dd7a6db60e6f7aae00320631f71d158098"
    end
    on_intel do
      url "https://github.com/Birditch/WhaleBridge/releases/download/v0.5.0/whalebridge-linux-amd64"
      sha256 "2660997d4307c4d7190bfd11418083ac45d31e228048bef00894f155a0cf10a0"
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
