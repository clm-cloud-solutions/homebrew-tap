cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.7.4"
  sha256 arm:          "6c418af100056cef3d87e8a16a885c0c066a2697e178afa2b16685fd0c5666bc",
         intel:        "c921a6d01c90897c6f00b3608aa8fefa9faa7a969a6991d37b2b1c0533ba129a",
         arm64_linux:  "7c5b674af0df4ce0555214d48c834f1c0222da8cf9de551dfdeb3faa097c4d21",
         x86_64_linux: "4abf5e0c428e4c14e954a46db88ca1d191e87a9849e3bde16491e61dda990a20"

  url "https://github.com/clm-cloud-solutions/kubebolt/releases/download/v#{version}/kubebolt-#{os}-#{arch}"
  name "KubeBolt"
  desc "Kubernetes operations platform: health, insights, operations, security, cost"
  homepage "https://github.com/clm-cloud-solutions/kubebolt"

  binary "kubebolt-#{os}-#{arch}", target: "kubebolt"

  # The macOS binary is not notarized: once Homebrew quarantines the download,
  # macOS would kill it on first run.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/kubebolt-darwin-{{arch}}"],
          must_succeed: false
    end
  end
end
