class Budwood < Formula
  desc "Run Android's userspace on Apple silicon Macs, without a Linux kernel"
  homepage "https://github.com/gonokie/budwood"
  url "https://github.com/gonokie/budwood/archive/refs/tags/v0.1.0-beta.1.tar.gz"
  sha256 "c4f85f3bb96618b25cd92114188b2fef9e5fbdaf31b5fe9c87515590f57791d5"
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
    # A --HEAD build is versioned by commit, so match the crate's version,
    # which may carry a pre-release suffix (0.1.0-alpha.1).
    assert_match(/^budwood \d+\.\d+\.\d+(-[0-9A-Za-z.]+)?$/,
                 shell_output("#{bin}/budwood --version"))
    assert_match "com.apple.security.hypervisor",
                 shell_output("codesign --display --entitlements - #{bin}/budwood 2>&1")
  end
end
