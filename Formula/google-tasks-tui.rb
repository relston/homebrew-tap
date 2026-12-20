class GoogleTasksTui < Formula
  desc "Terminal UI and scriptable CLI for Google Tasks"
  homepage "https://ryanelston.com/google-tasks-tui/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/relston/google-tasks-tui/releases/download/v0.2.0/google-tasks-tui-aarch64-apple-darwin.tar.xz"
      sha256 "06a5a3416fe41af32c67bfddf9701b351501c0619aa121f29a3156d31e760afa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/relston/google-tasks-tui/releases/download/v0.2.0/google-tasks-tui-x86_64-apple-darwin.tar.xz"
      sha256 "1af42b068a395fa43b927221da1f66d6bb8bf2d121ffd3e80ee0d938b117455b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/relston/google-tasks-tui/releases/download/v0.2.0/google-tasks-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "57b318579a319793a94c453fa82dda8de77c17f7b1adcfc36a3ca637cf7a37e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/relston/google-tasks-tui/releases/download/v0.2.0/google-tasks-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ffff6e00f5c629300e31caeb421d55ceea6d21da5c29c1a82f1c305475bcceef"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "google-tasks-tui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "google-tasks-tui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "google-tasks-tui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "google-tasks-tui"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
