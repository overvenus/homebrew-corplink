class CorplinkRs < Formula
  desc "Rust implementation of the 飞连/corplink client"
  homepage "https://github.com/overvenus/corplink-rs"
  url "https://github.com/overvenus/corplink-rs/releases/download/4.4/corplink-rs-4.4-macos-arm64.tar.gz"
  sha256 "7322331e1b7c9512dad3ac70e0b7461a798241e996c4719525e2563c27b6dde7"
  license "GPL-2.0"
  version "4.4"

  def install
    (etc/"corplink-rs").mkpath
    (var/"log").mkpath

    # Avoid the common Gatekeeper block for browser-downloaded prebuilt binaries.
    # This is pragmatic for a third-party tap, but should only be used if you trust the release source.
    if OS.mac?
      system "xattr", "-d", "com.apple.quarantine", "corplink-rs" rescue nil
    end
    bin.install "corplink-rs"

    if (etc/"corplink-rs/config.json").exist?
      pkgshare.install "config.json"
    else
      (etc/"corplink-rs").install "config.json"
    end
  end

  service do
    run [opt_bin/"corplink-rs", etc/"corplink-rs/config.json"]
    working_dir etc/"corplink-rs"
    require_root true
    keep_alive true
    log_path var/"log/corplink-rs.log"
    error_log_path var/"log/corplink-rs.log"
  end

  test do
    assert_predicate bin/"corplink-rs", :exist?
    assert_predicate etc/"corplink-rs", :exist?
  end
end
