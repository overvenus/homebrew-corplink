# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class CorplinkRs < Formula
  desc "使用 rust 实现的飞连客户端"
  homepage "https://github.com/overvenus/corplink-rs"
  url "https://github.com/overvenus/corplink-rs/releases/download/4.4/corplink-rs-4.4-macos-arm64.tar.gz"
  sha256 "7322331e1b7c9512dad3ac70e0b7461a798241e996c4719525e2563c27b6dde7"
  license "GPL-2.0"

  # depends_on "cmake" => :build

  def install
    (etc/"corplink-rs").mkpath

    bin.install "corplink-rs"
    etc.install "config.json" => "corplink-rs/config.json"
  end

  service do
    run [opt_bin/"corplink-rs", etc/"corplink-rs/config.json"]
    working_dir etc/"corplink-rs/"
    require_root true
    keep_alive true
    error_log_path var/"log/corplink-rs.log"
    log_path var/"log/corplink-rs.log"
  end

  test do
    # `test do` will create, run in and delete a temporary directory.
    #
    # This test will fail and we won't accept that! For Homebrew/homebrew-core
    # this will need to be a test that verifies the functionality of the
    # software. Run the test with `brew test corplink-rs`. Options passed
    # to `brew install` such as `--HEAD` also need to be provided to `brew test`.
    #
    # The installed folder is not in the path, so use the entire path to any
    # executables being tested: `system "#{bin}/program", "do", "something"`.
    system "true"
  end
end
