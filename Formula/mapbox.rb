class Mapbox < Formula
  desc "Command-line interface for Mapbox APIs"
  homepage "https://github.com/mapbox/mapbox-cli"
  version "2.1.1"

  MAPBOX_CLI_USER_AGENT = "mapbox-cli-tap-install/1".freeze

  on_macos do
    if Hardware::CPU.arm?
      url "https://cli.mapbox.com/v#{version}/mapbox-v#{version}-aarch64-apple-darwin.tar.gz",
          user_agent: MAPBOX_CLI_USER_AGENT
      sha256 "5ed9deb892b76c765d89e7115d11764c3dbf62ef8370bc2c16a3fb4b77862a17"
    else
      url "https://cli.mapbox.com/v#{version}/mapbox-v#{version}-x86_64-apple-darwin.tar.gz",
          user_agent: MAPBOX_CLI_USER_AGENT
      sha256 "f0541791cd2cb787f2645f6caaf5a57b7be9818b78fdeeca1e6edfd742f06454"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://cli.mapbox.com/v#{version}/mapbox-v#{version}-aarch64-unknown-linux-musl.tar.gz",
          user_agent: MAPBOX_CLI_USER_AGENT
      sha256 "6666a533b17b87464640e7ea22e6989fd02afc14a13b401212103aa343573f0a"
    else
      url "https://cli.mapbox.com/v#{version}/mapbox-v#{version}-x86_64-unknown-linux-musl.tar.gz",
          user_agent: MAPBOX_CLI_USER_AGENT
      sha256 "18138724755145b01a50268579ce85389a8542bf376e3ff3f50bbdba31710c8c"
    end
  end

  def install
    bin.install "mapbox"

    generate_completions_from_executable(bin/"mapbox", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mapbox --version")
  end
end
