cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.7.3"
  sha256 arm:          "1f1914f8653a26819e7c78ce01fb8ebb7cf519575c74794b6656fee5939c8da9",
         intel:        "06cf7343a24d587fa64579113cda7b9c8527b92ca285aaefd087a8d9b15cf999",
         arm64_linux:  "f7367fccf727d52c8eabb5d9f5a6e5064fde26d32ac8cb3c13c78f88ca47e682",
         x86_64_linux: "8d033b9946d83070fb6bfc2c13ab166029fb186765394a7a81f53cc314bbc6c6"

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
