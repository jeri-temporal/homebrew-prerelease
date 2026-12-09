class TemporalCloudAlpha < Formula
  desc "Alpha (development) releases of temporalio/cloud-cli"
  homepage "https://github.com/temporalio/cloud-cli-alpha"

  url "https://github.com/temporalio/cloud-cli-alpha/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "3bb8280de8159cf3e94a68132bf3e1a72e457bda66ff9642a08f7128391f3740"
  license "MIT"
  head "https://github.com/temporalio/cloud-cli-alpha.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/jeri-temporal/homebrew-prerelease/releases/download/temporal-cloud-alpha-0.0.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bf575c748d6d09e76dcc3b5f8aa63d5a2328bf3179f5a9000e96859fa0826bb3"
    sha256 cellar: :any,                 x86_64_linux: "a0e2030f63370ab1e07e1d63c739cc0132853b6ee2d5198f3a98cf4bec994b39"
  end

  depends_on "go" => :build
  depends_on "temporal"

  def install
    v = build.head? ? "0.0.0-HEAD+#{Utils.git_short_head}" : version.to_s
    ldflags = "-s -w -X github.com/temporalio/cloud-cli/temporalcloudcli.Version=#{v}"
    # temporal-cloud_alpha can be invoked through the temporal CLI as "temporal cloud-alpha"
    system "go", "build", *std_go_args(ldflags:, output: "temporal-cloud_alpha"), "./cmd/temporal-cloud"
    bin.install "temporal-cloud_alpha"
  end

  test do
    run_output = shell_output("#{bin}/temporal-cloud_alpha --version")
    assert_match "cloud version #{version}", run_output
  end
end
