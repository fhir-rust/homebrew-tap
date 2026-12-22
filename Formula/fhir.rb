class Fhir < Formula
  desc "Fake FHIR data on the command line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.2.0"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  on_macos do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.0/fhir-0.2.0-macos-arm64.tar.gz"
      sha256 "1106e4fbfe72eafc3ab83c6c9f4e4eabcf2fe5d702b933832000951a246091c8"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.0/fhir-0.2.0-macos-x86_64.tar.gz"
      sha256 "09338e5527a22d038e2acaf5d3c69776ec73552ccaabb9b35f374ae605390ec4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.0/fhir-0.2.0-linux-arm64.tar.gz"
      sha256 "27db07f9e4c22f687aa1b88485c34960dafbf11c8431bb5656967bf174dc02e4"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.0/fhir-0.2.0-linux-x86_64.tar.gz"
      sha256 "b70708e539d295729226611d9fd4c8915db99dd181d0ce6c7f20c39fcfcecb6f"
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
