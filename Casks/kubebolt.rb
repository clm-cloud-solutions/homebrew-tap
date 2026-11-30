cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.8.0"
  sha256 arm:          "e0efd67ec095f1a5f400558cfa5a8bde21b010695d7faf27e08ba45d0c119d92",
         intel:        "a76ea8faef80ccaf6d4af976947155fed59ad27ef2e68854bfc95e5d9cfa36a8",
         arm64_linux:  "c73253848ab0b039035777174da44dc7679b8f5a8d93dcafcb2be41a483474e0",
         x86_64_linux: "b36a447bccabd7b384ea72734173e4856d43d9de3332604c6a76debf148c6168"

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
