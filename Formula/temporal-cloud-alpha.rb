class TemporalCloudAlpha < Formula
  desc "alpha (development) releases of temporalio/cloud-cli. May not fully function without special allowlisting"
  homepage "https://github.com/temporalio/cloud-cli-alpha"

  url "https://github.com/temporalio/cloud-cli-alpha/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "7422a12522ce5f5946923254f5cdb798f36e50a06855d4bac4764cf46c9c7555"
  license "MIT"
  head "https://github.com/temporalio/cloud-cli-alpha.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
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
