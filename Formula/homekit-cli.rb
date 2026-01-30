class HomekitCli < Formula
  desc "Control Apple HomeKit devices from the command line"
  homepage "https://github.com/jakemarsh/homekit-cli"
  url "https://github.com/jakemarsh/homekit-cli/releases/download/v1.0.0/homekit-cli-1.0.0-universal.tar.gz"
  sha256 "36b63bb01917537b96bb972a2e1591ede3610ac827e7eab2c59e9ab20b1646e6"
  license "MIT"

  depends_on :macos
  depends_on macos: :monterey

  def install
    bin.install "homekit"
    prefix.install "HomeKitBridge.app"
  end

  def post_install
    app_support = Pathname.new(Dir.home)/"Library/Application Support/HomeKitCLI"
    app_support.mkpath
    FileUtils.rm_rf app_support/"HomeKitBridge.app"
    FileUtils.cp_r prefix/"HomeKitBridge.app", app_support/"HomeKitBridge.app"
  end

  def caveats
    <<~EOS
      HomeKitBridge.app has been installed to:
        ~/Library/Application Support/HomeKitCLI/HomeKitBridge.app

      On first use, grant HomeKit permission when prompted by macOS.

      Get started:
        homekit status
        homekit accessories list
        homekit control "Light Name" --on
    EOS
  end

  test do
    assert_match "homekit", shell_output("#{bin}/homekit --version")
  end
end
