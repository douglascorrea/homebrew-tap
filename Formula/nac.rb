class Nac < Formula
  desc "Command-line tooling for Native Application Capsules"
  homepage "https://github.com/douglascorrea/nac"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/douglascorrea/nac/releases/download/v0.1.0/nac-cli-aarch64-apple-darwin.tar.xz"
      sha256 "58914daa07ca5f5479451dd271f9240a8a197e9d434669e9a240cda09eeb8fa0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglascorrea/nac/releases/download/v0.1.0/nac-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a2d6a0204e75deeeb6ade4cac78e8b08c4c5273d08bef819f1e28cc2a9f0a40f"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/douglascorrea/nac/releases/download/v0.1.0/nac-cli-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "67617ec427f63f73df789b2d38e30b02e006efd69bfc951ae9364b98575ff11f"
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "nac" if OS.mac? && Hardware::CPU.arm?
    bin.install "nac" if OS.mac? && Hardware::CPU.intel?
    bin.install "nac" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
