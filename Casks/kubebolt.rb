cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.8.1"
  sha256 arm:          "e5b191bad7a150734ae6507480050e232c51528f47298240d4d9957fe2ba27f4",
         intel:        "a388f90a8704a9066c1b987195419a0f42eeda2296c0aa71e30eee3816e8696c",
         arm64_linux:  "5eb0197e0e218debf218d6766d46b0e64b3db2f41b5aa8b360ab7191430d00b7",
         x86_64_linux: "3a0648966945333bc15710076d0974ad6ad56be7261731113f326fb10f9c85be"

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
