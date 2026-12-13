class Budwood < Formula
  desc "Run Android's userspace on Apple silicon Macs, without a Linux kernel"
  homepage "https://github.com/gonokie/budwood"
  url "https://github.com/gonokie/budwood/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "fa2f59790bead3b5e328d275e794189b0570002b7a6f85383367027c15268763"
  license "Apache-2.0"
  head "https://github.com/gonokie/budwood.git", branch: "main"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/budwood")
    # Hypervisor.framework refuses to create a VM for a binary without
    # this entitlement.
    system "codesign", "--force", "--sign", "-",
           "--entitlements", "entitlements.plist", bin/"budwood"
  end

  test do
    # A --HEAD build is versioned by commit, so match the crate's version.
    assert_match(/^budwood \d+\.\d+\.\d+$/, shell_output("#{bin}/budwood --version"))
    assert_match "com.apple.security.hypervisor",
                 shell_output("codesign --display --entitlements - #{bin}/budwood 2>&1")
  end
end
