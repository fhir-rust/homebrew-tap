class Fhir < Formula
  desc "Fake FHIR data on the command-line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.3.0"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  bottle do
    root_url "https://github.com/fhir-rust/homebrew-tap/releases/download/fhir-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4872d2a6257a13a5a22304ff0ca5a06c559733b31cf4b2bc2b4dccd2e3ceade7"
    sha256 cellar: :any_skip_relocation, big_sur:       "777ee8374f9c275bb6e323f57c2c163b739e9fe8016ae4ec8a9ac842137d9e8c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3c83e62efd9174b761de36497c30445e79f6b4b937e5f9b09df3a9567037d7cb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4daf195b57d3e8af3f61b1c35839e42564708297e42a699e93eb1f4a957adffb"
  end

  on_macos do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.0/fhir-0.3.0-macos-arm64.tar.gz"
      sha256 "b5bc570dcfdffda6802fcabe4118d7a2c5951efe88420d1fd07b10ef5b6bfba5"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.0/fhir-0.3.0-macos-x86_64.tar.gz"
      sha256 "948fbdf0509dff5e67d3f1a0374e3b2b0cbd5c000a913876557c192d5832ebb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.0/fhir-0.3.0-linux-arm64.tar.gz"
      sha256 "885b0ac6e829796683f56bd9eb9c17bccb9e8cdf33101753b33da2e277b35962"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.0/fhir-0.3.0-linux-x86_64.tar.gz"
      sha256 "45a1a9f93e85c169277d683132c6c877b3e47a75de462c62a1c341a94f56a2ec"
    end
  end

  def install
    bin.install "fhir"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fhir --version")
    assert_match '"resourceType":"Patient"',
                 shell_output("#{bin}/fhir fake -q -s 1 -f ndjson Patient")
  end
end
