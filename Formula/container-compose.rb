class ContainerCompose < Formula
  desc "Manage Apple Container with Docker Compose files"
  homepage "https://github.com/mcrich23/container-compose"

  url "https://github.com/Mcrich23/container-compose/releases/download/1.3.1/container-compose"
  sha256 "c8d8d25dd2f8ebae4984c5688bdea5e5b1f160d884e374cd504c6c5759e5d4c3"

  # License is MIT
  license "MIT"

  # If you want a head option:
  head "https://github.com/mcrich23/container-compose.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  # This is macOS-only
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install

    bin.install "container-compose" => "container-compose"
  end

  test do
    output = shell_output("#{bin}/container-compose down 2>&1", 1)
    assert_match "compose.yml not found at #{testpath}", output
  end
end
